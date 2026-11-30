# Evaluation plan

## Configurations

| Configuration | Lanes | Scheduler | Purpose |
|---|---:|---|---|
| Baseline | 4 | Simple | Reference implementation |
| Lane scaling | 8 | Simple | Observe the effect of increasing lane count |
| Scheduling comparison | 4 | Readiness-aware | Compare scheduling approaches with the same workload |

If the 8-lane version is feasible, additional comparisons may be added, but keep workload and measurement rules consistent.

## Metrics

- Execution cycles: cycles from the agreed start event to completion.
- Throughput: completed operations divided by measured cycles.
- Lane utilization: useful active-lane work divided by available lane opportunities, using a clearly documented counting rule.
- Resource estimates: synthesis results such as logic/register usage, only if a supported synthesis tool is available.

## Measurement discipline

Use identical workloads and clearly define the start/end of measurement. Record simulator/tool versions and configuration. Simulation cycle count is not real-world execution time; do not convert these results into claims of GPU-level speedup.
