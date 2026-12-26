# Project overview

## Project title

Design and Simulation of a Four-Lane SIMT Processor with Readiness-Aware Group Scheduling

## Goal

Build a small Verilog teaching model and compare fixed-priority scheduling
against readiness-aware scheduling when one requested group is blocked and
another can run. The experiment uses simulated cycles and a small controlled
workload.

## Implemented scope

- Four execution lanes, each with an 8-bit ALU.
- One shared ALU operation and lane mask for the active group.
- An 8-bit instruction decoder with operation, lane-mask, and valid fields.
- A scoreboard that tracks live groups and unresolved prerequisite groups.
- A simple fixed-priority scheduler and a readiness-aware fixed-priority
  scheduler, selected by `use_ready_scheduler` in `simt_top`.
- An integrated top-level testbench that compares both modes on the same
  dependency scenario and checks the lane results.
- Unit and integration testbenches for the implemented blocks.

## Interface and model limits

This is not a complete processor pipeline. It has no instruction memory,
register file, per-group operand storage, automatic instruction sequencing, or
write-back stage. Group requests and scoreboard events are supplied at the top
level. The benchmark models an in-flight prerequisite completing at a chosen
cycle; it does not calculate that dependency from prior ALU results. Both
scheduler modes share the same four-lane datapath interface.

The optional pipeline controller/register modules are not connected to
`simt_top`. Eight-lane scaling is outside the current implementation.

## Research question

For the same small dependency workload, can a readiness-aware scheduler reduce
simulated scheduling cycles by selecting independent ready work while an
earlier group waits?

## Current measured result

In `tb_scheduler_comparison`, the simple scheduler takes 4 cycles and the
readiness-aware scheduler takes 3 cycles to issue two requested operations.
The result applies only to that testbench workload. See
`results/raw/scheduler-comparison.csv` and
`report/draft/scheduler-comparison.md` for the metric definition and limits.

## Project deliverables

1. RTL modules and self-checking unit/integration benches under `src/rtl/` and
   `testbench/`.
2. Reproducible Icarus Verilog regression through `scripts/run_regression.ps1`.
3. A defined scheduler comparison workload and raw result record.
4. A report draft that explains design, verification, results, and limits.

## Evaluation scope

Measured: cycle count and operations-per-cycle for the scheduler comparison.
Lane utilization is derived from the full lane mask, issue count, and elapsed
cycles. Synthesized resource usage is not measured. Simulation results are not
real hardware timing and are not GPU-level speedup claims.
