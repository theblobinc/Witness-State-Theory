# Fermat frontier: degree 168 certificate and quotient routes at 70/110

2026-12-28. This checkpoint follows FERMAT_GEOMETRY_CORRESPONDENCE_CLOSURE
and FERMAT_SEED_K3_RANK_GATE. It supplies an exact short recursive
certificate for the degree-168 seed and independently checks the
arithmetic of two existing online quotient arguments for the exact
70 and 110 seeds. Geometric conclusions are at the paper-proof level,
using standard theorems and the stated quotient arguments, not an
unconditional Lean proof of the Hodge conjecture. No generic Fermat
completeness claim beyond the already recorded census.

## 1. Degree 168: a direct certificate, no K3 required

Target a=(1,25,79,121,127,151). Search in the signed residue lattice
using Hodge surface tuples and standard tuples gave an integer
expression; a finite optimization proposed the following short
positive words (negative lattice coefficients have been replaced by
entrywise complements). The verifier uses only these literal inputs;
does not trust the optimizer or its optimality:

0. (1,85,166,84)
1. (159,75,18,84)
2. (29,113,110,84)
3. (9,65,121,141)
4. (25,81,137,93)
5. (27,83,139,87)
6. (7,31,55,79,103,127,151,119)
7. (2,58,126,150)
8. (161,84,49,42)

All but 6 are length-four Hodge characters, represented by classical
Lefschetz (1,1) divisors. Word 6 is aokiStdOdd(168,7,7) and is the
degree-168 7-standard tuple; gcd(7,168/7)=1 and 7*7 not divisible by
168. Aoki's Theorem 2-1 applies directly.

Combine in order 1,7,8,6,3,2,0,4,5. After every join delete all
complementary pairs, including double occurrences of 84. The replay
checks every intermediate Hodge condition and the full multiset
identity input = output + cancelled pairs. There are 40 input entries,
17 pairs removed, final length 6 and peak join length 14 (dimension
12). This is a finite sequence of actual joinZero and cancelVP
operations, not a signed-vector relaxation. Starting with a genuine
cycle for each factor, the correspondences in the previous note
realize the final character. No geometry of the Kalmár surface is
required. The original rank obstruction remains valid as a separate
restriction on a direct K3 realization, not on this construction.

Independent related literature: rStation paper 180, §6, states that
the same degree-168 tuple differs from a lifted degree-28 Hodge
surface character by standard and linear tuples. Our literal nine-word
certificate is a separate arithmetic replay and does not claim that
the underlying mathematical result is novel.

## 2. Degree 70: reproduce the known weighted toric quotient

Source: lelong_ridge, "Uniruled quotients of Fermat fourfolds: a toric
Fano criterion, a holomorphic-form obstruction, and a census of Hodge
characters up to degree 300", rStation paper 167, Theorem A,B and
Example 3.3 (online research report, not claimed peer-reviewed here).
https://rstation.ai/problems/hodge_conjecture/papers/167

The source targets our exact a=(1,20,24,42,61,62).
Use its exponent matrix A and weights w=(1,2,2,1,2,3), recorded in
the replay. We independently find det A=1400, Aw=10*1,
B=70 A^(-1) integral, AB=BA=70I, B1=7w, and

    a A = (490,210,210,140,210,70).
    (aA/70) B = a.

Therefore the monomial map y=x^B on the dense Fermat torus is a finite
isogeny to the weighted projective torus; on hypersurfaces it maps to
F_A(y)=sum monomials y^(row A)=0 because AB=70I. Its kernel is a
subgroup of the degree-70 diagonal group. The target character is
trivial on that kernel by the last identity. The weighted polynomial
has degree 10 and sum of weights 11, giving the strict negativity
condition in the source's Theorem B. In particular no lift of the
original degree is needed.

