# Exact sigmoid fold residual, transcendence and geometry realization

2026-12-28. Independent audit of the supplied beta=1 collaborator
scripts sigmoid_fold_certify.py and sigmoid_fold_certify_upper.py.
The reported numerical fold points are genuine for the stated model.
They are not algebraic numbers and do not constitute a Fermat cycle.

## 1. Global scalar elimination

Write w=exp(-x), f=1+4/D, D=1+w+gamma*w^2. A positive-gamma fold
solves G1=x-f=0 and G2=1-f_x=0. In particular x=1+t, 0<t<4,
D=4/t. Eliminate gamma from gamma=(D-1-w)/w^2. The second equation
becomes

    4(w+2(D-1-w))/D^2 = 1
    w=N/t^2, N=-2t^2+8t-4
    H(t)=t^2 exp(-t-1)+2t^2-8t+4=0
    gamma=t^2(t-2)^2/N^2.

Conversely a root t>0 of H has w=N/t^2>0. The recovered gamma is
nonnegative; t=2 is not a root, so it is positive. Substitution
gives D=4/t, G1=G2=0. H(0)=4, H(2)=4 exp(-3)-4<0, and
H(4)=16 exp(-5)+4>0. For t>0,

    H''(t)=4+exp(-t-1)((t-2)^2-2)>2.

Hence strict convexity implies at most two zeros on t>0; the sign
changes give exactly two, both in (0,4). Both folds are nondegenerate:
G1_gamma=t^2*w^2/4>0 and, along the G1=0 curve, G2=H/4. At a fold
gamma'(x)=-G2/G1_gamma=0, so the partial G2_x there is H'/4, nonzero
with signs established by the two roots (and certified numerically).

The provided scripts reproduced both Krawczyk strict inclusion tests
and nondegeneracy signs. They numerically propose a rational inverse-Jacobian preconditioner
and then compute the Krawczyk map using exact rational interval arithmetic.
The printed width of I-CJ is not itself a contraction norm, and the
PSLQ probes and rational denominator cutoff are not impossibility
proofs. The independent scalar certificate avoids those issues:
global uniqueness of each root follows from strict convexity, and
exact Taylor tails plus rational bisection give 30 outward-rounded
decimal places of x, w, gamma, G2_x and G1_gamma. No numerical fitting
or PSLQ is used.

## 2. Exact transcendence obstruction

