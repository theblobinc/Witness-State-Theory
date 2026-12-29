# OMA Dec29c (lel bundle) intake — 2026-12-29

Third same-day OMA intake, after `oma-dec29` and `oma-dec29b`. This bundle
supersedes the three separate inbox zips (`proofs.zip`, `reductions.zip`,
`OMAReductions.zip`) delivered earlier the same day. The general Hodge
conjecture remains open; nothing in this intake proves it.

## Provenance

- Bundle: [`witnesses/oma-dec29c-lel-bundle.zip`](../witnesses/oma-dec29c-lel-bundle.zip)
  (SHA-256 in [`witnesses/oma-dec29c-manifest.json`](../witnesses/oma-dec29c-manifest.json)),
  delivered via the associate collaboration with the worker report archived as
  [`witnesses/oma-dec29c-worker-report.txt`](../witnesses/oma-dec29c-worker-report.txt).
- Upstream: Patrick Kelava's [rationalhodge](https://github.com/patrickkelava1994-bot/rationalhodge)
  (MIT observed 2026-12-29; `main` head `693a4d19…` observed the same day).
  See [`upstream/SOURCE.json`](../upstream/SOURCE.json). Upstream OMA Lean
  statements and proofs remain the upstream author's work; WST supplies the
  evidence/qualification layer, with DUO one-origin typed ordinals
  (`duo-meta-bijective-20/v1`) used only for witness bookkeeping in the
  manifest. No upstream definition was rewritten into DUO form.
- The worker report records two real upstream-CI-breaking bugs fixed before
  this bundle: the reversed existential order in `R2.H3.R3.H1.R1.H1`
  (compiled against a fake stub) and the 200k-heartbeat timeouts masked by
  `-DmaxHeartbeats=4000000`. The loose inbox copies of that proof are the
  superseded pre-fix versions. They were **not** staged, and a negative
  control in this intake re-confirmed the loose file fails at lines 238/309
  with the same heartbeat timeouts against the canonical dependencies.

## Qualification result (2026-12-29, Muse takeover after ChatGPT)

Replay: [`src/replay_oma_dec29c.py`](../src/replay_oma_dec29c.py) against
`campaign/wst435/proj435`, Lean 4.35.0, no `-DmaxHeartbeats` override.
Receipts: [`witnesses/oma-dec29c-replay.json`](../witnesses/oma-dec29c-replay.json)
and [`witnesses/oma-dec29c-main-audit.json`](../witnesses/oma-dec29c-main-audit.json).
Compute ran on production-4 — the only cluster node with the pinned 4.35.0
toolchain and built Mathlib cache (production-3 has no elan toolchain, vm1
has 4.34.x only; verified via Xavi MCP Ops Edit the same day).

| Scope | Result |
|---|---|
| `OMAStatements/S_wp_hodge_conjecture` (admitted root, SHA `6954a057…`) | Compiles; `main` ends in `sorry` by design |
| 21 `OMAReductions` modules | All compile rc 0; all 21 `main` theorems audit to `[propext, Classical.choice, Quot.sound]` only |
| 13 unique proof leaves (14 entries; `…H3_7` is a byte-identical duplicate) | All qualify: rc 0, `OMA.solution` depends only on the three standard axioms |
| Loose pre-fix `R2.H3.R3.H1.R1.H1` (negative control) | Fails: heartbeat timeouts at lines 238/309, as the worker report states |

No reduction `main` and no proof leaf depends on `sorryAx`, so nothing in
the bundle circularly uses the admitted root statement.

Staged drafts in `lean/drafts/` are the delivered proofs plus one appended
`#print axioms OMA.solution` line; original and staged hashes are bound in
the manifest, together with DUO ordinals 1–13 (tokens `1`–`d`).

## Qualified leaves added

| Draft | Discharges |
|---|---|
| `R2.H1.R1.H2.R2.H1.R1.H1` | Finite `SmallSupport` unions (incl. `r = 0`) via Nullstellensatz/Nakayama |
| `R2.H1.R1.H2.R2.H4.R1.H1` | `SmallSupport` of finite unions of C¹ smooth projective images |
| `R2.H3.R3.H1.R1.H1` | Rational ℙ¹ orientation (Bargmann–Pancharatnam 8-octant cycle) |
| `R2.H3.R3.H1.R2.H1` | Normalized variant of the same ℙ¹ orientation target family |
| `R2.H3.R3.H2` | Two-open-set small-chains subdivision, all degrees (Hatcher 2.21) |
| `R2.H3.R3.H3.R1.H1` | Prism chain-homotopy homology transport, all degrees |
| `R3.H1` | Zariski-open generic hyperplane cone certificate |
| `R3.H2.R1.H1.R1.H1` | Boundary-degree (`k = 0`, `k = d`) algebraic cycle realization |
| `R3.H2.R1.H2.R1.H1` | Boundary-degree off-diagonal period vanishing |
| `R3.H2.R1.H3.R2.H2.R1.H3` | Perfect pairing orthogonal to a low-rank endomorphism (Kelava) |
| `R3.H2.R1.H3.R2.H4.R1.H1` | Degree-zero Betti ≤ 1 and off-diagonal period finiteness; X path-connected |
| `R3.H2.R1.H3.R2.H4.R1.H3.R1.H1` | Top-degree (`k = d`) off-diagonal period vanishing |
| `R3.H2.R1.H3.R2.H4.R1.H3.R1.H3` | Smooth-chain simplex Stokes vanishing |