Geometric argument being invoked (not a blind smooth Fano assumption):
on the rank-one complete simplicial toric compactification, the
closure Z of the torus hypersurface has K_P+Z anti-ample. The source's
Theorem B uses normalization adjunction with effective different,
general moving complete-intersection curves in the smooth locus of
the normalization, and bend-and-break to obtain a uniruled resolution.
This handles possible singularities; negative degree of the
weighted equation alone is not a smoothness certificate.

A smooth projective uniruled fourfold has algebraic rational (2,2)
classes (Conte--Murre; alternatively dominate by P1 times a smooth
threefold, resolve, and apply hard Lefschetz on the threefold and
Lefschetz (1,1) on blow-up centers). The pure primitive target
character injects on restriction to the open Fermat torus:
the boundary strata have a zero coordinate and the associated
coordinate-scaling subgroups act trivially, so their Gysin terms
contain no all-nonzero character. Finite quotient on the torus
identifies its invariant cohomology with cohomology downstairs
over Q; the weight-four image comes from a smooth projective
compactification. A Hodge class in that image lifts as a Hodge
class by semisimplicity, hence is algebraic upstairs on the
uniruled model. Pull back by the resolved rational map, push to
the Fermat fourfold and project to a. On the open it has nonzero
a-component, hence the projected class is nonzero on the compact
Fermat variety. This is the source's Theorem A transfer mechanism.
Degree 140 follows by the power-map pullback of the exact same seed.

Status: explicit arithmetic checks + matched external paper-level
geometric proof. The nontrivial toric adjunction/bend-and-break and
mixed-Hodge transfer steps have not been kernel-formalized.

Seventh-checkpoint link (2026-12-29): this seed is the Galois
conjugate (unit 37 mod 70) of the degree-35 length-reduction carrier
`B=(10,12,13,53,56,66)`, so this quotient is now the preferred
carrier-specific geometric route for `B` after the Kang fourfold
chain was reclassified as a disputed proof step (see
KANG_TENSOR_FILTRATION_AUDIT.md and DEGREE35_LENGTH_REDUCTION.md).
The orbit identity is Lean-certified
(`degree70_B_galois_orbit_rescue_seed`); the adjunction,
uniruledness, and class-transfer steps above remain the audit
obligations.

Follow-up 8 audit (2026-12-29, DEGREE70_WEIGHTED_QUOTIENT_AUDIT.md):
carrier-specific hypotheses of Theorems A/B are now
machine-verified exactly, `F_A` is reduced and irreducible
(Capelli data), and the cone stratification is complete: `Z` is
not quasismooth — strata {0},{1},{4},{5},{0,5},{1,4} are singular
throughout and {0,1,5} is singular exactly where
`y5^2 + y0^2 y1^2 = 0`; the other 56 supports are smooth. The
normalization/different route is therefore essential, and the
bend-and-break step needs the resolution chosen as an isomorphism
over the smooth locus of the normalization. Remaining external
inputs are itemized in the audit doc; status upgraded to
paper-proof with audited carrier inputs.

## 3. Degree 110: reproduce the known non-diagonal quotient

Source: lelong_ridge, "A Fano S5-quotient of the Fermat fourfold of
degree 110, the exceptional class xi55, and the Hodge conjecture for
Fermat varieties of degree 2^a5^b11^c", rStation paper 180/v2, §§3--5
(online research report, not claimed peer-reviewed).
https://rstation.ai/problems/hodge_conjecture/papers/180

Use a=(1,31,81,91,71,55) from the second degree-110 frontier record.
Let S5 permute the first five coordinates, Lambda be the character
subgroup generated by its orbit. Modulo 10 the orbit is the single
vector (1,1,1,1,1,5). Modulo 11 the first five components are
distinct and every transposition difference is a nonzero multiple
of e_i-e_j, generating the rank-four sum-zero subspace. CRT
separates the factors since 10,11 are coprime. Thus |Lambda|=10*11^4,
|Lambda^perp|=110000, and the semidirect product H with S5 has
order 13200000. The stabilizer of a in S5 is trivial.

