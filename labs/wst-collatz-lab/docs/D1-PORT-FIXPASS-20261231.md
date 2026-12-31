# D1 PORT FIX-PASS — Dec 31, 2026

Work identity: `collatz-d1-port-fixpass-20261231`. Parent record:
`docs/D1-PORT-RUN-20261231.md` (port launch, work identity
`collatz-d1-port-launch-20261231`). Live ledger: `lean/valbuena-port/
QUALIFICATION.md`; ported copies with per-file provenance:
`lean/valbuena-port/ported/` + `ported/PROVENANCE.md`. Queue-side working
area (drivers, per-module compiler outputs, audit outputs):
recurrence share `d1-port-20261231/fixpass/`.

## Scope

The port launch measured 21 failures among 91 dependency-ready modules
(layers 0–2). As the standing harness ran its layers 6–11 batches, three
more failures were published — Erdos1135.Tao.Syracuse.Affine,
Erdos1135SecondScale.Tao.Syracuse.Affine, Reloj (all F3-TACTIC) — for a
published failed set of **24 modules**. This pass worked the whole set in
the recorded order: (1) OptimalCylinderPacking, (2) the simp-drift
cluster, (3) the Finite pair, then the remainder. The pass did not touch
the harness's claims, results or receipts, and never modified the staged
originals under `lean/valbuena-port/src/`. All compiles ran on the fleet
image `wst-lean:v4.35.0` (Lean 4.35.0, Mathlib `56a00585`) on prod3;
nothing compiled on prod4.

## Outcome

**24 of 24 published failures REPAIRED and QUALIFIED.** Each ported copy
compiles rc 0, and the axiom audit over every public declaration of every
repaired module (352 declaration axiom sets in total) shows only the
standard axioms {propext, Classical.choice, Quot.sound}, with sorryAx
absent everywhere. Per-module audit outputs are in the queue share at
`d1-port-20261231/fixpass/audit/`; the audit summary log is
`d1-port-20261231/fixpass/audit-results.log`.

**DRIFT-STOPs: 0.** Every repair is mechanical or proof-body only. The
only statement-level touches are the two compatibility-shim repairs
(Finite pair, Geom): definitions the current Mathlib pin removed or
renamed are restored inside the file with identical signatures and
definitional behaviour, and the affected statements are re-pointed
mechanically at the shims. No statement's meaning was changed anywhere.

## New friction accounting

- Repaired: **24 / 24** (F1-OTHER 16/16, F3-TACTIC 6/6, F2-RENAME 2/2).
- Still failing from the published set: **0**.
- DRIFT-STOPs: **0**.
- Cumulative port friction at this point: of the modules the harness has
  attempted, the initial clean-compile rate stands as measured at launch
  (70 of 91 dependency-ready, 77%); the fix-pass brings the repaired share
  of all published failures to 100%, all of it proof-body drift — the
  launch finding (zero statement drift) holds across the enlarged set.

## Repair pattern catalogue

- **P-DSIMP** — delete a `dsimp only` step that makes no progress in this
  pin because the hypothesis it targeted is already in reduced form
  (OptimalCylinderPacking, LcmGrowth).
- **P-SIMP-A** — `simpa … using h` → `exact h` where the residual gap is
  purely definitional: function composition (SeparatedWindowFlattening
  ×3), Set.mem_Ici / Nat `0 < P` vs `1 ≤ P` (LocalizedKoksma), a local
  point definition (Section7Geometry).
- **P-SIMP-B** — for closing `Tendsto.div` terms whose Pi-division normal
  form changed between pins: `have h := TERM; rw [...] at h; exact h`
  (ClockMeanSqueeze).
- **P-SIMP-UNFOLD** — add the file's own definition name to the `simpa`
  set so simp unfolds it to the goal's form (FiniteReciprocalPacking:
  `dyadicIndex`; DyadicPowerBounds: `binaryLogFloor`).
- **P-SIMP-ID** — add `id_eq` to the simpa set (TwoScaleAveraging, first
  site).
