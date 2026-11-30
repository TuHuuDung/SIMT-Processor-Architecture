# RTL source

Place synthesizable Verilog design modules under the matching subfolder. Keep testbench-only code in `testbench/`, not in this directory.

Suggested dependency direction: ALU -> lane -> SIMT execution unit; scheduler and scoreboard provide group-selection/readiness control; top-level RTL connects the blocks.
