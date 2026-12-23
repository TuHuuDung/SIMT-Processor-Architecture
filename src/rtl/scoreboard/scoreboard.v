// Tracks live groups and unresolved dependencies as a bit vector per group.
// add_dependency ORs prerequisite bits into one live group's dependency set;
// complete_group clears that group's bit in every dependency set and retires it.
module scoreboard #(
    parameter GROUPS = 4,
    parameter ID_WIDTH = (GROUPS <= 1) ? 1 : $clog2(GROUPS)
) (
    input wire clk, input wire reset,
    input wire add_group, input wire [ID_WIDTH-1:0] add_group_id,
    input wire add_dependency, input wire [ID_WIDTH-1:0] dependent_id,
    input wire [GROUPS-1:0] dependency_mask,
    input wire complete_group, input wire [ID_WIDTH-1:0] completed_id,
    output reg [GROUPS-1:0] live,
    output wire [GROUPS-1:0] ready
);
    reg [GROUPS-1:0] dependencies [0:GROUPS-1];
    integer i;
    genvar g;
    generate for (g=0; g<GROUPS; g=g+1) begin: ready_bits
        assign ready[g] = live[g] && (dependencies[g] == {GROUPS{1'b0}});
    end endgenerate

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            live <= {GROUPS{1'b0}};
            for (i=0; i<GROUPS; i=i+1) dependencies[i] <= {GROUPS{1'b0}};
        end else begin
            if (add_group && add_group_id < GROUPS) begin
                live[add_group_id] <= 1'b1;
                dependencies[add_group_id] <= {GROUPS{1'b0}};
            end
            if (add_dependency && dependent_id < GROUPS && live[dependent_id])
                dependencies[dependent_id] <= dependencies[dependent_id] | dependency_mask;
            if (complete_group && completed_id < GROUPS) begin
                live[completed_id] <= 1'b0;
                dependencies[completed_id] <= {GROUPS{1'b0}};
                for (i=0; i<GROUPS; i=i+1)
                    dependencies[i][completed_id] <= 1'b0;
            end
        end
    end
endmodule
