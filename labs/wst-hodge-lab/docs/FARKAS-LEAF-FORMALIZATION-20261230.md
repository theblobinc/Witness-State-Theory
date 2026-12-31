# Farkas leaf formalization — prooffinder queue rank 8

Date: December 30, 2026. Lab: wst-hodge-lab. Leaf:
`wp-hodge-conjecture.R2.H3.R1.H2.R1.H1.R1.H1.R1.H3` (hypothesis H3),
prooffinder queue rank 8, reclassified LEAN-DRAFTABLE by the queue-head
probe pass recorded in
`labs/wst-lefttosolve-lab/challenges/hodge/PROOFFINDER-PROBE-RESULTS-20261231.md`.

## The statement as formalized

The leaf says that for all types S and F, all m, all face maps from S to
functions on Fin m with values in F, all sets E of imposed equations, and
all rational functions u on S: if no function φ from F to ℚ solves the
signed face-incidence equations ∑ over h of (−1)^h · φ(face s h) = u s on
the set E, then there is a finitely supported rational function A on S,
supported inside E, whose signed face-incidence combination vanishes
identically while the sum of A s · u s over s is nonzero. This is the
Farkas alternative, equivalently the Fredholm alternative, for finitely
supported rational linear systems.

The module `lean/HodgeFarkasAlternative.lean` formalizes this statement
faithfully, with no strengthening and no weakening. The solution side is
stated with the sign written as the rational power `(−1 : ℚ) ^ (h : ℕ)`,
exactly as the leaf states it. The certificate side is stated in the
equivalent linear-combination form: with `faceRow face s` the finitely
supported signed incidence vector of the equation at s (the function
sending f to the sum of the signs (−1)^h over all h with face s h = f),
the certificate A satisfies `Finsupp.linearCombination ℚ (faceRow face) A = 0`
and `Finsupp.linearCombination ℚ u A ≠ 0`. The module proves the bridging
lemma `linearCombination_faceRow`, which says that applying the
linear combination of face rows to a point φ returns exactly the signed
sum ∑ h, (−1)^h · φ (face s h), and the lemma
`linearCombination_faceRow_eq_zero_iff`, which says that the combined row
vanishes as a finitely supported function if and only if at every f the
signed incidence sum ∑ s ∈ A.support, A s * (faceRow face s) f vanishes,
so the formalized vanishing condition is the leaf's "vanishes identically"
in pointwise form. The pairing `Finsupp.linearCombination ℚ u A` is by
definition the sum ∑ s, A s * u s over the support of A, which is the
leaf's nonzero sum.

Three theorems are proved. The theorem `farkas_dichotomy` proves the full
either/or: for every face map, every imposed-equation set E and every u,
either a solution φ exists on E or a certificate A supported inside E
exists. The theorem `farkas_alternative` is the leaf statement itself,
obtained from the dichotomy by eliminating the solution alternative
against the hypothesis. The theorem `farkas_not_both` proves that the two
alternatives cannot hold simultaneously, by pairing a solution with a
certificate. The module also proves the finite-dimensional matrix form of
the same alternative as Part A: for a matrix A over ℚ and a vector b,
either A *ᵥ x = b is solvable or there is a y with y ᵥ* A = 0 and
y ⬝ᵥ b ≠ 0 (theorem `matrix_farkas`), and the two cannot hold at once
(theorem `matrix_farkas_not_both`).

## What Mathlib supplied

The proof does not reprove the separation principle. Mathlib already
contains the annihilator separation fact
`Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`, which says that a
vector lies in the range of a linear map if and only if every functional
annihilating that range also annihilates the vector; both alternatives
are obtained from this single fact, in Part A directly and in Part B
after the finite-support reduction described below. Mathlib also supplied
the membership characterization `Submodule.mem_dualAnnihilator`, the
`Finsupp.linearCombination` API (including its values on singletons and
its commutation with linear functionals), the supported-submodule API
`Finsupp.supported`, the quotient factorization `Submodule.liftQ` together
with `LinearMap.quotKerEquivRange`, the existence of complements in
vector spaces `Submodule.exists_isCompl`, the projection
`Submodule.projectionOnto`, the basis `Finsupp.basisSingleOne` of finitely
supported function spaces, and the matrix API (`Matrix.mulVecLin`,
`Matrix.mulVec_single_one`, `Matrix.dotProduct_mulVec`, `Matrix.vecMul`).
The imports are narrow: seven Mathlib modules covering exactly these
areas, with no blanket `import Mathlib`.

## What was proved here

The new work in the module is the reduction of the finitely supported
alternative to the separation fact, and the matrix-form corollaries. For
the matrix form, a functional on the finite-dimensional space ι → ℚ is
identified with its coordinate values through the lemma
`dual_apply_eq_sum`, and the certificate is read off coordinatewise. For
the leaf form, the equation system on E is packaged as a single linear
map from the supported submodule `Finsupp.supported ℚ ℚ E` to F →₀ ℚ
sending the basis vector at s to the face row at s; a solution of the
system is the same as a functional on F →₀ ℚ whose composition with this
map reproduces u on the supported submodule. When no solution exists, the
functional u on the supported submodule does not factor through the
system map, the separation fact applied on the quotient produces a
functional on the supported submodule that vanishes on every face row
while pairing nontrivially with u, that functional is extended from the
supported submodule to all of S →₀ ℚ through a complementary projection,
and the certificate is the list of its values on the basis vectors, which
is automatically supported inside E. Every step is checked by the Lean
kernel; there is no `sorry`, no `admit`, and no custom axiom anywhere in
the module.

## Verification

The module was compiled on prod3 in the fleet container
`wst-lean:v4.35.0` (Lean 4.35.0, Mathlib 56a00585) with
`lean -o HodgeFarkasAlternative.olean HodgeFarkasAlternative.lean`,
returning exit code 0 with no errors. The axiom audit, run through
`#print axioms` on all five main theorems (`matrix_farkas`,
`matrix_farkas_not_both`, `farkas_dichotomy`, `farkas_alternative`,
`farkas_not_both`), reports for each exactly the standard axioms
`[propext, Classical.choice, Quot.sound]`; `sorryAx` does not occur. The
module is therefore QUALIFIED under the lab's standard. The landed file
is 13,946 bytes with sha256
`0fba517ef304523c99f16f958e642e2ddd4fa976e11ff62b026385e8ffc9c875`,
identical to the compiled copy. This formalization complements the finite
evidence gathered by the probe pass, which verified the alternative
exhaustively on 244 sampled instances (91 solvable with verified
solutions, 153 unsolvable with verified certificates, zero failures, two
independent exact implementations agreeing); the Lean proof covers the
universal statement itself, which no finite sampling could decide.

## What remains open

Nothing in the formalization is open: the leaf's statement is proved as
stated. What remains open is outside this module. The prooffinder queue
still carries the leaf as an open leaf of the reduction graph, because
discharging it inside the shell's own bookkeeping is a step for the
prooffinder commit lane, which keys on the shell's statement form; this
module is the standalone Lean artifact that the probe pass named as the
leaf's next step, and adopting it into the queue's records is a separate
act. The module also does not touch the geometric content of the Hodge
conjecture: the leaf is a finite-linear-algebra alternative that the
shell's reductions bottom out in, and its proof neither assumes nor
establishes any period, cycle-class, or spanning statement.
