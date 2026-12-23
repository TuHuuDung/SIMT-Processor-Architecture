# Integration tests

`tb_simt_4lane` checks the four-lane datapath. `tb_simt_top` checks the
integrated decoder, scoreboard, scheduler, datapath, and counter. The
`tb_scheduler_comparison` test runs two instances of the integrated top on the
same dependency workload and compares elapsed cycles and issued lane results.
