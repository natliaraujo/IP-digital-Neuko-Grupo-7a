`timescale 1ns/1ps

// Isolated prototype for D04/D08. CONVERTERS is 2 for A and 1 for B.
module endpoint_snapshot #(
    parameter integer CONVERTERS = 2,
    parameter integer SEQ_WIDTH = 32,
    parameter integer BOARD_FLAG_WIDTH = 5
) (
    input  logic clk, rst,
    input  logic sample_tick, sample_valid, eeg_tx_done,
    input  logic [CONVERTERS*8*24-1:0] sample_channels,
    input  logic [CONVERTERS*24-1:0] sample_status,
    input  logic [BOARD_FLAG_WIDTH-1:0] sample_board_flags,
    output logic [CONVERTERS*8*24-1:0] snapshot_channels,
    output logic [CONVERTERS*24-1:0] snapshot_status,
    output logic [BOARD_FLAG_WIDTH-1:0] snapshot_board_flags,
    output logic [SEQ_WIDTH-1:0] sample_seq,
    output logic snapshot_valid, input_invalid, overrun
);
    logic captured_once;
    logic read_pending;

    always_ff @(posedge clk) begin
        if (rst) begin
            captured_once <= 1'b0;
            read_pending <= 1'b0;
            snapshot_valid <= 1'b0;
            input_invalid <= 1'b0;
            overrun <= 1'b0;
            sample_seq <= '0;
            snapshot_channels <= '0;
            snapshot_status <= '0;
            snapshot_board_flags <= '0;
        end else if (sample_tick) begin
            captured_once <= 1'b1;
            if (captured_once)
                sample_seq <= sample_seq + 1'b1;

            // A coincident last bit completes the previous window's read.
            overrun <= read_pending && !eeg_tx_done;
            read_pending <= sample_valid;
            snapshot_valid <= sample_valid;
            input_invalid <= !sample_valid;
            snapshot_channels <= sample_valid ? sample_channels : '0;
            snapshot_status <= sample_valid ? sample_status : '0;
            snapshot_board_flags <= sample_valid ? sample_board_flags : '0;
        end else if (eeg_tx_done) begin
            read_pending <= 1'b0;
        end
    end
endmodule
