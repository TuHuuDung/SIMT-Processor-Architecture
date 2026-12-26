# Scheduler comparison workload

This file describes the exact small scenario used by
`testbench/integration/tb_scheduler_comparison.v`.

## Initial state

- Group 0 is requested and depends on group 2.
- Group 1 is requested and has no dependencies.
- Group 2 is already in flight and completes at the end of cycle 1.
- Groups 0 and 1 are the two measured operations. Group 2 is a prerequisite,
  not a measured operation.
- All four lanes use the same 8-bit add instruction and operands `1 + 1`.
  Each issued group therefore produces lane result `{2, 2, 2, 2}`.

## Expected scheduling trace

| Cycle | Simple scheduler | Ready-aware scheduler |
| ---: | --- | --- |
| 0 | Selects blocked group 0; no issue | Issues independent group 1 |
| 1 | Selects blocked group 0; prerequisite completes at cycle end | No requested group is ready; prerequisite completes at cycle end |
| 2 | Issues group 0 | Issues group 0 |
| 3 | Issues group 1 | Work complete |

Expected elapsed cycles: simple = 4, ready-aware = 3. Expected throughput:
simple = 2/4 = 0.50 operations/cycle; ready-aware = 2/3 = 0.67
operations/cycle.

## Limits

The prerequisite completion time is supplied by the testbench. The ALU result
does not generate group dependencies, and there is no per-group operand bank or
automatic program execution. This workload demonstrates scheduler behavior; it
does not represent a general processor workload.
