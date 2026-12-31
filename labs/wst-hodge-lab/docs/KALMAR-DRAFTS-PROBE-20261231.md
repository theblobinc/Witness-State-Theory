# Kalmar drafts — qualification probe

Date: Dec 31, 2026. Work_id: `hodge-kalmar-drafts-probe-20261231`.
Lane: main-chat subagent lane, at Hugh's direction after Patrick Kelava's
Dec 31, 2026 question about whether the Kalmar work had been fed into our
system.

## What this is

A family of peer Lean files carrying the "Kalmar" name (the Kalmár
weighted-totient arithmetic of Patrick Kelava and PhantasticUniverse, from
the rationalhodge / OMA upstream side) has sat in this tree since
Dec 28, 2026 as UNCOMPILED peer drafts. This probe compiles each distinct
Lean file, pristine and unedited, on the fleet image `wst-lean:v4.35.0`
(Lean 4.35.0, Mathlib `56a00585`) on prod3, and axiom-audits every file
that compiles. Qualification bar (the lab's standing one): compile rc 0,
axiom audit showing only the standard axioms {propext, Classical.choice,
Quot.sound}, sorryAx absent, no `sorry`/`admit`/`native_decide` tokens.

Attribution: every file below is PEER material. A QUALIFIED verdict is
our verification that their statements compile and audit clean at our
pin; it is not our authorship, and it does not adopt their geometric
claims (each file's own header is explicit that the arithmetic is not a
cycle construction).

## Inventory (every Kalmar-named Lean file in the tree)

Distinct Lean files (sha256 over the tree copy):

| File | Bytes | sha256 | Location(s) |
|---|---|---|---|
| HodgeKalmarTwistedRecurrence.lean | 7,033 | `95cec1ad…` | lean/drafts/; identical copy in lean/merged/sources/lean/drafts/ |
| HodgeKalmarBoundaryConvolution.lean | 7,373 | `d0f1105f…` | lean/drafts/; identical copy in lean/merged/sources/lean/drafts/ |
| HodgeKalmarPrimeGridCandidate.lean | 2,378 | `b867893a…` | lean/drafts/; identical copy in lean/merged/sources/lean/drafts/ |
| HodgeKalmarPrimeGridTarget.lean | 895 | `0c69acf4…` | lean/drafts/; identical copy in lean/merged/sources/lean/drafts/ |
| KalmarTotientPathCert.lean | 1,290 | `59e8095d…` | lean/imported/rationalhodge/ |
| FermatKalmarRemainderAllDim.lean | 203,440 | `05b242a6…` | lean/imported/rationalhodge/ |

Backup artifacts (not separate drafts; not probed): 
`HodgeKalmarTwistedRecurrence.lean.backup-dev-rpc-4ff8b619…` (1,665 B,
sha `c068e12b…`, a partial early copy of the recurrence file) and
`HodgeKalmarBoundaryConvolution.lean.backup-dev-rpc-c0e2e8cd…` (7,367 B,
sha `d1b584b6…`, a near-final variant of the convolution file).

Non-Lean Kalmar material in the tree (inventoried, outside this probe's
compile scope): `lean/merged/Kalmar.tex` (19,579 B, sha `f9bc6fc8…`) —
the family's paper, "Weighted Kalmár arithmetic, K3 geometry and period
certificates"; a family of `docs/KALMAR_*.md` peer documents (global
inverse proof, divisor bridge gate, conductor rational family, Picard–
Fuchs items, height-six/eight section exclusions, and more); and 37
`src/kalmar_*` / `src/*kalmar*` computational files (the peer session's
own src lane). Today's handwritten nested-radical formula was intaken
separately (docs/INTAKE-KALMAR-NESTED-RADICALS-20261231.md).

