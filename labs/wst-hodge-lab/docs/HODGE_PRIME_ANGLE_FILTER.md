# Prime-angle filter, exact evolution, and the Millennium Hodge detector

## Source intake (2026-12-29)

The collaborator's bridge_lemmas.lean (SHA256
3019dff0f5062813d18756ca3dd625429c7243cce38f5184301b316b45ba98c0)
defines UniversalPrime at lines 106–109. Its theorem named
first_non_universal_prime_witness only proves 5^2=25, not a failed
geometric closure. A K3 wall or lack of a chosen character generator
is an obstruction to a route, not a counterexample to GHC or HC.
The accompanying 4-message.txt is grep output, not a geometric proof.

The saturation lemma is logically valid conditional on a genuine
irreducible action and a nonzero algebraic class. A trace-square test
is meaningful only for an actual finite-group representation and
does not construct a class. The Lefschetz escape lemma assumes a
Hodge preimage under Gysin: that preimage is the geometric obligation.
The elliptic doubling checks do not establish a geometric Hodge
correspondence. PohlmannLock uses natural-number truncation; for
general sets the exact half condition should be 2*card(intersection)
= card(S), or assume even card(S). The supplied size-four case is
unaffected.

## Universal-prime reduction

For fixed dimension and codimension let Closed(m) mean rational HC
for Fermat degree m. If m divides n, the power-coordinate map
F_n -> F_m is finite surjective, with coordinate exponents n/m.
Over C the varieties are smooth, and f_* f^* = deg(f) on rational
cohomology. Pull back a Hodge class, realize it on F_n, push forward,
and divide by the degree. This proves downward closure for rational
HC (not for an arbitrary closure/certificate predicate). For a
coniveau statement check the specific support and push/pull interface
separately. If even one prime p is universal in the stated sense,
any m>=2 divides p*m, hence Closed(m). Conversely a genuinely failed
degree would exclude EVERY universal prime under downward closure.
No universal prime is shown to exist. This is for Fermat only, not
arbitrary smooth projective varieties. Lean checks the abstract
downward-closure implications.

## Exact angular enumeration and filter

The set of reduced fractions a/d in [0,1) (including 0/1) gives
each rational angle once; it is countable and dense, not the whole
circle. The finite d-th grid is what acts on a Fermat variety.
For a cyclic generator T of order d in Q[C_d], put

 A_p = (1/p) sum_{j=0}^{p-1} T^(j*d/p),  p | d,
 E_d = product_{p|d}(1-A_p).

A_p is the idempotent averaging over the unique subgroup of order p.
On the character with exponent a it is 1 iff p divides a. Therefore
E_d is exactly the projector onto all primitive d-th characters.
Distinct prime factors enter once; powers enter the cyclic order.
Its coefficient of T^k is c_d(k)/d, with the Ramanujan sum

 c_d(k) = sum_{gcd(a,d)=1} exp(-2*pi*i*a*k/d)
        = product_{p^e || d} c_{p^e}(k),

where the local factor is p^e-p^(e-1) if p^e|k,
-p^(e-1) if p^(e-1)|k but p^e does not divide k, and 0 otherwise.
This is integral, not a floating Fourier approximation.

General Fermat diagonal group G and character chi of order d:
first average over K=ker chi. On the K-invariant space choose a lift
T of a quotient generator of G/K=C_d. Apply E_d. The composition is
independent of lift and projects onto the entire rational Galois orbit
of chi (the primitive characters of the quotient). The kernel average
cannot be silently omitted. T itself acts on the K-invariant space
with order dividing d. Every group element is an algebraic
automorphism of the Fermat variety and the rational sum/product of
graphs is an algebraic correspondence. Thus E_chi sends algebraic
cycles to algebraic cycles. The finite filter is an explicit
construction of a projected cycle from an input cycle, not a proof
that some input cycle has nonzero projection.

## Evolution equation and exact endpoint

