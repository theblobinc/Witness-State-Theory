# R3 exact central correction asymptotic and sparse critical-margin gate

2026-12-31 Pacific; independent R3 lane. Classical conditional comparison
theorem plus exact rational finite test. No Lean qualification, no frontier
leaf closure. This advances the numeric part of R3.H2.R1.H3.R2.H1;
the missing geometric defect comparison remains open. It does not claim
that the required margin holds on the transferred host.

## 1. Precise setting

Let Y be a smooth projective variety of even complex dimension d=2t.
Write p,q for the dimensions of total even and odd rational Betti
cohomology V, and b=p+q. In the classical model of H1, h_m is the
dimension of the rational middle Hodge space of Y^m. Regard
W=direct sum_j H^j(Y,Q)(t) as a direct sum of pure Hodge structures;
the rational type (0,0) part of W^tensor m is precisely this middle
Hodge space. The direct sum is semisimple in the category of polarizable
pure Hodge structures with different weights (split weight by weight).

Assume two independent rational middle Tate lines in W, as needed in
the R2 central correction recurrence. Split W=Q(0)^2 + W' in that
category and define u_j to be the dimension of the type (0,0) space of
W'^tensor j, including u_0=1. Then

    h_m = sum_l C(m,l) 2^l u_(m-l),   0 <= u_j <= (b-2)^j,
    c_m = sum_l C(m,l) C(l,floor(l/2)) u_(m-l).

The recurrence determines u_j uniquely, whether or not this geometric
description is used. The two Tate lines must be genuinely independent;
the construction's shell-to-classical comparison is still an obligation.
The residual dimension bound is not asserted for arbitrary artificial
nonnegative recurrence data without this splitting.

## 2. Exact classical lower bound on h_m

Re-use the prior graph-rank lemma (R3-GEOMETRIC-GRAPH-RELATIVE-DEFECT-
20261230.md, sections 2 and 5). For n>=0, actual algebraic permutation
graphs on Y^n x Y^n have rank at least

    b^(2n) / W_n,
    W_n = [z^n] (1-z)^(-(p^2+q^2)) (1+z)^(2pq)
        <= 2^(2pq) C(n+p^2+q^2-1,p^2+q^2-1).

This follows by the exact Koszul-signed trace cycle-index computation
and the Gram matrix trace-squared/rank inequality. Their cycle classes
are middle Hodge classes. For odd m=2n+1, external product with a
nonzero rational middle Tate class gives h_m>=h_(2n). Put
k=p^2+q^2-1. Since C(n+k,k) <= (n+1)^k by counting nondecreasing
k-tuples, for all m>=0 we have

    h_m >= b^m / M_m,   M_m=b*2^(2pq)*(m+1)^k.              (1)

A much better instance-level lower bound may substitute for (1).
The actual total Betti b is held fixed as m varies.

## 3. Exact asymptotic constant

Set r_l=C(l,floor(l/2))/2^l, and define a probability on 0<=l<=m:

    P_m(l)= C(m,l) 2^l u_(m-l) / h_m.
    c_m/h_m = E_m[r_L].

For b>2 put theta=2/b. The residual bound and (1) give pointwise

    P_m(l) <= M_m C(m,l) theta^l (1-theta)^(m-l).          (2)

Hence for every fixed epsilon>0,

    P_m(|L/m - theta| > epsilon)
       <= 2 M_m exp(-2 epsilon^2 m).

The right side tends to zero exponentially, because M_m grows only
polynomially in m. (Use the usual binomial Chernoff/Hoeffding bound,
obtained from its elementary exponential moment.) Multiplicative
Chernoff is also available and preferable when theta is small.

By the central binomial asymptotic (equally for odd and even l),

    sqrt(l) r_l -> sqrt(2/pi).

For 0<epsilon<theta, uniformly on
(theta-epsilon)m <= l <= (theta+epsilon)m, this implies

    sqrt(2/(pi*(theta+epsilon))) <= liminf sqrt(m)r_l
       <= limsup sqrt(m)r_l <= sqrt(2/(pi*(theta-epsilon))).

The complement contributes at most sqrt(m) times its exponentially
small mass since 0<=r_l<=1. Letting epsilon tend to zero proves

    LIMIT  sqrt(m) c_m/h_m = sqrt(b/pi).                   (3)

For b=2, W'=0, so L=m surely and c_m/h_m=r_m; (3) follows directly.
No Mumford-Tate calculation, tensor algebraicity, or effective
asymptotic rank of algebraic classes is needed here.

## 4. Sharpened critical and sparse margin gates

Write d_m=(h_m-2f_m)/h_m, where f_m is the relative defect in the
classical H1 dictionary. The strict H1 inequality is d_m>c_m/h_m.
Equation (3) proves:

    If limsup_(m->infinity) sqrt(m) d_m > sqrt(b/pi),
    then 2 f_m + c_m < h_m for some positive m,
    in fact for arbitrarily large m on the witnessing subsequence.

Equivalently, it suffices that on ANY infinite subsequence (no density
or eventual-for-all-powers requirement)

    f_m/h_m <= 1/2 - (sqrt(b/pi)+delta)/(2 sqrt(m))

