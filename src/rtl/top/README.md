# top RTL

`simt_top` connects the registered instruction decoder, dependency scoreboard,
both scheduler choices, the four-lane execution unit, and the cycle counter.
Set `use_ready_scheduler` low for the fixed-priority baseline or high for the
ready-aware selector. `group_request` marks groups asking for issue. The
scoreboard tracks live groups and unresolved dependency bits. Both modes issue
only when the selected group is ready; the ready-aware mode can select another
ready requested group during a wait. The cycle counter counts elapsed cycles
while an instruction is valid and any group is requesting service.

Instruction encoding is `{alu_op[2:0], lane_mask[3:0], valid}`. The four 8-bit
lane operands are supplied on packed `a_bus` and `b_bus` inputs. Group
instructions share that datapath input in this introductory model. The
scheduler comparison is in `testbench/integration/tb_scheduler_comparison.v`.
