# Full report outline

## Title page and abstract

State the project question, four-lane model, scheduler comparison, and the
measured 4-cycle versus 3-cycle result with its testbench scope.

## 1. Introduction

- Introductory explanation of SIMT and group scheduling.
- Project motivation and research question.
- Project contributions and scope limits.

## 2. Background

- Shared instruction control across lanes.
- Data dependencies and scoreboard readiness.
- Fixed-priority selection compared with ready-group selection.
- Cite the course textbook and any other sources actually used.

## 3. Design

- Four 8-bit lanes and ALU operation encoding.
- Instruction format and lane mask.
- Scoreboard live/dependency/ready behavior.
- Both scheduler policies.
- `simt_top` connections and cycle-count definition.
- State that there is no instruction memory, register file, per-group operand
  bank, or automatic instruction stream.

## 4. Verification method

- Simulator/version and regression command.
- Unit tests and integration tests.
- Scheduler comparison workload and cycle-by-cycle trace.
- Expected and observed lane results.

## 5. Results

- Report cycle count and throughput from
  `results/tables/scheduler-comparison.csv`.
- Explain why the ready-aware case issues independent work during a wait.
- Report derived lane utilization using the full-lane-mask formula and label
  it as calculated from the workload and cycle count.
- Do not claim synthesis resource results; they were not measured.

## 6. Discussion and limitations

- Interpret the one-cycle reduction only for the supplied workload.
- Discuss externally timed prerequisite completion and shared test operands.
- Distinguish simulation cycles from physical execution time.
- List possible future work separately from completed work.

## 7. Conclusion

Answer the research question within the experiment's limits and summarize what
the team implemented and verified.

## References and appendices

- Include sources in the team's required citation style.
- Appendix may contain operation encoding, complete test results, or simulator
  commands.
