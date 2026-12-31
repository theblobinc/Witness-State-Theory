# QUALIFICATION LEDGER — D1 Valbuena port

Opened Dec 31, 2026 (port lane, work identity `collatz-d1-port-launch-20261231`).
Decision: `DECISION.md` in this folder (Hugh, Dec 31, 2026, 1:36 PM — port at
the 1,530-file scope). Per-module status: `STATUS.json` in this folder
(regenerated from batch receipts after every pass). Ported copies with fixes
land under `ported/` with per-file provenance (source sha256, ported sha256,
every fix listed); the staged originals under `src/` are never modified.

## Qualification standard

- Module COMPILED: clean rc 0 on the fleet image `wst-lean:v4.35.0`
  (Lean 4.35.0, Mathlib `56a00585`), compiled from the pristine staged source.
- Module QUALIFIED (programme standard): COMPILED plus axiom audit showing
  only the standard axioms (`propext`, `Classical.choice`, `Quot.sound`),
  sorryAx absent. Axiom audits run as a dedicated pass (Q5 for the entry
  points; sampled audits for the closure).
- DRIFT-STOP: a module whose only available fix would change a statement's
  meaning. None recorded yet (Dec 31, 2026, first passes): every failure so
  far is proof-body drift, not statement drift.

## Passes (Dec 31, 2026)

- Batch 1 (layers 0–2, both nodes) — INVALID, discarded: a harness defect
  (`lean -o` does not create parent directories) failed every subdirectory
  module at the olean-write step. Harness fixed (parent directories
  pre-created; persistent per-module claim markers and result files added);
  batch 1 counts for nothing in the friction rate.
- Batch 2 (layers 0–2, batches `d1p-{prod3,vm1}-L0-2b-20261231`): 131 modules
  attempted — 70 COMPILED clean unmodified, 21 FAILED (friction classes
  below), 40 BLOCKED-DEP.
- Batch 3 (layers 0–5, batches `d1p-{prod3,vm1}-L0-5-20261231`, failures
  skipped, blocked retried): frontier reached 218 attempted, 88 COMPILED;
  all 109 BLOCKED-DEP at that point trace transitively to the same 21
  failures (26 blocked directly by a failed dependency).
- Batch 4 (layers 6–11, batches `d1p-{prod3,vm1}-L6-11-20261231`): in flight
  at the time of this ledger's first writing; receipts land in the queue's
  receipts folder and fold into `STATUS.json` on regeneration.

## Friction failures (21 modules, all proof-body drift; statements untouched)

Dominant class — simp normal-form drift, "Type mismatch: After
simplification, term …" (11 of the 21): ClockMeanSqueeze (L0), TwoScaleAveraging (L0),
FiniteReciprocalPacking (L0), Erdos1135.ND.Discrepancy.LocalizedKoksma (L0),
Erdos1135.Terras.Density.NaturalDensity (L0),
Erdos1135SecondScale.Terras.Density.NaturalDensity (L0),
Erdos1135Predecessor.Tao.Fourier.Section7Geometry (L0), DyadicPowerBounds
(L2), Erdos1135.Tao.Renewal.SeparatedWindowFlattening (L2),
Erdos1135Predecessor.Tao.Renewal.SeparatedWindowFlattening (L2),
Erdos1135SecondScale.Tao.Renewal.SeparatedWindowFlattening (L2). (The three
SeparatedWindowFlattening copies are vendored duplicates; the
distinct-content failure count is lower than 21 — vendoring duplicates
failures as it duplicates files.)

- Application type mismatch (2): Erdos1135.Tao.Probability.Finite (L0),
  Erdos1135SecondScale.Tao.Probability.Finite (L0).
- `dsimp` made no progress (2): OptimalCylinderPacking (L0),
  Erdos1135.NumberTheory.Rhin.LcmGrowth (L1).
- Instance synthesis failure (1): Erdos1135.NumberTheory.Rhin.RemainderCore (L0).
- Tactic-level (F3, 3): Erdos1135.ND.Discrepancy.Fejer (mod_cast type
  mismatch, unsolved goals), Erdos1135.Tao.Probability.ReciprocalProgression
  and Erdos1135SecondScale.Tao.Probability.ReciprocalProgression (unsolved
  goals).
- Possible renames (F2, 2): Erdos1135Predecessor.Tao.Probability.Geom,
  Erdos1135Predecessor.Tao.Probability.CountableMarkov.

Load-bearing failures: **OptimalCylinderPacking** is one of the ten Q3
interface modules the extension imports; its `dsimp` failure blocks the
extension chain directly (4 direct dependents, including
GaoShortcutBridge → BasinAdjacentVariation → ActualBasinPeriodicMean). The
two Probability.Finite copies block 5 dependents each. Repair priority for
the fix pass: OptimalCylinderPacking first, then the simp-drift cluster
(one recurring shape — a closing `Tendsto.…` term whose Pi-division normal
form changed between Mathlib pins), then the Finite pair.

