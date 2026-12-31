# PROVENANCE — D1 ported copies (fix-pass, Dec 31, 2026)

Work identity: `collatz-d1-port-fixpass-20261231`. Every file below is a
ported copy of the staged original of the same relative path under
`lean/valbuena-port/src/` (the staged originals are never modified). Each
copy was repaired mechanically / proof-body only, compiled clean (rc 0) on
the fleet image `wst-lean:v4.35.0` (Lean 4.35.0, Mathlib `56a00585`) on
prod3, and axiom-audited: every public declaration's axiom set is a subset
of {propext, Classical.choice, Quot.sound}, sorryAx absent (352 declaration
axiom sets checked across the 24 modules; per-module audit outputs are in
the queue share at `d1-port-20261231/fixpass/audit/`). No repair changes
any statement's meaning; DRIFT-STOPs in this pass: 0.

Classes are the harness failure classes (F1-OTHER / F2-RENAME / F3-TACTIC);
repair patterns are catalogued in `docs/D1-PORT-FIXPASS-20261231.md`.

## formal-basins-native/source/OptimalCylinderPacking.lean
- Module: OptimalCylinderPacking. Class: F1-OTHER. Pattern: P-DSIMP.
- Source sha256: 7424c207552ceba9f4bf2c2161280918e2c754956b7f3b385c856fa3bf66a1ee
- Ported sha256: cc876c0663b3e312db2c456ed58f0b96a66b15b6febdcbb094834a5168bedc61
- Fix: deleted the no-progress `dsimp only at hsm` step (line 67) — in this
  Mathlib pin the congrArg-produced hypothesis is already in reduced form,
  so the dsimp step errors with "made no progress" and nothing downstream
  depends on it.

## formal-basins-native/source/ClockMeanSqueeze.lean
- Module: ClockMeanSqueeze. Class: F1-OTHER. Pattern: P-SIMP-B.
- Source sha256: e1e20ee324f134c8f58f09c23da3955599be095ef3d9c4c7d371ad93e18eb12c
- Ported sha256: c93da6fdf1d3a4605f23145c5ef7ebf31f9bc0932dd11e2ae8615d411f89a2c6
- Fix: closing `Tendsto.div` terms whose Pi-division normal form changed
  between pins: replaced the failing `simpa`-style closings with
  `have h := TERM; rw [...] at h; exact h`, so the rewrite happens on the
  hypothesis at default transparency and the goal is closed by defeq.

## formal-basins-native/source/DyadicPowerBounds.lean
- Module: DyadicPowerBounds. Class: F1-OTHER. Pattern: P-SIMP-UNFOLD.
- Source sha256: 1de0c6d7709436d88f3a9a8a628f9ce80980a68611365dc2cbcdbf689b04883b
- Ported sha256: bc0bc5e09bb9f50b9e07926d50ef56d1903b8d42325bd48a7c1a5db161425568
- Fix: added the local definition name `binaryLogFloor` to the failing
  `simpa` lemma set so simp unfolds it to the form the goal already has.

## formal-basins-native/source/FiniteReciprocalPacking.lean
- Module: FiniteReciprocalPacking. Class: F1-OTHER. Pattern: P-SIMP-UNFOLD.
- Source sha256: 75e319c195f9885bf69ccfe820b9975c363175180ae3b2e2ba8e1be438fca299
- Ported sha256: a135a8c8bc51632d2640ec6b93c002ebd504fb94169fcd0888b357770ef32d5f
- Fix: added the local definition name `dyadicIndex` to the failing `simpa`
  lemma set (same unfold-to-goal-form repair as DyadicPowerBounds).

