# GTKWave

The integration and scheduler testbenches write ignored VCD traces here when
they run:

- `tb_scheduler_comparison.vcd` shows both scheduler/scoreboard instances and
  is the best trace for the performance comparison.
- `tb_simt_top.vcd` shows the connected top-level path.
- `tb_simt_4lane.vcd` shows the four-lane mask and result behavior.
- `tb_simple_scheduler.vcd` and `tb_ready_scheduler.vcd` show the selector
  unit tests.

Run the regression from the repository root to regenerate them, then open a
trace with GTKWave. VCD files are generated artifacts and remain ignored by
Git. The old `simt_4lane_wave.vcd` is a prior capture, not the current bench.
