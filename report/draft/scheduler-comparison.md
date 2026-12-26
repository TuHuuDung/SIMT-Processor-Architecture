# Scheduler comparison (draft)

## Goal

Compare the fixed-priority simple scheduler with the readiness-aware scheduler
on the same small workload. Both selectors give the lowest numbered eligible
group priority. The difference is that the ready-aware selector skips a
requested group when the scoreboard says it is waiting on a dependency.

## Workload and measurement

The testbench starts with two requested operations. Group 0 depends on group 2,
which is already in flight when measurement begins. Group 1 is independent.
The in-flight prerequisite completes at the end of measured cycle 1. The
scoreboard tracks group readiness, and the testbench instantiates both modes of
the integrated `simt_top`. A cycle is counted for each scheduling opportunity from
the first request until both requested operations issue. The prerequisite is
not counted as one of the two measured operations.

## Result

| Scheduler | Cycles | Operations | Throughput (operations/cycle) |
| --- | ---: | ---: | ---: |
| Simple | 4 | 2 | 0.50 |
| Readiness-aware | 3 | 2 | 0.67 |

Both issued operations use all four lanes, giving 8 useful lane-operation slots.
Available slots are 4 lanes multiplied by elapsed cycles. The derived lane
utilization is 8/16 = **50%** for simple scheduling and 8/12 = **66.7%** for
ready-aware scheduling. The waiting cycles count as idle lane opportunities.

For this testbench workload, readiness-aware scheduling saves one cycle (25%
fewer measured cycles) and raises measured throughput from 0.50 to 0.67
operations per cycle. The simple scheduler selects blocked group 0 in cycles 0
and 1, so no requested operation issues during those opportunities. The
readiness-aware scheduler issues independent group 1 in cycle 0, waits during
cycle 1 while the prerequisite completes, and issues group 0 in cycle 2.

## Scope and limitations

This is a small simulated workload, not a full processor program. Both
schedulers, their scoreboards, and the four-lane datapaths are connected through
two `simt_top` instances. The two groups use the same packed lane operands; the
test checks that issued operations produce the expected lane results. The
dependency completion timing is a testbench assumption, and the result only
demonstrates the expected benefit when a blocked group and independent ready
work overlap. It is not a general GPU speedup claim. Lane utilization is
derived from the full lane mask and cycle counts; it is not a separate RTL
counter. Hardware resource usage is not measured by this test.

## Reproduction

From the repository root, run the integrated regression (including this
comparison test):

```powershell
powershell -ExecutionPolicy Bypass -File scripts/run_regression.ps1
```

Observed output: simple scheduler 4 cycles, readiness-aware scheduler 3 cycles.
Tool: Icarus Verilog 12.0.
