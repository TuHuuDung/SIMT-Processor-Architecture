`timescale 1ns/1ps

// Runs the same dependency workload through two connected simt_top instances.
module tb_scheduler_comparison;
    reg clk = 0;
    reg reset = 0;
    reg instruction_load = 0;
    reg [7:0] instruction_in = 8'b00011111;
    reg [31:0] a_bus = {4{8'd1}};
    reg [31:0] b_bus = {4{8'd1}};

    reg [2:0] simple_request = 0;
    reg [2:0] ready_request = 0;
    reg add_group = 0;
    reg [1:0] add_group_id = 0;
    reg add_dependency = 0;
    reg [1:0] dependent_id = 0;
    reg [2:0] dependency_mask = 0;
    reg simple_complete = 0;
    reg ready_complete = 0;
    reg [1:0] simple_completed_id = 0;
    reg [1:0] ready_completed_id = 0;

    wire [2:0] simple_live, simple_ready_bits;
    wire [2:0] ready_live, ready_ready_bits;
    wire simple_selected_valid, simple_issue;
    wire [1:0] simple_selected;
    wire ready_selected_valid, ready_issue;
    wire [1:0] ready_selected;
    wire [31:0] simple_cycles, ready_cycles;
    wire [31:0] simple_result, ready_result;
    wire [3:0] simple_zero, ready_zero;
    wire [2:0] simple_alu_op, ready_alu_op;
    wire [3:0] simple_lane_mask, ready_lane_mask;
    wire simple_instruction_valid, ready_instruction_valid;

    reg [2:0] simple_pending;
    reg [2:0] ready_pending;
    reg simple_did_issue;
    reg ready_did_issue;
    reg [1:0] simple_issue_id;
    reg [1:0] ready_issue_id;
    integer elapsed_cycles;

    always #5 clk = ~clk;

    simt_top #(.GROUPS(3)) simple_top (
        .clk(clk), .reset(reset), .instruction_load(instruction_load),
        .instruction_in(instruction_in), .a_bus(a_bus), .b_bus(b_bus),
        .use_ready_scheduler(1'b0), .group_request(simple_request),
        .add_group(add_group), .add_group_id(add_group_id),
        .add_dependency(add_dependency), .dependent_id(dependent_id),
        .dependency_mask(dependency_mask), .complete_group(simple_complete),
        .completed_id(simple_completed_id), .result_bus(simple_result),
        .zero_flags(simple_zero), .alu_op(simple_alu_op),
        .lane_mask(simple_lane_mask), .instruction_valid(simple_instruction_valid),
        .live_groups(simple_live), .ready_groups(simple_ready_bits),
        .selected_valid(simple_selected_valid), .selected_group(simple_selected),
        .issue_valid(simple_issue), .cycle_count(simple_cycles)
    );

    simt_top #(.GROUPS(3)) ready_top (
        .clk(clk), .reset(reset), .instruction_load(instruction_load),
        .instruction_in(instruction_in), .a_bus(a_bus), .b_bus(b_bus),
        .use_ready_scheduler(1'b1), .group_request(ready_request),
        .add_group(add_group), .add_group_id(add_group_id),
        .add_dependency(add_dependency), .dependent_id(dependent_id),
        .dependency_mask(dependency_mask), .complete_group(ready_complete),
        .completed_id(ready_completed_id), .result_bus(ready_result),
        .zero_flags(ready_zero), .alu_op(ready_alu_op),
        .lane_mask(ready_lane_mask), .instruction_valid(ready_instruction_valid),
        .live_groups(ready_live), .ready_groups(ready_ready_bits),
        .selected_valid(ready_selected_valid), .selected_group(ready_selected),
        .issue_valid(ready_issue), .cycle_count(ready_cycles)
    );

    initial begin
        $dumpfile("sim/gtkwave/tb_scheduler_comparison.vcd");
        $dumpvars(0, tb_scheduler_comparison);
        reset = 1;
        @(posedge clk); #1 reset = 0;
        @(negedge clk);
        instruction_load = 1;
        add_group = 1;
        add_group_id = 0;
        @(posedge clk); #1;
        @(negedge clk); instruction_load = 0; add_group_id = 1;
        @(posedge clk); #1;
        @(negedge clk); add_group_id = 2;
        @(posedge clk); #1;
        @(negedge clk);
        add_group = 0;
        add_dependency = 1;
        dependent_id = 0;
        dependency_mask = 3'b100;
        @(posedge clk); #1;
        @(negedge clk);
        add_dependency = 0;
        simple_pending = 3'b011;
        ready_pending = 3'b011;
        simple_request = simple_pending;
        ready_request = ready_pending;

        elapsed_cycles = 0;
        while ((simple_pending != 0 || ready_pending != 0) && elapsed_cycles < 10) begin
            #1;
            simple_did_issue = simple_issue;
            ready_did_issue = ready_issue;
            simple_issue_id = simple_selected;
            ready_issue_id = ready_selected;
            if (simple_did_issue && simple_result !== {4{8'd2}})
                $fatal(1, "Simple scheduler issued wrong lane results");
            if (ready_did_issue && ready_result !== {4{8'd2}})
                $fatal(1, "Ready-aware scheduler issued wrong lane results");
            simple_complete = 0;
            ready_complete = 0;

            if (elapsed_cycles == 1) begin
                // The group that was already running resolves its dependency.
                simple_complete = 1;
                simple_completed_id = 2;
                ready_complete = 1;
                ready_completed_id = 2;
            end else begin
                if (simple_did_issue) begin
                    simple_complete = 1;
                    simple_completed_id = simple_issue_id;
                end
                if (ready_did_issue) begin
                    ready_complete = 1;
                    ready_completed_id = ready_issue_id;
                end
            end

            @(posedge clk); #1;
            if (elapsed_cycles != 1) begin
                if (simple_did_issue) simple_pending[simple_issue_id] = 0;
                if (ready_did_issue) ready_pending[ready_issue_id] = 0;
            end
            simple_complete = 0;
            ready_complete = 0;
            simple_request = simple_pending;
            ready_request = ready_pending;
            elapsed_cycles = elapsed_cycles + 1;
            @(negedge clk);
        end

        if (simple_pending != 0 || ready_pending != 0)
            $fatal(1, "Scheduler comparison workload did not complete");
        if (simple_cycles !== 4 || ready_cycles !== 3)
            $fatal(1, "Unexpected counts: simple=%0d ready=%0d", simple_cycles, ready_cycles);

        $display("Simple scheduler cycles: %0d", simple_cycles);
        $display("Ready-aware scheduler cycles: %0d", ready_cycles);
        $display("PASS: connected ready-aware top saves %0d cycle(s)", simple_cycles-ready_cycles);
        $finish;
    end
endmodule
