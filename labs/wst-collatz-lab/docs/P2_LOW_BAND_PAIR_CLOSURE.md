# Terminal-minimum low-band pair closure

2026-12-27. Conditional mathematical lemma strengthening the independent low-band relaxation. No universal P2 proof or qualification of a production pruning rule is claimed.

## Hypotheses

Use the accelerated positive odd Collatz map \(T(x)=(3x+1)/2^{v_2(3x+1)}\). Suppose a hypothetical P2 failure of globally minimal first-crossing depth \(k\ge2\) has initial state \(n>1\), endpoint \(m=x_k\ge n\), and \(D=2^{A_k}>P=3^k\). By the [terminal-minimum lemma](P2_TERMINAL_MINIMUM_BOUND.md), the \(N=k-1\) interior states \(x_1,\ldots,x_{k-1}\) are distinct, odd, nonmultiples of three, and strictly greater than \(m\). Every successor of an interior state is at least \(m\). Also \(m\) is odd and nonzero modulo three.

## Closure lemma

Call an eligible interior value \(x\) low if \(3x<4m-1\); otherwise call it high. For a low value, \(3x+1<4m\). If \(v_2(3x+1)\ge2\), then \(T(x)<m\), impossible. Thus its exponent is exactly one, requiring \(x\equiv3\pmod4\). Its mandatory partner \(y=(3x+1)/2\) is positive odd, nonzero modulo three and exceeds \(m\); in fact \(3y>4m-1\) since \(x>m\). The partner cannot be the endpoint, so it also belongs to the interior set. Distinct low values have distinct high partners by injectivity of this affine map. No pair can overlap another pair.

For any fixed \(m\), form these finite, disjoint groups \((x,y)\) for **all** eligible low values \(x>m\) with \(3\nmid x\), \(x\) odd, \(x\equiv3\bmod4\), \(3x<4m-1\). The remaining eligible highs (odd, nonmultiple of three, above \(m\), not partners) are singleton groups. Every possible interior set under the hypotheses chooses from each pair one of \(\varnothing,\{y\},\{x,y\}\); singleton choices are empty or occupied. No restriction on ordering beyond this necessary closure is assumed. This is a relaxation, not an assertion that every such set realizes a trajectory.

## Exact product envelope

Let \(f(z)=1+1/(3z)\), strictly decreasing for positive \(z\). To maximize the product across a set of exactly \(N\) values satisfying pair closure, retain every finite pair and only the \(N\) smallest singleton highs: replacing any larger selected singleton with an unused smaller singleton preserves cardinality and pair closure and increases the product. An exact cardinality DP computes the maximum \(F(m,k)\). Initialize \(d_0=1\), others infeasible; for each group, update from the old array by multiplying by the product of the allowed option and adding its cardinality, retaining the largest exact rational product for each cardinality. The answer is \(d_N\).

For the hypothetical failure, the exact telescoping identity gives
\[
\frac{D}{P}=\frac{n}{m}f(n)\prod_{i=1}^{k-1}f(x_i)
\le \frac{n}{m}f(n)F(m,k).
\]
Violation of this weak inequality excludes that parameter tuple **only under the stated minimal-depth hypothesis**. Equality does not exclude it. In particular \(F\) is at most the product of the \(N\) smallest independent eligible values (the same relaxation ignoring the mandatory partners). Further residue restrictions, reverse trajectory constraints, and prior bounds may separately exclude a tuple; none are changed here.

## Reproducible finite comparison

Run [check_low_band_pair_closure.py](../tools/check_low_band_pair_closure.py) with Python 3. It uses only exact rational arithmetic. On 2,574 parameter pairs (\(5\le m\le201\), odd, \(3\nmid m\), \(2\le k\le40\)), the paired bound never exceeds the independent \(b=2\) low-band bound and is strictly smaller on 1,570 pairs. For hypothetical \(n=m\), \(D=2^{\operatorname{bitlength}(3^k)}\), the paired bound strictly rejects two tuples which the independent bound alone permits: \((m,k,A_k)=(109,17,27),(113,17,27)\). These are algebraic comparison examples, not actual failures, new census exclusions, or claims that other existing bounds permit them. Edge and invalid domain inputs are also checked. An exact independent integer cross-product implementation reproduced the same counts.

P1/P2 remain open.
