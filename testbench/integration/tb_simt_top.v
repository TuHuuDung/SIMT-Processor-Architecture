`timescale 1ns/1ps
module tb_simt_top;
    reg clk = 0;
    reg reset = 0;
    reg instruction_load = 0;
    reg [7:0] instruction_in = 0;
    reg [31:0] a_bus = 0;
    reg [31:0] b_bus = 0;
    reg use_ready_scheduler = 1;
    reg [3:0] group_request = 0;
    reg add_group = 0;
    reg [1:0] add_group_id = 0;
    reg add_dependency = 0;
    reg [1:0] dependent_id = 0;
    reg [3:0] dependency_mask = 0;
    reg complete_group = 0;
    reg [1:0] completed_id = 0;
    wire [31:0] result_bus;
    wire [3:0] zero_flags, lane_mask, live_groups, ready_groups;
    wire [2:0] alu_op;
    wire instruction_valid, selected_valid, issue_valid;
    wire [1:0] selected_group;
    wire [31:0] cycle_count;

    always #5 clk = ~clk;

    simt_top dut (
        .clk(clk), .reset(reset), .instruction_load(instruction_load),
        .instruction_in(instruction_in), .a_bus(a_bus), .b_bus(b_bus),
        .use_ready_scheduler(use_ready_scheduler), .group_request(group_request),
        .add_group(add_group), .add_group_id(add_group_id),
        .add_dependency(add_dependency), .dependent_id(dependent_id),
        .dependency_mask(dependency_mask), .complete_group(complete_group),
        .completed_id(completed_id), .result_bus(result_bus),
        .zero_flags(zero_flags), .alu_op(alu_op), .lane_mask(lane_mask),
        .instruction_valid(instruction_valid), .live_groups(live_groups),
        .ready_groups(ready_groups), .selected_valid(selected_valid),
        .selected_group(selected_group), .issue_valid(issue_valid),
        .cycle_count(cycle_count)
    );

    initial begin
        $dumpfile("sim/gtkwave/tb_simt_top.vcd");
        $dumpvars(0, tb_simt_top);
        reset = 1;
        a_bus = {8'd4,8'd3,8'd2,8'd1};
        b_bus = {8'd4,8'd3,8'd2,8'd1};
        @(posedge clk); #1 reset = 0;

        @(negedge clk);
        instruction_load = 1;
        instruction_in = {3'b000,4'b1111,1'b1};
        add_group = 1;
        add_group_id = 0;
        @(posedge clk); #1;
        @(negedge clk); instruction_load = 0; add_group_id = 1;
        @(posedge clk); #1;
        @(negedge clk); add_group_id = 2;
        @(posedge clk); #1;
        @(negedge clk);
        add_group = 0;
        group_request = 4'b0001;
        #1;
        if (!instruction_valid || !issue_valid || selected_group !== 0 ||
            result_bus !== {8'd8,8'd6,8'd4,8'd2})
            $fatal(1, "Top-level scheduler/datapath issue failed");
        else
            $display("PASS: top-level scheduler issues ready group through four lanes");

        @(posedge clk); #1;
        if (cycle_count !== 1)
            $fatal(1, "Top-level cycle counter expected 1, got %0d", cycle_count);
        else
            $display("PASS: top-level cycle counter");
        $finish;
    end
endmodule
