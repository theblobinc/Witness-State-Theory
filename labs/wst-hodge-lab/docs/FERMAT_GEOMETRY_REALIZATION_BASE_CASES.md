# Geometric realization interface: six classical constructor cases

Status: paper-level mathematical reduction; not a Lean formalization of
algebraic geometry. Applies to valid primitive Fermat characters in even
dimension (including dimension zero with primitive reduced cohomology).
The companion Lean draft only states the constructor obligations. No claim
is made that all twelve are satisfied.

## Realization predicate

Let X_m^N be the smooth Fermat hypersurface of degree m >= 2 in P^{N+1}
over C, N=2k. A valid character alpha of the diagonal group
G=(mu_m)^{N+2}/mu_m has N+2 nonzero entries modulo m summing to zero.
Write e_alpha for its Fourier idempotent in Q(zeta_m)[G], with the action
on cohomology consistently chosen as pushforward. Each such primitive
character eigenspace is one-dimensional. Define Realizes(m,alpha) to mean
that alpha is a valid Hodge character and there exists a rational
algebraic k-cycle Z on X with e_alpha cl(Z) != 0. In dimension zero use
the reduced degree-zero part; the nontrivial idempotents automatically
kill the constant class.

This is not merely the existence of a formal cycle symbol. The projection
must be nonzero in actual cohomology. The one-dimensionality and Hodge
character test are the classical Fermat eigenspace description, not
proved in the Lean draft.

## Explicit complementary-pair cycles (vp and paired base cases)

Suppose alpha=(a_0,-a_0,...,a_k,-a_k) modulo m, with every a_j nonzero.
Take eta^m=-1, a primitive mth root zeta, and v in (Z/m)^{k+1}. The
linear subspace L_v of X is given by

    x_{2j} = eta zeta^{v_j} x_{2j+1}, j=0,...,k.

These are genuine P^k cycles defined over Q(eta,zeta).
Let s be the number of zero entries of v. For s=0, L_0 and L_v are
disjoint. For s>=1 their intersection is W=P^{s-1}, clean because
the tangent spaces of these linear subspaces intersect in T_W.

Compute the intersection degree using the excess intersection formula:
the normal bundle of L_0 in X restricted to W has Chern class
(1+h)^{k+1}/(1+mh) from the smooth hypersurface normal sequence.
The normal bundle of W in L_v has Chern class (1+h)^{k-s+1}.
Consequently the excess bundle has Chern class (1+h)^s/(1+mh) and
rank s-1. Its top Chern number gives

    I(v) = (1-(1-m)^s)/m.

This also gives zero for s=0 and handles self-intersection s=k+1.
In dimension zero the same expression just counts whether the points
coincide.

The subgroup scaling the even coordinates represents the quotient by
the pairwise simultaneous scalings that stabilize L_0. The character
alpha is trivial on that stabilizer. Hence the full Fourier projection
of cl(L_0) is the average over v, weighted by
zeta^{-sum_j a_j v_j}/m^{k+1}. Pair it with cl(L_0). Constant terms in
I(v) vanish under this Fourier sum because a_j != 0. The other term
factorizes:

    sum_{v_j} zeta^{-a_j v_j} (1-m 1_{v_j=0}) = -m.

Thus

    < e_alpha cl(L_0), cl(L_0) > = (-1)^k/m != 0.

This proves a nonzero projection, not just a dimension count. A
different convention for the diagonal action inverts the character
but leaves the calculation unchanged. In particular vp is realized
by a point on a zero-dimensional Fermat hypersurface. The calculation
also covers all fully complementary-paired characters in higher even
dimension. It does not prove joinZero for arbitrary realized inputs.

## Permutation and unit scaling

A coordinate permutation is an algebraic automorphism of X, inducing the
corresponding permutation of character projections. Push/pull of the
realizing algebraic cycle preserves nonvanishing. For the scale
constructor use Galois, not a purported coordinate automorphism:
the class of a rational algebraic cycle lies in rational Betti
cohomology and the automorphism zeta -> zeta^t for gcd(t,m)=1 takes
e_alpha cl(Z) to e_{t alpha} cl(Z). Nonzero is preserved. The Hodge
character condition is stable under all units by its definition.

## Surface

For a valid length-four Hodge character, its entire unit orbit is of
type (1,1). The sum of those Fourier idempotents is rational and its
image is a nonzero rational Hodge subspace. The Lefschetz (1,1) theorem
represents its rational classes by rational divisor classes. Some
such class has nonzero alpha component: otherwise the same would be
true after complexification, contradicting the existence of the
alpha eigenspace. This proves surface at the classical mathematical
level. It is an existence argument over C, not an explicit number-field
divisor or a Picard-rank computation for the four frontier seeds.

## Degree changes (upstream descent and ascent)

For m=dn with d>0 and n>=2, the coordinate-power morphism

    pi: X_m^N -> X_n^N, [x_i] -> [x_i^d]

is finite of degree d^{N+1} (count the relative coordinate roots at a
generic point). It is equivariant for the diagonal groups via the
dth-power map. Pullback sends the alpha line at degree n into the
d alpha line at degree m. The push-pull identity
pi_* pi^*=deg(pi) id makes the pullback nonzero. Since both primitive
lines have dimension one, this is an isomorphism onto the upper
character line and pushforward is nonzero on that line.

Thus an actual realizing cycle downstairs pulls back to a realizing
cycle upstairs, and conversely the pushforward of any realizing cycle
upstairs has nonzero alpha projection downstairs. This follows from
equivariance (including the Fourier projector compatibility), not
from a cancellation of formal tuples. Pullback of cycles is defined
by the usual smooth-variety intersection theory; alternatively pi is
finite flat since the source and target are smooth of equal dimension.
For N=0 this is a finite map of reduced point schemes and the same
trace identity applies. These are the upstream constructors named
descent (pullback) and ascent (pushforward).

## Obligation ledger

| Constructor | Status |
|---|---|
| perm | Classical geometric argument above |
| scale | Classical Galois argument above |
| vp | Explicit linear cycle and nonzero intersection pairing |
| surface | Lefschetz (1,1), existence only |
| descent | Explicit power map and pullback |
| ascent | Explicit power map and pushforward |
| zst | Not discharged here |
| aokiOdd | Not discharged here |
| aokiEven | Not discharged here |
| joinZero | Not discharged in general here |
| glueNonzero | Not discharged here |
| cancelVP | Not discharged here |

Next: construct the precise rational correspondences for the
nonzero-gluing and cancellation rules (not merely formal convolution).
Check resolution loci, dimensions, cycle pull/push maps and nonzero
character projections. Use classical Shioda/Katsura and Aoki results
only with explicitly matched hypotheses. Do not mark a frontier seed
realized until such a correspondence or an actual cycle with a
nonzero projection is demonstrated. The finite sigmoid residual and
its differential annihilator in the companion note are not such a
geometric correspondence.
