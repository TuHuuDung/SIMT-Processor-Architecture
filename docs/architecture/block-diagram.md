# Implemented architecture

`simt_top` connects the decoder, scoreboard, both scheduler choices, the
four-lane execution unit, and a cycle counter. The testbench supplies group
requests and scoreboard events.

```mermaid
flowchart LR
    I[Instruction input] --> D[Instruction decoder]
    R[Group requests] --> S{Scheduler mode}
    D --> G[Shared operation and lane mask]
    B[Scoreboard ready bits] --> S
    S --> Q[Selected group and valid]
    Q --> X{Selected group ready?}
    B --> X
    G --> X
    X -->|yes| E[Four-lane SIMT execution unit]
    X -->|no| W[Wait]
    E --> O[Result bus and zero flags]
    C[Group add, dependency, completion events] --> B
    R --> T[Cycle counter]
    D --> T
```

Both scheduler modes issue only a ready group. In simple mode, the lowest
numbered requested group is selected first, so an unready selection stalls the
issue path. In ready-aware mode, the lowest numbered requested ready group is
selected, allowing independent ready work to proceed.

The lanes share one instruction and one packed operand pair. There is no instruction memory,
per-group operand storage, register file, automatic dependency generation, or
pipeline/write-back path.
