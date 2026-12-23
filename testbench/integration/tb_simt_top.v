`timescale 1ns/1ps
module tb_simt_top;
    reg clk=0,reset=0,instruction_load=0; reg [7:0] instruction_in;
    reg [31:0] a_bus,b_bus; wire [31:0] result_bus; wire [3:0] zero_flags,lane_mask;
    wire [2:0] alu_op; wire instruction_valid; wire [31:0] cycle_count;
    always #5 clk=~clk;
    simt_top dut(clk,reset,instruction_load,instruction_in,a_bus,b_bus,result_bus,zero_flags,alu_op,lane_mask,instruction_valid,cycle_count);
    initial begin
        reset=1; instruction_load=0; a_bus={8'd4,8'd3,8'd2,8'd1}; b_bus={8'd4,8'd3,8'd2,8'd1};
        @(posedge clk); #1; reset=0; instruction_load=1; instruction_in=8'b00011111;
        @(posedge clk); #1; instruction_load=0;
        if(result_bus!=={8'd8,8'd6,8'd4,8'd2} || lane_mask!==4'b1111 || !instruction_valid) $display("FAIL: integrated operation"); else $display("PASS: integrated operation");
        @(posedge clk); #1; if(cycle_count!==1) $display("FAIL: cycle count"); else $display("PASS: cycle count"); $finish;
    end
endmodule
