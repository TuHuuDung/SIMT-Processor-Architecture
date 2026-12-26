# A Four-Lane SIMT Model: Simple and Readiness-Aware Scheduling

**Course:** [Course name]  
**Team:** Ta Vu Linh, Hoang Duc Khanh, Bui Gia Huy, Cu Quang Minh, Vu The Vinh  
**Date:** December 27, 2026

## Abstract

This project implements a small Verilog SIMT model with four 8-bit execution
lanes, a scoreboard, and two fixed-priority group schedulers. The simple
scheduler selects the lowest-numbered request. The readiness-aware scheduler
selects the lowest-numbered request whose dependencies are clear. In the
controlled testbench workload, the simple configuration issues two operations
in 4 cycles, while the readiness-aware configuration takes 3 cycles. The
readiness-aware result is specific to this workload and does not represent a
general processor or GPU speedup.

## 1. Introduction

SIMT execution applies shared control to multiple data lanes. A group can be
unable to issue while waiting for a dependency. If another group is ready, a
readiness-aware scheduler can select that group instead of waiting on the
blocked request.

The project asks: **For the same small dependency workload, can readiness-aware
scheduling reduce simulated cycles by selecting independent ready work while
an earlier group waits?**

The project focuses on this scheduler comparison. It uses a four-lane datapath
with an 8-bit ALU in each lane. It does not attempt to implement a complete
processor or a commercial GPU.

## 2. Design

### 2.1 Four-lane datapath

Each lane has an 8-bit ALU. The supported operations are add, subtract, AND,
OR, XOR, invert A, shift left one, and shift right one. The instruction format
contains a 3-bit ALU operation, a 4-bit lane mask, and a valid bit. Lane 0 is
stored in the low byte of each packed operand/result bus. Inactive lanes return
zero result and zero flag.

### 2.2 Scoreboard and schedulers

The scoreboard stores whether each group is live and a bit mask of prerequisite
groups. A live group is ready when its dependency mask is empty. Completing a
group retires it and clears its bit from the other groups' dependency masks.

The simple scheduler scans group requests from ID 0 upward and selects the
first request, without checking readiness. The top-level issue gate waits if
that selected group is not ready. The ready-aware scheduler scans the same
requests but accepts only groups whose scoreboard ready bit is set.

### 2.3 Top-level connection

`simt_top` connects the instruction decoder, scoreboard, scheduler selection,
four-lane execution unit, and cycle counter. `use_ready_scheduler` selects the
scheduler mode. The cycle counter counts cycles while the instruction is valid
and at least one group request is present, including wait cycles.

The key RTL excerpts and links to the complete source are in
[`code-listings.md`](code-listings.md). The main integration source is
[`simt_top.v`](../../src/rtl/top/simt_top.v).

## 3. Verification method

The design was compiled and simulated with Icarus Verilog 12.0. The regression
contains 11 unit, scheduler, and integration testbenches. All 11 passed. The
comparison test instantiates two `simt_top` modules, one per scheduling mode,
and checks that issued groups produce the expected four lane results.

Run the regression from the repository root with:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/run_regression.ps1
```

The recorded regression result is:

| Testbench | Result |
| --- | --- |
| `tb_alu_8bit` | PASS |
| `tb_simt_lane` | PASS |
| `tb_simt_execution_unit` | PASS |
| `tb_cycle_counter` | PASS |
| `tb_instruction_unit` | PASS |
| `tb_scoreboard` | PASS |
| `tb_simple_scheduler` | PASS |
| `tb_ready_scheduler` | PASS |
| `tb_simt_4lane` | PASS |
| `tb_simt_top` | PASS |
| `tb_scheduler_comparison` | PASS |

Raw console output is preserved in `results/raw/`. The tested workload and its
expected cycle-by-cycle behavior are described in
`testbench/workloads/dependency_example.md`.

## 4. Scheduler comparison workload

At the start, groups 0 and 1 request service. Group 0 depends on group 2, which
is already in flight. Group 1 is independent. Group 2 completes at the end of
cycle 1. Groups 0 and 1 are the two measured operations; group 2 is a
prerequisite and is not counted. Each issued operation uses all four lanes
with operands 1 and 1, producing result 2 in each lane.

| Cycle | Simple scheduler | Ready-aware scheduler |
| ---: | --- | --- |
| 0 | Selects blocked group 0; no issue | Issues group 1 |
| 1 | Selects blocked group 0; prerequisite completes at cycle end | Waits; prerequisite completes at cycle end |
| 2 | Issues group 0 | Issues group 0 |
| 3 | Issues group 1 | Work complete |

## 5. Results

| Scheduler | Cycles | Operations | Throughput (ops/cycle) | Lane utilization |
| --- | ---: | ---: | ---: | ---: |
| Simple | 4 | 2 | 0.50 | 50.0% |
| Ready-aware | 3 | 2 | 0.67 | 66.7% |

![Cycle count and derived lane utilization for both schedulers](../../results/figures/scheduler-comparison.svg)

**Figure 1.** The readiness-aware scheduler completes this workload in one
fewer cycle. Lane utilization is derived as useful lane-operation slots divided
by available lane slots. Both operations use all four lanes, giving 8 useful
slots. The simple scheduler has 16 available slots (4 lanes × 4 cycles); the
ready-aware scheduler has 12 (4 lanes × 3 cycles).

The source measurement record is `results/raw/scheduler-comparison.csv`; the
clean table is `results/tables/scheduler-comparison.csv`.

## 6. Discussion and limitations

The ready-aware configuration issues independent group 1 while simple mode is
stalled on group 0. This is why the constructed test finishes one cycle
earlier. If the lowest-numbered requested group is already ready, both
schedulers can make the same selection and this benefit does not occur.

The prerequisite completion time is supplied by the testbench rather than
calculated by prior ALU operations. The groups share one instruction and one
packed operand pair; the model has no instruction memory, register file,
per-group operand storage, or automatic instruction sequencing. The reported
cycles are simulation counts, not real execution time. No synthesis resource
estimate was made.

## 7. Conclusion

For this controlled workload, readiness-aware scheduling reduces elapsed
scheduling cycles from 4 to 3 and increases derived lane utilization from 50.0%
to 66.7%. This supports the expected benefit when independent ready work is
available during a dependency wait. The conclusion is limited to this small
testbench scenario.

## References

[Add the course textbook and any other sources used, using the citation format
required by the course.]