## External dispositions (Q6, recorded as the audit reaches them)

- D1-a (Mazur predecessor construction, consumed): PEER CLAIM carried
  explicitly; not yet dispositioned by compile (its modules sit inside the
  native closure and are being compiled as ordinary scope modules; the
  disposition decision — qualify the consumed construction vs carry as a
  named external leaf — is taken at Q5/Q6 time with the audit receipts in
  hand).
- D1-b (Mazur natural-counting transport, consumed): as D1-a.
- D1-c (Tao 2022 via Mazur–ProofAtlas formalization): the underlying theorem
  is published and a qualified input; the consumed formalization's fidelity
  is a sub-obligation discharged by statement comparison at Q3/Q5.
- D1-d (Gao 26-module closure, Apache-2.0): third-party code inside scope;
  compiles under the same standard; provenance in `PROVENANCE.md`.

## Notes

- One staged module contains a `sorry` token:
  `FormalConjectures.Wikipedia.CollatzConjecture` — the FormalConjectures
  statement file; it is imported by `Erdos1135.Basic` and
  `Erdos1135SecondScale.Basic`. The Q5 axiom audit must confirm whether any
  entry-point closure actually depends on the sorry-bearing declaration;
  if it does, that dependence is recorded here and in the branch record,
  not silently carried.
- No module in scope declares a custom `axiom` (census of the staged
  sources, Dec 31, 2026).
- The import graph's longest chain is 121 layers; the entry-point module
  `OrdinaryPredecessorPolynomialFloor` sits at layer 121 and
  `UniformBasinBoundaryFunction` at layer 96, so Q5 is a late-pass event by
  construction.

## Fix-pass (Dec 31, 2026, work identity `collatz-d1-port-fixpass-20261231`)

The published failed set grew from 21 to 24 as the layers 6–11 batches
completed: Erdos1135.Tao.Syracuse.Affine, Erdos1135SecondScale.Tao.Syracuse.Affine
and Reloj (all F3-TACTIC) joined the original 21. The fix-pass worked the
whole published set of 24 in the recorded order (OptimalCylinderPacking,
the simp-drift cluster, the Finite pair, then the rest). Outcome:
**24 of 24 REPAIRED and QUALIFIED** — every module compiles rc 0 on the
fleet image from its ported copy, and the axiom audit over every public
declaration (352 declaration axiom sets) shows only the standard three
axioms, sorryAx absent. **DRIFT-STOPs: 0** — no repair changed any
statement's meaning; the two statement-level touches (the Finite pair and
Geom) are compatibility shims restoring definitions the current Mathlib
pin removed, with identical signatures and definitional behaviour, and the
affected statements re-pointed mechanically at the shims.

Ported copies with per-file provenance (source sha256, ported sha256,
every fix listed): `ported/PROVENANCE.md` in this folder. Full pass
record: `docs/D1-PORT-FIXPASS-20261231.md`. Per-module audit outputs:
queue share `d1-port-20261231/fixpass/audit/`.

Outcome by harness class: F1-OTHER 16/16 repaired; F3-TACTIC 6/6;
F2-RENAME 2/2. Repair patterns (catalogued in the pass record): P-DSIMP
(delete no-progress dsimp — OptimalCylinderPacking, LcmGrowth), P-SIMP-A
(simpa → exact on definitional gaps — SeparatedWindowFlattening ×3,
LocalizedKoksma, Section7Geometry), P-SIMP-B (have + rw at h + exact —
ClockMeanSqueeze), P-SIMP-UNFOLD (add the local def name to the simpa set
— FiniteReciprocalPacking, DyadicPowerBounds), P-SIMP-ID + P-DIST-SHOW
(TwoScaleAveraging), P-RWA-HSUM (NaturalDensity ×2), P-PROD0
(RemainderCore), P-GCONGR (CountableMarkov), P-TERMEXT
(ReciprocalProgression ×2), P-CONGRARG (Syracuse.Affine ×2 — the
PNat-list dependent-definition transparency quirk), P-FUEERA-RW (Reloj),
P-SHIM-FINITE (Finite ×2), P-SHIM-GEOM (Geom).

Two notes for the standing queue. (1) The other two Geom copies
(Erdos1135.Tao.Probability.Geom, Erdos1135SecondScale.Tao.Probability.Geom)
use `geometricPMF` but were dependency-blocked, not in the published
failed set; they will fail F2 identically when reached, and P-SHIM-GEOM
is the recorded repair. (2) The repaired modules' oleans currently live
in the fix driver's prod3-local build directory; the ported copies are
also in the queue share overlay (`d1-port-20261231/fixpass/ported/`). To
unblock the 229 BLOCKED-DEP modules on these repairs, the standing
harness needs the ported overlay wired into its compiles (or the repaired
oleans published into the shared build dir). The fix-pass did not touch
harness claims, results or receipts, and the staged originals under
`src/` are unmodified.
