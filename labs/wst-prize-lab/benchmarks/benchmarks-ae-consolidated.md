# A–E benchmark — consolidated (run 221, 2026-12-21 PCT)

All numbers from early-verdict gate receipts on the SAME fixed subset
(gate_subset.json: 20 puzzles, incumbent-cost deciles, 25th+75th percentile
per decile), equal budget for candidate and solver5 control, exact verifier
as ground truth. Top-band median (Dec 20, 2026 leaderboard snapshot):
125,231 total (~125/puzzle). Negative results preserved per P6.

| Config | Method | Gate | Budget | Both-solved | Control (A) | Candidate | Extrapolated | ≥20% family wins | Verdict |
|---|---|---|---|---|---|---|---|---|---|
| A | Conventional (solver5 restart portfolio) | control in all gates | 8–30 s/puzzle | — | — | subset totals vary by budget/coverage (9,855 @8 s run215; 3,320 both-12 @30 s run216) | 276,667–492,750 | — | PLATEAU — production baseline/control, not the research direction |
| B | DUO numeral synthesis (Solver 8, bijective numeration) | run 219 | 30 s | 8/20 | 1,429 | 3,100 (+117%) | 387,500 | none | KILL — DUO as a construction engine closed; survives only as P5 typed-state bookkeeping |
| C | WST-guided R(T,S) witness search (Solver 9) | run 220 | 30 s | 13/20 | 3,888 | 4,054 (+4.3%) | 311,846 | none | KILL — admissible-bound-guided search loses to restart diversity at equal budget; bounds retained for gap analysis only |
| D | Combined (Solver 7b hybrid: reverse-synthesis first candidate + solver5 restarts) | run 218 | 30 s | 14/20 | 4,706 | 4,752 (+1.0%) | 339,429 | scored_0858 | KILL — hybridization starves restarts; reverse line closed except the 0858-family asset |
| E | Best-of-portfolio (fleet solver5 portfolio + DCE/CSE passes, per-puzzle best) | production | continuous | 1,000/1,000 verified | — | prod4 authoritative 458,896 (run 222 read; 459,257 at run 221) | 459,257 actual | — | The only demonstrated lever: per-puzzle diversity across many restarts/nodes |

Additional gated lines (not A–E configs): Solver 6 Shared DAG (run 215,
8 s, 20/20 both-solved: control 9,855 vs 10,968, +11.3%, extrapolated
548,400) KILL; Solver 7 Reverse Synthesis v1.2 (run 216, 30 s: control
3,320 vs 3,182, −4.2%, extrapolated 265,167, family win scored_0858)
ITERATE → superseded by Solver 7b KILL; Solver 10 Recursive Witness
Rewriting v1 (run 217: saved 0 on 20/20 vs incumbent 9,372, extrapolated
468,600) KILL; Solver 11 Cross-Puzzle Learning (run 221, 30 s: both-solved
12/20, control 3,300 vs Solver11 3,248, −1.6%, extrapolated 270,667,
≥20% family wins scored_0720 + scored_0858) ITERATE. Follow-up Solver 11b
(run 222, high-confidence unanimous routing, 25% slice: both-solved 17/20,
control 6,971 vs 6,978, +0.1%, extrapolated 410,471, zero family wins)
KILL — the routing line is closed; run 221's gain was slice noise.

## Conclusion the receipts support
No gated research line (6, 7, 7b, 8, 9, 10) reaches or approaches the top
band under equal budgets; every extrapolation is ≥2× the band. WST/DUO
contribution, measured: negative as construction drivers (B, C), neutral-
negative combined (D). Production improvement remains configuration E —
the distributed solver5 portfolio on the prod4 fleet — whose gains are
real but decelerating. Any future solver generation must pass the same
gate on the same subset before any portfolio-wide run.