Token scan (pristine tree copies): the four drafts and
KalmarTotientPathCert contain ZERO `sorry` / `admit` / `native_decide`
tokens. FermatKalmarRemainderAllDim contains one textual hit, in its own
header comment (line 35: "Zero `sorry`, zero `native_decide`, zero
custom axioms") — a self-description, not a proof token. All six files
open with blanket `import Mathlib` (peer style; the fleet image carries
the full Mathlib, so this compiles as-is).

## Per-file verdicts

### 1. HodgeKalmarTwistedRecurrence.lean — QUALIFIED

Namespace `WST.Hodge.KalmarTwist`. Compile rc 0 (10.2 s, prod3, fleet
image). Axiom audit (audit copy = pristine bytes + appended
`#print axioms`): all six theorems on exactly
{propext, Classical.choice, Quot.sound}; sorryAx absent. (Compile emits
linter/deprecation warnings only — `dif_pos`, `if_neg` deprecations and
unused-variable/simp-arg lints; no errors.)

Content: defines `eval z n`, the twisted totient recurrence
K_z(0) = 0, K_z(1) = 1, K_z(n) = z · Σ_{d|n, d>1} φ(d) · K_z(n/d),
proves its defining recurrence and uniqueness (`eval_recurrence`,
`eval_unique`), and then the z = −1 global inverse theorems:
`eval_neg_one_eq_weight` (eval(−1) is the Dirichlet weight
ζ * (id·μ), the convolution inverse of φ) and
`eval_neg_one_prime_product`: for every positive n,
eval(−1) n = ∏_{p ∈ primeFactors n} (1 − p). Self-contained: no
hypotheses beyond the explicit prime/coprime arguments of individual
lemmas; arithmetic only, as its header states.

### 2. HodgeKalmarBoundaryConvolution.lean — QUALIFIED

Namespace `WST.Hodge.KalmarBoundary`. Compile rc 0 (8.5 s). Axiom audit:
all eight theorems on exactly {propext, Classical.choice, Quot.sound};
sorryAx absent.

Content: the all-orders coefficient identity behind the z = −1 boundary.
For an integer p, `geometricWeight p n` is the coefficient sequence of
(1 − X)/(1 − pX) (1 at n = 0, (p−1)p^{n−1} above), `inverseGeometricCoeff`
that of (1 − pX)/(1 − X) (1 at 0, 1 − p above); `oneConvolution_eq_delta`
proves the two series are exact convolution inverses;
`geometricWeight_eq_totient` identifies the weights with φ(p^n) for
prime p; `totient_product_prime_powers` extends to φ(p^a q^b) for
coprime primes; and the headline `kalmar_boundary_convolution`: for
coprime primes p, q, the actual totient weights of p^a q^b convolve
against the boundary coefficients to 1 in bidegree (0,0) and 0 in every
other bidegree — for ALL bidegrees, not a truncation. Also
`first_five_boundary_coefficients` (the initial coefficients in closed
form). Hypotheses are explicit per theorem (p, q prime, coprime). Its
header states plainly what it does not do: no cycle construction, no
Picard–Fuchs/PDE correspondence, no transport to the unsigned surface.

### 3. HodgeKalmarPrimeGridCandidate.lean — QUALIFIED

Namespace `WST.Hodge.KalmarPrimeGrid`. Compile rc 0 (7.1 s). Axiom
audit: all eight theorems on {propext} only (a subset of the standard
three); sorryAx absent.

Content: the proposed closed-form boundary coefficient on the (p, q)
prime grid: `boundaryFactor p i` = 1 if i = 0 else 1 − p, and
`boundaryCandidate p q i j` = the product of the two factors; the file
proves the candidate's elementary values in all four index cases
(zero/zero, positive/zero, zero/positive, positive/positive) and
`primeGridTarget_iff_explicit`, restating the generic target predicate
in explicit form (by `rfl`). Its header is explicit that it does NOT
claim the recurrence `eval` equals this candidate — that bridge is the
open prime-grid theorem (see file 4).

### 4. HodgeKalmarPrimeGridTarget.lean — QUALIFIED (target definition only)

Namespace `WST.Hodge.KalmarPrimeGrid`. Compile rc 0 (7.4 s). The file
declares NO theorems: it defines the Prop
`signedEvalPrimeGridTarget K p q i j` — K(p^i q^j) equals
(if i = 0 then 1 else 1 − p) · (if j = 0 then 1 else 1 − q) — as the
exact statement to be proved once the univariate-to-bivariate bridge
exists, with the intended instantiation K = eval(−1) recorded in its
closing comment. Nothing is asserted, so there is nothing to audit; it
compiles clean and is recorded here so the target's status is never
mistaken for a result: the prime-grid identity eval(−1)(p^i q^j) =
boundaryCandidate p q i j for coprime primes p, q remains OPEN (it is
the bivariate form of file 1's product formula restricted to
two-prime support, plus the bridge that the one-variable recurrence
respects the grid factorisation).

### 5. KalmarTotientPathCert.lean — QUALIFIED

Namespace `CycleHesse.KalmarTotient`. Compile rc 0 (10.4 s). Axiom
audit: all three theorems on exactly {propext, Classical.choice,
Quot.sound}; sorryAx absent. (`kalmar_totient_weights` is proved by
`decide` — kernel computation; the audit confirms no native_decide
axioms are involved.)

Content: a finite path certificate for the reduction d = 6 → d = 3:
φ(6) = φ(3) = 2 (`kalmar_totient_weights`); the exact rational collapse
(5·D15 + D24)/26 = D24 whenever D15 = 5·D24 (`kalmar_path_d6_to_d3`,
the "Kalmar 2-duplication rule" as a hypothesis, not asserted); and
`kalmar_d3_target_lock_in`, which from an explicit rational interval of
width < 2^−43 around D24 derives 7 < D24 < 7.04 — the interval itself is
a hypothesis of the theorem, so the file certifies the implication, not
the numeric input.

### 6. FermatKalmarRemainderAllDim.lean — QUALIFIED

Namespace `FermatKalmarRemainderAllDim`. Compile rc 0 (161.8 s — the
family's heavy file: 3,282 lines, 203,440 B). Axiom audit: all 63
non-private theorems/lemmas audited — 61 on subsets of
{propext, Classical.choice, Quot.sound} (the headline theorems on
exactly the three), and two (`ts49_valid`, `pivs49_valid`, both proved
by `decide`) depending on NO axioms at all; sorryAx absent from both
the compile and audit outputs. The file's many `private` certificate
lemmas (the s6/s8/s9 seed lists and the row49_*_ok pivot rows, all
`decide`-checked) are internal to its proofs and are covered by the
audit of the public theorems that use them.

Content (per its header and theorem statements): a pivot-remainder
certificate engine for Fermat Hodge characters. `IsHodgeChar m γ` is
the file's own formal character predicate (entries in (0, m), even
length, and the weight-sum identity 2·weightSum = length·m for every
unit t mod m). The engine theorem `pivot_remainder_of_cert`: if the
boolean checker `checkPivotCert m ts D pivots lam mu` returns true,
then in every even dimension, every character γ with IsHodgeChar m γ
satisfies the exact integer locking equations
D·asym(m, γ, a) = Σ_j μ_{a,j}·asym(m, γ, p_j). On top of it:
`SurfaceGlueDerivable m` (vanishing pairs, length-4 surface characters,
Shioda join and glue, permutations) is proved sound and complete for
the named families in ALL even dimensions at m = 6, 8, 9 — and the
file also carries m = 10 and m = 15 (`fermat_10_allDim_surfaceGlue`,
`fermat_15_allDim_surfaceGlue`). At the prime squares: every length-4
Hodge character of X_25² is mirror-symmetric
(`m25_surface_mirror_symm`); the fourfold character [1, 6, 11, 16, 20, 21]
of X_25⁴ is a genuine Hodge character that is provably NOT
SurfaceGlueDerivable (`m25_fourfold_not_surfaceGlueDerivable` — the
file's "innovation-gate jump"); and the all-dimension pivot reductions
`fermat_25_allDim_pivot_remainder` (all 12 mirror asymmetries locked
unimodularly to two pivots) and `fermat_49_allDim_pivot_remainder`
(all 24 asymmetries locked to three pivots), with fourfold join/glue
extensions at 25 and a sixfold join at 49. Scope honesty: the theorems
are about the formal predicate IsHodgeChar and the file's derivability
relation; the identification of that predicate with geometric Hodge
classes on Fermat varieties is the upstream programme's framing, not
something this or any Lean file here proves.

## The family as a whole, against Patrick's description

Patrick's description (relayed Dec 31, 2026) was of modular-prime work:
primes and prime powers as the organising grid, with uncommon prime
factors, yielding a transcendence improvement. The Lean family matches
the modular-prime / prime-grid part of that description exactly: the
recurrence is weighted by φ over divisors; its z = −1 inverse is the
product ∏_{p|n}(1 − p) over DISTINCT prime divisors (so squarefree
support and uncommon prime factors are precisely what the formula sees);
the boundary convolution is an identity on the two-prime grid
p^a q^b; and the Fermat file (verdict above) carries the same
character-grid machinery to Fermat Hodge characters at composite and
prime-square moduli, including the m = 25 and m = 49 pivot-remainder
locks. The "transcendence improvement" itself is NOT in these Lean
files: nothing here states or proves a transcendence statement. The
tex paper (lean/merged/Kalmar.tex) is where the K3-geometry and period
side lives; the Lean files are its arithmetic core, and each says so.

## Typed signatures of the qualified files (for WCAS pickup)

- SIG-KALMAR-RECURRENCE: `eval : ℤ → ℕ → ℤ`; domain all (z, n);
  typed-zero behaviour: eval z 0 = 0 (initial-condition zero, typed as
  the recurrence's base case), eval z 1 = 1; the z = −1 section is the
  Dirichlet inverse of φ: φ * eval(−1) = ε. Bijection data: none —
  it is a convolution inverse, not a bijection.
- SIG-KALMAR-PRODUCT: `eval_neg_one_prime_product`: for n > 0,
  eval(−1) n = ∏_{p ∈ primeFactors n} (1 − p). Depends only on the
  SET of distinct prime divisors (squarefree support); multiplicity
  is invisible to it.
- SIG-KALMAR-BOUNDARY: `kalmar_boundary_convolution`: for primes
  p, q with gcd(p, q) = 1, ∀ i j, Σ_{a≤i, b≤j} φ(p^a q^b) ·
  A_p(i−a) · A_q(j−b) = [i=0]·[j=0], where A_p(0) = 1, A_p(n>0) = 1 − p.
  Typed-zero behaviour: the convolution is the delta at bidegree
  (0,0) — exact cancellation to the typed unit, all other bidegrees
  exact zero.
- SIG-KALMAR-GRID-TARGET (OPEN): `signedEvalPrimeGridTarget`:
  eval(−1)(p^i q^j) = (1 or 1 − p)(1 or 1 − q) by index case —
  stated, defined, NOT proved.
- SIG-KALMAR-TOTIENT-PATH: φ(6) = φ(3) = 2; the d6→d3 collapse
  (5·D15 + D24)/26 = D24 under D15 = 5·D24 (hypothesis-carried).
- SIG-KALMAR-FERMAT-PIVOT: `pivot_remainder_of_cert`: a true boolean
  pivot certificate at modulus m transports to exact integer locking
  equations for every formal Hodge character in every even dimension;
  instantiated at m = 6, 8, 9, 10, 15 (surface-glue completeness) and
  m = 25, 49 (pivot locks; at 25 with a proved non-derivability
  witness, the character [1, 6, 11, 16, 20, 21]). Domain: the formal
  predicate IsHodgeChar; the geometric identification is external.

## What feeding them in still requires

1. These verdicts qualify the files AS THEY STAND in lean/drafts/ and
   lean/imported/rationalhodge/. They remain peer drafts in place; no
   file was moved, edited, or promoted into the lab's own lean/ tree.
2. The prime-grid bridge (file 4's target) is the family's open
   theorem. It is a Lean-provable-shaped statement (the product
   formula of file 1 already gives eval(−1) on two-prime support;
   what is missing is the recorded bridge in the grid's own terms).
   Closing it is a new lane's work, not this probe's.
3. The transcendence claim Patrick described has no Lean or paper
   statement in-tree that we can point at: the tex covers arithmetic,
   K3 geometry and period certificates; if the improvement is a
   specific bound, its statement has to arrive (from Patrick via Hugh,
   or a new upstream commit) before anyone can verify it. The
   handwritten nested-radical intake (Dec 31, 2026) is the only
   arrival so far and its symbols are undefined.
4. WCAS pickup: the signatures above are stated for extraction; the
   closing handoff to the WCAS topic carries them.

## Receipts

Share staging `kalmar-probe-20261231/` on the recurrence share:
`probe_driver.py` (sha `2bd350a5…`), `probe-results.json`, per-file
`<stem>-compile-output.txt` and `<stem>-audit-output.txt`. All compiles
ran on prod3 under podman image `wst-lean:v4.35.0`, driver PID 2668244,
launched Dec 31, 2026. Staged source copies in `kalmar-probe-20261231/src/`
sha-match the tree files byte-for-byte (verified before launch).