- **P-DIST-SHOW** — `rw [dist_eq_norm, Real.dist_eq]`, then a `show`
  restating the goal in norm form, then `exact` (TwoScaleAveraging,
  second site; NNReal.coe_mk does not fire as a simp lemma there in this
  pin).
- **P-RWA-HSUM** — `simpa [hsum] using hfinite` → `rwa [hsum] at hfinite`
  (NaturalDensity ×2).
- **P-PROD0** — `Finset.prod_le_prod` → `Finset.prod_le_prod₀`: in this
  pin the unsubscripted name is the one-hypothesis [MulLeftMono] lemma
  (with no reachable MulLeftMono ℝ instance); the subscripted lemma is
  the two-hypothesis version the proof was written against
  (RemainderCore).
- **P-GCONGR** — a removed primed lemma name (`mul_le_mul_left'`) whose
  modern namesakes have the wrong signature; the monotonicity goal is
  discharged by the `gcongr` tactic (CountableMarkov).
- **P-TERMEXT** — replace a failing `ext N; simp [...]` set-equality
  closer with a term-mode constructor proof in both directions
  (ReciprocalProgression ×2; at that site simp reports Finset.mem_filter
  and Finset.mem_Icc unused, for reasons not fully diagnosed — the
  term-mode proof is probe-verified).
- **P-CONGRARG** — for dependent definitions returning `List ℕ+`
  (Syracuse.Affine ×2): after the definition unfolds through its equation
  lemmas, the goal term is not type-correct at implicit transparency —
  PNat is a plain semireducible def (`PNat := {n // 0 < n}`), so the cons
  head carries the subtype type where ℕ+ is expected, and
  List.length_cons / List.map_cons / the induction hypothesis all fail to
  fire under simp and rw. The working closers are defeq-based congrArg
  applications at default transparency. Root cause established by minimal
  reproduction (probe files, queue share working area). General lesson:
  for PNat-valued dependent definitions, prefer exact/congrArg at default
  transparency over simp/rw. The same quirk shaped two repairs inside
  Geom.
- **P-FUEERA-RW** — Reloj (Gao third-party, Apache-2.0, disposition
  D1-d): promedio case repairs in rw form — an explicit interior=false
  side fact, a `promedio_fuera` rewrite, and a narrowed simp set; the
  successor case closes by `rfl` after the induction-hypothesis rewrites
  (the cast gap is defeq-only in this pin).
- **P-SHIM-FINITE** — Finite ×2: `PMF.uniformOfFintype` is a deprecated
  alias for a Measure-valued definition in this pin. Shim
  `uniformOfFintypePMF` (definitionally the pre-deprecation PMF) plus its
  apply and toOuterMeasure lemmas are inserted in the file's namespace;
  the two affected statements re-point mechanically (named `(α := α)`).
  Pin facts used: PMF is the HasSum subtype with FunLike coercion;
  `PMF.toOuterMeasure_apply` carries no measurability hypothesis in this
  pin; the ℝ≥0∞ notation is unavailable under the file's imports, so the
  shim spells ENNReal.
- **P-SHIM-GEOM** — Geom: `ProbabilityTheory.geometricPMF` and
  `geometricPMFReal` exist nowhere in this pin (the geometric
  distribution was rewritten measure-based). Shim restores both with
  their original signatures and definitional behaviour; the file's own
  defeq `change` steps then typecheck unchanged. Inside the file, the
  map_apply tsum is established by a `have h` ascription rather than rw
  (the P-CONGRARG quirk), closed by tsum_eq_single, with `classical`
  supplying Decidable equality on ℕ+ at the two sites that need it.

## Per-module outcomes

All 24 modules: compile rc 0 + axiom audit clean (standard three only,
sorryAx absent). Source and ported sha256 for every file, with the exact
fix per file: `lean/valbuena-port/ported/PROVENANCE.md`.

