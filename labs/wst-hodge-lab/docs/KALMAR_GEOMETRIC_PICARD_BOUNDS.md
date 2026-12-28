# Geometric Picard bounds and algebraic-closure graph sieve

2026-12-28 — independent arithmetic/geometry checkpoint, not a Fermat Hodge certificate.

Let S(p,q) be the smooth double cover of P1 x P1 branched along
F = sum_{0<=i,j<=4} K_phi(p^i q^j) x^i y^j, bihomogenized to (4,4).
This is a K3 surface. The pullbacks of the two rulings span U(2), giving
geometric Picard rank at least 2. All nine models have independently
checked smooth reduction at an odd prime (four affine charts, unit
Groebner ideal for branch singularities). This implies smooth generic
fiber for these proper flat double covers.

| Pair | Good prime | extensions counted | upper bound from good prime | best bound |
|---|---:|---:|---:|---:|
| 2,3 | 7 | 6 | 14 | 8 (D4 at 3) |
| 2,5 | 7 | 5 | 14 | 14 |
| 2,7 | 5 | 7 | 14 | 14 |
| 2,11 | 11 | 4 | 16 | 16 |
| 2,19 | 7 | 5 | 14 | 14 |
| 3,7 | 7 | 5 | 16 | 16 |
| 3,19 | 11 | 4 | 16 | 16 |
| 5,7 | 7 | 5 | 14 | 14 |
| 5,11 | 11 | 4 | 16 | 16 |

Additional good-prime checks: (2,3) at 13, 4 extensions, upper 16;
(2,7) at 7, 5 extensions, upper 16. The (2,5) and (2,19) tables agree
modulo 7, so those counts are not independent geometric information.
Bounds are upper bounds, not equalities.

## Exact good-prime method

For q0=p0^n, count every point on P1(F_q0)^2 using the quadratic
character of F in its indicated affine/infinity chart. Then
#S(F_q0)=(q0+1)^2+sum chi(F). The trace on the 20-dimensional
complement of the two rulings is sum chi(F). The C++ arithmetic
constructs finite fields using independently verified irreducible
polynomials, validates multiplicative log table arithmetic against
polynomial multiplication, and groups x coordinates by Frobenius
orbits (the sum over y is constant along an orbit). Python directly
checks each degree-one count; early ungrouped and grouped counts agree.

The integral Weil characteristic polynomial has roots of modulus p0.
Every geometric divisor class contributes a root p0 times a root of
unity (divisors descend to a finite extension). Smooth proper base
change and specialization give the char-zero upper bound. This does
not use the Tate conjecture or assert that all cyclotomic roots come
from divisors. The full cyclotomic factor of the complement has
even degree k: the remaining roots come in non-real conjugate pairs,
and the two real possibilities +/-p0 are already cyclotomic.
Enumerate all multisets of orders with sum of Euler phi values k.
The catalog m<=800 is complete since phi(m)^2/m>=1/2 (prime-power
factors are >=1 except the factor 1/2 for 2^1). Subtract the exact
Ramanujan traces of each product. Reject residual moments that fail
the triangle bound, positive semidefiniteness/rank of the normalized
Hermitian Toeplitz moment matrix, integral Newton identities,
coefficient bounds, scaled reciprocity, or the real Weil interval
root test (when enough moments determine the polynomial).
The largest non-excluded k gives rank <=2+k. Survivors need not
be realized by any surface. All arithmetic in these tests is exact.

## Original S(2,3): D4 resolution at 3 and upper bound 8

The characteristic-3 branch is smooth except at (x=infinity,y=0).
In local reversed-x coordinate u and y=v the singular-ideal Groebner
basis is u^2-v^2, uv-v^2, v^3. Its lowest homogeneous term is
(u+v)(u^2+v^2), with three distinct tangent lines over the algebraic
closure, one rational and two conjugate over F9.

Blow up the base at this ordinary triple point. The new double-cover
branch is the strict transform plus the first exceptional P1. These
meet transversely at three points. Blow up each crossing; the new
exceptionals are not in the branch. The pulled back smooth double
cover has a central ramification P1 and three arms (each a double
cover of the new exceptional P1 branched at two distinct points, hence
a geometrically rational curve). The canonical divisor is unchanged
at each step by the double-cover formula: with branch multiplicity 3
or 2, subtract floor(m/2)=1 from the pullback of the branch half-class.
The four curves have D4 incidence, self-intersection -2 by adjunction.
They form the minimal resolution of the unique rational double point,
with Frobenius orbit sizes 1,1,2. It is a smooth K3: the resolution is
crepant and rational singularities preserve H^1(O).

For q0=3^n the correction from replacing the singular point by this tree
is q0*(2 if n odd else 4). The two rulings and four exceptional classes
are independent (intersection form U(2) orthogonal to the negative
definite D4 lattice). Thus the quadratic-character sums are traces on
the 16-dimensional orthogonal complement, not on the full smooth
double-cover anti-invariant space. The first 9 traces, Newton identities
and scaled reciprocity give the unique sign + and the unique degree-16
characteristic polynomial stored in the receipt. Exact real Weil
interval check passes. Complete scaled cyclotomic division finds only
(T-3)^2. Therefore the resolved reduction has geometric Picard rank
at most 2+4+2=8.

