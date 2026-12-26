# Icarus Verilog

From the repository root, run the complete test suite with:

```bash
powershell -ExecutionPolicy Bypass -File scripts/run_regression.ps1
```

The script compiles each testbench separately with Icarus Verilog and runs all
11 unit, scheduler, and integration cases. For an individual manual run, use
`iverilog -g2012 -s <testbench_module> -o <temporary_output> <rtl_files> <testbench_file>`
followed by `vvp <temporary_output>`. Keep generated binaries and waveforms out
of source-control unless selected as report evidence.
