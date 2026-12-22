`timescale 1ns/1ps

module endpoint_eeg_payload_tb #(parameter integer CONVERTERS = 2);
    localparam integer CHANNELS = CONVERTERS * 8;
    localparam integer BODY_BYTES = CONVERTERS == 2 ? 60 : 33;
    logic clk = 0, rst = 1, sample_tick = 0, sample_valid = 0;
    logic start = 0, link_ce = 0, inject_dirty = 0;
    logic [CHANNELS*24-1:0] sample_channels;
    logic [CONVERTERS*24-1:0] sample_status;
    wire [CHANNELS*24-1:0] channels;
    wire [CONVERTERS*24-1:0] status;
    wire [31:0] seq;
    wire [4:0] board_flags;
    wire valid, invalid, overrun, ready, serial_tx, tx_enable, done;
    wire [BODY_BYTES*8-1:0] payload;

    always #5 clk = !clk;

    endpoint_snapshot #(.CONVERTERS(CONVERTERS)) snapshot (
        .clk(clk), .rst(rst), .sample_tick(sample_tick), .sample_valid(sample_valid),
        .eeg_tx_done(done), .sample_channels(sample_channels),
        .sample_status(sample_status), .sample_board_flags(5'b10101),
        .snapshot_channels(channels), .snapshot_status(status),
        .snapshot_board_flags(board_flags), .sample_seq(seq),
        .snapshot_valid(valid), .input_invalid(invalid), .overrun(overrun)
    );
    endpoint_eeg_payload #(.CONVERTERS(CONVERTERS)) body_builder (
        .sample_seq(inject_dirty ? 32'h12345678 : seq),
        .snapshot_channels(inject_dirty ? {CHANNELS{24'hdeadff}} : channels),
        .snapshot_status(inject_dirty ? {CONVERTERS{24'hbad00d}} : status),
        .snapshot_board_flags(board_flags), .snapshot_valid(valid),
        .input_invalid(invalid), .overrun(overrun), .payload(payload)
    );
    endpoint_serial_shift #(.FRAME_BITS(BODY_BYTES*8)) tx (
        .clk(clk), .rst(rst), .link_ce(link_ce), .sample_tick(sample_tick),
        .start(start), .frame_data(payload), .ready(ready), .serial_tx(serial_tx),
        .tx_enable(tx_enable), .eeg_tx_done(done), .tx_aborted()
    );

    task automatic capture(input logic is_valid);
        @(negedge clk);
        sample_valid = is_valid;
        sample_tick = 1;
        @(negedge clk);
        sample_tick = 0;
    endtask

    int received_bytes;
    task automatic expect_byte(input logic [7:0] expected);
        logic [7:0] actual;
        for (int bit_idx = 7; bit_idx >= 0; bit_idx--) begin
            @(posedge clk);
            if (tx_enable !== 1'b1) $fatal(1, "TX terminou antes do byte %0d", received_bytes);
            actual[bit_idx] = serial_tx;
        end
        if (actual !== expected)
            $fatal(1, "Byte %0d: obtido %02h, esperado %02h", received_bytes, actual, expected);
        received_bytes++;
    endtask

    task automatic read_body(input logic [31:0] expected_seq, input logic [7:0] flags);
        @(negedge clk);
        if (ready !== 1'b1) $fatal(1, "TX não está pronto");
        start = 1;
        @(negedge clk);
        start = 0;
        link_ce = 1;
        received_bytes = 0;
        // Expected bytes from the draft and fixture, independent of RTL packing.
        for (int i = 3; i >= 0; i--) expect_byte(expected_seq[i*8 +: 8]);
        expect_byte(flags);
        for (int ch = 0; ch < CHANNELS; ch++) begin
            expect_byte(flags[0] ? 8'h12 : 8'h00);
            expect_byte(flags[0] ? 8'h34 : 8'h00);
            expect_byte(flags[0] ? 8'(8'h40 + ch) : 8'h00);
        end
        expect_byte(8'(CONVERTERS));
        for (int adc = 0; adc < CONVERTERS; adc++) begin
            expect_byte(flags[0] ? 8'h9a : 8'h00);
            expect_byte(flags[0] ? 8'hbc : 8'h00);
            expect_byte(flags[0] ? 8'(8'hd0 + adc) : 8'h00);
        end
        @(negedge clk);
        link_ce = 0;
        if (received_bytes != BODY_BYTES || tx_enable !== 1'b0)
            $fatal(1, "Comprimento do corpo incorreto");
    endtask

    initial begin
        for (int ch = 0; ch < CHANNELS; ch++)
            sample_channels[ch*24 +: 24] = {16'h1234, 8'(8'h40 + ch)};
        for (int adc = 0; adc < CONVERTERS; adc++)
            sample_status[adc*24 +: 24] = {16'h9abc, 8'(8'hd0 + adc)};
        @(negedge clk);
        rst = 0;
        read_body(0, 8'h00);
        capture(1'b1);
        read_body(0, 8'ha9);
        sample_channels = '1;
        sample_status = '1;
        read_body(0, 8'ha9);
        capture(1'b1);
        capture(1'b0);
        read_body(2, 8'h06);
        inject_dirty = 1;
        read_body(32'h12345678, 8'h06);
        $display("PASS corpo EEG: %0d bytes, %0d canais + %0d status", BODY_BYTES, CHANNELS, CONVERTERS);
        $finish;
    end
endmodule
