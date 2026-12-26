`timescale 1ns/1ps
module tb_simt_4lane;
    reg [31:0] a_bus, b_bus;
    reg [2:0] alu_op;
    reg [3:0] lane_mask;
    wire [31:0] result_bus;
    wire [3:0] zero_flags;
    simt_execution_unit uut (a_bus, b_bus, alu_op, lane_mask, result_bus, zero_flags);
    initial begin
        $dumpfile("sim/gtkwave/tb_simt_4lane.vcd");
        $dumpvars(0, tb_simt_4lane);
        a_bus={8'd100,8'd10,8'd4,8'd2}; b_bus={8'd50,8'd20,8'd5,8'd3};
        alu_op=3'b000; lane_mask=4'b1111; #1;
        if(result_bus !== {8'd150,8'd30,8'd9,8'd5}) $display("FAIL: all-lane add");
        else $display("PASS: all-lane add");
        lane_mask=4'b0101; #1;
        if(result_bus !== {8'd0,8'd30,8'd0,8'd5}) $display("FAIL: masked add");
        else $display("PASS: masked add");
        a_bus={8'd12,8'd20,8'd9,8'd5}; b_bus={8'd1,8'd20,8'd4,8'd5};
        alu_op=3'b001; lane_mask=4'b1111; #1;
        if(zero_flags !== 4'b0101) $display("FAIL: zero flags");
        else $display("PASS: zero flags");
        $finish;
    end
endmodule