| Module | Class | Pattern |
|---|---|---|
| OptimalCylinderPacking | F1-OTHER | P-DSIMP |
| ClockMeanSqueeze | F1-OTHER | P-SIMP-B |
| DyadicPowerBounds | F1-OTHER | P-SIMP-UNFOLD |
| FiniteReciprocalPacking | F1-OTHER | P-SIMP-UNFOLD |
| TwoScaleAveraging | F1-OTHER | P-SIMP-ID, P-DIST-SHOW |
| Erdos1135.ND.Discrepancy.Fejer | F3-TACTIC | three site repairs (see provenance) |
| Erdos1135.ND.Discrepancy.LocalizedKoksma | F1-OTHER | P-SIMP-A |
| Erdos1135.NumberTheory.Rhin.LcmGrowth | F1-OTHER | P-DSIMP |
| Erdos1135.NumberTheory.Rhin.RemainderCore | F1-OTHER | P-PROD0 |
| Erdos1135.Tao.Probability.Finite | F1-OTHER | P-SHIM-FINITE |
| Erdos1135SecondScale.Tao.Probability.Finite | F1-OTHER | P-SHIM-FINITE |
| Erdos1135.Tao.Probability.ReciprocalProgression | F3-TACTIC | P-TERMEXT |
| Erdos1135SecondScale.Tao.Probability.ReciprocalProgression | F3-TACTIC | P-TERMEXT |
| Erdos1135.Tao.Renewal.SeparatedWindowFlattening | F1-OTHER | P-SIMP-A |
| Erdos1135Predecessor.Tao.Renewal.SeparatedWindowFlattening | F1-OTHER | P-SIMP-A |
| Erdos1135SecondScale.Tao.Renewal.SeparatedWindowFlattening | F1-OTHER | P-SIMP-A |
| Erdos1135.Tao.Syracuse.Affine | F3-TACTIC | P-CONGRARG |
| Erdos1135SecondScale.Tao.Syracuse.Affine | F3-TACTIC | P-CONGRARG |
| Erdos1135.Terras.Density.NaturalDensity | F1-OTHER | P-RWA-HSUM |
| Erdos1135SecondScale.Terras.Density.NaturalDensity | F1-OTHER | P-RWA-HSUM |
| Erdos1135Predecessor.Tao.Fourier.Section7Geometry | F1-OTHER | P-SIMP-A |
| Erdos1135Predecessor.Tao.Probability.CountableMarkov | F2-RENAME | P-GCONGR |
| Erdos1135Predecessor.Tao.Probability.Geom | F2-RENAME | P-SHIM-GEOM |
| Reloj | F3-TACTIC | P-FUEERA-RW |

## Handed back to the standing queue

- The port queue continues (layers 6–11 receipts folding in; layers
  12–17 chain launchers armed at last check). The tree `STATUS.json`
  still reflects the launch lane's last regeneration.
- The repaired modules' oleans live in the fix driver's prod3-local build
  directory, and the ported copies are in the queue share overlay
  (`d1-port-20261231/fixpass/ported/`) as well as in the tree under
  `lean/valbuena-port/ported/`. For the 229 BLOCKED-DEP modules to
  unblock on these repairs, the standing harness needs the ported overlay
  wired into its compiles, or the repaired oleans published into the
  shared build dir. That wiring is the harness lane's move; this pass
  deliberately did not overwrite harness state.
- Named follow-on: the two remaining Geom copies
  (Erdos1135.Tao.Probability.Geom,
  Erdos1135SecondScale.Tao.Probability.Geom) were dependency-blocked on
  their Finite copies, not in the published failed set. They use
  `geometricPMF` and will fail F2 identically when the queue reaches
  them; P-SHIM-GEOM is the recorded repair.
- Q5 watch item unchanged: the staged FormalConjectures Collatz statement
  module contains a `sorry` token imported by two Basic modules; whether
  any entry-point closure depends on it remains for the Q5 entry-point
  audit. None of the 24 repaired modules is in that import path's audited
  set with sorryAx present — all 24 audits are sorryAx-free.
