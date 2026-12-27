# Discrete all-order Hurwitz enclosure

For integer m≥1 and y>0 let t(y)=y^(-m-1), U(y)=1/(m y^m)+1/(2 y^(m+1))+(m+1)/(12 y^(m+2)), W(y)=(m+1)(m+2)(m+3)/(720 y^(m+4)), L=U-W.

We prove L(y)-L(y+1) ≤ t(y) ≤ U(y)-U(y+1) with **nonnegative polynomial coefficients** instead of integration. Clearing the positive denominator 12m y^(m+2)(y+1)^(m+2) in the upper step yields

    P(y)=(12y²-6my+m(m+1))(y+1)^(m+2)
         -(12(y+1)²+6m(y+1)+m(m+1))y^(m+2).

For 0≤j≤m+1, its jth coefficient is

    binom(m+2,j)(j-m)(j-m-1)(m+3)(m+4) / ((m+3-j)(m+4-j)).

This follows by binomial ratios; all coefficients are nonnegative. The high coefficients j=m+2,m+3,m+4 cancel directly by binomial symmetry.

Clearing 720m y^(m+4)(y+1)^(m+4) in t(y)-L(y)+L(y+1), writing d=m(m+1)(m+2)(m+3), yields

    Q(y)=(-720y⁴+360my³-60m(m+1)y²+d)(y+1)^(m+4)
         +(720(y+1)⁴+360m(y+1)³+60m(m+1)(y+1)²-d)y^(m+4).

For 0≤j≤m+3, put k=m+1-j and D=(m+5-j)(m+6-j)(m+7-j)(m+8-j). The coefficient is

    binom(m+4,j)(m+5)(m+6)(j-m-3)(j-m-2) T(m,k) / D

where T=(m-8)(m+3)k²+(19m²+25m+24)k+60m(m+1). The coefficients at j=m+2,m+3 vanish. For j≤m+1, 0≤k≤m+1. If m≥8 every term of T is nonnegative. If 1≤m≤8 rewrite identically

    T=(8-m)(m+3)k(m+1-k)+m(m²+15m-4)k+60m(m+1),

again nonnegative since m²+15m-4≥12. High coefficients j=m+4,...,m+8 cancel directly by binomial symmetry. Both coefficient formulas follow by expanding after binomial ratios (the falling factorial automatically gives zeros for indices below degree).

Telescoping the local step for y through y+N-1 gives

    L(y)-L(y+N) ≤ sum_{k<N}(y+k)^(-m-1) ≤ U(y)-U(y+N).

Both rational powers at y+N tend to zero. Positive bounded partial sums converge (or use p-series summability). Therefore max(0,L(y))≤S_{m+1}(y)≤U(y).

The exact Python implementation `src/hurwitz_telescoping.py` computes cleared polynomial coefficients and compares them against independent factored formulas; 100 orders and 80 exact rational evaluation tests passed. Tests corroborate the all-order proof, but do not replace it. Full Lean coefficient identities, telescoping, limit and polygamma identification remain unqualified. No geometric Hodge conclusion follows.