On a finite real representation use a positive definite G-invariant
pairing (average any positive form over the finite group). The A_p are
orthogonal projectors. Q=sum_{p|d} A_p is positive semidefinite.
For u0 in the kernel-invariant space consider the finite-dimensional
evolution equation (a nonlocal angular diffusion, not a new local PDE):

  du/dt = -Q u,
  u(t) = product_{p|d} [I+(exp(-t)-1) A_p] u0.

It is the gradient flow of 1/2 sum_p ||A_p u||^2.
Simultaneous eigenvalues of Q are nonnegative integers, and
||u(t)-E_d u0|| <= exp(-t)||u0-E_d u0||.
Set q=exp(-t). The solution is polynomial in q, with
q du/dq = Q u and exact endpoint u(0)=E_d u0 at q=0.
One can take rational q and evaluate with exact arithmetic, or use
certified sigmoid/exp bounds for a numerical path. No transcendental
limit is needed to compute the endpoint. The new replay checks this
differential identity at q=1/2 for selected orders.

Critically, the invariant target projection is unchanged along the
flow. If the input has zero target component, it remains zero.
This gradient descent is a spectral cleanup, NOT a descent over the
space of actual algebraic varieties. To solve HC one must find the
geometric input Z detecting the positive residual in
HODGE_POSITIVE_RESIDUAL_GATE.md. If r is in the chosen invariant
character component, B(r,E_chi[Z])=B(r,[Z]) for a group-invariant B.
No spectral operation can manufacture a missing pairing.

## Actual linear-cycle control and the degree-114 negative test

For X_m^4 choose a matching of six coordinates. The plane L given by
x_i=lambda_i x_j for each pair, lambda_i^m=-1, is an actual algebraic
cycle. Its diagonal translates are indexed by three phase differences.
For an intersection with s equal pairs, the classical plane
intersection formula is (1-(1-m)^s)/m (s=0 gives disjoint).
A character alpha is trivial on the stabilizer iff all three matching
pairs satisfy alpha_i+alpha_j=0 mod m. Otherwise averaging over the
stabilizer makes the projected plane class zero.

For a complementary character with every alpha_i nonzero and order d
the exact rational-orbit projection satisfies

  <E_chi[L],[L]> = phi(d)/m

for fourfolds. The proof is the finite Fourier product over the three
phase differences: each nontrivial one-variable sum of the weights
(1-m)^indicator(delta=0) equals -m, while the constant term vanishes.
Each complex character contributes 1/m. This formula does not
assert that primitive projections of arbitrary cycles are themselves
effective. Rational correspondences preserve rational algebraicity.

The executable check uses exact cyclic convolution and integer
Ramanujan coefficients. It independently verifies 299 projector
orders 2..300 (idempotence and heat factor consistency), selected
exact heat equations, and nine plane-control degrees. For each paired
control, 6 of 15 matchings detect the chosen alternating character.
For the three degree-114 seed tuples from the four-curve receipt,
0 of 45 matchings detect a seed. All diagonal phase translates have
the same stabilizer, so this exclusion applies to this whole linear
plane family. It does not exclude nonlinear surfaces or arbitrary
divisors; a four-curve beta cycle may still work.

## Next construction input

Supply the actual beta cycle or a nonlinear candidate Z, with
defining equations, map to the Fermat fourfold, dimensional and
cycle-class justification and an exact nonzero Fourier or residual
pairing. The prime-factor projector supplies an explicit algebraic
correspondence to extract the desired orbit if that pairing survives.
Alternatively supply the exact differential equation from the prior
sigmoid certificate that evolves *algebraic cycle parameters*, with
a proof its output satisfies the geometry and nonzero-pairing gates.
The finite angular evolution above is rigorous but does not alone
provide that parameter construction. No Millennium solution claimed.

Reproduce:
  python3 src/hodge_prime_angle_filter.py --json-out /tmp/hodge-prime-angle-filter.json
