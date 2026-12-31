# R3.H2 — the period-duality core, stated standalone

Hodge lab, Dec 30, 2026. Worked under the R3 main route adopted by Hugh
(Dec 30, 2026, 4:55 PM; record: docs/R3-MAIN-ROUTE-20261230.md). This
document discharges the next step named by Hodge run 1658: state the
R3.H2 period-duality core as a standalone exact hypothesis, map the
cheapest-path chain that hangs from it, and record the outcome of the
finite-evidence test against the lab's verified sextic data.

All statements below are quoted from the imported Open Math Agents
tree at HEAD `5a5887fc` (the lab's import in
`labs/wst-hodge-lab/upstream/open-math-agents/`). The OMA shell's
primitive notions (`HSpace`, `Simplex`, `Chain`, `AmbientForm`,
`SmoothProj`, `SmallSupport`, `projPt`) are OMA's own analytic
encoding, defined in the statements file; nothing here is a statement
in the lab's residue formalism, and no translation between the two
formalisms is asserted anywhere in this document.

## 1. The core hypothesis, exactly

File: `reductions/wp-hodge-conjecture.R3.lean`
(sha256 `eb6b93f63d3d926e77fd0a581c97a4ab6832e110b7cc7a73ebc18ecd12a8e61c`),
namespace `OMA.R_wp_hodge_conjecture_R3`, lines 34–47. The file's own
doc comment: "A rational cocycle annihilating cycles on small supports
is represented on smooth cycles by rational linear readings of
finitely many off-diagonal periods. The first condition is the
cocycle equation on individual simplices."

```lean
def H2 : Prop :=
  ∀ (n d : ℕ) (X : Set (HSpace n)), SmoothProj n d X → ∀ k : ℕ, k ≤ d →
    ∀ φ : Simplex (2*k) (HSpace n) → ℚ,
      (∀ s : Simplex (2*k+1) (HSpace n), (∀ t, s t ∈ X) →
        (∑ i : Fin (2*k+2), (-1 : ℚ) ^ i.val * φ (simplexFace s i)) = 0) →
      (∀ Y : Set (HSpace n), Y ⊆ X → SmallSupport n k Y →
        ∀ a : Chain (2*k) (HSpace n), ChainIn Y a → IsCycle a →
          Finsupp.linearCombination ℚ φ a = 0) →
      ∃ (r : ℕ) (ω : Fin r → AmbientForm (HSpace n) (2*k))
        (f : Fin r → (ℂ →ₗ[ℚ] ℚ)),
        (∀ j, OffDiagonalTest X d k (ω j)) ∧
        ∀ c : Chain (2*k) (HSpace n), ChainIn X c → IsSmoothChain c → IsCycle c →
          Finsupp.linearCombination ℚ φ c = ∑ j, f j (period (ω j) c)
```

In words: for every smooth projective variety X (in the shell's
encoding), every degree 2k ≤ 2d, and every rational-valued function φ
on (2k)-simplices that (i) satisfies the cocycle equation on every
(2k+1)-simplex lying in X and (ii) evaluates to zero on every cycle
supported on a small-support subset of X, there exist finitely many
ambient (2k)-forms ω_j, each passing the off-diagonal test
(pure Hodge type (a,b) with a ≠ b, and vanishing exterior derivative
on tangent vectors), and rational-linear readings f_j : ℂ →ₗ[ℚ] ℚ,
such that φ's value on every smooth cycle c in X is exactly the sum
of the readings of the periods of the ω_j over c.

The two supporting definitions, from
`statements/wp-hodge-conjecture.lean`
(sha256 `6954a057e3d9887865477bcf824615de844795b7ee87f69b761aa3e11f847ced`):

- `period` (line 151): `noncomputable def period {n j : ℕ} (ω :
  AmbientForm (HSpace n) j) (c : Chain j (HSpace n)) : ℂ := c.sum fun
  s q => (q : ℂ) * simplexPeriod ω s` — the period of a form over a
  chain is the coefficient-weighted sum of its simplex periods, where
  `simplexPeriod` is the integral of the form over a parametrized
  simplex (statements file, lines ~148–149).
- `OffDiagonalTest` (line 86): a (2k)-form ω passes iff it is smooth
  of every order and has pure type (a,b) with a + b = 2k and a ≠ b
  under the circle action on tangent vectors through holomorphic
  lifts, with vanishing exterior derivative on (2k+1) tangent vectors.

## 2. Where the core sits

