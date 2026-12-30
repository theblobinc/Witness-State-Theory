# OMA Dec30 (rationalhodge) intake — 2026-12-30

Fourth OMA intake, from two new `rationalhodge` commits
(`8eaa7372`, `5a620c87`) on top of the Dec29 baseline `693a4d19`.
78 Lean files changed: 42 byte-identical to the lab, 35 new-to-lab,
1 differing. The general Hodge conjecture remains open; nothing in
this intake proves it.

## Provenance

- Bundle: [`witnesses/oma-dec30-rationalhodge-bundle.zip`](../witnesses/oma-dec30-rationalhodge-bundle.zip)
  (`a9785bce…`), manifest
  [`witnesses/oma-dec30-manifest.json`](../witnesses/oma-dec30-manifest.json),
  fetched by unauthenticated GitHub compare `693a4d19...5a620c87`
  through the conventions of
  [`src/oma_upstream_adapter.py`](../src/oma_upstream_adapter.py).
- Included for the first time: the two master scaffolds named in the
  Dec29c worker report (`HodgeJackpotMasterScaffold.lean`,
  `HodgeDeRhamLefschetzAndCycleConstructor.lean`), the conditional
  master solution, 18 further bridge modules, 4 new reduction modules,
  and 7 new proof leaves.

## Qualification result (Lean 4.35.0, `proj435`, no heartbeat override)

Replay: [`src/replay_oma_dec30.py`](../src/replay_oma_dec30.py);
probe receipt: [`witnesses/oma-dec30-replay.json`](../witnesses/oma-dec30-replay.json).

| Scope | Result |
|---|---|
| 26 dependency modules (S + 21 Dec29c + 4 new reductions) | all compile rc 0 |
| 4 new reduction `main`s | all audit to `[propext, Classical.choice, Quot.sound]` only |
| 1 leaf (`…H2.R1.H2.R1.H1.R1.H1`, binomial inversion) | qualifies; staged as DUO ordinal 14 (`e`) |
| 5 big leaves | **do not qualify on 4.35.0**: `OMA.solution` depends on nonstandard `TubularCore.exists_smooth_tubular_retraction` after tubular-core heartbeat timeouts (`local_tubular_chart`, 400000 heartbeats) |
| 1 leaf (309k, `…H1.R1.H1.R1.H1`) | additionally depends on `sorryAx` (`change`-tactic failure at line 5611) |
| 20 bridge/scaffold modules | compile rc 0 in dependency order; not staged as qualified leaves (no `OMA.solution` audit applies; research inputs only) |
| `TubularSmoothing.lean` bridge | fails: same tubular heartbeat timeouts |
| `FermatStickelbergerAllDim.lean` | hash conflict (`f7fad8f3…` vs lab `3f3ea792…`); existing qualified draft untouched, upstream bytes bundle-archived and compile in the Dec30 build |

Upstream reports these leaves verified on Lean v4.33.1; that claim was
not independently reproduced here (the lab qualifies on 4.35.0 only).
The failing leaves are bundle-archived, not staged, and must not be
relied on until they kernel-qualify under the lab discipline.

## Circularity audit — correspondence-pool hypothesis

`HodgeDeRhamLefschetzAndCycleConstructor.fourier_correspondence_pool_closes_single_variety_detector`
is a valid conditional reduction, but its `hPool` hypothesis is
equivalent to the conclusion's hard content: `hPool` requires that
every nonzero residual `r` with `B r a = 0` for all `a ∈ Alg_j`
admit `z₀ ∈ Alg_j` with `B r z₀ ≠ 0`, which contradicts the
orthogonality premise directly. Hence `hPool` can hold only when the
`B`-orthogonal residual is already zero, i.e. `Alg_j = V`. The
Prime-Fourier/Galois-orbit apparatus adds no logical slack.
`OMAConditionalMasterHodgeSolution` packages the same content as the
explicit `MasterConeSectionSymmetryBreakHypothesis`; as labelled, it
is an honest conditional factorization, not a proof. Neither file may
be cited as discharging `R2.H3.R3.H1.R2.H2` unconditionally.

## Frontier effect

The 4 new reductions refine open nodes
`R2_H3_R3_H3_R1.H2`, `R3_H2_R1_H2_R1.H2`,
`R3_H2_R1_H3_R2_H2_R1_H1_R1.H1`, `R3_H2_R1_H3_R2_H2_R1_H2_R1.H1`
(each into `H1 ∧ H2`), and the one qualified leaf discharges
`R3_H2_R1_H3_R2_H2_R1_H2_R1_H1_R1.H1`. No parent node closes by
composition from this intake alone; the root remains open. The five
unqualified big leaves target high-value nodes (`…H4.R1.H2`,
`…H4.R1.H3.R1.H2`, `…H1.R1.H2`, …) and are the obvious repair queue:
first the `local_tubular_chart` heartbeat timeouts, then the single
`change`-tactic failure.
