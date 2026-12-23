module simt_lane (
    input wire [7:0] a,
    input wire [7:0] b,
    input wire [2:0] alu_op,
    input wire active,

    output wire [7:0] result,
    output wire zero
);

    wire [7:0] alu_result;
    wire alu_zero;

    alu_8bit lane_alu (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .result(alu_result),
        .zero(alu_zero)
    );

    assign result = active ? alu_result : 8'b00000000;
    assign zero = active ? alu_zero : 1'b0;

endmodule