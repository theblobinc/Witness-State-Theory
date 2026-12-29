# R3.H1: generic avoidance via a homogeneous Macaulay minor

Status: **classical mathematical proof** of
`OMA.R_wp_hodge_conjecture_R3.H1` as stated in the supplied Dec 29
reduction. Not yet a kernel-verified Lean proof of the entire statement.
This is a support-geometry lemma, not the Hodge conjecture.

## Proof

Fix n,k and a SmallSupport Y. By the definition of ProjAlg in the
uploaded root statement, Y is the projectivization of a homogeneous
system of equations F (possibly infinite). By SmallSupport choose
a matrix L0 of k+1 linear forms with no common projective point of Y.

In the polynomial ring C[X_0,...,X_n], let I be the ideal generated
by F and the specialized linear forms L0_j(X). Its affine common
zero locus is contained in {0}: otherwise the nonzero vector z
and the definition of ProjAlg give projPt(z) in Y, and all L0_j(z)
vanish, contradicting SmallSupport. This applies also to empty Y.

Hilbert's Nullstellensatz implies X_i belongs to radical(I) for
each i, hence X_i^(r_i) belongs to I for some positive integer r_i.
Each ideal membership uses finitely many generators; their finite
union consists of homogeneous F_1,...,F_s and the fixed linear forms.
Zero equations may be omitted. Nonzero constant equations, if
present, cause no difficulty.

Choose D=1+sum_i(r_i-1). Every degree-D monomial X^a has some
a_i >= r_i, so belongs to that finite homogeneous ideal. Taking
the homogeneous degree-D part of the ideal membership identities
expresses each degree-D monomial as a C-linear combination of
the monomial multiples

    X^b F_l,     |b| = D-deg(F_l),
    X^b L0_j,    |b| = D-1.

Generators with degree greater than D are omitted. These finitely
many columns therefore span the vector space of all degree-D forms.

Now replace L0 by symbolic matrix entries T_{ji}. Form the
rectangular Macaulay coefficient matrix M(T) of the same columns
in the degree-D monomial basis. The F_l columns are constant;
each linear-form column is linear in T. At T=L0 the rank is the
full number of rows. Select a square full-rank minor and define
p(T) to be its determinant. It is an element of
MvPolynomial (Fin(k+1) × Fin(n+1)) C and p(L0) ≠ 0, so p ≠ 0.

For any L with p(L) ≠ 0, the selected columns span all degree-D
forms over C. If z ≠ 0 represents a point of Y and all L_j(z)=0,
all column forms vanish at z and therefore every degree-D monomial
vanishes at z. In particular X_i^D(z)=0 for every i, hence z=0,
a contradiction. This is exactly the required generic-avoidance
conclusion of R3.H1.

No assertion about the existence of a Hodge cycle is used. The
proof uses classical affine Nullstellensatz, homogeneous components,
finite-dimensional linear algebra, and the polynomial determinant.

## Lean implementation route

The pinned Mathlib contains
`MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`
in `Mathlib/RingTheory/Nullstellensatz.lean`.
The remaining formal tasks are ideal-membership support finiteness,
homogeneous degree extraction, finite monomial basis coordinates,
and construction/evaluation of the determinant polynomial. No
global HC hypothesis is needed for this branch. The source root
`S_wp_hodge_conjecture.main` still has a sorry; this proof of H1
does not cure root or other conditional hypotheses.

## Exact certificate implementation

`src/oma_generic_avoidance.py` takes a rational homogeneous system,
a candidate matrix L0 and D. It enumerates degree-D monomial
coordinates, constructs the matrix specialized at L0, selects a
full-rank minor by rational elimination, and computes its exact
nonzero determinant. The selected generator and multiplier labels
specify the symbolic minor without expanding its polynomial.

Controls: a conic, two points, and empty support give determinants
-1, -1, and 1; a nonavoiding line at the chosen matrix has no
full-rank minor at D=3. A failed finite degree test is not a proof
of nonavoidance in general. The finite script is not the proof of
the universal Nullstellensatz step.

Replay:

    python3 src/oma_generic_avoidance.py --json-out /tmp/oma-avoidance.json
    cmp /tmp/oma-avoidance.json witnesses/oma-generic-avoidance.json

This leaves the cohomological separation/period comparison and
actual algebraic support obligations distinct from this classical
genericity lemma.
