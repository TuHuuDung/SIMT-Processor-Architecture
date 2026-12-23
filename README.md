# Simplified SIMT Processor with Readiness-Aware Scheduling

A Verilog-based educational processor project inspired by the SIMT execution model used in GPUs. The design uses multiple execution lanes that follow a shared instruction/control stream. Its main investigation is whether selecting a ready thread group (warp-like group) can reduce unnecessary waiting compared with simple scheduling.

## Research question

How does readiness-aware warp scheduling affect throughput, execution cycles, lane utilization, and hardware resource usage in a simplified SIMT processor?

## Initial design

- Language: Verilog
- Baseline: 4 execution lanes
- Datapath: 8-bit ALU per lane
- Scale-up target: 8 lanes, if time permits
- Shared instruction/control for each group
- Separate lane data and result registers
- Lane mask for active/inactive lanes
- Simple scheduler compared with a readiness-aware scheduler
- Scoreboard/dependency tracker to identify ready groups

**Important:** lane count and datapath width are different. Four lanes with 8-bit ALUs means four execution lanes, each operating on 8-bit values. This is a simplified educational model, not a full NVIDIA GPU or a 32-thread CUDA warp.

## Repository map

```text
SIMT-Processor-Verilog/
├── docs/          Architecture, verification, and evaluation documentation
├── planning/      12-week plan and team responsibilities
├── src/rtl/       Verilog design modules
├── testbench/     Unit, integration, scheduler, and workload tests
├── sim/           Simulator and waveform configuration/output locations
├── results/       Raw measurements, comparison tables, and figures
├── report/        Report drafts, figures, and final deliverables
└── scripts/       Reusable simulation and measurement scripts
```

See the README files inside each directory for what belongs there.

## Suggested tools

- Icarus Verilog (`iverilog` and `vvp`) for compiling and running simulations
- GTKWave for inspecting VCD/FST waveforms
- A course-approved synthesis tool, if available, for hardware resource estimates

## Suggested implementation order

1. Build and test the 8-bit ALU.
2. Create the 4-lane execution unit; verify lane masks and results.
3. Add a small instruction/workload mechanism and cycle counter.
4. Add groups and a scoreboard/dependency tracker.
5. Add readiness-aware scheduling and compare it with simple scheduling.
6. Run identical workloads, record the metrics, and expand to 8 lanes if feasible.

Do not start with caching, branch prediction, or a complex GPU pipeline. A pipeline is optional only if the core design is stable and time permits.

## Example workload

```text
A = 2 + 3
B = 4 + 5
C = A * 2   # depends on A
D = B + 1   # depends on B
```

A and B are independent. C depends on A, and D depends on B. This workload can help demonstrate whether the scheduler selects another ready group while one group is waiting on a dependency.

## Main evaluation metrics

- Execution cycles for the same workload
- Throughput (completed operations per cycle)
- Lane utilization (how often available lanes perform useful work)
- Hardware resource estimates from synthesis, if available

Simulation cycle counts are not the same as real-world execution time. Do not claim real GPU-level speedups.

## Team responsibilities

The `planning/team-responsibilities.md` file records the role split from the group plan using member numbers. Add personal details only after the team agrees that they should be public.

## Current status

The educational RTL blocks and self-checking unit, scheduler, and integration
testbenches are present. Run the manual Icarus commands in
`sim/iverilog/README.md` to compile and simulate them. Simulation and design
review are pending; no performance results are claimed by this repository.