## formal-basins-native/source/TwoScaleAveraging.lean
- Module: TwoScaleAveraging. Class: F1-OTHER. Patterns: P-SIMP-ID, P-DIST-SHOW.
- Source sha256: f4c593fd39b32b1f5113b6a55e8945c8e7434f730619b61beef25f034e2419b4
- Ported sha256: 52fbc7561a37ec3c08fe9c2fa2e1c41415db65306658cb71653290b31b74b0db
- Fixes: (line 244) added `id_eq` to the `simpa` set; (line 316) replaced
  the failing closing with `rw [dist_eq_norm, Real.dist_eq]`, a `show`
  restating the goal as `‖P u - P v‖ ≤ L * |u - v|`, and `exact hle`
  (NNReal.coe_mk does not fire as a simp lemma at this site in this pin).

## formal-basins-native/source/Erdos1135/ND/Discrepancy/Fejer.lean
- Module: Erdos1135.ND.Discrepancy.Fejer. Class: F3-TACTIC.
- Source sha256: b01a8cf4cdaf04f108dca97b39b86a3914b04ca88aacf73cd94858c811159a18
- Ported sha256: 5ef086b3e4cd999927c8076b70ca0695d1ebcda32dfa5b7dae465d9d0b5a6c77
- Fixes, three sites: (i) line 35 — `exact_mod_cast AddChar.map_add_eq_mul …`
  replaced by `exact congrArg (fun z : Circle => (z : ℂ)) (AddChar.map_add_eq_mul
  Real.fourierChar ((h : ℝ) * x) ((k : ℝ) * x))`; (ii) line 43 — after `congr 1`,
  an explicit cast-neg step `(((−h : ℤ) : ℝ) * x) = −((h : ℝ) * x)` by
  `rw [Int.cast_neg, neg_mul]`, then `exact AddChar.map_neg_eq_inv
  Real.fourierChar ((h : ℝ) * x)`; (iii) line 218 convert block — closer
  `all_goals first | (funext y; simp only [Function.comp_apply, Function.comp_def])
  | field_simp [ha]`.

## formal-basins-native/source/Erdos1135/ND/Discrepancy/LocalizedKoksma.lean
- Module: Erdos1135.ND.Discrepancy.LocalizedKoksma. Class: F1-OTHER. Pattern: P-SIMP-A.
- Source sha256: 1049bea6107e387edc3c055909b550a0314783d4e089368d12acb6cb4df4e00f
- Ported sha256: 29e9a7f20dd87596e7a2fdd803d123c6f67f9fad6cadde16664c983083565d40
- Fix: `simpa only [Set.mem_Ici] using h` → `exact h` at two sites; the gap
  is purely definitional (ℕ `0 < P` versus `1 ≤ P`).

## formal-basins-native/source/Erdos1135/NumberTheory/Rhin/LcmGrowth.lean
- Module: Erdos1135.NumberTheory.Rhin.LcmGrowth. Class: F1-OTHER. Pattern: P-DSIMP.
- Source sha256: 213dc55d39b54d09caa12ef4cb9a5143fbab3ad2d59ef4dc55f4868ad01ee0d4
- Ported sha256: f93cd501fb9dedc6ad1b04d22de78d9ee848b3cead7afde9a902e05b69fa6b3c
- Fix: deleted the no-progress `dsimp only at h` step (line 238), same
  repair as OptimalCylinderPacking.

## formal-basins-native/source/Erdos1135/NumberTheory/Rhin/RemainderCore.lean
- Module: Erdos1135.NumberTheory.Rhin.RemainderCore. Class: F1-OTHER. Pattern: P-PROD0.
- Source sha256: 7ccec50026754bd58a9b3ee88e54b57e192355cded73b2f956c5ffa3555a6ef7
- Ported sha256: 22b8c688022601beeffc07badc6d7339261cee7692b3c251313811eeb2b043cd
- Fix: line 73 `apply Finset.prod_le_prod` → `apply Finset.prod_le_prod₀`.
  In this pin `Finset.prod_le_prod` is the one-hypothesis [MulLeftMono]
  version (and no MulLeftMono ℝ instance is reachable); `prod_le_prod₀` is
  the two-hypothesis version the proof was written against.

