`timescale 1ns/1ps
module tb_cycle_counter;
    reg clk=0, reset=0, enable=0; wire [31:0] cycle_count;
    always #5 clk=~clk;
    cycle_counter dut(clk,reset,enable,cycle_count);
    initial begin
        reset=1; #1; if(cycle_count!==0) $display("FAIL: reset"); reset=0;
        enable=1; @(posedge clk); #1; if(cycle_count!==1) $display("FAIL: increment"); else $display("PASS: increment");
        enable=0; @(posedge clk); #1; if(cycle_count!==1) $display("FAIL: hold"); else $display("PASS: hold");
        reset=1; #1; if(cycle_count!==0) $display("FAIL: async reset"); else $display("PASS: async reset"); $finish;
    end
endmodule
