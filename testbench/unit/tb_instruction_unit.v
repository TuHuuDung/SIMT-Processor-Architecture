`timescale 1ns/1ps
module tb_instruction_unit;
    reg clk=0, reset=0, load=0; reg [7:0] instruction_in;
    wire [2:0] alu_op; wire [3:0] lane_mask; wire instruction_valid;
    always #5 clk=~clk;
    instruction_unit dut(clk,reset,load,instruction_in,alu_op,lane_mask,instruction_valid);
    initial begin
        reset=1; @(posedge clk); #1; reset=0; load=1;
        // {ALU op 101, lane mask 1011, valid 1}.
        instruction_in={3'b101,4'b1011,1'b1};
        @(posedge clk); #1; if(alu_op!==3'b101 || lane_mask!==4'b1011 || !instruction_valid) $display("FAIL: decode"); else $display("PASS: decode");
        load=0; instruction_in=0; @(posedge clk); #1; if(alu_op!==3'b101 || lane_mask!==4'b1011 || !instruction_valid) $display("FAIL: hold"); else $display("PASS: hold"); $finish;
    end
endmodule
