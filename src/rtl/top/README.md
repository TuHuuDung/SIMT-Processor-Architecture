# top RTL

`simt_top` combines the registered 8-bit instruction decoder, four-lane
combinational SIMT execution unit, and a cycle counter enabled while the
decoded instruction-valid bit is set. Instruction encoding is
`{alu_op[2:0], lane_mask[3:0], valid}`. The datapath inputs are supplied as
four packed 8-bit lane operands. The scheduler and scoreboard are standalone
blocks and are not connected into this small datapath top.