## formal-basins-native/source/Erdos1135/Tao/Probability/Finite.lean
- Module: Erdos1135.Tao.Probability.Finite. Class: F1-OTHER (in substance a
  rename; repair pattern P-SHIM-FINITE).
- Source sha256: 2fdfd5d29e65fb2c33187775ae47b10d6be012a75f5c494da538b5f5f216f18f
- Ported sha256: b6cb171190280ae9bc72a9b3f98c3d44dea8edb11b6817be2f1a86cc6a1dc370
- Fix: `PMF.uniformOfFintype` is a deprecated alias for a Measure-valued
  definition in this pin, so the original applications no longer typecheck
  as PMF values. Inserted a compatibility shim inside the file's namespace
  restoring the removed definition with identical signature and
  definitional behaviour: `uniformOfFintypePMF` (the constant PMF),
  `uniformOfFintypePMF_apply` (rfl), and
  `toOuterMeasure_uniformOfFintypePMF_apply`. The two affected theorem
  statements are re-pointed mechanically at the shim (named `(α := α)`
  argument); their proofs keep their original shape. No statement's
  meaning changes: the shim is definitionally the pre-deprecation
  `PMF.uniformOfFintype`.

## formal-basins-native/source/Erdos1135SecondScale/Tao/Probability/Finite.lean
- Module: Erdos1135SecondScale.Tao.Probability.Finite. Class: F1-OTHER
  (repair pattern P-SHIM-FINITE, as the Tao copy).
- Source sha256: 9b2805c73f7fe999532c68973228e1aa7fd2e0e4495d1e0d8df6fe24cfc1ddae
- Ported sha256: b2a2e74199ffa4f12da286e91865334ae4ba77879dcab6c3689f15e98c18088d
- Fix: identical shim and mechanical re-pointing as the Tao copy.

## formal-basins-native/source/Erdos1135/Tao/Probability/ReciprocalProgression.lean
- Module: Erdos1135.Tao.Probability.ReciprocalProgression. Class: F3-TACTIC. Pattern: P-TERMEXT.
- Source sha256: d7fc4f035ed2497e9229e23e61ae0d8d2fa4ce19f97e8d13b480262a1c9c1db7
- Ported sha256: b02dcae77f44c43232325c2c50bc60669b3a056a3d050a5ab8170be7af15f8ab
- Fix: the `ext N; simp [...]` set-equality closer leaves unsolved goals in
  this pin (Finset.mem_filter / Finset.mem_Icc are reported unused by simp
  at this site); replaced by a term-mode constructor proof in both
  directions via Finset.mem_filter.mp, Finset.mem_Icc.mp/mpr and
  mem_antitoneResidueClass.mpr/mp. Probe-verified before application.

## formal-basins-native/source/Erdos1135SecondScale/Tao/Probability/ReciprocalProgression.lean
- Module: Erdos1135SecondScale.Tao.Probability.ReciprocalProgression. Class: F3-TACTIC. Pattern: P-TERMEXT.
- Source sha256: 70c93c3a43942ef8e2439dea69159729a11e5d1e5f3998e4926e93890a772b81
- Ported sha256: 0cb37797afb1455d7cbdc2ebbd7567a72414b89d425c872264def54eb7e8abc1
- Fix: identical term-mode extensionality proof as the Tao copy.

## formal-basins-native/source/Erdos1135/Tao/Renewal/SeparatedWindowFlattening.lean
- Module: Erdos1135.Tao.Renewal.SeparatedWindowFlattening. Class: F1-OTHER. Pattern: P-SIMP-A.
- Source sha256: 5aba44617cedc799a216d398dbcf1556089b6a955be4f223539b02efebf9f7ea
- Ported sha256: 300924e391e7d429b31ccdea8114c1171769beddc89069b0eb0edbb4b1c58a5d
- Fix: `simpa only [Function.comp_apply] using tsum_comp_le_tsum_of_inj …`
  → `exact tsum_comp_le_tsum_of_inj …`; the gap is purely definitional.

