`timescale 1ns/1ps
module tb_ready_scheduler;
    reg [3:0] request,ready; wire valid; wire [1:0] group_id;
    ready_scheduler #(.GROUPS(4)) dut(request,ready,valid,group_id);
    initial begin
        $dumpfile("sim/gtkwave/tb_ready_scheduler.vcd");
        $dumpvars(0, tb_ready_scheduler);
        request=4'b1111; ready=4'b1100; #1;
        if(!valid || group_id!==2) $display("FAIL: choose first ready"); else $display("PASS: skip blocked group");
        ready=0; #1; if(valid) $display("FAIL: no ready groups"); else $display("PASS: no ready group"); $finish;
    end
endmodule
