`timescale 1ns/1ps

module endpoint_snapshot_tb #(
    parameter integer CONVERTERS = 2
);
    logic clk = 0;
    logic rst, sample_tick, sample_valid, eeg_tx_done;
    logic [CONVERTERS*8*24-1:0] sample_channels, snapshot_channels;
    logic [CONVERTERS*24-1:0] sample_status, snapshot_status;
    logic [4:0] sample_board_flags, snapshot_board_flags;
    logic [1:0] sample_seq;
    logic snapshot_valid, input_invalid, overrun;

    always #5 clk = !clk;

    endpoint_snapshot #(.CONVERTERS(CONVERTERS), .SEQ_WIDTH(2)) dut (.*);

    task automatic step(input logic reset, tick, valid, done, input int pattern);
        @(negedge clk);
        rst = reset;
        sample_tick = tick;
        sample_valid = valid;
        eeg_tx_done = done;
        for (int i = 0; i < CONVERTERS*8; i++)
            sample_channels[i*24 +: 24] = 24'(32'h100000 + pattern*256 + i);
        for (int i = 0; i < CONVERTERS; i++)
            sample_status[i*24 +: 24] = 24'(32'ha00000 + pattern*256 + i);
        sample_board_flags = 5'(pattern);
        @(posedge clk);
        #1;
    endtask

    task automatic check_snapshot(input logic [1:0] seq,
                                  input logic valid, invalid, lost,
                                  input int pattern);
        if ({sample_seq, snapshot_valid, input_invalid, overrun} !==
            {seq, valid, invalid, lost})
            $fatal(1, "Sequencia ou flags inesperadas em %0t", $time);
        for (int i = 0; i < CONVERTERS*8; i++)
            if (snapshot_channels[i*24 +: 24] !==
                (valid ? 24'(32'h100000 + pattern*256 + i) : 24'b0))
                $fatal(1, "Canal %0d incorreto", i);
        for (int i = 0; i < CONVERTERS; i++)
            if (snapshot_status[i*24 +: 24] !==
                (valid ? 24'(32'ha00000 + pattern*256 + i) : 24'b0))
                $fatal(1, "Status %0d incorreto", i);
        if (snapshot_board_flags !== (valid ? 5'(pattern) : 5'b0))
            $fatal(1, "Flags de placa incorretas");
    endtask

    initial begin
        step(1, 0, 0, 0, 0); check_snapshot(0, 0, 0, 0, 0);
        step(0, 1, 1, 0, 1); check_snapshot(0, 1, 0, 0, 1);
        step(0, 0, 1, 1, 2); check_snapshot(0, 1, 0, 0, 1);
        step(0, 0, 1, 0, 3); check_snapshot(0, 1, 0, 0, 1);
        step(0, 1, 1, 0, 4); check_snapshot(1, 1, 0, 0, 4);
        step(0, 1, 0, 1, 5); check_snapshot(2, 0, 1, 0, 0);
        step(0, 1, 1, 0, 6); check_snapshot(3, 1, 0, 0, 6);
        step(0, 1, 1, 0, 7); check_snapshot(0, 1, 0, 1, 7);
        step(0, 0, 1, 1, 8); check_snapshot(0, 1, 0, 1, 7);
        step(0, 1, 1, 0, 9); check_snapshot(1, 1, 0, 0, 9);
        step(1, 1, 1, 1, 9); check_snapshot(0, 0, 0, 0, 0);
        $display("PASS snapshot: %0d canais + %0d status", CONVERTERS*8, CONVERTERS);
        $finish;
    end
endmodule
