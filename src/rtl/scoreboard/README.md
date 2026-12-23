# scoreboard RTL

The parameterized scoreboard tracks live groups and a prerequisite bit vector
for each group. Add a group with `add_group`; add prerequisite bits to a live
group with `add_dependency`; completing a group clears that prerequisite bit
from all groups and retires the completed group. `ready[g]` is true for a live
group with no unresolved prerequisite bits. Inputs are sampled on the rising
edge; reset is asynchronous active high.
