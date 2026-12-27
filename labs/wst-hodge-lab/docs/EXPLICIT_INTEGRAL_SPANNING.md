# Explicit equation-to-integral-span proof package

**Status (2026-12-27).** This is a classical proof candidate for the
middle-degree integral Hodge statement on the Fermat sextic fourfold.
The finite computations below are replayed exactly. We spell out the
published comparison inputs, rather than treat rational Fourier columns
as an integral basis. Independent external review, priority assessment
and full Lean formalization remain outstanding. We make no claim about
the general Hodge conjecture.

## 1. Geometric inputs: actual cycles, not divided classes

Let X be the complex fourfold defined by F=sum(x_i^6) in P^5. All rows
used in the final computation are from actual integral cycles, or signed
integer sums of them. For every seed factorization F=sum(f_i g_i),
the first factors define a complete intersection in P^5. The regular
sequence hypothesis deserves explicit verification for the later
contact and cubic families as well as the original three.

The new complete_intersection_audit.py checks 10 fourfold seed families
and five surface curve seeds. Order the first factors by degree.
In the fourfold cases the first two have disjoint variable supports;
each is either a nonzero linear equation or a quadratic with nonzero
3-by-3 Gram minor. Rank at least three makes a quadric irreducible
over C (a product of linear forms has rank at most two).
In the surface cases there is one such first factor. In all cases the
last polynomial has a nonzero normal form after monic division by the
earlier factors. Since the earlier factors involve disjoint variable
sets and are geometrically integral, the coordinate ring obtained by
imposing them is a domain: their affine varieties form a product of
geometrically integral complex varieties. The nonzero remainder makes
the final factor a nonzerodivisor. The homogeneous ideals are therefore
regular complete intersections of the claimed dimension, with the
fundamental cycle taking its scheme multiplicities. The signed translates
and permutations preserve this property.

For a surface curve with equations q,c in P^3, substitute the base
coordinates into the hyperplane x3=mu*x4 as in
EXPLICIT_DIVISOR_CONSTRUCTION.md. The coordinate ring of that hyperplane
is the original base polynomial ring with one free vertex variable.
The regular sequence q,c remains regular after adjoining that variable.
The linear hyperplane equation followed by q,c is consequently a
regular sequence in P^5. The polynomial factorization verifies inclusion
in X. This proves the requisite purity of the explicit cone and the 37
shift cones directly; no appeal to global projective resolution, Chow
pushforward, or a rational division is needed for this finite case.
The cone itself may be singular at its vertex.

A separate equation review (explicit_equation_review.py) uses SymPy
polynomial division, independent from our coefficient field code, to
reduce the displayed identity by mu^4-mu^2+1 and c0^3-2, and verifies
the quadric rank and cubic remainder. It reconstructs all eight
Jacobian generators on each of the four affine charts from the displayed
equations, compares them with the witness, and independently multiplies
the 152 recorded unit-ideal multiplier terms in F109. Together with
properness of the singular locus over the localized coefficient ring,
this checks the smoothness argument in the earlier note. It is an
independent software replay, not yet Muse's external review.

## 2. Pin the integral Betti comparison

Use the following classical results, with their indicated normalizations:

