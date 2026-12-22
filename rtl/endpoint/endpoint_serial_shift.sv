`timescale 1ns/1ps

// The caller keeps frame_data stable until the next sample_tick.
module endpoint_serial_shift #(
    parameter integer FRAME_BITS = 8
) (
    input logic clk, rst, link_ce, sample_tick, start,
    input logic [FRAME_BITS-1:0] frame_data,
    output logic ready, serial_tx, tx_enable, eeg_tx_done, tx_aborted
);
    localparam integer INDEX_WIDTH = FRAME_BITS > 1 ? $clog2(FRAME_BITS) : 1;
    logic active;
    logic [INDEX_WIDTH-1:0] bit_index;

    assign ready = !rst && !active && !sample_tick;
    assign eeg_tx_done = !rst && active && link_ce && bit_index == 0;
    assign tx_aborted = !rst && active && sample_tick && !eeg_tx_done;
    assign tx_enable = !rst && active && !tx_aborted;
    assign serial_tx = tx_enable ? frame_data[bit_index] : 1'b1;

    always_ff @(posedge clk) begin
        if (rst) begin
            active <= 1'b0;
            bit_index <= '0;
        end else if (eeg_tx_done || tx_aborted) begin
            active <= 1'b0;
        end else if (active && link_ce) begin
            bit_index <= bit_index - 1'b1;
        end else if (start && ready) begin
            active <= 1'b1;
            bit_index <= INDEX_WIDTH'(FRAME_BITS - 1);
        end
    end
endmodule
