# Fleet-Lean Qualification — Dec 30, 2026 (lefttosolve Q10 + Q11)

Run by the main-chat lane (the Hodge cron client allowlist lacks fleet
dispatch). Toolchain: fleet Lean image `wst-lean:v4.35.0` (Lean 4.35.0,
Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679), compiled on **prod3**
via podman (heavy compute off the prod4 front door). Qualification bar
per leaf: narrowed imports (no blanket `import Mathlib`), clean build
rc 0, axiom audit ⊆ {propext, Classical.choice, Quot.sound}, sorryAx 0.
No statement was changed anywhere; the only edits to the staged copies
are import lines.

## Intake-copy finding

The Hodge tree holds **no intaken `.lean` copies** of any Dec30I/J/K/L/M/N
bridge: every intake was metadata-only (`docs/OMA_DEC30*_INTAKE.md` +
`witnesses/oma-dec30*-manifest.json`, `code_copied: false` in every
manifest; `upstream/` holds only WATCH.md + SOURCE.json). Qualification
copies were therefore staged from the read-only upstream clone of
`patrickkelava1994-bot/rationalhodge` at the intake-pinned commits, with
provenance (original sha256 per file below). Upstream code was read as
text only, never run. Staged copies + full logs live on the recurrence
share at `hodgequal-20261230/` (prod3:
`/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/hodgequal-20261230/`,
prod4: `/srv/xavi-recurrence-vm1-prepare/hodgequal-20261230/`):
`src/` = narrowed copies, `orig/` = pinned originals, `logs/`,
`results-v2.json`, `verify-final.json`, `manifest.json`.

Narrowing method: blanket `import Mathlib` replaced by
`Mathlib.Data.Int.Basic` + `Mathlib.Tactic.Ring` + `Mathlib.Tactic.Linarith`
+ `Mathlib.Tactic.NormNum` (the minimal set found by probe to supply the
ℤ/ℕ notation, `Type*`, mixed Nat/ℤ instances and the tactics these files
use); files that already carried specific Mathlib imports kept them.
Axiom audits: in-file `#print axioms` where the file carries them
(count-checked against theorem+lemma counts), otherwise appended-copy
audits printing axioms for **every** theorem and lemma in the file.

## Verdicts

### QUALIFIED (12 leaves)

All: build rc 0 on prod3, axiom union ⊆ {propext, Classical.choice,
Quot.sound}, sorryAx absent from every declaration's audit.

| Leaf (queue item) | Source @ commit | Orig sha256 (prefix) | Staged sha256 (prefix) | Decls audited |
|---|---|---|---|---|
| Dec30K reduction leaf K1 `OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1_H2_R1.lean` | 9769f367 | 51478b5c… | 51478b5c… (imports unchanged — no Mathlib import) | 1 |
| Dec30K reduction leaf K2 `OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1_H2_R1_H1_R1.lean` | 9769f367 | c3dbeee7… | eea55418… | 1 |
| Dec30K claimed H2 `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean` | 9769f367 | 644019db… | 3ebb0b6b… | 1 |
| Dec30K claimed H3 `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean` | 9769f367 | 552883e7… | 3220c95e… | 1 |
| Dec30K dependency `OMAReductions/R_wp_hodge_conjecture_R2.lean` | 9769f367 | 71713333… | f14df5ed… | 24 |
| Dec30K dependency `OMAReductions/R_wp_hodge_conjecture_R2_H3_R3.lean` | 9769f367 | 687b5f92… | 401f4175… | 58 |
| Dec30K dependency `OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1.lean` | 9769f367 | 3c2ba4ca… | 3c2ba4ca… (imports unchanged) | 2 |
| Dec30J `Rank2HassettQuantizationAndModuliHopSeamBridge.lean` | 8f539e8b | f6f5fd0c… | 3fc8ef1d… | 9 |
| Dec30L `WasmNtmUniversalFloorClosureAndSeamCertBridge.lean` | fe9d1d87 | f9b7b910… | 30567460… | 6 |
| Dec30M `WasmNtmElasticGrowthAndBlochSeamSmoothingBridge.lean` | 84740f76 | e77762eb… | 9dd0f0d9… | 7 |
| Dec30N `WasmNtmAllThreeMacroscopicMultihopStreamBridge.lean` | 7c99f327 | 9c4b813a… | 7b3eeb64… | 6 |
| Dec30I `GorensteinBiliaisonAndHodgeLatticeLLLBridge.lean` | 8d5f4491 | 50eaee3a… | 7ffdabc3… | 8 |

Full staged sha256 values are in the share `receipts.txt`
(e.g. Dec30I staged `7ffdabc3e194cb2ddbf6fa30a8ce72b50c67434c5ef79c709d106a84289fde70`).