- Pham's integral generators as presented by Looijenga, Prop. 2.1 and
  Cor. 2.2, [arXiv:1005.1733](https://arxiv.org/abs/1005.1733).
- The explicit linear-cycle intersection formula in Degtyarev–Shimada,
  Thms. 2.1–2.2, [arXiv:1405.4683](https://arxiv.org/abs/1405.4683).
- Villaflor Loyola, [Periods of Complete Intersection Algebraic Cycles,
  arXiv:1812.03964v5](https://arxiv.org/abs/1812.03964), Thm. 1.1,
  Eq. (12), Cor. 8.1. The term "complete intersection type" covers the
  fundamental cycle of a complete intersection, including multiplicity.
- Braun, Fortin, López García and Villaflor, [More on G-flux and general
  Hodge cycles on the Fermat sextic, JHEP 06 (2024) 046](https://doi.org/10.1007/JHEP06(2024)046),
  equations (2.13), (2.27), (2.28), (5.12)–(5.14). Their generation
  formula is especially important for the integral question.

In the affine chart x_5=1, the 5^5 Pham translates labelled by
g in {0,...,4}^5 generate the primitive integral homology, i.e. the
kernel of degree. The long exact homology sequence of the hyperplane
complement identifies the image with the primitive subgroup, integrally.
The degree-one plane P splits the map to Z, and hence these translates
together with P generate all of H_4(X,Z). No integral direct sum with
h^2 is asserted: that would fail precisely at primes dividing 6.
The middle homology is free, by integral Lefschetz and duality.

Let A=H_4(X,Z) intersected with the rational middle Hodge subspace
(using Poincare duality). Its rank is 1752. The homomorphism

    ev: A -> Z^(3126),  z |-> ((z.delta_g)_g, z.P)

is injective by unimodular duality and the preceding generating set.
It is an integral map. Since A is a free abelian group of rank 1752,
A/pA is a vector space of dimension 1752 for every prime p. This is
why computing rank using these evaluations works even at p=2 and p=3:
we need not posit that a rational eigenspace basis reduces modulo p.
The generating set may be redundant; this does not affect the argument.

## 3. Exact residue normalization

Write a_j=e_j+1, with 1<=a_j<=5 and sum a_j=18, and omega_e for
the Griffiths residue represented by x^e Omega/F^3. Let D_Z be the
Jacobian determinant of the ordered (f_1,g_1,f_2,g_2,f_3,g_3),
reduced modulo (x_0^5,...,x_5^5). In the conventions of the cited
cycle-class formula, the ordinary Betti primitive class is represented
by -D_Z/(3*(2*pi*i)^2) in the residue basis. The degree term is
deg(Z) h^2/6, which pairs to zero with each primitive Pham generator.

With zeta=mu^2, the analytic period of omega_e on a translated Pham
cycle is the product of six Gamma factors, six root differences and a
character phase, divided by 4*pi*i*6^5 (the cited equations (2.27)
and (5.12)). Multiplying by the cycle-class normalization gives
-i/(48*6^5) times the Gamma product/pi^3, the root differences and
the phase. The code chooses the negatives of those Pham generators,
which gives +i/(48*6^5). A single overall orientation sign is
immaterial for generation or rank. It is not an arbitrary independent
rescaling of the characters.

Here is the exponent reduction in exact arithmetic. Let n_j count a_j=j,
c0=2^(1/3), s=sqrt(3). Gamma duplication at 1/6 and 1/3 gives

    Gamma(1/6) = c0^2 sqrt(pi) Gamma(1/3)/Gamma(2/3)
    Gamma(5/6) = c0 sqrt(pi) Gamma(2/3)/Gamma(1/3).

The exponents of Gamma(1/3) and Gamma(2/3) both equal
r=n1+n2-n5=-n1+n4+n5, using the middle-degree character equation.
Reflecting that pair gives (2*pi/s)^r; Gamma(1/2)=sqrt(pi).
The total pi exponent is 3. Thus the product divided by pi^3 equals

    c0^(2*n1+n5+3*r) s^(-r)
      = c0^(-n1+4*n5+3*n4) s^(n1-n4-n5).

The code multiplies this by 27 so negative powers of s are reduced
with s^2=3. The period denominator is exactly 27*48*6^5.
period_normalization_audit.py independently derives these exponents
and checks all 1751 characters against the existing coefficient engine.
It also verifies all 7776 labels of the linear plane against the
product of three first differences (Degtyarev–Shimada Thm. 2.2):
the global sign agrees in the chosen convention. This checks both
normalization and phase convention on the linear control. The
general mixed-cycle comparison uses the cited determinant and
Gamma integral theorems, not an extrapolation from linear support.

For the last coordinate, the primitive residue pairing is
- coefficient_[x^4...x^4](D_Z D_P)/6^7, by Cor. 8.1 and
the Fermat Hessian; adding deg(Z)/6 gives the actual z.P.
This is a rational expression that is checked to be an integer for
each actual cycle. It is not the pairing of two projected integral
classes. These formulae identify the computed entries with the
actual integral evaluations, subject to the cited classical results.

## 4. Direct full integral spanning matrix

The new verifier explicit_spanning_replay.py computes the determinant
for the explicit degree-six curve cone, subtracts the 37 signed shift
cone determinants with their actual coefficients, and adds the
hyperplane cycle with the prescribed coefficient. The primitive
polynomial is summed before integration; the resulting degree is 0
and the fixed-plane pairing is -1. Neither the saved target D period
vector, the 54-curve relation, nor a division by three is used.
The 45 orbit words are applied directly to this polynomial by
coordinate automorphisms; the phase includes the differential
factor, and adjacent swaps include the determinant sign. All
45*7776 = 349920 entries agree with the independent label
substitution rule. The plane pairing for each translate is computed
directly too. Reconstruct the 2248 pre-cone rows from the actual seed
descriptors, including h^2, and append the 45 rows.

| Actual full evaluation matrix | Shape | Mod 2 rank | Mod 3 rank |
|---|---:|---:|---:|
| Before the explicit cone | 2248 x 3126 | 1752 | 1707 |
| Explicit cone and translates | 2293 x 3126 | 1752 | 1752 |

The selected full minors have ordered determinant 1 mod 2 and
2 mod 3. Each selected minor is replayed separately in its recorded
row/column order. The witness includes the plane column and the
actual 1752-dimensional full minors rather than only primitive rank.
Only compact descriptor sources and hashes, selected indices and
determinants are stored; no dense matrix is required.

## 5. Instantiate the integral saturation argument

Let L0 be the original full-rank actual-cycle lattice with hyperplane
square, and let L be the subgroup generated by every row of the new
matrix. We have L0 subset L subset A. The initial exact discriminant
certificate gives |disc(L0)|=2^1740*3^2493; the basis hash is verified
against the selected descriptors. Since A has rank 1752 and the
restriction of the pairing is nondegenerate (already nondegenerate
on L0), the determinant change-of-basis identity gives

    disc(L0) = [A:L0]^2 disc(A).

The integral Gram matrix of A has nonzero integral determinant.
Consequently the finite quotient A/L has no prime support outside
{2,3}. In particular no use of the earlier guessed saturation index
or of the saturated-lattice discriminant is necessary here.

For p=2 or 3 the evaluation map reduced mod p factors through A/pA.
The image of L has dimension at least 1752 by the certified minor.
Since A/pA has precisely that dimension, the image of L in A/pA
is all of it (a linear map cannot increase the dimension of its
domain). Thus A=L+pA, or equivalently multiplication by p on
the finite group A/L is surjective. A finite group whose order
is divisible by p cannot have surjective multiplication by p.
Both primes are excluded. It follows that L=A.

This proves the desired *conditional finite-case theorem*: given the
published integral generators, residue cycle-class and period
comparison with the conventions above, the verified exact certificates
imply integral algebraicity of every middle Hodge class on this X.
There is no independent conjectural "divide a cycle by three" step.
The explicit equations even avoid reliance on existence of D via
Lefschetz (1,1) and on the global resolution for this specific example.
Those geometric theorems are still useful for the general transfer
programme and remain Lean research obligations. We invite a fresh
external review of the applicability of the cited results, generator
orientation and coefficient conventions, and the new end-to-end
certificate. We do not claim peer-reviewed acceptance or priority.

## 6. Next formal proof interface

The existing qualified HodgeSaturationClosure establishes the
two-prime closure in an abstract quotient. The next draft,
lean/drafts/HodgeEvaluationRankBridge.lean, isolates the missing
rank-to-lifting step: if the mapped rank of a submodule is at least
the rank of the ambient reduction, then the submodule is the full
reduction. It then obtains L+pA=A from a reduction map with kernel
pA and actual row realizations. It does not assume injectivity of
the reduced evaluation map. This draft is not qualified: the
remote compiler probe has not returned a usable receipt.
The larger formal tasks remain the integral Betti presentation,
cycle-class residue theorem, algebraic scheme complete intersection
and global projective Chow correspondence; matrix minors must be
kernel-checked or supplied via an explicitly audited checker.
No full Lean geometric spanning theorem is asserted.

## Reproduction

    PYTHONPATH=src python src/explicit_equation_review.py witnesses /tmp/review.json
    PYTHONPATH=src python src/complete_intersection_audit.py /tmp/ci.json
    PYTHONPATH=src python src/period_normalization_audit.py /tmp/norm.json
    PYTHONPATH=src python src/explicit_spanning_replay.py witnesses /tmp/spanning.json
    PYTHONPATH=src python -m unittest discover -s tests -p test_final_spanning.py -v

Requires NumPy, SymPy, and g++ with C++17 support. The finite arithmetic
is deterministic. A new independent implementation and an external
review are different levels of evidence; this package supplies the former.
