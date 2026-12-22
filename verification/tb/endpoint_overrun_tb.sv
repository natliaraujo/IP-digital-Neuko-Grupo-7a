`timescale 1ns/1ps

module endpoint_overrun_tb #(parameter integer CONVERTERS = 2);
    localparam integer CHANNEL_BITS = CONVERTERS*8*24;
    localparam integer STATUS_BITS = CONVERTERS*24;
    localparam integer FRAME_BITS = 5 + CHANNEL_BITS + STATUS_BITS;

    logic clk = 0;
    logic rst = 1;
    logic sample_tick = 0, start = 0, link_ce = 0;
    logic [23:0] stimulus = '0;
    wire [CHANNEL_BITS-1:0] channels;
    wire [STATUS_BITS-1:0] status;
    wire [2:0] seq;
    wire valid, overrun, ready, serial_tx, tx_enable, done, aborted;
    wire [FRAME_BITS-1:0] frame_data = {seq, valid, overrun, channels, status};

    always #5 clk = !clk;

    endpoint_snapshot #(.CONVERTERS(CONVERTERS), .SEQ_WIDTH(3)) snapshot (
        .clk(clk), .rst(rst), .sample_tick(sample_tick), .sample_valid(1'b1),
        .eeg_tx_done(done), .sample_channels({CONVERTERS*8{stimulus}}),
        .sample_status({CONVERTERS{~stimulus}}), .sample_board_flags(5'b0),
        .snapshot_channels(channels), .snapshot_status(status),
        .snapshot_board_flags(), .sample_seq(seq), .snapshot_valid(valid),
        .input_invalid(), .overrun(overrun)
    );

    endpoint_serial_shift #(.FRAME_BITS(FRAME_BITS)) tx (
        .clk(clk), .rst(rst), .link_ce(link_ce), .sample_tick(sample_tick),
        .start(start), .frame_data(frame_data), .ready(ready),
        .serial_tx(serial_tx), .tx_enable(tx_enable), .eeg_tx_done(done),
        .tx_aborted(aborted)
    );

    task automatic arm;
        @(negedge clk);
        sample_tick = 0;
        start = 1;
        link_ce = 0;
        #1;
        if (ready !== 1'b1) $fatal(1, "TX deveria aceitar a resposta");
    endtask

    task automatic read_frame(input logic [FRAME_BITS-1:0] expected,
                              input logic capture_on_last,
                              input logic [23:0] next_sample);
        arm();
        for (int i = FRAME_BITS-1; i >= 0; i--) begin
            @(negedge clk);
            start = 0;
            link_ce = 1;
            sample_tick = capture_on_last && i == 0;
            stimulus = next_sample;
            #1;
            if ({tx_enable, serial_tx, done, aborted} !==
                {1'b1, expected[i], (i == 0), 1'b0})
                $fatal(1, "Bit ou evento incorreto na posição %0d", i);
        end
        @(posedge clk);
        #1;
        if (tx_enable !== 1'b0) $fatal(1, "Quadro não terminou");
    endtask

    initial begin
        @(negedge clk);
        rst = 0;
        sample_tick = 1;
        stimulus = 24'h112233;
        arm();
        @(negedge clk);
        start = 0;
        link_ce = 1;
        @(negedge clk);
        link_ce = 0;
        sample_tick = 1;
        stimulus = 24'h456789;
        #1;
        if ({tx_enable, serial_tx, done, aborted} !== 4'b0101)
            $fatal(1, "Captura precisa abortar o quadro mesmo sem link_ce");
        @(posedge clk);
        #1;
        if ({seq, overrun, tx_enable} !== {3'd1, 1'b1, 1'b0})
            $fatal(1, "Sobrescrita sem overrun ou quadro ainda ativo");

        read_frame({3'd1, 1'b1, 1'b1, {CONVERTERS*8{24'h456789}},
                    {CONVERTERS{24'hba9876}}}, 1'b1, 24'habcdef);
        if ({seq, overrun} !== {3'd2, 1'b0})
            $fatal(1, "Último bit coincidente deve concluir sem overrun");
        read_frame({3'd2, 1'b1, 1'b0, {CONVERTERS*8{24'habcdef}},
                    {CONVERTERS{24'h543210}}}, 1'b0, '0);
        $display("PASS overrun/TX: %0d canais + %0d status", CONVERTERS*8, CONVERTERS);
        $finish;
    end
endmodule
