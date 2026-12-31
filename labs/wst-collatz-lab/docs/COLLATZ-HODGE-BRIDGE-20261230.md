# Collatz ↔ Hodge bridge probe — pointer (Dec 30, 2026)

Work_id: wcas-collatz-hodge-bridge-20261230. Full record:
labs/wst-arithmetic-synthesis-lab/recursive-state/crosslab-evidence/
wcas-crosslab-20261230-collatz-hodge-bridge.md (with the graph export
and analysis JSONs beside it).

Findings for this lab:

- The Hodge reduction-graph engine ran unchanged over this lab's tech
  tree (53 nodes, 20 frontier leaves). Cheapest closing sets: P1 costs
  3 leaves (ATTAIN-D, CYCLE, NONATTAIN); P2 costs 3 leaves (J1J2,
  QGE2, SKELETON).
- TT-P2-SKELETON is this tree's highest-leverage node: proving it
  alone closes P2's entire cheapest set (cost 3 → 0). Unlike the
  Hodge tree, whose dominant shared node R3.H2.R1.H3 lies deep (22 of
  28 R3 chains), Collatz leverage is shallow — no deep dominant node.
- Six frontier leaves sit under no root's unfolding (TT-LEAN-J1J2,
  TT-LEAN-SMOKE, TT-LEAN-THRESH, TT-P2-SHAPE, TT-THRESH-49-76,
  TT-THRESH-77) — the Lean/threshold leaves are not yet wired under
  either root.
- The 5,185-class candidate-bound table regenerated exactly and was
  extended to 36,021 classes (odd starts ≤ 999,999): the bound
  N ≥ D−P holds on all of them, with slack ν = N/(D−P) bounded away
  from threshold — minimum exactly 64/23 at (Rg 3, A 5, k 2, N 64).
  Cross-node verified (prod3 and vm1, byte-identical outputs).
- Transport verdicts: the R3 margin-decay picture does NOT describe
  Collatz P2 (margins bounded away, not decaying) — KILL; the
  (j, A_j) DP does NOT apply to the R3 finite coboundary model
  (exact type mismatch, named in the full record) — KILL. The graph
  leverage method itself transfers — PROMOTE.