**Dec30I note (Track A):** the Gorenstein biliaison + Hodge-lattice LLL
bridge now compiles clean under our toolchain with narrowed imports and
a clean axiom audit — the Lean half of the Track A deciding test passes
qualification. (The exact-ℚ peeler replay of `gorenstein_lll_descent.py`,
Q9, is a separate item and is not discharged by this.)

**Dec30K caveat (load-bearing):** the chain's foundation module
`OMAStatements/S_wp_hodge_conjecture.lean` compiles rc 0 but **FAILS the
axiom leg**: its sole theorem `main` (line 162) is proved by an explicit
`sorry` at line 170 of the pinned upstream source, so its audit shows
`sorryAx`. Verdict for S_: **FAILED — sorry-carried statement module**.
The qualified K leaves' own audits are clean, which proves none of their
theorems/lemmas depends on `S_.main`; but any future leaf that *does*
route through `S_.main` inherits the sorry and cannot qualify until the
upstream statement module is proved or replaced. The claimed
"unconditional H2/H3" reading therefore holds only relative to the
reduction leaves' own hypotheses, not to the S_ master statement.

### FAILED

| Leaf | Leg failed | Exact failure |
|---|---|---|
| `OMAStatements/S_wp_hodge_conjecture.lean` (Dec30K dependency) | axiom audit / sorryAx | explicit `sorry` at line 170 of pinned source (9769f367) in theorem `main`; `#print axioms main` includes sorryAx |
| `ContinuumOffDiagonalChernPadeBridge.lean` (Q11 chain root) | narrowed imports | first error: `unknown namespace MeasureTheory` (line 42 of staged copy); file also uses `Module.Basis`, exterior-algebra alternating-map notation `W [⋀^Fin m]→ₗ[ℝ] ℂ` — deep Mathlib surface, not reducible by bounded import iteration |
| `ZetaSpiralRayPDEBridge.lean` (Q11 chain root) | narrowed imports | first error: `unknown namespace Module` (line 43); also `Real.sin`/`Real.exp`/`Real.pi`, `deriv`, `DifferentiableAt`, `field_simp` — deep analysis surface under blanket `import Mathlib` |

### BLOCKED (dependency not compiled — Q11 Ramanujan chain, 14 files)

`RamanujanMonadRegularityContinuationBridge.lean` itself, plus
`ZeroPointMacaulayApolarityMonadBridge`, `InnovationGatePass1DegreeCapBridge`,
`MultiPassDetachedCascadeSaturationBridge`, `DetachedPDEGuidanceFirewallBridge`,
`CliffordHexeractCertifiedPDEReduction`, `SetTheoreticAsymmetricPDEBridge`,
`ConicMasterSectionGrassmannianBridge`, `HodgeFrontierThreePillarsAndObstructions`,
`NoetherLefschetzContinuationAndSOSFloorBridge`, `SpiralGlobalMinCalibrationBridge`,
`SpiralScrollEnvelopeFusionBridge`, `ProjectiveLiaisonHilbertBurchBridge`,
`InnovationGateAlgebraicIndependenceBridge` — all blocked behind the two
FAILED roots above. **Q11 verdict: Ramanujan bridge NOT QUALIFIED**
(blocked at its dependency roots; the upstream line-105 patch remains
unverified by any compile receipt). Downstream: at 7c99f327 exactly **one**
file imports the Ramanujan bridge — `WitnessStateBubbleFilterAndEmin4Bridge.lean`
(root + argon10 copy) — not the seven named in the Dec30H bundle context;
it is likewise BLOCKED and was not compiled.

## What remains unqualified and why

- Q11 chain (16 files): two roots need a genuine narrowed-import
  reconstruction against the analysis/measure/exterior-algebra surface
  (a larger job than bounded iteration); the rest are blocked behind them.
- `OMAStatements/S_wp_hodge_conjecture.main`: sorry in the upstream
  source; only upstream (or a from-scratch replacement statement module)
  can clear it.
- Everything else in the Q10 scope (Dec30I/J/K/L/M/N leaves) is QUALIFIED
  above, subject to the Dec30K caveat.

Receipts: share `hodgequal-20261230/` — `results-v2.json` (per-file rc,
wall, first error, imports), `verify-final.json` (axiom unions, sorryAx
flags), `logs/*.log` + `*.audit4.log`, drivers `hq_driver*.py`
(prod3, podman, image `wst-lean:v4.35.0`). Clone: share
`hodgequal-20261230/rh` at HEAD 7c99f3271a8a3dae45af507dd55a696fa7d9be26.
