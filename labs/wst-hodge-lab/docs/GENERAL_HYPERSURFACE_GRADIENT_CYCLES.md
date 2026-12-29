# General hypersurface gradient cycles — exact first milestone

Scope: arbitrary nonzero positive-degree homogeneous forms over Q in N+2
variables, N>=1; not restricted to Fermat diagonal symmetry. The engine is
exact but Groebner computation may be expensive. It does not handle arbitrary
projective ideals or general number fields yet.

For F homogeneous, Euler's identity implies projective singularity exactly
when all partial derivatives vanish at a nonzero projective point. A rational
Groebner basis of J=(partial F) whose leading ideal contains a pure power of
each variable (or 1) proves the affine cone of J is supported at the origin
(or empty); this proves smoothness over C. Conversely a positive-dimensional
homogeneous zero locus gives a projective singularity. For d>=2, smoothness
makes the partials a regular sequence; the Hilbert series of R=Q[x]/J is
(1+t+...+t^(d-2))^(N+2). The linear case has zero Jacobian ring.
Griffiths residue identifies the degree (q+1)d-(N+2) piece after extension to C
with H_prim^(N-q,q). These dimensions do not identify the rational Hodge
lattice. Outside middle degree the Lefschetz theorems give ambient classes.

## Explicit mixed cubic fourfold

F=x0^2*x3+x1^2*x4+x2^2*x5+x3^3+x4^3+x5^3+x0*x4*x5.

P=(x3=x4=x5=0) is a closed embedded P^2 over Q. The exact decomposition
F=sum L_i Q_i with L=(x3,x4,x5) is part of the receipt. The normal sequence
0 -> N_(P/X) -> O_P(1)^3 -> O_P(3) -> 0 is exact because X and P are smooth.
The coefficient of h^2 in (1+h)^3/(1+3h) is 3. Hence
[P]^2=3, [P] h^2=1, h^4=3. The primitive rational algebraic class
p=[P]-(1/3)h^2 satisfies p^2=8/3. More generally for a middle P^k
in a smooth degree-d 2k-fold, self-intersection is the coefficient of h^k
in (1+h)^(k+1)/(1+dh), and primitive square subtracts 1/d.

The complete-intersection period formula uses D=det Jac(L0,Q0,L1,Q1,L2,Q2).
It induces the primitive residue pairing up to a nonzero scalar; its exact
Jacobian normal form here is 8*x0*x1*x2. See Movasati and Villaflor Loyola,
*Periods of linear algebraic cycles*, section 7,
https://www.mat.uc.cl/~roberto.villaflor/pdf2/res/PAMQ_14_03_A06.pdf
and Villaflor's complete-intersection period theorem,
https://www.mat.uc.cl/~roberto.villaflor/pdf2/res/Presentacion.pdf#page=44.

For a first-order deformation F+tG the infinitesimal variation of Hodge
structure of this primitive class is detected by G*D modulo J (equivalently
via the perfect socle pairing with the complementary residue piece).
The input and receipt give two exact directions:
* G=x0*x1*x5: vanishes along P; multiplication gives zero. The entire
  smooth part of the family contains P, so its cycle class is a flat Hodge
  class locally around 0, not merely first-order.
* G=x0*x1*x2: multiplication gives 654*x5^6, a nonzero standard monomial
  residue. Thus the parallel-transported class is not Hodge along this
  direction for sufficiently small nonzero parameter. Both families are
  smooth on a Zariski-open parameter neighborhood of 0.

No global Hodge-locus equation or rational Hodge lattice classification is
claimed. The full nonlinear locus and special extra rational classes remain
open. This is a concrete mixed-coefficient test and not a general proof of
the Hodge conjecture.

## Gradient / OMA distinction

The gradient used here is the exact differential of homogeneous F; its
Jacobian ideal certifies projective smoothness, and the equations L define
a global algebraic cycle. No claim that gradient components are first
integrals, or that arbitrary distributions produce algebraic subvarieties.
For a projective P^(k+2) section the restriction must be nonzero to obtain
dimension k+1, and the restricted gradient can certify smoothness. Generic
linear sections give ambient, not arbitrary primitive, classes.

For the OMA R2.H3.R3.H1 obligation, a middle P^k above is not by itself a
Chain(2k+2). A product P^k x P^1 gives a closed dimension-(k+1) cycle in
an appropriate product ambient, but does not by itself furnish the required
family, SmallSupport N (j+1) Y, chain/cochain evaluation or pairing
for the actual universal statement. None of these obligations is discharged
by this calculation. No Lean kernel proof is asserted.

## Reproduce

From the lab root:

    python3 -m unittest discover -s src -p test_hypersurface_jacobian_certificate.py -v
    python3 src/hypersurface_jacobian_certificate.py witnesses/mixed-cubic-fourfold-input.json --json-out witnesses/mixed-cubic-fourfold-certificate.json

Input coefficients are integers or exact rational strings; exponents are
nonnegative integers. The test suite checks mixed cubic, quartic K3,
singular, linear and invalid-input cases. Standard monomial enumeration
is independently checked within a stated size bound; otherwise only the
regular-sequence Hilbert-series computation is performed.
