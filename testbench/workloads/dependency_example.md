# Dependency example workload

```text
A = 2 + 3
B = 4 + 5
C = A * 2
D = B + 1
```

Expected values: A = 5, B = 9, C = 10, D = 10.

A and B are independent. C depends on A, and D depends on B. Record the group issue/ready/wait/complete events and total cycles for each scheduling configuration. Adapt this notation to the instruction/workload format implemented by the team.
