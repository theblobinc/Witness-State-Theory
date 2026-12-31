# Collatz ↔ Hodge bridge probe — pointer (Dec 30, 2026)

Work_id: wcas-collatz-hodge-bridge-20261230. Full record:
labs/wst-arithmetic-synthesis-lab/recursive-state/crosslab-evidence/
wcas-crosslab-20261230-collatz-hodge-bridge.md (with the graph export
and analysis JSONs beside it).

Findings for this lab:

- The reduction-graph engine's Hodge numbers were reproduced as the
  comparison baseline (442 nodes, root cheapest cost 1; R3.H2.R1.H3
  on 22 of 28 R3 chains, 79%). The Collatz tree, run through the same
  engine, has no analogue of that deep dominant node: its leverage is
  shallow (its highest-leverage node, TT-P2-SKELETON, closes its
  root's cheapest set directly). The dominant-shared-obstruction
  structure is specific to the Hodge tree.
- Transport test (Collatz (j, A_j) DP / block-conditioning → the R3
  finite model's coboundary system): KILL, exact type mismatch. The
  T4a system was rebuilt exactly (14 equations, 21 unknowns, ranks
  13 vs 14, inconsistent). Its obstruction functional zE has full
  support 14; every single-equation deletion and every proper prefix
  is consistent (prefix rank pairs (j, j) for j ≤ 13, splitting only
  at the full system). No prefix-ordered scalar-state DP can detect
  or summarize this obstruction. The DP's positive control passes
  (word counts 476 / 5,936,673 / 6,113,392,816,333,320 reproduced
  exactly) — the machinery is correct on its home type only.
- Transport test (margin behaviour): the Collatz candidate-bound
  margins are bounded away from their threshold (min slack exactly
  64/23 over 36,021 classes), the opposite regime from R3.H2's
  decaying-margin question — the margin-decay picture does not
  transport in either direction.
- R3.H2 and leaf 92 are unaffected: nothing here discharges or
  weakens any Hodge obligation. The Farkas-functional formalism
  (lean/HodgeFarkasAlternative.lean) remains the R3 finite model's
  correct instrument.
