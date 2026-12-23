// Combinational four-lane datapath with registered instruction decode and count.
module simt_top (
    input wire clk, input wire reset, input wire instruction_load,
    input wire [7:0] instruction_in,
    input wire [31:0] a_bus, input wire [31:0] b_bus,
    output wire [31:0] result_bus, output wire [3:0] zero_flags,
    output wire [2:0] alu_op, output wire [3:0] lane_mask,
    output wire instruction_valid, output wire [31:0] cycle_count
);
    instruction_unit decode (.clk(clk), .reset(reset), .load(instruction_load),
        .instruction_in(instruction_in), .alu_op(alu_op), .lane_mask(lane_mask),
        .instruction_valid(instruction_valid));
    simt_execution_unit execute (.a_bus(a_bus), .b_bus(b_bus), .alu_op(alu_op),
        .lane_mask(lane_mask), .result_bus(result_bus), .zero_flags(zero_flags));
    cycle_counter counter (.clk(clk), .reset(reset), .enable(instruction_valid),
        .cycle_count(cycle_count));
endmodule
