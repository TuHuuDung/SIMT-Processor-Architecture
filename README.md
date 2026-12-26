# Four-Lane SIMT Processor with Readiness-Aware Scheduling

This is an introductory Verilog project that models four SIMT execution lanes,
each with an 8-bit ALU. A shared instruction and lane mask control the lanes.
The integrated `simt_top` connects the datapath to a dependency scoreboard and
lets the testbench select either a simple fixed-priority scheduler or a
readiness-aware scheduler.

## Project question

For the same small dependency workload, can a readiness-aware scheduler reduce
simulated cycles by selecting independent ready work while an earlier group
waits?

## Model scope

- Four lanes with packed 8-bit operands and one shared ALU operation.
- Instruction fields: 3-bit ALU operation, 4-bit lane mask, 1 valid bit.
- A scoreboard tracks live groups and unresolved prerequisite bits.
- Simple scheduling picks the lowest numbered requested group. Ready-aware
  scheduling picks the lowest numbered requested group whose scoreboard ready
  bit is set.
- `simt_top` only issues when the selected group is ready. The simple scheduler
  therefore stalls on a blocked lowest-numbered request; ready-aware mode can
  bypass it.

This is not a complete processor pipeline. There is no instruction memory,
register file, automatic program sequencing, per-group operand storage, or
write-back. The workload testbench provides group requests and completion
events. Eight-lane scaling and synthesis resource usage are not part of the
current measurements. Lane utilization is derived from the full lane mask,
issued operations, and elapsed cycles.

## Current result

The connected comparison testbench runs both scheduler modes on the same
controlled scenario. It reports **4 cycles** for simple scheduling and **3
cycles** for ready-aware scheduling, with two requested operations issued in
each case. This result applies only to that workload. See
`testbench/workloads/dependency_example.md`,
`results/raw/scheduler-comparison.csv`, and
`report/draft/scheduler-comparison.md` for details.

## Run the regression

With Icarus Verilog (`iverilog` and `vvp`) available on `PATH`, run from the
repository root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/run_regression.ps1
```

The script compiles and runs all 11 unit, scheduler, and integration benches.
See `sim/iverilog/README.md` for manual single-test guidance.

## Repository map

- `src/rtl/`: ALU, lanes, instruction control, scoreboard, schedulers, and top.
- `testbench/`: unit, scheduler, integration, and workload descriptions.
- `docs/`: project scope, architecture, verification, and evaluation method.
- `results/`: raw measurement record and clean report table.
- `report/`: report outline and working scheduler-comparison section.
- `planning/`: original team plan and current scope note.
- `scripts/`: repeatable regression command.
- `sim/`: simulator and GTKWave notes.

## Interpretation limit

These are simulation results from a small educational model. They are not
physical execution times and do not establish a general processor or GPU
speedup.
