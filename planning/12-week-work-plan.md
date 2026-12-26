# 12-week project work plan

Project start: 21 October 2026  
Topic submission: 28 October 2026  
12-week period ends: 12 January 2027

| Week | Dates | Main focus | Expected result |
| ---: | --- | --- | --- |
| 1 | 21-27 Oct 2026 | Kickoff, review SIMT/course requirements, draft title and research question | Initial topic proposal and agreed direction |
| 2 | 28 Oct-3 Nov 2026 | Confirm scope, roles, interfaces, submit topic | Topic submitted and responsibilities agreed |
| 3 | 4-10 Nov 2026 | Design ALU operations, lane structure, lane mask, shared control, interfaces | Architecture diagram and interface notes |
| 4 | 11-17 Nov 2026 | Implement and test the 8-bit ALU | ALU RTL and unit test |
| 5 | 18-24 Nov 2026 | Build four execution lanes and lane-mask behavior | Verified 4-lane execution unit |
| 6 | 25 Nov-1 Dec 2026 | Integrate shared SIMT control and execution lanes | Integrated 4-lane SIMT unit |
| 7 | 2-8 Dec 2026 | Add workload control, simple scheduler, and cycle counter | Runnable 4-lane baseline |
| 8 | 9-15 Dec 2026 | Implement scoreboard/dependency tracking | Ready-state tracking and unit test |
| 9 | 16-22 Dec 2026 | Implement and integrate readiness-aware scheduling | Ready-group selection verified |
| 10 | 23-29 Dec 2026 | Compare schedulers with identical workloads | Cycle and throughput comparison |
| 11 | 30 Dec 2026-5 Jan 2027 | Review scope and decide whether expansion is necessary | Keep four lanes or document approved scope change |
| 12 | 6-12 Jan 2027 | Final regression, evaluation, report, diagrams, presentation | Final deliverables ready |

## Repository status at the end of week 10

The four-lane datapath, scoreboard, both schedulers, integrated `simt_top`, and
their unit/integration tests are present. The same-workload comparison records
4 cycles for simple scheduling and 3 for ready-aware scheduling. Eight-lane
scaling is not implemented and is currently out of scope. Lane utilization can
be derived from the full lane mask, issue count, and elapsed cycles. Synthesis-
resource results are not available. Remaining work is regression, team review
of the report draft, and final presentation/submission.

This Markdown plan summarizes the uploaded Group 8 workbook. Use the workbook
as the authoritative record if task ownership or dates are revised.
