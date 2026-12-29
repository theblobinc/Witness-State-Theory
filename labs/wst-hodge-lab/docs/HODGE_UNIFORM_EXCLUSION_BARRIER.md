# Uniform separation, not just nonexistence

The proposed equality 1+x^2=(1+x^2-y)^2 is not contradictory.
For fixed y=5, t=1+x^2 satisfies t^2-11t+25=0; discriminant 21 is
not a rational square, so no rational x. Both real t roots exceed 1,
so real solutions exist: rationals can approach them. With x,y integral,
write u=1+x^2-y; (u-x)(u+x)=1 gives x=0, y=0 or 2.
For a rational-function identity y(x) over C(x), the equation would make
1+x^2 a square, impossible because its zeros at i,-i have odd valuation.
This does not exclude algebraic y(x) on a ramified cover. Rational point
solutions with free x,y arise from u^2-x^2=1 via
u=(r+r^-1)/2, x=(r-r^-1)/2, y=1+x^2-u, r nonzero rational.

A genuine uniform real barrier is 1+x^2+(1+x^2-y)^2 >= 1, with
equality at x=0,y=1. Over complex variables use absolute squares; then
the inequality is real-valued, not holomorphic. This synthetic barrier
does not impose a restriction on arbitrary Hodge classes.

## Actual geometry-derived barrier

On a certified positive definite rational pairing Q, let A be a known
candidate span, v the target, and r its Q-orthogonal residual.
For every w in A (and every w in the kernel of lambda=r^T Q),
  ||v-w||_Q^2 >= ||r||_Q^2,
by Cauchy-Schwarz, since lambda(v-w)=Q(r,r).
The sharp distance for w in A is attained at the orthogonal projection.

For the mixed sextic fourfold from the preceding certificate, take
the span of h^2 and the plane P. Its Gram matrix is [[6,1],[1,21]],
positive definite (principal minors 6 and 125). The exact target P
and candidate line Q h^2 have residual P-h^2/6 and margin
125/6 in squared intersection norm. This excludes all ambient
hyperplane-only approximations to the plane, even over R. Any
geometric candidate proved to pair trivially with that residual is
likewise uniformly separated in a positive pairing domain. This
is not an exclusion of arbitrary algebraic cycles or a resolution of HC.
It gives a sound exact barrier for a restricted search branch.
