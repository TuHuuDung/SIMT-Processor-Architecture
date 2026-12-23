# Icarus Verilog

Run commands from the repository root. Compile one testbench at a time so each
simulation has a single top module. The listed smoke tests were compiled and
run successfully with Icarus Verilog.

```bash
iverilog -g2012 -s tb_alu_8bit -o /tmp/tb_alu.vvp src/rtl/alu/alu_8bit.v testbench/unit/tb_alu_8bit.v
vvp /tmp/tb_alu.vvp

iverilog -g2012 -s tb_simt_execution_unit -o /tmp/tb_exec.vvp src/rtl/alu/alu_8bit.v src/rtl/lane/simt_lane.v src/rtl/simt/simt_execution_unit.v testbench/unit/tb_simt_execution_unit.v
vvp /tmp/tb_exec.vvp

iverilog -g2012 -s tb_scoreboard -o /tmp/tb_scoreboard.vvp src/rtl/scoreboard/scoreboard.v testbench/unit/tb_scoreboard.v
vvp /tmp/tb_scoreboard.vvp

iverilog -g2012 -s tb_scheduler_comparison -o /tmp/tb_scheduler_comparison.vvp src/rtl/alu/alu_8bit.v src/rtl/lane/simt_lane.v src/rtl/simt/simt_execution_unit.v src/rtl/control/instruction_unit.v src/rtl/control/cycle_counter.v src/rtl/scoreboard/scoreboard.v src/rtl/scheduler/simple_scheduler.v src/rtl/scheduler/ready_scheduler.v src/rtl/top/simt_top.v testbench/integration/tb_scheduler_comparison.v
vvp /tmp/tb_scheduler_comparison.vvp

iverilog -g2012 -s tb_simt_top -o /tmp/tb_top.vvp src/rtl/alu/alu_8bit.v src/rtl/lane/simt_lane.v src/rtl/simt/simt_execution_unit.v src/rtl/control/instruction_unit.v src/rtl/control/cycle_counter.v src/rtl/scoreboard/scoreboard.v src/rtl/scheduler/simple_scheduler.v src/rtl/scheduler/ready_scheduler.v src/rtl/top/simt_top.v testbench/integration/tb_simt_top.v
vvp /tmp/tb_top.vvp
```

Compile remaining benches using the corresponding RTL file and `-s` followed
by the testbench module name. Avoid committing generated `.vvp` or waveform
files unless selected as report evidence.