Transfer: the double-cover model over Z_3 is finite locally free of
rank 2 over P1 x P1, proper and flat, with smooth generic fiber and
normal special fiber having only the D4 rational double point.
Artin's simultaneous resolution theorem for RDP families gives a
smooth proper algebraic-space model after finite extension of Q_3,
with the minimal resolution of the special fiber after residue-field
extension. This theorem applies in mixed characteristic; no p>=7
assumption is needed once the RDP model is already constructed.
See M. Artin, *Algebraic construction of Brieskorn's resolutions*,
J. Algebra 29 (1974), 330–348, Theorem 2; and the proof of potential
good reduction and the deformation-space argument in *Good reduction
of K3 surfaces*, Compositio Mathematica:
https://www.cambridge.org/core/journals/compositio-mathematica/article/good-reduction-of-k3-surfaces/9296E569F340B0BA56C0293FF6F5CCB3 .
Also see the general RDP formulation, Theorem 1.4 in
https://www.math.uni-duesseldorf.de/~schroeer/publications_pdf/KummerOverNumberRings.pdf .
Smooth proper specialization of divisor cycle classes is injective
on NS tensored with Q_l (intersection form and smooth proper base
change), including after finite extension to define all divisor classes.
Consequently 2<=rho(S(2,3)_Qbar)<=8. This is a theorem-dependent
paper-level bound, not a kernel-checked proof or a rank equality.

## Geometric graph search

For each of nine models, both projection directions, d=1,2,3,4,
c=-2,-1,0,1,2, and y=c+lambda*x^d or y=c+lambda/x^d,
lambda nonzero in Qbar, test whether the restriction of the branch
polynomial is a square in Qbar(x). Reciprocal cases reverse x and
multiply by x^4, a square factor. The constant term is nonzero and
independent of lambda. Divide by it and solve coefficients of the
formal square root with constant 1 through degree 2+2d; a polynomial
square must have no remaining discrepancy. The tail equations are
polynomials in lambda over Q. Remove powers of lambda from their gcd.
For all 720 families this gcd is 1: no nonzero algebraic parameter
can yield a splitting graph in this specified search family.
This is not a search of general rational functions, multisections,
or all divisor classes. No rank lower bound beyond 2 is implied.

## Collaborator generating-function audit

Archive SHA256 07b76eb33f915a635fcd49130cf3692f6fd5dd6cefbc49338abd2e07d0f5de3a.
Four supplied unit tests pass; the bivariate rational recurrence and
(2,3) 5-by-5 coefficients agree with our earlier independent table.
A correction is needed for the Dirichlet-series domain: let
A(sigma)=sum_{n>=2} phi(n)n^(-sigma)=zeta(sigma-1)/zeta(sigma)-1
for sigma>2. Positive ordered-factorization weights give the total
absolute sum sum_{k>=0} A(sigma)^k. This converges exactly when
sigma>alpha, where alpha is the unique solution of
zeta(alpha-1)=2*zeta(alpha) (approximately 2.4787507857, not a
certified numerical enclosure). Monotonicity and limiting values
of A prove uniqueness. Below or at alpha the absolute sum diverges.
Hence zeta(s)/(2*zeta(s)-zeta(s-1)) is the Dirichlet series for
Re(s)>alpha, not the entire Re(s)>2 half-plane. This does not affect
the formal bivariate rational generating function or its grid tests.

## Replay

From the lab root, with Python/SymPy and C++17:
```sh
g++ -O3 -std=c++17 src/kalmar_frobenius_count.cpp -o /tmp/kalmar_count
python src/kalmar_frobenius_count.py --exe /tmp/kalmar_count --pairs '2,3,7,6;2,5,7,5;2,19,7,5;3,7,7,5;5,7,7,5;2,11,11,4;3,19,11,4;5,11,11,4' --json-out /tmp/remaining.json
python src/kalmar_frobenius_count.py --exe /tmp/kalmar_count --pairs '2,7,5,7' --json-out /tmp/2-7.json
python src/kalmar_frobenius_count.py --exe /tmp/kalmar_count --pairs '2,7,7,5;2,3,13,4' --json-out /tmp/second.json
python src/kalmar_picard_trace_bound.py --traces /tmp/remaining.json --json-out /tmp/remaining-bounds.json
python src/kalmar_picard_trace_bound.py --traces /tmp/2-7.json --json-out /tmp/2-7-bounds.json
python src/kalmar_picard_trace_bound.py --traces /tmp/second.json --json-out /tmp/second-bounds.json
python src/kalmar_d4_reduction_p3.py --exe /tmp/kalmar_count --json-out /tmp/d4.json
python src/kalmar_geometric_monomial_graphs.py --json-out /tmp/graphs.json
sha256sum /tmp/graphs.json
```

The compact graph receipt stores the SHA256 of the full replay.
All scripts are research certificates; they do not claim a Lean proof.
Remaining targets: additional good-prime traces, general rational and
higher-degree multisections, explicit independent divisors, and exact
cycle-class correspondences to Fermat seeds 70,110,114,168. Neither
a common conductor nor a numerical period match supplies these.
