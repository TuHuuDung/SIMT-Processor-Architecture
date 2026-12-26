# Verification plan and status

## Unit coverage

- ALU operations and zero flag: `tb_alu_8bit`.
- Combinational lane results and inactive-lane behavior: `tb_simt_lane`.
- Four-lane packing and masks: `tb_simt_execution_unit`.
- Instruction field decode and hold behavior: `tb_instruction_unit`.
- Counter increment, hold, and reset: `tb_cycle_counter`.
- Dependency insertion, ready state, and wake-up: `tb_scoreboard`.
- Lowest-ID selection and blocked-group skipping: the two scheduler benches.

## Integration coverage

- `tb_simt_4lane` checks lane masks and zero flags.
- `tb_simt_top` checks the connected scoreboard, scheduler, decoder, datapath,
  and cycle counter.
- `tb_scheduler_comparison` runs the same controlled workload through simple
  and ready-aware `simt_top` instances and checks the cycle counts and lane
  results.

The latest full regression ran 11 benches successfully with Icarus Verilog
12.0. Run it again after RTL or testbench changes with
`powershell -ExecutionPolicy Bypass -File scripts/run_regression.ps1` from the
repository root.

## Known verification limits

No randomized tests, formal checks, synthesis checks, automatic instruction
stream, or ALU-generated dependency flow are included. The performance bench
uses an externally timed prerequisite completion as described in
`docs/evaluation/metrics-and-experiments.md`.
