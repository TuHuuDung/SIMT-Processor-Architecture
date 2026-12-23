# Verification plan

## Unit tests

- ALU: test every implemented operation, boundary values, and expected result/flags.
- Execution lane: verify input selection, result register behavior, and reset behavior if applicable.
- Lane mask: verify active lanes update and inactive lanes do not perform a lane result write.
- Scoreboard: verify dependency insertion, readiness, completion, and dependent-group wake-up.
- Scheduler: verify simple selection and ready-group selection, including the case where an earlier group is waiting.

## Integration tests

- Run the 4-lane SIMT unit with all lanes active.
- Run with selected lanes inactive using different lane masks.
- Verify all active lanes follow the common issued instruction.
- Run the same workload with simple and readiness-aware scheduling.
- Confirm final values and cycle counts are captured consistently.
- Run `tb_scheduler_comparison` to measure the two schedulers on the same
  dependency workload and record the cycle counts in `results/raw/`.

## Regression rule

After changing RTL or interfaces, rerun the relevant unit tests and the full integration workload. Keep test vectors and expected results in version control; do not commit generated waveform files unless they are intentionally selected as report evidence.