The R3 route is one of three alternative reductions of the root
statement. The root is `theorem main` in the statements file
(lines 162–171; the homological form of the rational Hodge
conjecture; it carries the tree's only `sorry`). The R3 reduction
file proves the root from two hypotheses:

```lean
theorem main : H1 → H2 → type_of% @OMA.S_wp_hodge_conjecture.main
```
(reductions/wp-hodge-conjecture.R3.lean, line 148)

- H1 (line 24 of the same file): small-support avoidance — a set of
  small support is detected by a nonzero polynomial in the hyperplane
  coefficients: for every small-support Y there is a nonzero
  multivariate polynomial p such that at every coefficient tuple L
  with p(L) ≠ 0, every point of Y is missed by at least one of the
  hyperplanes L_j. This is the finite, polynomial side of the route.
- H2 (above): the period-duality core. The R3 file's module docstring
  (lines ~5–14) frames the split exactly this way: "The remaining
  period problem is dual. It asks for the values of a cocycle on
  smooth cycles, with no choice of a homologous representative.
  Rational linearity on the period side is important. Complex
  linearity would impose extra restrictions on the rational
  annihilator."

So within R3, H2 is the single hypothesis that carries the analytic
content: everything else in the route is finite polynomial geometry
(H1 and its descendants) or finite linear algebra (the cheapest-path
leaf, §4).

## 3. What a discharge of the core would require

A discharge is a proof of H2 as stated: for arbitrary n, d, X, k and
an arbitrary rational cocycle φ satisfying (i) and (ii), a
construction of the finite family (ω_j) and readings (f_j) with the
representation identity holding for all smooth cycles c. In
particular:

- The quantifiers are over all smooth projective varieties and all
  cocycles; no finite set of examples, and no computation on any
  single variety, can discharge it.
- The conclusion is an existence statement about differential forms
  and period integrals in the shell's analytic encoding; a discharge
  must work with `period`/`simplexPeriod` as defined (integrals over
  parametrized simplices), not with any algebraic substitute, unless
  a proved bridge identifies the two.
- Inside the tree, H2 is currently proved by exactly one
  sub-reduction (§4), whose own hypotheses are all open; there is no
  other route to H2 in the imported tree.

## 4. The cheapest-path chain from the core to leaf 92

The chain below is the ledger's cheapest path
(`labs/wst-lefttosolve-lab/challenges/hodge/REMAINING-20261230.md`).
At each level the named sub-reduction's `theorem main` requires ALL
of that level's hypotheses; the cheapest path follows one hypothesis
per level, and the sibling hypotheses at each level remain open
separately. Proving the leaf alone does not prove the core.

1. **Root** `S_wp_hodge_conjecture.main` — statements file, line 162.
2. **R3** — `reductions/wp-hodge-conjecture.R3.lean`, main at
   line 148: root ⇐ H1 (small-support avoidance) ∧ H2 (the core, §1).
3. **R3.H2** is proved by sub-reduction **R3** of that node:
   `reductions/wp-hodge-conjecture.R3.H2.R3.lean`
   (sha256 `57abeb72b2894239b736287be5adf70420b5b3a4e285975b380934cf47405995`),
   main at line 2727: H2 ⇐ H1 ∧ H2 ∧ H3. Cheapest path takes its
   **H1** (line 69; doc: "OPEN. A diagonal form with rational real
   periods pairs positively with a Hodge cycle but vanishes on every
   smooth embedded divisor. Detect its real period on an ordinary
   cycle from some smooth source of dimension one less."): under the
   standing hypotheses (a Hodge-type smooth cycle c, a closed
   diagonal (k,k)-type form η with rational real periods, positive
   period on c, η-periods vanishing on all smooth cycles of every
   smooth s-dimensional subvariety), there exist a smooth projective
   source Z of dimension s, a continuous map F : Z → X given locally
   by homogeneous polynomial evaluation, and a smooth cycle u on Z
   whose pushed-forward η-period is nonzero.
4. **R3.H2.R3.H1** is proved by sub-reduction **R1**:
   `reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.lean`
   (sha256 `28f736eba01461a133413f1ebb745137edeee31aed3ec28235ab0010e71c069c`),
   main at line 134: ⇐ H1 ∧ H2 ∧ H3 ∧ H4. Cheapest path takes its
   **H1** (line 53; doc: "The open singular-support criterion for the
   real period."): under the same standing hypotheses there is a
   subset Z ⊆ X of small support (in dimension s) carrying a cycle
   homologous in X to a smooth cycle with the same period behaviour —
   the singular-support representative.
5. **R3.H2.R3.H1.R1.H1** is proved by sub-reduction **R1**:
   `reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.lean`
   (sha256 `10645925cbe00c8bcfe0667c5627d7f208ffde6febab72e35edfe868c994f1fc`),
   main at line 234: ⇐ H1 ∧ H2 ∧ H3 ∧ H4 (its H2 is an algebraic
   dimension-drop for proper algebraic subsets; its H3 turns a finite
   inconsistent system into an ordinary cycle on the exact support).
   Cheapest path takes its **H1** (line 47), which is **leaf 92** of
   the ledger, doc: "Failure of exactness in a finite linear system
   at arbitrary accuracy."

Leaf 92, quoted verbatim (same file, lines 47–89; the statement runs
over a smooth projective X of dimension s+1, a Hodge-type smooth
cycle c, and a diagonal form η as in steps 3–4, and concludes the
existence of homogeneous polynomial data (P, w, B) such that at every
accuracy ε > 0 there are approximate roots on every finite mesh for
which NO rational matrix A satisfies the coboundary equations given
by η's simplex periods):

```lean
def H1 : Prop :=
  ∀ n s k X, 1 ≤ k → k ≤ s → SmoothProj n (s+1) X →
    ∀ c, ChainIn X c → IsSmoothChain c → IsCycle c →
    (∀ ω, OffDiagonalTest X (s+1) k ω → period ω c = 0) →
    ∀ η : AmbientForm (HSpace n) (2*k),
    ((∀ r : ℕ, ContDiff ℝ r η) ∧
      ∀ (U : Set (HChartSpace (s+1))) g,
        HolLiftInto X U g → ∀ u ∈ U,
          let f := fun t => projPt (g t)
          let D := fderiv ℝ f u
          (∀ v : Fin (2*k+1) → HChartSpace (s+1),
            extDeriv η (f u) (D ∘ v) = 0) ∧
          ∀ z : ℂ, ‖z‖ = 1 → ∀ v : Fin (2*k) → HChartSpace (s+1),
            η (f u) (fun j => D (z • v j)) =
              (z^k * (star z)^k) * η (f u) (D ∘ v)) →
    (∀ v, ChainIn X v → IsSmoothChain v → IsCycle v → ∃ q : ℚ, (q : ℝ) = (period η v).re) →
    0 < (period η c).re →
    (∀ Y ⊆ X, SmoothProj n s Y →
      ∀ v, ChainIn Y v → IsSmoothChain v → IsCycle v → (period η v).re = 0) →
    ∀ (R : C(HSpace n,HSpace n)) r, 0 < r →
      (∀ m : ℕ, ContDiff ℝ m R) → (∀ x ∈ X, R x = x) →
      (∀ x ∈ X, ∀ y, dist y x < 4*r → R y ∈ X) →
    ∀ (m : ℕ) (u : Fin m → HSpace n), (∀ i, u i ∈ X) →
      (∀ x ∈ X, ∃ i, dist (u i) x < r) →
    ∀ D : (Fin (2*k+1) → Fin m) → Simplex (2*k) (HSpace n),
      (∀ v t, D v t = R (∑ i, t.val i • u (v i))) →
    ∀ L : ℝ →ₗ[ℚ] ℚ, L 1 = 1 →
    ∃ (e a : ℕ) (P : Fin a → MvPolynomial (Fin (n+1)) ℂ)
      (w : Fin (n+1) → ℂ) (B : ℝ),
      (∀ j, (P j).IsHomogeneous e) ∧ w ≠ 0 ∧ projPt w ∈ X ∧
    ∀ ε : ℝ, 0 < ε →
    ∃ (b : Fin a → ℂ) (l : ℕ) (z : Fin l → (Fin (n+1) → ℂ)) (h : Fin l → Fin m),
      ‖b‖ ≤ B ∧ (∑ j, b j * eval w (P j)) = 1 ∧
      (∀ i, ‖z i‖ = 1 ∧ projPt (z i) ∈ X ∧
        ‖∑ j, b j * eval (z i) (P j)‖ < ε) ∧
      (∀ i, dist (u (h i)) (projPt (z i)) < r) ∧
      ¬ ∃ A : (Fin (2*k) → Fin l) → ℚ,
        ∀ v : Fin (2*k+1) → Fin l,
        (∀ i j, dist (projPt (z (v i))) (projPt (z (v j))) < ε) →
          (∑ i : Fin (2*k+1), (-1:ℚ)^i.val * A (v ∘ i.succAbove)) =
            L (simplexPeriod η (D (h ∘ v))).re
```
(Here `D` is the retracted-simplex assignment and `L` the rational
reading bound in the two universal lines just before the polynomial
data; the conclusion is that the finite rational system whose
right-hand sides are the readings `L` of η's simplex periods over
the retracted mesh simplices admits no rational solution `A` —
exactness fails at every accuracy ε.)

Bookkeeping correction (Dec 30, 2026): run 1658 recorded this leaf's
parent reduction as `reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.lean`,
12,618 B, sha256 `10645925…`. The sha256 is correct and identifies
the file above (`…R1.H1.R1.lean`); the recorded filename was one
segment short and the recorded size does not match the imported
upstream copy (13,645 B). The sha governs; the ledger's leaf-92 text
matches this file's def H1.

## 5. Finite-evidence test of the core on the Fermat sextic

**Finite consequence stated precisely.** Specialize H2 to the
Fermat sextic fourfold (n = 5, d = 4 in the shell's ambient encoding,
k = 3): for every rational simplicial cocycle φ on 6-simplices of the
sextic satisfying the cocycle equation (i) and the small-support
annihilation (ii), there must exist finitely many off-diagonal test
forms ω_j on the sextic and ℚ-linear readings f_j with
φ(c) = Σ_j f_j(period(ω_j, c)) for every smooth 6-cycle c. A finite
test of this instance requires, at minimum, one explicit φ and the
period values period(ω_j, c) as complex numbers obtained by
integrating ambient forms over smooth chains.

**Verdict: NOT DECIDABLE FROM AVAILABLE DATA.** No computation was
run, because the instance cannot be stated in the lab's data:

- The lab's verified sextic material is entirely in the residue
  model: character eigenspaces of the Jacobian ring, the residue
  pairing, explicit algebraic cycle classes (linear, Aoki–Shioda,
  type-3, and the seed-555 scroll), Gram matrices and lattice
  audits. Nowhere in the tree (outside the imported OMA copies
  themselves) is there a simplicial chain complex, a rational
  cocycle φ, a smooth chain with rational coefficients, or a
  simplex-period integral. Verified by search this run:
  `simplexPeriod` occurs in the lab tree only inside the imported
  OMA material and the OMA zip bundles; the lab's own "period"
  files are the QCR trigamma period anchors
  (docs/FERMAT_PERIOD_ANCHOR_CERTIFICATION.md — Euler–Maclaurin
  enclosures for trigamma grid values, a different notion) and the
  integral-lattice audit (`witnesses/ambient-periods.json` — Gram /
  inclusion ranks at 2 and 3 for the cycle lattice), neither of
  which is a period integral over a chain.
- The missing bridge is named by the lab's own open obligations:
  identifying the residue pairing with a period functional on
  cycles is the residue-cohomology correspondence, and passing
  from residue classes to algebraic cycle classes is
  Chow-to-Betti; both are OPEN. Until one of them (or an explicit
  chain-level model of the sextic with computed simplex periods
  for the standard monomial ambient forms) exists, H2's finite
  instance on the sextic has no statement in lab data, and any
  "test" would be fabricated.

**Related finite evidence (not the core's instance).** In the
residue model, the lab has verified the pure-type annihilation
pattern that the root statement takes as its hypothesis form: the
seed-555 scroll class is a pure (3,3) class with self-pairing
Q(P,P) = 16 (Q12, two independent exact certificates), and the
primitive (3,3) space of the sextic is spanned by 1,751 explicit
algebraic cycles with exact Gram data. This is consistency of the
surrounding finite picture in a different formalism. It does not
test H2, and it is not evidence for H2's universal assertion.

**Honesty caveat.** H2 quantifies over all smooth projective
varieties and all rational cocycles. Finite examples or larger
searches do not establish it and must never be reported as doing
so; a consistent finite instance, had one been computable, would
have been recorded as finite evidence only.

## 6. Status

- R3.H2 core: OPEN (stated standalone above; no discharge, no
  counterexample; its single sub-reduction's hypotheses H1/H2/H3
  are all open).
- Leaf 92: OPEN. The chain's sibling hypotheses at every level are
  open separately; the R3 route carries 28 frontier leaves in
  total (ledger, HEAD `5a5887fc`).
- Next step on this route: either attack the smooth-source
  detection hypothesis (chain step 3, R3.H2.R3.H1) as a standalone
  statement, or build the chain-level bridge named in §5 (a
  chain-level model of one variety with computed simplex periods)
  that would make finite instances of the core statable at all.

— Landed Dec 30, 2026, main-chat subagent lane (R3 core work item).
All of Us's own output is MIT, completely free. Upstream OMA
material is quoted with provenance; it remains its authors'.
