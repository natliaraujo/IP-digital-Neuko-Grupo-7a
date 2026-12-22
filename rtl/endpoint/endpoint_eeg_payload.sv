`timescale 1ns/1ps

// Provisional body layout (D03/D04). Snapshot word zero is at the LSB.
module endpoint_eeg_payload #(
    parameter integer CONVERTERS = 2,
    parameter integer SEQ_BYTES = 4
) (
    input  logic [SEQ_BYTES*8-1:0] sample_seq,
    input  logic [CONVERTERS*8*24-1:0] snapshot_channels,
    input  logic [CONVERTERS*24-1:0] snapshot_status,
    input  logic [4:0] snapshot_board_flags,
    input  logic snapshot_valid, input_invalid, overrun,
    output wire [(SEQ_BYTES+2+CONVERTERS*27)*8-1:0] payload
);
    localparam integer CHANNELS = CONVERTERS * 8;
    localparam logic [7:0] AUX_COUNT = 8'(CONVERTERS);
    wire [CHANNELS*24-1:0] ordered_channels;
    wire [CONVERTERS*24-1:0] ordered_status;

    for (genvar ch = 0; ch < CHANNELS; ch++) begin : g_channel
        assign ordered_channels[(CHANNELS-1-ch)*24 +: 24] =
            snapshot_valid ? snapshot_channels[ch*24 +: 24] : 24'b0;
    end
    for (genvar adc = 0; adc < CONVERTERS; adc++) begin : g_status
        assign ordered_status[(CONVERTERS-1-adc)*24 +: 24] =
            snapshot_valid ? snapshot_status[adc*24 +: 24] : 24'b0;
    end

    assign payload = {sample_seq, snapshot_board_flags, input_invalid, overrun,
                      snapshot_valid, ordered_channels, AUX_COUNT, ordered_status};
endmodule
