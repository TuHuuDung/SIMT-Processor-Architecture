// Four-lane SIMT datapath with a selectable scheduler and connected scoreboard.
module simt_top #(
    parameter GROUPS = 4,
    parameter ID_WIDTH = (GROUPS <= 1) ? 1 : $clog2(GROUPS)
) (
    input wire clk,
    input wire reset,
    input wire instruction_load,
    input wire [7:0] instruction_in,
    input wire [31:0] a_bus,
    input wire [31:0] b_bus,
    input wire use_ready_scheduler,
    input wire [GROUPS-1:0] group_request,
    input wire add_group,
    input wire [ID_WIDTH-1:0] add_group_id,
    input wire add_dependency,
    input wire [ID_WIDTH-1:0] dependent_id,
    input wire [GROUPS-1:0] dependency_mask,
    input wire complete_group,
    input wire [ID_WIDTH-1:0] completed_id,
    output wire [31:0] result_bus,
    output wire [3:0] zero_flags,
    output wire [2:0] alu_op,
    output wire [3:0] lane_mask,
    output wire instruction_valid,
    output wire [GROUPS-1:0] live_groups,
    output wire [GROUPS-1:0] ready_groups,
    output wire selected_valid,
    output wire [ID_WIDTH-1:0] selected_group,
    output wire issue_valid,
    output wire [31:0] cycle_count
);
    wire simple_valid;
    wire [ID_WIDTH-1:0] simple_group;
    wire ready_valid;
    wire [ID_WIDTH-1:0] ready_group;
    wire [3:0] active_lane_mask;

    instruction_unit instruction_control (
        .clk(clk), .reset(reset), .load(instruction_load),
        .instruction_in(instruction_in), .alu_op(alu_op),
        .lane_mask(lane_mask), .instruction_valid(instruction_valid)
    );

    scoreboard #(.GROUPS(GROUPS), .ID_WIDTH(ID_WIDTH)) dependency_tracker (
        .clk(clk), .reset(reset),
        .add_group(add_group), .add_group_id(add_group_id),
        .add_dependency(add_dependency), .dependent_id(dependent_id),
        .dependency_mask(dependency_mask),
        .complete_group(complete_group), .completed_id(completed_id),
        .live(live_groups), .ready(ready_groups)
    );

    simple_scheduler #(.GROUPS(GROUPS), .ID_WIDTH(ID_WIDTH)) simple_select (
        .request(group_request), .valid(simple_valid), .group_id(simple_group)
    );

    ready_scheduler #(.GROUPS(GROUPS), .ID_WIDTH(ID_WIDTH)) ready_select (
        .request(group_request), .ready(ready_groups),
        .valid(ready_valid), .group_id(ready_group)
    );

    assign selected_valid = use_ready_scheduler ? ready_valid : simple_valid;
    assign selected_group = use_ready_scheduler ? ready_group : simple_group;

    // Both modes wait for ready operands before issuing. The ready-aware
    // scheduler can choose another group during that wait; the simple one cannot.
    assign issue_valid = instruction_valid && selected_valid && ready_groups[selected_group];
    assign active_lane_mask = lane_mask & {4{issue_valid}};

    simt_execution_unit execute (
        .a_bus(a_bus), .b_bus(b_bus), .alu_op(alu_op),
        .lane_mask(active_lane_mask), .result_bus(result_bus),
        .zero_flags(zero_flags)
    );

    // Count elapsed scheduling cycles while there is requested work, including
    // cycles where the selected group is waiting on a dependency.
    cycle_counter counter (
        .clk(clk), .reset(reset),
        .enable(instruction_valid && (|group_request)),
        .cycle_count(cycle_count)
    );
endmodule
