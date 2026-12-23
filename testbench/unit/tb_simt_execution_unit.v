`timescale 1ns/1ps
module tb_simt_execution_unit;
    reg [31:0] a_bus,b_bus; reg [2:0] alu_op; reg [3:0] lane_mask;
    wire [31:0] result_bus; wire [3:0] zero_flags;
    simt_execution_unit dut(a_bus,b_bus,alu_op,lane_mask,result_bus,zero_flags);
    initial begin
        // Lane 3, lane 1, and lane 0 are active; lane 2 is masked off.
        a_bus={8'd8,8'd7,8'd6,8'd5}; b_bus={8'd1,8'd2,8'd3,8'd4}; alu_op=0; lane_mask=4'b1011; #1;
        if(result_bus !== {8'd9,8'd0,8'd9,8'd9}) $display("FAIL: lane results"); else $display("PASS: lane results and mask");
        $finish;
    end
endmodule