for a fixed delta>0. This improves the earlier sufficient exponent
alpha<1/2 and conservative alpha=1/2 constant sqrt((2B-2)/log 2).
The exact constant concerns c_m/h_m, not a proven optimal geometric
defect bound. Equality at the constant alone is inconclusive.

As in the earlier graph-defect dictionary, on an ambient-null transfer
host with b0=rank i_*<b,

    0 <= D_m-f_m <= b0^m,

where D_m=h_m-a_m is full defect. Using (1) the two scaled margins
d_m and (h_m-2D_m)/h_m differ by at most
2 sqrt(m) M_m (b0/b)^m -> 0. Thus the criterion is unchanged when
using full instead of relative defect. This does not require the
all-powers ambient-image algebraicity premise.

If every H1 finite witness fails, the necessary quantitative statement
is limsup sqrt(m)d_m <= sqrt(b/pi), which is strictly more informative
than the earlier obstructions based only on the exponent. This is
conditional on the classical/shell comparison, not an independent
counterexample to H1.

## 5. Finite exact certificate without evaluating the whole correction

For an actual positive m and integers 0<=L<=U<=m, let

    T = min(1, sum_(l<L or l>U) C(m,l)2^l(b-2)^(m-l)/h_m).

This rational number is a certified bound on the mass outside [L,U].
Conventions: 0^0=1, 0^j=0 if j>0. The sequence r_l is nonincreasing
(r_(2n-1)=r_(2n), and r_(2n+1)<r_(2n)). Therefore

    (1-T) r_U <= c_m/h_m <= (1-T) r_L + T.                 (4)

One may substitute any positive certified lower bound for h_m in T.
For the upper bound alone sum just l<L (ignore the upper tail).
All quantities here are integers/rationals. If a certified bound for
d_m exceeds the right side, H1 passes without having to compute all
the u_j. No observed asymptotic slope is called a finite certificate.

Caveat: the generic Gram lower bound (1) has a huge polynomial degree
for the engineered high-Betti-number host, so concentration may start
far beyond feasible powers. In a practical probe use independently
computed h_m or a substantially tighter certified lower bound.
The theorem is a sharper target, not a computational speed promise.

## 6. Conditional invariant-theoretic diagnostic (separate)

Suppose the classical shifted cohomology representation W admits
compatible compact tensor stabilizers H subset G subset U(W_C):
H reconstructs the rational Hodge invariant tensors and G reconstructs
the algebraic tensor span (or a rigorously specified generated
subspace). Assume W is self-dual, faithful, and has a fixed Tate
line. This reconstruction needs separate proof for the algebraic
span on the actual transfer host; it is not implied by formal
polarization.

For a compact Lie group K acting this way, character chi_K is real.
The invariant dimension of W^tensor m is integral_K chi_K(g)^m dg
(Haar probability). The absolute maximum b occurs only at identity:
a trace of modulus b forces all unitary eigenvalues equal, and the
fixed line forces that scalar to be 1. In logarithmic coordinates
near identity,

    chi_K(exp X)=b - ||d rho(X)||_HS^2/2 + O(||X||^3).

The quadratic form is positive definite by faithfulness. On the
compact complement of a neighborhood of identity |chi_K|<b, so the
standard Gaussian scaling X=Z/sqrt(m) gives

    dim (W^tensor m)^K ~ C_K b^m m^(-dim K/2), C_K>0.

Consequently, if dim G>dim H, the corresponding algebraic/Hodge
ratio tends to zero polynomially. If dim G=dim H, H contains the
identity component of G and has finite index r; normalized Haar
measure near identity differs by exactly 1/r. Therefore the ratio
tends to 1/r, and indeed differs from 1/r by an exponentially small
quantity times a fixed polynomial: integrate over the finitely many
cosets outside H where |chi|<=b-epsilon. In particular, index two
cannot supply the positive inverse-square-root margin of section 4
asymptotically, even if it gives an exponentially small surplus above
half. If G=H and the algebraic reconstruction is valid, all these
tensor invariants are algebraic.

This is a potential geometric search diagnostic: prove equality
between known algebraic correspondence stabilizer and Hodge
stabilizer (or detect the precise missing tensor symmetry), rather
than pad known Tate dimensions. For the generated span, a failure
only says that the chosen generators are insufficient. It does NOT
prove all algebraic cycles fail, nor infer a universal obstruction.

The Hodge-side invariant description is standard Mumford-Tate
theory (e.g. Deligne et al., Hodge Cycles on Abelian Varieties,
section 3, https://www.jmilne.org/math/Documents/Deligne82_2003.pdf;
Charles, Math. Z. 300 (2022), Prop. 2.2, semisimplicity/reductivity).
The compatible algebraic-side reconstruction is intentionally an
assumption. None of section 6 is needed for (3) or (4).

## 7. Fleet work and scope

The companion verify_r3_central_correction.py checks exact recurrence,
finite rational interval bounds, and illustrative convergence of the
scaled correction in three tensor models. It is not evidence of the
geometric inequality on Y. Next high-value task: compute or bound
the actual residual algebraic tensor invariants on the transferred
host, or find a sparse sequence whose true defect satisfies section 4.
