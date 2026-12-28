# Dyadic trigamma period anchor upgrade, degrees 6 and 27

The Euler–Maclaurin truncation for S(x)=sum_{j>=0}(x+j)^-2
uses an exact rational bound on the periodic Bernoulli polynomial.
A 300-bit absolute width is proved by outward-rounded dyadic
arithmetic for 29 distinct rational arguments in the two grids.
The 5 previous sextic cells remain valid, and independent truncation
orders and cutoffs overlap. This improves the prior tail audit
without claiming an unavailable full period identity.

From zeta(2)=S(1) and the reflection
S(x)+S(1-x)=pi² csc²(pi x), the odd differences
D_p=S(p/27)-S(1-p/27), gcd(p,27)=1, 1<=p<=13,
together with zeta(2), span all 26 degree-27 grid values over the
algebraic numbers. Lower denominators follow from the trigamma
multiplication identity. For degree 6 the corresponding work-list is
zeta(2) and S(1/3)-S(2/3). For A=S(1/3), B=S(2/3),
A+B=8 zeta(2), S(1/6)=4A-B, S(5/6)=4B-A,
and S(1/2)=3 zeta(2).

The two work-lists have 2 and 10 coordinates respectively.
Reflection sine squares are bounded with an exact rational Taylor
remainder applied to cos(2*pi*x), using pi²=6 zeta(2).
All 31 reconstructed grid cells overlap separate direct 300-bit
Euler–Maclaurin intervals and have absolute width <=2^-300.
The supplied Dirichlet table's predicted counts agree, but no
algebraic linear independence or exact dimension claim is inferred.

The supplied PDF 2612.00240v1 is about the invariant subspace
problem, not the cited period paper. We have the anchor table and
the standard derivative identities, not the complete X27 Belyi
coefficient/normalization chain. Hence the earlier 6.72e-70
residual is **not** yet converted into a certified residual bound.
The discrete census and geometric bridge are independent of this
analytic work.

Replay from the lab root:
```sh
python src/fermat_trigamma_dyadic.py --degrees 6,27 --bits 300 --json-out /tmp/fermat-trigamma-dyadic-6-27.json
python src/fermat_period_anchor_reduction.py --bits 300 --json-out /tmp/fermat-period-anchor-reduction.json
```