A direct description of the invariant cone ring/field is useful.
The mu_11 part of the annihilator scales x5 (modulo scalars);
write W=x5^11. The mu_10 part has defining relation
g0*g1*g2*g3*g4*g5^5=1 and acts on W by g5. The invariant exponents
mod 10 are multiples of (1,1,1,1,1,5). Consequently generators are
s_i=x_i^10 (i=0..4), v=W^10, n=(product x_i)^2,
z=(product x_i)*W^5, with n^5=product s_i and z^2=n v.
On the Fermat hypersurface v=-sum s_i^11. S5 permutes s_i and fixes
n,z. The invariant field is generated by the elementary symmetric
e_i and n,z: the s_i are roots of a common monic quintic, giving
degree at most 120, and the faithful S5 action gives degree 120.
The weighted invariant hypersurface is therefore

    z^2+n P_11(e1,e2,e3,e4,n^5)=0
    in P(1,1,2,3,4,6) with coordinates n,e1,e2,e3,e4,z.

Here P_11 is the eleventh Newton power sum. Its coefficient of e4^2
on n=1 is 11(2e1^3-3e1 e2+e3), and at e1=e2=0,e3=1 it is
11(e4^2+1), as independently verified using integer Newton recursion.
Weights imply degree at most two in e4. Thus over a dense open of
A^3_(e1,e2,e3) the equation is a smooth conic in e4,z (the displayed
specialization has nonzero discriminant), proving uniruledness.
No Fano singularity calculation is needed for this route.

Transfer: for finite quotient pi:X->Y=X/H, rational cohomology of Y
identifies with the invariant cohomology of X (finite-group averaging,
compatible with mixed Hodge structures). Resolve Y and the rational
map from X into the resolution by b:Z'->X and f:Z'->Ytilde. If an
invariant rational Hodge class is pi^*beta, the class mu^*beta on the
uniruled smooth Ytilde is algebraic by Conte--Murre, and
b_*f^*mu^*beta=pi^*beta by degree-one push-pull. The Q-space spanned
over C by all unit/permutation translates of a is of type (2,2).
For a nonzero vector in its a-line, averaging over S5 gives an
invariant vector whose a-projection is the original vector, because
the character stabilizer is trivial. Thus some algebraic rational
class has nonzero a-projection.

The other seed b=(1,24,62,71,81,91) is recovered by the independently
checked literal relation

    a + (24,79,62,55) = b + (31,79) + (55,55)   [multisets].

The four-tuple is a Hodge surface character and the last two
pairs are complementary. Geometric joinZero and cancelVP give b.
This reproduces the source's proof for precisely our two records,
without reliance on disputed general Fermat-fourfold results.

## 4. Remaining work and qualification

Within the eight previously unresolved records through degree 200:
- 168: exact finite proof expression using previously documented
  classical geometric constructors.
- 70 and 140: matched explicit toric quotient argument, degree pullback.
- both 110: matched explicit permutation quotient argument and surface
  exchange.
- three 114: still not independently closed here. Previous exchange
  reduction conditionally relates them to one anchor. Literature
  reports a coniveau/curve-family approach at 114 in Bhattacharjee,
  "On the Hodge conjecture for Fermat varieties",
  https://zenodo.org/records/23401546 . The exact hypotheses,
  family existence and nonzero residues need independent review;
  do not promote that claim simply because it is online.

This leaves one geometric anchor (degree 114) to review in this finite
frontier if the 70/110 paper-level arguments pass independent review.
It is not the general Hodge conjecture and does not establish a
uniform all-degree or all-variety classification. In particular the
general theorem often attributed to Kang is not used. Separate
Kalmár residual and CM-K3 projects remain valid research lanes but
are no longer needed for the 168 seed.

Reproduce: python3 src/fermat_frontier_geometric_rescues.py
The receipt is exact integer/rational arithmetic only.