## formal-basins-native/source/Erdos1135Predecessor/Tao/Renewal/SeparatedWindowFlattening.lean
- Module: Erdos1135Predecessor.Tao.Renewal.SeparatedWindowFlattening. Class: F1-OTHER. Pattern: P-SIMP-A.
- Source sha256: f32d490beb5ecf0821d0a73207de09386dce417b8fdbc2c28cd91cc3a96f1342
- Ported sha256: 216b3f7269cf0521637efbe8f44b6df5ebdc737b716bfc23549d191751bfd2aa
- Fix: identical to the Tao copy.

## formal-basins-native/source/Erdos1135SecondScale/Tao/Renewal/SeparatedWindowFlattening.lean
- Module: Erdos1135SecondScale.Tao.Renewal.SeparatedWindowFlattening. Class: F1-OTHER. Pattern: P-SIMP-A.
- Source sha256: dec155997b30c67b2533cf953b2c0c44857ce041eca4ed53123a7d491eac7dae
- Ported sha256: bc199b5cb7182211da7dda036d5d7743a01b6c7321b24fcb63236a02479d0e29
- Fix: identical to the Tao copy.

## formal-basins-native/source/Erdos1135/Tao/Syracuse/Affine.lean
- Module: Erdos1135.Tao.Syracuse.Affine. Class: F3-TACTIC. Pattern: P-CONGRARG.
- Source sha256: 06a2f9aa999e96cb95bfd2cc64d71528d16965ed37e6623a40ae6116062798ae
- Ported sha256: 2d9e61687f8ef8ef185bf89c36f926a9a9ed9ec6803989fd84f035d015460bf2
- Fix: root cause found by minimal reproduction — after the dependent
  definition `syracuseValuationPNatList` unfolds through its equation
  lemmas, the goal term is not type-correct at implicit transparency (the
  List.cons head has subtype type where ℕ+ is expected; PNat is a plain
  semireducible def), so List.length_cons / List.map_cons / the induction
  hypothesis all fail to fire under simp and rw. The closers are now
  defeq-based: length case `exact congrArg (· + 1) (ih (syracuse N)
  (syracuse_odd N))`, map case `exact congrArg (List.cons (syracuseExponent
  N)) (ih (syracuse N) (syracuse_odd N))`. General lesson recorded: for
  PNat-valued dependent definitions, prefer exact/congrArg at default
  transparency over simp/rw.

## formal-basins-native/source/Erdos1135SecondScale/Tao/Syracuse/Affine.lean
- Module: Erdos1135SecondScale.Tao.Syracuse.Affine. Class: F3-TACTIC. Pattern: P-CONGRARG.
- Source sha256: 70185de09707b329d83a26695bab741b831da93b03dcc6a1e38275ec5365ed67
- Ported sha256: 3e27f7649776fc6363fd03122dde578ff7cf475f901cfed8ab278418a7ee8e56
- Fix: identical congrArg closers as the Tao copy.

## formal-basins-native/source/Erdos1135/Terras/Density/NaturalDensity.lean
- Module: Erdos1135.Terras.Density.NaturalDensity. Class: F1-OTHER. Pattern: P-RWA-HSUM.
- Source sha256: eef3c37c806454bf5a8c827a07d593ad05608687b4e538b1541ca50501621454
- Ported sha256: 592fb131b9bed97645a3013cc2db1b41e40bb197ef7d3e90377db96638edc52a
- Fix: `simpa [hsum] using hfinite` → `rwa [hsum] at hfinite`.

## formal-basins-native/source/Erdos1135SecondScale/Terras/Density/NaturalDensity.lean
- Module: Erdos1135SecondScale.Terras.Density.NaturalDensity. Class: F1-OTHER. Pattern: P-RWA-HSUM.
- Source sha256: f79a231ae95a913cbc8ada143e278f990d0915c9b2295bcf7e86fbe85a4c94b9
- Ported sha256: df592b9a9938c6d5892ec30b6fd37933793a5cbbdb86623e7ae3b9f756c67965
- Fix: identical to the Terras copy.

