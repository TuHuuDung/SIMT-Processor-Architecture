# Curated result tables

`scheduler-comparison.csv` is the clean table used by the report. Its
`lane_utilization` values are fractions (0.5 = 50%). They are derived from the
full lane mask, issued operations, and measured cycles. The matching raw
record, including workload notes, is in `results/raw/`. Use
`scheduler-comparison-template.csv` for additional configurations only after
they have been implemented and measured. Do not fill in planned or unavailable
metrics as if they were results.
