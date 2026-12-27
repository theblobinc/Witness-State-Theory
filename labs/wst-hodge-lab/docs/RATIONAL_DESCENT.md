# Rational diagonal projectors, cycle classes and sextic spanning

Scope: explicit rational projectors and independent block Gram replay for
the Fermat sextic fourfold, with a classical geometric reduction resting
on published comparison theorems. The known sextic theorem is not a new
result and this is not a proof in the general case.

## 1. Effective diagonal group and field

Let X: sum x_j^6=0 in P^5_C, smooth. The effective diagonal group is
G=(Z/6)^6 / diagonal(Z/6) = (Z/6)^5, using the representative with
sixth component zero. For a character a in (Z/6)^6 with sum a_j=0,
the eigenvalue at g is zeta^(sum_{j=0}^4 a_j g_j), zeta a primitive
sixth root. Signs depend on whether pushforward or pullback is used;
in what follows use pullback consistently (the inverse action gives
the same rational orbit projector).

The coefficient field L=Q(zeta) is quadratic, with zeta^2-zeta+1=0.
Its Galois action exchanges a and -a. This Galois action is on the
character coefficients of a rational representation, not an assertion
that the seed schemes are defined over Q.

For any a define the L[G] projector by Fourier averaging:

    e_a = (1/7776) sum_{g in G} zeta^(-a.g) g.

On a weight b this is 1 if a=b and zero otherwise, since summing
over the five coordinates factors into six-term geometric sums.
The same identity proves idempotence and orthogonality in L[G]
by faithfulness of the Fourier transform on the regular representation.

For the two-element orbit O={a,-a}, the rational projector is

    E_O = e_a + e_-a
        = (1/7776) sum_g T(a.g) g,
    T(k) = zeta^k + zeta^(-k) = [2,1,-1,-2,-1,1][k mod 6].

For singleton a=(3,3,3,3,3,3) use e_a (not twice e_a), whose
coefficients are ±1/7776. These expressions are explicitly in Q[G].
The code checks all 36 one-coordinate Fourier orthogonality identities,
the sixth-root table, and the rational trace coefficients in exact
algebraic arithmetic; tensor factorization is the proof for G.

## 2. From rational operators to Chow and Betti classes

The three seed schemes were shown to be pure codimension-two
complete intersections in CYCLE_PURITY.md. Let their fundamental
cycles be Z. As usual, CH^2(X)_Q means cycles on the complex variety
with rational coefficients, modulo rational equivalence.
Each g in G is an algebraic automorphism, so pullback acts on CH^2;
coordinate permutations are also algebraic automorphisms.

For a seed (possibly permuted) of degree d, form the rational
primitive cycle z = [Z] - (d/6) h^2 in CH^2(X)_Q, where h is the
hyperplane divisor. Then E_O z is an explicit rational combination
of algebraic cycles, not merely a formal eigenspace vector.
The primitive correction is justified since integral_X h^4=6.
The standard Betti cycle-class map is Q-linear, compatible with
products and automorphism pullback, and sends codimension-two
cycles to rational classes of Hodge type (2,2). Thus

    cl(E_O z) = E_O cl(z).

For a two-element orbit choose a coordinate j among 0..4
for which a_j is not 3. Such a coordinate exists because if all
five were 3 the sixth must also be 3. Let g_j be its unit translate.
Take the two Chow classes E_O z and g_j E_O z.
A singleton uses only E_O z. No averaging over the number field
of definition of Z is needed for rational Betti coefficients;
arithmetic descent of cycles to a Q-model is a different question.

## 3. Exact spanning certificate

By Griffiths' residue decomposition, primitive H^(2,2) has a basis
labelled by nonzero sextic characters with sum 18. Negation takes
sum 18 to 18, so every such weight belongs to a rational orbit.
There are 1751 characters, forming 875 pairs and one singleton.

The complete-intersection residue comparison identifies a seed
cohomology class with its Jacobian-ring polynomial (up to the
specified normalization). It also gives the complementary-monomial
pairing used by the existing lab. With this comparison, E_O z has
support O and nonzero coefficients at both weights in a pair.
The translate multiplies them by zeta^a_j and zeta^-a_j, respectively.
These eigenvalues are distinct. Hence the two vectors span the
two-dimensional weight block after scalar extension.

Independently, write q for the nonzero complementary pairing for
the seed components. The Gram block for a pair is
[[2q,T(a_j)q],[T(a_j)q,2q]], where T(a_j)=±1,
with determinant 3q². A singleton is [q]. Off-block pairings vanish,
since only complementary characters pair nontrivially.
The new Python verifier constructs the two coordinate vectors
directly in the 12-element seed coefficient ring, evaluates each
Gram entry by multiplying and summing their complementary coordinates,
and compares all entries and determinants against the existing ledger.
It also checks disjoint/exhaustive character coverage independently
via sum=18 enumeration. This is a second calculation of each block,
not just a determinant check on the old matrix.

The rational classes are independent because a rational relation
would remain a relation after complex scalar extension.
The primitive rational Hodge space injects into the 1751-dimensional
complex primitive (2,2) space. Thus 1751 independent rational
algebraic classes attain its dimension bound. Add h², orthogonal
to the primitive classes and with square 6, to obtain rank 1752.

This is a classical proof reduction from the cited geometric
comparison and standard cycle-class functoriality, and reconciles
the existing exact certificate with Chow-level constructions.
It does not re-prove Griffiths or the complete-intersection
residue comparison theorem; those dependencies remain explicit
in the Lean formalization. It does not imply an integral basis,
arithmetic descent to Q, or a theorem for all smooth projective varieties.

## 4. Replay and formalization

    PYTHONPATH=src python -m unittest discover -s tests -p test_rational_descent.py -v
    python src/rational_descent.py

The witness is source-hash bound to cycle_certificates.py. Two Lean
candidates are included: HodgeMonicTower (monic quotient free basis,
nonzerodivisor and normalization lemmas) and HodgeRationalFourier
(the finite sixth-root arithmetic). Both require source-bound Lean
qualification. None of the candidate modules formalizes Proj purity,
Chow/Betti functoriality, the full group action or the residue theorem.

Reference: Braun, Fortin, Lopez Garcia & Villaflor Loyola, *More on
G-flux and general hodge cycles on the Fermat sextic*, JHEP 06 (2024)
046, [DOI](https://doi.org/10.1007/JHEP06(2024)046), sections 2 and 3,
especially Theorem 1; cites Shioda's previous rational result.
Mathlib [AdjoinRoot](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/AdjoinRoot.html)
documents the monic quotient power basis.
