module simt_execution_unit (
    input wire [31:0] a_bus,
    input wire [31:0] b_bus,
    input wire [2:0] alu_op,
    input wire [3:0] lane_mask,

    output wire [31:0] result_bus,
    output wire [3:0] zero_flags
);

    genvar i;

    generate
        for (i = 0; i < 4; i = i + 1) begin : lanes

            simt_lane lane (
                .a(a_bus[i*8 +: 8]),
                .b(b_bus[i*8 +: 8]),
                .alu_op(alu_op),
                .active(lane_mask[i]),
                .result(result_bus[i*8 +: 8]),
                .zero(zero_flags[i])
            );

        end
    endgenerate

endmodule