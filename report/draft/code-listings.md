# RTL code listings for the report

The full source files remain authoritative under `src/rtl/`. These short
listings show the scheduler distinction and the top-level issue connection.

## Simple scheduler

Source: [`simple_scheduler.v`](../../src/rtl/scheduler/simple_scheduler.v)

```verilog
always @* begin
    valid = 1'b0;
    group_id = {ID_WIDTH{1'b0}};
    for (i = 0; i < GROUPS; i = i+1) begin
        if (request[i] && !valid) begin
            valid = 1'b1;
            group_id = i;
        end
    end
end
```

The loop scans from group 0 upward and keeps the first request. It does not
consider readiness.

## Ready-aware scheduler

Source: [`ready_scheduler.v`](../../src/rtl/scheduler/ready_scheduler.v)

```verilog
always @* begin
    valid = 1'b0;
    group_id = {ID_WIDTH{1'b0}};
    for (i = 0; i < GROUPS; i = i+1) begin
        if (request[i] && ready[i] && !valid) begin
            valid = 1'b1;
            group_id = i;
        end
    end
end
```

The additional `ready[i]` condition lets the selector bypass a requested group
whose dependencies have not completed.

## Scoreboard ready condition

Source: [`scoreboard.v`](../../src/rtl/scoreboard/scoreboard.v)

```verilog
assign ready[g] = live[g] && (dependencies[g] == {GROUPS{1'b0}});
```

A group is ready only while it is live and its dependency mask is empty.
Completing a prerequisite clears that prerequisite's bit from each dependency
mask.

## Top-level selection and issue gate

Source: [`simt_top.v`](../../src/rtl/top/simt_top.v)

```verilog
assign selected_valid = use_ready_scheduler ? ready_valid : simple_valid;
assign selected_group = use_ready_scheduler ? ready_group : simple_group;
assign issue_valid = instruction_valid && selected_valid && ready_groups[selected_group];
assign active_lane_mask = lane_mask & {4{issue_valid}};
```

Both modes require ready operands to issue. The simple mode can remain on a
blocked group; the ready-aware mode can select another ready group. The issue
gate enables the lane mask only for a valid issue.

## Comparison test checks

Source: [`tb_scheduler_comparison.v`](../../testbench/integration/tb_scheduler_comparison.v)

```verilog
if (simple_cycles !== 4 || ready_cycles !== 3)
    $fatal(1, "Unexpected counts: simple=%0d ready=%0d", simple_cycles, ready_cycles);

$display("Simple scheduler cycles: %0d", simple_cycles);
$display("Ready-aware scheduler cycles: %0d", ready_cycles);
```

The testbench also checks the four lane results whenever either top-level
instance issues an operation.
