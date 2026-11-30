# Module specifications

Record each module's purpose, ports, state, and verification plan here before integration.

| Module | Responsibility | Planned location |
|---|---|---|
| 8-bit ALU | Perform the selected arithmetic/logic operations for one lane | `src/rtl/alu/` |
| Execution lane | Hold lane-local data/results and use the ALU | `src/rtl/lane/` |
| SIMT execution unit | Broadcast common instruction/control and apply lane mask across lanes | `src/rtl/simt/` |
| Simple scheduler | Baseline group selection | `src/rtl/scheduler/` |
| Scoreboard | Track dependencies and group readiness | `src/rtl/scoreboard/` |
| Readiness-aware scheduler | Select a ready group based on scoreboard status | `src/rtl/scheduler/` |
| Top-level module | Connect the design for simulation/integration | `src/rtl/top/` |

For every module, document: clock/reset behavior (if sequential), input/output widths, operation encoding, latency assumptions, and expected behavior for invalid or inactive inputs. Keep the initial interfaces small and consistent.