Hermite-Lindemann: e^a is transcendental for every nonzero algebraic
a (reference: https://encyclopediaofmath.org/wiki/Lindemann_theorem).
If x were algebraic, t=x-1 would be algebraic and N/t^2 algebraic.
But w=exp(-x)=N/t^2 and x>1, a contradiction. Thus x (and t) is
transcendental. If w were algebraic, the nonzero polynomial
(w+2)t^2-8t+4=0 over the algebraic numbers would force t algebraic.
If gamma were algebraic, then
gamma*(-2t^2+8t-4)^2-t^2(t-2)^2=0 likewise forces t algebraic:
the polynomial is nonzero since its constant term is 16 gamma>0.
So all three quantities are transcendental at each fold.
This completely supersedes any finite rational/quadratic exclusion
or PSLQ interpretation of the tiniest root. Transcendental values
can be meaningful analytic witnesses (periods are often such),
but the decimal agreement with exp(-x) is definitional, not a
geometric correspondence or an algebraic relation across systems.

## 3. The finite residual in the Kalmár lane

Keep four separate meanings of residual:

* The recovered canonical witness FERMAT_TOTIENT_RESIDUE_FLUX.md
  proves A(u+v)+m C(u,v)=A(u)+A(v) and the carry cocycle law.
  It has finite Lean-certified balanced units for each of the eight
  frontier records. For u and u+t units the shift law m C(u,t)=A(t)
  is exact; this is a discrete arithmetic identity, not analytic
  monodromy or a Kalmár generating-function identity.
* Formal bivariate recurrence:
  for a fixed prime pair p,q, C=(1-p*x)(1-q*y)/
  [1+(1-2p)x+(1-2q)y+(2pq-1)xy]. The cleared numerator identity
  D*C-(1-p*x)(1-q*y)=0 gives exact coefficient recurrence.
  It is not a Picard-Fuchs equation.
* Geometric period residual: with Laurent P=F/(x^2*y^2),
  Q=1-zP, the numerator of an exact torus derivative is
  2Q D_x A-(2r-1) A D_x Q (and likewise for y). These are exact
  de Rham identities, not fitted residuals. The existing compact
  finite-dimensional quotient has dimension 20 on the nine
  model pencils, leading to an exact scalar operator by a matrix
  inverse/determinant identity; see KALMAR_COMPACT_PICARD_FUCHS_ORDER20.md.
* The sigmoid residual H above is a scalar exponential-polynomial.
  Its finite Taylor bounds prove root enclosures; it is not the same
  as either of the algebraic residuals. A relationship would require
  an explicit transformation with a proved identity and matching
  initial conditions. None is presently established.

There is nevertheless a shared finite differential-algebra framework.
The sigmoid H is an exponential polynomial, hence satisfies the exact
constant-coefficient order-six equation

    D_t^3 (D_t+1)^3 H = 0.

The script verifies this coefficientwise by representing H as
A(t)+exp(-t-1) B(t), where (A,B)=(2t^2-8t+4,t^2).
D acts as (A', B'-B), D+1 as (A'+A,B'). These rules give literal
zero after the indicated six operations, with no residual fitting.
Both degree-two terms are nonzero at their top degrees, so this is
minimal among constant-coefficient annihilators. It is not claimed
minimal over variable rational coefficients. Thus both systems have
exact finite differential certificates; equating their differential
modules is a different assertion not implied by D-finiteness.

The Jacobian/quartic normalization is already handled by the exact
direct reduction and base-field descent in the canonical lab.
The supplied stencil convergence agrees with truncation error but is
not a substitute for the exact operator identity. The actual finite
residual to recover in the PDE lane is a cleared de Rham identity,
not an unexplained nearby real number.

## 4. Geometry Gap

The goal is an independent R(m,alpha) saying that a rational
algebraic cycle on the Fermat variety of dimension len(alpha)-2
has nonzero projection onto the alpha eigenspace after extending
coefficients to Q(zeta_m). The projector must be the genuine
diagonal automorphism group projector; its target is a specified
cohomology theory with a cycle-class map. Equivalently one can use
cyclotomic-coefficient cycles since a nonzero projected component
must occur in some rational cycle. Rational orbit spanning must be
checked by all Galois conjugate projections. Avoid defining R as
IsAlgCert or IsHodge. The signed-profile quotient is not the
individual Fermat eigenspace.

The upstream Lean file was fetched at blob
5f750ac06482e03e5363a1c6ac29f74afa48b5bb:
https://github.com/patrickkelava1994-bot/rationalhodge/blob/main/FermatFourfoldHodge.lean
Its IsAlgCert calculus has 12 constructors. The conditional Lean
draft FermatGeometryRealizationInterface.lean exposes all twelve
as separate assumptions on R. Structural induction would then give
IsAlgCert -> R. No field is discharged in that draft; it has no
sorry or new axiom, but it has not been compiled against upstream.

| Constructor | Geometric realization obligation |
|---|---|
| perm | Actual coordinate permutation acts on nonzero projection. |
| scale | Galois conjugation of coefficients/projectors preserves nonzero realization; not falsely treated as a coordinate automorphism. |
| vp | Zero-dimensional Fermat cycle and nonzero character coefficient. |
| surface | Apply Lefschetz (1,1) to the rational character orbit; identify the projected cycle. |
| zst | Product-of-curves Lefschetz (1,1) and explicit Fermat join correspondence with nonzero projection. |
| aokiOdd | Check Aoki's geometric construction and degree hypotheses, not just Hodge weights. |
| aokiEven | Same independently for even standard elements. |
| joinZero | Actual join correspondence on the product with appropriate codimension and nonzero projection. |
| glueNonzero | Shioda nonzero gluing correspondence with scalar/nonzero pairing verified. |
| cancelVP | Reverse join correspondence, prove nonzero left-inverse effect on the desired eigenspace. |
| descent | Power map between Fermat degrees and pullback of the character coefficient. |
| ascent | Pushforward/averaging and nonzero trace on the correct lower character. |

An abstract proof of an implication conditional on these fields
does not solve Hodge. The immediate Kalmár geometric gate remains
an actual nonzero class in NS(S)^- (for the anti-invariant bridge)
and a projected correspondence with the individual Fermat seeds.
The latest graph obstruction excludes only a particular low-degree
family; seek higher multisections or non-torsion Jacobian sections.

Replay:

    python3 src/sigmoid_fold_residual.py --json-out /tmp/sigmoid-fold-residual.json

JSON records exact rational input intervals and outward decimal
enclosures. The transcendence theorem is a paper-level deduction
from a classical theorem, not a Lean theorem in this checkpoint.
