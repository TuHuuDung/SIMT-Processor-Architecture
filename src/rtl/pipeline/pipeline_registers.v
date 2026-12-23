// One-entry instruction/control register; load replaces the current entry.
module pipeline_registers (
    input wire clk, input wire reset, input wire load,
    input wire [2:0] alu_op_in, input wire [3:0] lane_mask_in,
    input wire valid_in,
    output reg [2:0] alu_op_out, output reg [3:0] lane_mask_out,
    output reg valid_out
);
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            alu_op_out <= 3'b0; lane_mask_out <= 4'b0; valid_out <= 1'b0;
        end else if (load) begin
            alu_op_out <= alu_op_in; lane_mask_out <= lane_mask_in; valid_out <= valid_in;
        end
    end
endmodule
