# Module specifications

This page records the implemented RTL responsibilities and shared interface
conventions.

| Module | Responsibility | Planned location |
| --- | --- | --- |
| 8-bit ALU | Perform the selected arithmetic/logic operations for one lane | `src/rtl/alu/` |
| Execution lane | Apply the shared operation to lane-local operands; mask inactive output | `src/rtl/lane/` |
| SIMT execution unit | Broadcast common instruction/control and apply lane mask across lanes | `src/rtl/simt/` |
| Simple scheduler | Baseline group selection | `src/rtl/scheduler/` |
| Scoreboard | Track dependencies and group readiness | `src/rtl/scoreboard/` |
| Readiness-aware scheduler | Select a ready group based on scoreboard status | `src/rtl/scheduler/` |
| Top-level module | Connect decoder, scoreboard, scheduler choice, four-lane unit, and counter | `src/rtl/top/` |

## Implemented interface conventions

- The ALU operation encoding is `000` add, `001` subtract, `010` AND,
  `011` OR, `100` XOR, `101` invert A, `110` shift A left one, and `111`
  shift A right one. Results wrap to eight bits; `zero` reflects the result.
- `simt_execution_unit` and `simt_lane` are combinational. The packed buses
  contain four 8-bit lanes, with lane 0 in bits `[7:0]`. Inactive lanes
  produce zero results and zero flags.
- `instruction_unit` captures an instruction on a rising edge when `load` is
  high. Its encoding is `{alu_op[2:0], lane_mask[3:0], valid}`. Reset is
  asynchronous active high.
- `cycle_counter` increments on rising edges where `enable` is high and has an
  asynchronous active-high reset.
- `simt_top` connects the decoder, scoreboard, both scheduler choices, four-lane
  datapath, and cycle counter. Simple mode stalls when its selected group is
  unready; ready-aware mode can select another ready request.
- Both schedulers are combinational fixed-priority selectors. The simple
  scheduler selects the lowest numbered requested group; the ready scheduler
  also requires that group's ready bit.
- `scoreboard` tracks live groups and prerequisite masks. Completion retires a
  group and clears its bit from all remaining dependency masks.
- The optional pipeline files define a one-entry control register and a
  valid/ready combinational controller; they are not instantiated by `simt_top`.

These are educational interfaces with no memory system, instruction fetch,
architectural register file, or automatic workload sequencing.
