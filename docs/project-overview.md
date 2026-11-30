# Project overview

## Project title

Design and Simulation of a Simplified SIMT Processor with Readiness-Aware Scheduling Using Verilog

## Main idea

Build a small educational processor inspired by SIMT execution. Multiple lanes process different data while following a shared instruction for a group. A scheduler chooses a ready group instead of issuing work that must wait for an unresolved dependency.

## Research question

How does readiness-aware warp scheduling affect throughput, execution cycles, lane utilization, and hardware resource usage in a simplified SIMT processor?

## Scope

- Begin with 4 lanes, each containing an 8-bit ALU.
- Use shared instruction/control for a group, separate lane data, result registers, and a lane mask.
- Implement a simple baseline scheduler and a readiness-aware scheduler.
- Use a scoreboard/dependency tracker to determine whether a group is ready.
- Expand to 8 lanes only after the 4-lane implementation is stable.
- Add a basic fetch/decode/execute/write-back pipeline only if time permits.

## Out of scope

This is not a full NVIDIA GPU, a full CUDA warp, or a cycle-accurate model of a commercial GPU. Caching, branch prediction, and a complex GPU pipeline are not initial goals.

## Success criteria

The project should produce working Verilog modules and testbenches, run the same workloads under the selected scheduler configurations, and report measured cycle count, throughput, lane utilization, and synthesis resource estimates when available.
