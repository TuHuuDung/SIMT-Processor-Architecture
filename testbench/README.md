# Testbenches

The benches are grouped by unit, scheduler, and integration scope. They are
self-checking and report pass/fail; `tb_scheduler_comparison` exercises both
scheduler modes through `simt_top`. Run all 11 benches with
`scripts/run_regression.ps1`. Keep workload assumptions in
`workloads/dependency_example.md` synchronized with the comparison bench.
