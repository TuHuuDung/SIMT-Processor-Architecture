`timescale 1ns/1ps
module tb_simple_scheduler;
    reg [3:0] request; wire valid; wire [1:0] group_id;
    simple_scheduler #(.GROUPS(4)) dut(request,valid,group_id);
    initial begin
        $dumpfile("sim/gtkwave/tb_simple_scheduler.vcd");
        $dumpvars(0, tb_simple_scheduler);
        request=0; #1; if(valid) $display("FAIL: empty");
        request=4'b1010; #1; if(!valid || group_id!==1) $display("FAIL: priority"); else $display("PASS: fixed priority");
        $finish;
    end
endmodule