New reduction modules in the bundle (`R3.H2.R1.H1.R1`, `R3.H2.R1.H2.R1`,
`R3.H2.R1.H3.R2.H4.R1.H3.R1`) are canonical as `OMAReductions/` texts inside
the archived bundle and are rebuilt by the replay script. They were not
copied into `lean/drafts/`; the two Dec29b-qualified draft reductions
(`…H2.R1.H1.R1`, `…H2.R1.H2.R1`) were left byte-untouched even though the
bundle carries alternate full texts for the same modules (see manifest
`not_staged`).

## Frontier after intake — root not closed

Counting every `H`-proposition across all 21 reductions: **54 nodes, 13
proved directly, 0 further nodes closed by composition.** Every reduction
still has at least one open hypothesis, so neither root reduction (R2 nor
R3) discharges `S.main`. The open frontier is dominated by the `H2`
geometric-existence nodes, for example:

- `R2.H1.R1.H2.R2.H1.R1.H2` — Deligne resolution / cycle lifting into
  `(k+1)`-folds with `SmallSupport` preservation.
- `R2.H3.R3.H1.R1.H2`, `R2.H3.R3.H1.R2.H2` — the remaining ℙ¹-descent
  obligations behind the two proved orientation leaves.
- `R3.H2.R1.H3.R2.H4.R1.H2` — positive-degree finite simplex generation
  modulo X-boundaries (the worker report's proposed next target, via
  barycentric subdivision + prism homotopy + chart tube retraction).
- `R3.H2.R1.H3.R2.H1`, `…H2.R1.H1.R1.H1/H2/H3`, `…H2.R1.H2.R1.H1/H2` —
  the R3 counting/duality spine, still entirely open.
- `R2.H2`, `R2.H1.R1.H1` — top-level R2 leaves with no proof and no
  reduction in the bundle at all.

Closure counting above treats alternative reductions for the same target
(`R2.H3` via R1/R2/R3; `R2.H3.R3.H1` via R1/R2) as separate node sets, so
54 is an upper-bound frontier, not a minimal one.

## Upstream submission status (checked 2026-12-29)

The associate's upstream pipeline (report archived as
[`witnesses/oma-dec29c-upstream-wave-report.txt`](../witnesses/oma-dec29c-upstream-wave-report.txt))
reports 25/25 modules verified on Lean v4.33.1 with the OMA lint suite.
That is upstream-side verification under the upstream toolchain; this
lab's independent replay above covers the 21 reductions + 13 leaves
delivered here, under Lean 4.35.0.

The first public batch is [open-math-agents PR #405404](https://github.com/lefttosolve2/open-math-agents/pull/405404)
(`patrickkelava1994-bot:batch-wp-hodge-wave1`, head `f201f138`, opened
2026-12-29T18:22:15Z, still open at check time): 4 files, +3,380 lines —
proofs `R2.H3.R3.H1.R1.H1` and `R3.H2.R1.H3.R2.H2.R1.H3` (byte-identical
to the originals staged here, modulo our appended `#print` line), plus
reductions `R2.H3.R3.H1.R2` and `R3.H2.R1.H3.R2.H4.R1`. This is a
preliminary arithmetic/infrastructure batch, not a Hodge proof submission;
three further files are already in upstream PR #402823 per the report.

Not yet delivered to this lab: the two master scaffold files named in the
report (`HodgeJackpotMasterScaffold.lean`,
`HodgeDeRhamLefschetzAndCycleConstructor.lean`, claiming a conditional
route to `R2.H3.R3.H1.R2.H2` from a Prime-Fourier correspondence pool).
They will need the same hash-pinned intake and a circularity audit of the
pool hypothesis before any lab reliance. Upstream's named next targets on
resume are `…H4.R1.H3.R1.H2` (Whitney/Stokes smoothing), `…H4.R1.H2` and
`…H1.R1.H2` (finite homology generation), and `R2.H3.R3.H3.R1.H2`
(neighborhood deformation).

## Relation to the Fermat sextic lab programme

These OMA leaves are general topological/algebraic infrastructure for the
upstream homological Hodge formulation. They do not discharge any of the
lab's five geometric obligations (purity, Chow-to-Betti, residue
correspondence, rational descent, geometric spanning), and
`kernel_verified` / `geometric_bridge_verified` in `results/latest.json`
remain `false`. The value of the intake is a hash-bound, axiom-audited
stock of unconditional lemmas that future geometric work — in this lab or
upstream — can cite without re-deriving them.
