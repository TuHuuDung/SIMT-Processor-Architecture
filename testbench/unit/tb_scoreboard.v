`timescale 1ns/1ps
module tb_scoreboard;
    reg clk=0,reset=0,add_group=0,add_dependency=0,complete_group=0;
    reg [1:0] add_group_id=0,dependent_id=0,completed_id=0; reg [3:0] dependency_mask=0;
    wire [3:0] live,ready; always #5 clk=~clk;
    scoreboard #(.GROUPS(4)) dut(clk,reset,add_group,add_group_id,add_dependency,dependent_id,dependency_mask,complete_group,completed_id,live,ready);
    initial begin
        reset=1; @(posedge clk); #1; reset=0;
        add_group=1; add_group_id=0; @(posedge clk); #1; add_group_id=1; @(posedge clk); #1; add_group=0;
        add_dependency=1; dependent_id=1; dependency_mask=4'b0001; @(posedge clk); #1; add_dependency=0;
        if(ready!==4'b0001) $display("FAIL: dependency blocks group 1"); else $display("PASS: dependency blocks group 1");
        complete_group=1; completed_id=0; @(posedge clk); #1; complete_group=0;
        if(ready!==4'b0010 || live!==4'b0010) $display("FAIL: completion wakes dependent"); else $display("PASS: completion wakes dependent"); $finish;
    end
endmodule
