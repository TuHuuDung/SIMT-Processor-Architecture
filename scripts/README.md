# Project scripts

Run the complete 11-test Icarus Verilog regression from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/run_regression.ps1
```

The script compiles each testbench with its required RTL into a temporary
directory, runs it, and returns a nonzero exit status if compilation or a
self-check fails. It does not write simulator binaries into the repository.
