# Replays of the Dec31i–m upstream intakes — verdicts by independent re-execution (Dec 31, 2026)

Work_id: `hodge-dec31i-m-replays-20261231`. Subject: five upstream commits of
https://github.com/PhantasticUniverse/formal-research intaken Dec 31, 2026 as PEER CLAIMS
(docs/OMA_DEC31I_INTAKE.md … OMA_DEC31M_INTAKE.md): Dec31i `6531668e`, Dec31j `1f53b89b`,
Dec31k `ab146fad`, Dec31l `2f800a5c`, Dec31m `6f3578b1`.

Method. The codeload tarball of the final HEAD `6f3578b1eebb5bf9484e6d9d0bed19cc2e2e8fbb`
(9,943,233 bytes; the five commits are consecutive, so this tree contains all five
commits' material in final form) was fetched and extracted on prod3 into the recurrence-share
staging folder `dec31im-replay-20261231/`. Every check script shipped by the five commits was
executed unmodified on prod3 (system Python 3.12, assertions enabled) in its own directory by
our driver `replay_driver.py` (sha256 `b6deaba2…`), with per-script rc, stdout and a line-level
diff against the shipped expected-output file where one exists (receipts: `results.json` in the
staging folder). Parameterized scripts were re-run with their documented arguments
(`results-supp.json`). Lean qualification ran on the fleet image `wst-lean:v4.35.0`
(Lean 4.35.0 / Mathlib 56a00585) on prod3, sources unmodified (receipts: `lean-results.json`,
`lean-audit-tv.json`). No upstream code was copied into this tree as ours; no verdict rests on
upstream say-so. Nothing was computed on prod4 beyond light reads.

Arithmetic classification (by source inspection, all five commits): the entire Fermat-114
script suite (centres/, marked/, detector/, readout/, leaf-92 geometry controls) computes in
exact rational (`fractions.Fraction`), exact sympy, or pure integer arithmetic — no float or
numpy anywhere — with ONE exception by design: `marked/pham_h.py` is an mpmath cross-check at
150 decimal digits. The split-Weil scripts of Dec31m are the sole floating-point family
(complex numpy, SVD/lstsq, tolerance thresholds); see the Dec31m section.

## Verdict table

| Intake | Item | Verdict |
|---|---|---|
| Dec31i | centres exact scripts (check_curves, curve_jets, differential, points, check_scalar) | CONFIRMED EXACTLY — all rc 0, stdout identical line-for-line to shipped checks.txt / curve_jets.txt / differential.txt / points.txt / scalar.txt |
| Dec31i | readout exact scripts (bound, check_theta, mixed_probe, normalize, phase, solve) | CONFIRMED EXACTLY — all rc 0; bound/phase/solve identical to shipped outputs; the assertion-bearing scripts pass their internal checks (their own closing lines scope them as arithmetic controls: "No measured curve data enter", "No independent geometric measurement supplied") |
| Dec31i | Marked cylinder *detection* claim (CYLINDER.md: one marked curve detects the full 54-dimensional first invariant space incl. 36 primitive directions) | PEER CLAIM, unchanged — the scripts confirm the finite arithmetic core exactly (mod-5 Jacobian rank 25 with determinant 4, the infinity inequality over all 1,248 degree profiles, 54 of 54 distinct translated age signatures, mod-229 root checks, synthetic recovery tests); the detection conclusion passes through the paper-level smooth-ambient-cover argument, which no script decides |
| Dec31i | Leaf-92 Lean additions Transport.lean + Variation.lean | QUALIFIED under our fleet toolchain — compile rc 0 (only stdSimplex deprecation warnings, as in Dec31h); all 11 audited theorems (`corners_face`, `from_source`, `push_cycle`, `closed_vertices`, `grouped`, `param_compact`, `param_unique`, `on_param`, `SmoothFamily.smooth`, `SmoothFamily.continuous`, `rational_const`) depend on exactly {propext, Classical.choice, Quot.sound}; sorryAx absent |
| Dec31i | Leaf-92 Lean additions Path.lean + Witness.lean | NOT QUALIFIED — precise obstruction: Path.lean fails to compile under Lean 4.35.0 / Mathlib 56a00585 with two type-mismatch errors, at Path.lean:47:8 (`contDiff_apply`) and Path.lean:48:36 (`ContDiff.smul`), i.e. Mathlib ContDiff API drift against upstream's pinned Lean 4.33.1. Witness.lean imports Path and is blocked behind it. Path.lean's in-file `#print axioms period_move` therefore prints sorryAx in the failed elaboration — an artefact of the failed compile, NOT a source sorry: a package-wide grep confirms zero `sorry` / `admit` / `native_decide` in all 11 modules. Upstream's own verify.py hard-pins "version 4.33.1," and refuses any other toolchain, so it cannot serve as the replay under our pin; our fleet route above is the independent equivalent for the modules that compile |
| Dec31i | Base package (7 Dec31h modules) at this commit | UNCHANGED — sha256 of all seven modules identical to the Dec31h-qualified copies (Assemble `4259c872…`, Bridge `843e42e2…`, Finite `acb7ea73…`, Grid `dbc87ace…`, Prune `afeda168…`, Reductions `fc61379a…`, statements `c41cee81…`); the Dec31h qualification carries over |
| Dec31i | GEOMETRIC.md three-condition equivalence (CycleSamples output ⟺ proper Z with α\|_Z ≠ 0 ⟺ one equation cutting a subset with nontrivial restriction) | PEER CLAIM, paper level — no script decides it; it sharpens the target form of leaf-92 step 2 and supplies nothing by itself |
| Dec31i | leaf-92 geometry controls (plane_control.py, uniform_control.py is Dec31j) | CONFIRMED EXACTLY — plane_control rc 0, output identical to shipped plane_control.txt |
| Dec31j | marked Abel arithmetic: scale.py, census.py, cartier.py, cm_types.py, control.py, radicals.py, sheets.py, transfer.py, secants.py | CONFIRMED EXACTLY — all rc 0 with assertions passing; secants/control/sheets/transfer outputs identical line-for-line to the shipped .txt files |
| Dec31j | audit_scale.py (documented args: fermat-114 root + scale.log) | CONFIRMED EXACTLY — rc 0: "all 18 second-cylinder constants agree" at each of v = 1, 2, 5, in exact Fraction arithmetic |
| Dec31j | gamma5.py (documented args: h.csv + cartier.log) | CONFIRMED EXACTLY — rc 0: "All 18 Gamma expansions and 14 directed Cartier ratios match" (exact Fraction arithmetic; the cartier.log consumed is the shipped log whose producer script cartier.py itself replayed rc 0) |
| Dec31j | pham_h.py (documented arg: h.csv) | CONFIRMED at its own standard — rc 0, 54 tests, max relative discrepancy 2.64e-149 at 150-digit mpmath. This is a high-precision NUMERICAL cross-check of the simultaneous sign convention, not an exact rational certificate; recorded as such, not upgraded |
| Dec31j | h.csv internal check (column 4·√3 / radical H) | Covered by pham_h/scale replays above; the 18 constants are confirmed up to the one common sign at the arithmetic level. The geometric comparisons (THETA) and the conditional reconstruction (RECONSTRUCT.md, precision N at E = 149225040845385611666266849347072) remain PEER CLAIM / CONDITIONAL, exactly as the upstream README scopes them ("The arithmetic checks do not prove the geometric comparisons"; "no reconstructed degree-114 surface equations or independent geometric period measurements in this release") |
| Dec31j | Integral Fermat-114 test (SHEETS.md eight-level test; 36 rotated tests) | CONFIRMED EXACTLY as a test — sheets.py rc 0, output identical to sheets.txt. The test itself is confirmed; the "desired supported example remains open" (upstream's own scope), so nothing is detected by it yet |
| Dec31k | detector/centres arithmetic (check_locus, check_pair, point, local_count, sweep) | CONFIRMED EXACTLY — all rc 0; check_locus / check_pair / local_count / sweep outputs identical line-for-line to the shipped locus.txt / pair.txt / local_count.txt / sweep.txt |
| Dec31k | marked/bridge.py (incl. `--root` regeneration block) | CONFIRMED EXACTLY — rc 0 both ways; with `--root` (the documented optional argument enabling the explicit_aux Jacobian regeneration) the output is the full shipped bridge.txt, including both "Regenerated Jacobian … all 36 translates checked" lines with the same integers (46, 1, −740772) and (13, 0, 493848) |
| Dec31k | **Proper support supplies the leaf-92 CycleSamples antecedent — NEGATIVE CLAIM OF THE INTAKE: CONFIRMED** | See the dedicated section below. Dec31k does NOT supply the antecedent; leaf-92 expectations are unchanged |
| Dec31l | separate.py diagonal separation | CONFIRMED EXACTLY — rc 0 in exact Fraction arithmetic; stdout identical line-for-line to the shipped separate.log, including "114 clean fits, 798 one-error fits, two negative controls passed" and "SEGFAULT exact WASM verifications 0". The script's own closing line scopes it: "calibration controls only, no geometric inputs" — the intake's scoping (calibration controls only, discharges nothing) is confirmed by the replay and by the text itself |
| Dec31m | Split Weil eightfold scripts (verify_eightfold_lci.py, verify_higher_dim_obstructions.py, verify_order2_and_spin.py) | FLOATING-ONLY — see the dedicated section below. No exact certificate exists in this material; the SU(4,4) case remains OPEN by upstream's own statement |

## Dec31k — the CycleSamples antecedent audit (priority item)

The intake recorded that Dec31k's claimed proper support does NOT supply the leaf-92
CycleSamples antecedent. We verified that absence claim on four independent axes:

1. **Textual absence.** A grep over all of Dec31k's material (detector/, centres/COUNTS.md,
   marked/REVERSE.md) finds no occurrence of `CycleSamples`, `simplexPeriod`, or
   explicit-terms data. Across the whole extracted tree, `simplexPeriod` occurs only as a
   symbolic term inside the Lean package (Bridge.lean, Reductions.lean, Transport.lean) —
   no value of it exists anywhere, which is the standing gap GAP-L19-3 from the Dec31h
   qualification record.
2. **What CycleSamples requires** (Dec31h statement audit): a finite list of unit lifts of
   points of X, labels into a finite cover, and rational weights w on ordered vertex tuples
   satisfying mesh locality, the coboundary annihilation identity in w, a rank bound
   certified by a supporting algebraic subset, and a nonzero rational period expressed
   through `simplexPeriod`. Dec31k ships none of: point lists, weights, chain terms, or a
   period value.
3. **What Dec31k actually delivers.** A proper hypersurface section H ⊊ X over ℚ given as a
   *prescription* (LOCUS.md: the first equation is "specified by elimination", only the
   second expanded; F is defined as the primitive generator of an elimination ideal, not
   written out), and a derived signed intersection B·v = 314069271049071064094762745593856·m
   with the multiplier **m ∈ Z\_{>0} unevaluated** — the author's own summary: "We have not
   measured a complete transverse intersection list, evaluated m, or written a homogeneous
   ideal for an individual exceptional surface", and "The universal support theorem required
   by Leaf 92 remains open." At most, this is evidence toward condition (2) of Dec31i's
   GEOMETRIC.md equivalence (a proper Z with α\|_Z ≠ 0), itself a paper-level peer claim —
   one of three equivalent *target forms*, not the CycleSamples data.
4. **Replay scope.** The Dec31k scripts we re-executed exactly (check_locus, check_pair,
   point, local_count, sweep, bridge) verify the finite polynomial/arithmetic tests the
   prescription rests on. They contain no chain-level or period computation, so no replay of
   them could have produced the antecedent either.

Conclusion: the intake's negative claim is CONFIRMED. Dec31k changes no leaf-92 expectation:
explicit_terms still MISSING, no `simplexPeriod` value in hand, leaf 92 step 2 OPEN,
R3.H2 core OPEN, root OPEN.

## Dec31m — exact vs floating separation (priority item)

The three scripts are pure complex-float numpy (requirements.txt: `numpy>=1.24` only):
70×70 complex matrices, `np.linalg.svd` / `np.linalg.lstsq`, and threshold tests at
1e-6 / 1e-9 / 1e-13. There is no `Fraction`, sympy, or integer-exact path anywhere in them.
The "[PASS] Exact weights (1,4,64)" label in verify_eightfold_lci.py refers to the *choice*
of Weil weights, not to exact arithmetic: the pass criterion is a floating residual norm
below 1e-13. Consequently every quantitative claim of this intake — the class
[W8^LCI] = 64H + 64R in the 70-dimensional Λ⁴ basis, the Euler-difference invariant 73,728,
the 3,264 codimension-1 LCI intersections and 4,192 obstruction equations collapsing at
weights (1,4,64) with residuals ~5e-15 to ~2.9e-12 and failing at (1,2,16) — is
FLOATING-ONLY evidence: consistent with the claims, incapable of certifying them exactly,
and NOT upgraded by this replay. Execution account: verify_higher_dim_obstructions.py
completed rc 0 in 4.4 s and verify_order2_and_spin.py rc 0 in 2.6 s on prod3, all checks
[PASS] — with floating pass values on their face (e.g. "S_I err = 9.96e-16",
"ch_2^2 = +0.075", complex zeros printed as 0.00000-0.00000j), confirming the floating
character by execution, not only by inspection. verify_eightfold_lci.py did NOT complete:
after more than 200 CPU-minutes of multithreaded numpy on prod3 (16-direction obstruction
loops over 4,192 equations) it had produced no output and was terminated by us; its
execution is recorded TIMEOUT/incomplete at that budget. The FLOATING-ONLY verdict does not
depend on its completion: it rests on the complete source inspection above (no exact path
exists in the code for an exact certificate to come from) and on the two sibling scripts'
completed floating passes. Receipts: `results-m2.json` in the staging folder. The upstream README's own scope stands
verbatim: "The rational Hodge conjecture on a very general SU(4,4) split Weil abelian
eightfold remains open. Nothing here claims an unconditional proof." This line is not the
Fermat/R3 line: it supplies no CycleSamples antecedent and discharges no standing
obligation.

## Standing state after this replay

- Upgraded by effect: Dec31i centres/readout finite arithmetic (CONFIRMED EXACTLY);
  Dec31i Transport + Variation Lean modules (QUALIFIED, standard axioms only);
  Dec31j marked-Abel arithmetic incl. the 18 constants and 14 Cartier ratios
  (CONFIRMED EXACTLY; sign convention cross-checked numerically at 150 digits);
  Dec31k finite tests (CONFIRMED EXACTLY) together with the CONFIRMED negative on
  CycleSamples supply; Dec31l separation counts (CONFIRMED EXACTLY, controls only).
- Not upgraded: the cylinder detection conclusion, the GEOMETRIC.md equivalence, the
  THETA comparison and conditional reconstruction, Path/Witness Lean (obstruction
  recorded above), and all of Dec31m (FLOATING-ONLY).
- R3.H2 core OPEN; leaf 92 step 2 OPEN; root OPEN. No computational evidence labelled
  proof. Receipts: recurrence-share staging `dec31im-replay-20261231/`
  (results.json, results-supp.json, results-m.json, lean-results.json, lean-audit-tv.json,
  driver logs, inventory.txt; supplementary receipts results-supp.json and results-m2.json).
