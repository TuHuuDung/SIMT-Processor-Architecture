# scheduler RTL

Both schedulers use a parameterized request vector and return a valid bit plus
the lowest numbered eligible group. `simple_scheduler` considers requests;
`ready_scheduler` additionally requires the matching ready bit. They are
combinational selectors, not round-robin arbiters.
