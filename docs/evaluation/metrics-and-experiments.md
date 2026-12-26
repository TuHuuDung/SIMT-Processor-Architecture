# Evaluation plan and current experiment

## Comparison configurations

| Configuration | Datapath | Scheduler | Purpose |
| --- | --- | --- | --- |
| Baseline | Four 8-bit lanes | Simple fixed-priority | Reference behavior |
| Comparison | Same four 8-bit lanes | Ready-aware fixed-priority | Skip a blocked request when independent ready work exists |

Both configurations run as `simt_top` instances in
`testbench/integration/tb_scheduler_comparison.v` with the same instruction,
operands, dependency setup, and completion timing.

## Metrics

- **Elapsed scheduling cycles:** cycles with a valid instruction and at least
  one requested group, from the first request through the issue of the final
  requested operation. Wait cycles count.
- **Throughput:** requested operations issued divided by elapsed scheduling
  cycles.
- **Lane utilization:** derived useful lane-operation slots divided by
  available lane slots. Each issued group uses all four lanes, so useful slots
  are `2 operations * 4 lanes = 8` in both cases.
- **Hardware resource use:** not measured; no synthesis result is available.

## Current experiment

The testbench starts with groups 0 and 1 requesting service. Group 0 depends on
group 2, which is modeled as already in flight. Group 1 is independent. Group 2
completes at the end of cycle 1. The two measured operations are the requested
groups 0 and 1; the prerequisite operation is excluded.

| Scheduler | Cycles | Operations issued | Throughput |
| --- | ---: | ---: | ---: |
| Simple | 4 | 2 | 0.50 operations/cycle |
| Ready-aware | 3 | 2 | 0.67 operations/cycle |

Derived lane utilization is 8/(4 lanes * 4 cycles) = **50%** for simple mode
and 8/(4 lanes * 3 cycles) = **66.7%** for ready-aware mode. The workload uses
a full four-lane mask for both issued groups; wait cycles count as available
but idle lane opportunities. This is calculated from the testbench mask and
cycle counts, not measured by a separate utilization counter in the RTL.

The raw records are in `results/raw/scheduler-comparison.csv`. A report-ready
discussion is in `report/draft/scheduler-comparison.md`.

## Interpretation and limits

The result shows the expected effect for this constructed case: simple mode
keeps selecting blocked group 0, while ready-aware mode issues independent
group 1 during the wait. The external completion time is a testbench input, and
dependency values are not produced by the ALU. This is an educational
simulation result, not a general processor or GPU speedup claim. Hardware
resource use is unmeasured because no synthesis tool was used.