## formal-basins-native/source/Erdos1135Predecessor/Tao/Fourier/Section7Geometry.lean
- Module: Erdos1135Predecessor.Tao.Fourier.Section7Geometry. Class: F1-OTHER. Pattern: P-SIMP-A.
- Source sha256: 436bac3ee159f75a721cee32e37fa2221186df501e06ec0ea934454b2c7dbf69
- Ported sha256: 49b586c2ea770fbd4522165b71efc7acbc3dd12ad76ae6e3119cd44b4c4044e0
- Fix: line 1362 `simpa [Center.point] using hgap` → `exact hgap`;
  definitional gap only.

## formal-basins-native/source/Erdos1135Predecessor/Tao/Probability/CountableMarkov.lean
- Module: Erdos1135Predecessor.Tao.Probability.CountableMarkov. Class: F2-RENAME. Pattern: P-GCONGR.
- Source sha256: e0ac6a05d7d3844d02bed2ffcb949492a304e253a62164ddb05753d977255d1e
- Ported sha256: 84cd920c18bc16b8ddce56950451f94ea63e2cf62eb9a6e02175768ca95b0662
- Fix: line 116 `exact mul_le_mul_left' hcut _` — the primed name no longer
  exists in this pin (and `mul_le_mul_left` has the right-multiplication
  signature); replaced by the tactic `gcongr`, which discharges the same
  monotonicity goal.

## formal-basins-native/source/Erdos1135Predecessor/Tao/Probability/Geom.lean
- Module: Erdos1135Predecessor.Tao.Probability.Geom. Class: F2-RENAME. Pattern: P-SHIM-GEOM.
- Source sha256: 6e36c653360e1f6fbb3abef003e3f2b8698280184f58fda1a1f5c4b6a976728a
- Ported sha256: ba12efb2415b6d7d28127c15f26a98f319b8f6736978c8f50a65ed7433eaa720
- Fix: `ProbabilityTheory.geometricPMF` / `geometricPMFReal` do not exist
  anywhere in this Mathlib pin (the geometric distribution was rewritten
  measure-based). Inserted a compatibility shim in `namespace
  ProbabilityTheory` restoring both with their original signatures and
  definitional behaviour (`geometricPMFReal p n = p * (1 - p) ^ n`;
  `geometricPMF` the PMF of ENNReal.ofReal masses, HasSum proof via
  ENNReal.ofReal_tsum_of_nonneg). The file's own change/defeq steps then
  typecheck unchanged. Two proof repairs inside the file, same PNat
  implicit-transparency quirk as Syracuse.Affine: the map_apply tsum is
  established by a `have h` ascription (not rw), closed by tsum_eq_single,
  with `classical` supplying the Decidable (a = ⟨n + 1, ⋯⟩) instances; the
  successor/predecessor toReal transports close by defeq `exact` on the
  PNat predecessor form.

## formal-periodic-census/provenance/gao/original-source/Reloj.lean
- Module: Reloj. Class: F3-TACTIC. Pattern: P-FUEERA-RW. Third-party
  (Gao, Apache-2.0; disposition D1-d).
- Source sha256: 8559ece03ea35f6a544216ffd1d814cc4e4903c0ae1063aa7c6f9e4ca417e0a0
- Ported sha256: bf39b4c2d1a467ecad2cbac860e7addf7637aa26ecca002d64231f8a87a8c936
- Fixes: media_reloj successor case — `simp only [promedio]`, rewrite by
  the two induction hypotheses, close by `rfl` (the cast gap is defeq-only
  in this pin); sin_progreso fusion / vivo 0 / vivo 1 cases — the failing
  combined simp set replaced by an explicit `interior … = false` side fact
  (by simp [RestoGao.interior]), a `rw [promedio_fuera …]` step, and
  `simp [racha_cadena]`.
