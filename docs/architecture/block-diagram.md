# Architecture block diagram

Use this file to maintain the current architecture diagram and explain the data/control path. The initial conceptual structure is:

```text
              Workload / Instruction Groups
                         |
                         v
                 Group Scheduler
                  /           \\
          Simple mode     Ready-aware mode
                              ^
                              |
                    Scoreboard / Dependency
                         Tracker
                              |
                              v
                  Shared SIMT Control
                              |
                       Lane Mask
                              |
             +----------------+----------------+
             |                |                |
             v                v                v
          Lane 0           Lane 1          Lane N-1
         8-bit ALU        8-bit ALU         8-bit ALU
             |                |                |
             v                v                v
        Result Reg.      Result Reg.       Result Reg.
             +----------------+----------------+
                              |
                         Results / Status
```

This is a planning diagram, not a finalized microarchitecture. Update it when module interfaces and scheduling behavior are agreed by the team.
