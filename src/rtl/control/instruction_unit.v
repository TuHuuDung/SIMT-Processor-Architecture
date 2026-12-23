module instruction_unit (
    input wire clk,
    input wire reset,
    input wire load,
    input wire [7:0] instruction_in,

    output reg [2:0] alu_op,
    output reg [3:0] lane_mask,
    output reg instruction_valid
);

    reg [7:0] instruction_reg;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            instruction_reg <= 8'b00000000;
            alu_op <= 3'b000;
            lane_mask <= 4'b0000;
            instruction_valid <= 1'b0;
        end
        else if (load) begin
            instruction_reg <= instruction_in;

            alu_op <= instruction_in[7:5];
            lane_mask <= instruction_in[4:1];
            instruction_valid <= instruction_in[0];
        end
    end

endmodule