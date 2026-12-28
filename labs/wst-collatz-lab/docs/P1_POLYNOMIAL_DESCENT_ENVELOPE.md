# Total-exponent classes and density-one polynomial descent

2026-12-27. A separate magnitude statement derived directly from finite total-exponent residue classes. It goes beyond first-crossing density in controlling an actual odd iterate at a specified finite depth. This is a classical-style density-one phenomenon, not a novelty claim or proof that every Collatz start converges.

## Exact finite total-exponent counts

Write \(x_0=n\) (positive odd), \(x_j=(3x_{j-1}+1)/2^{a_j}\), \(A_k=\sum_{j=1}^k a_j\), with \(a_j\ge1\). As proved in [P1_PERIODIC_SURVIVOR_DENSITY.md](P1_PERIODIC_SURVIVOR_DENSITY.md), each full exponent word of total exponent \(a\) selects exactly one odd class modulo \(2^{a+1}\), of relative odd density \(2^{-a}\). Distinct words are disjoint.

Here impose **no prefix ratio restriction**. For integers \(B\ge k\ge1\), the bad-total set \(A_k\le B\) is periodic on odd starts with period \(Q=2^B\) consecutive odd indices. The number \(N_{k,B}\) of bad odd starts per period is exactly
\[
N_{k,B}=\sum_{a=k}^B \binom{a-1}{k-1}2^{B-a}
=\sum_{j=k}^B\binom Bj.
\]
The first equality counts positive compositions of \(a\) into \(k\) parts and their residue-class multiplicity at the common period. For the second, group length-\(B\) binary strings with at least \(k\) ones by the position \(a\) of their \(k\)-th one: choose the earlier \(k-1\) ones freely in \(a-1\) positions, and the remaining \(B-a\) positions arbitrarily. This binomial identity is only a count, not a stochastic-independence assumption about a fixed integer orbit.

Let \(p_{k,B}=N_{k,B}/Q\). Of the \(M\) initial consecutive positive odd integers, there are at most \(p_{k,B}(M+Q)\) bad starts (full periods plus a remainder, containing at most \(N_{k,B}\)). This error bound uses the bad count per period, rather than replacing the remainder by the entire period.

## Exponential total-exponent tail

Choose a real \(b\) with \(\log_2 3<b<2\), and set \(B=\lfloor bk\rfloor\). For any \(0<u<1\), the finite bad words all satisfy \(u^{A_k}\ge u^B\), and summing over all positive exponent tuples as a geometric majorant yields
\[
p_{k,B}\le u^{-B}\left(\frac{u}{2-u}\right)^k
\le \rho_b^k,\qquad \rho_b=\frac{u^{1-b}}{2-u}.
\]
One can choose \(u=2(b-1)/b\in(0,1)\), which gives \(\rho_b<1\): the logarithm \((1-b)\log u-\log(2-u)\) is strictly convex, vanishes at \(u=1\), and its derivative there is \(2-b>0\). The stated \(u\) is its interior minimizer. The bound is obtained from exact finite class multiplicities, without assuming random independent valuations along an individual trajectory.

For example, \(b=7/4\), \(u=6/7\), and \(4B\le7k\) give the rational inequality
\[
p_{k,B}^4\le (823543/884736)^k.
\]

## Actual endpoint magnitude outside the bad classes

The affine identity for the full word, without first-crossing restrictions, gives
\[
x_k=n\frac{3^k}{2^{A_k}}+\sum_{j=0}^{k-1}3^{k-1-j}2^{-(A_k-A_j)}
\le n\frac{3^k}{2^{A_k}}+(3/2)^k-1.
\]
Indeed the remaining \(k-j\) exponents each contribute at least one, so the sum is bounded by \(\sum_{\ell=1}^k 3^{\ell-1}2^{-\ell}=(3/2)^k-1\). For a good start (\(A_k>B\)), the integer-only upper rational envelope is
\[
x_k\le n\,3^k/2^{B+1}+(3/2)^k-1;
\]
in particular, \(x_k\le n(3/2^b)^k+(3/2)^k-1\) since \(A_k>bk\).

Take \(X=2^L\) and \(k=\lfloor L/b\rfloor\ge1\), with \(B=\lfloor bk\rfloor\le L\). There are \(X/2\) positive odd starts at most \(X\), and \(Q=2^B\le X\). Thus at most \((3X/2)\rho_b^k=O(X^{1-\delta_b})\) are bad, where \(\delta_b=-\log_2(\rho_b)/b>0\). Because \(b>3/2\), the chosen \(u>2/3\) and \(\rho_b>1/2\), so \(\delta_b<1\).

On the dyadic band \(X/2<n\le X\), every good start satisfies
\[
x_k=O(X^{\gamma_b})=O(n^{\gamma_b}),\qquad
\gamma_b=\frac{\log_2 3}{b}<1.
\]
For the first term, \(n(3/2^b)^k\le X(3/2^b)^{L/b-1}\), which is a constant times \(X^{\gamma_b}\); the additive term has exponent \(\log_2(3/2)/b<\gamma_b\).

For any fixed \(\alpha>\gamma_b\), all sufficiently large good starts in their own dyadic bands therefore have an actual odd iterate \(x_k<n^\alpha\). Summing the bad-start count over dyadic bands gives \(O(X^{1-\delta_b})\) exceptions among the positive odd starts at most \(X\), absorbing the finitely many small starts into the constant. As \(b\) may be chosen arbitrarily close to two from below, this proves the density-one polynomial-descent statement for every fixed \(\alpha>\log_4 3\). For example, \(b=7/4\) gives \(\gamma_b\) approximately \(0.90569\) and \(\delta_b\) approximately \(0.01477\); any fixed \(\alpha>0.90569\) with \(\alpha>\gamma_b\) qualifies. These are classical-style density conclusions, not new global convergence claims.

## Reproducible finite checks

Run [check_polynomial_descent_envelope.py](../tools/check_polynomial_descent_envelope.py) with Python 3. In the rational \(b=7/4\) example it verifies the two exact counts and full residue periods at depths 1–8, the exponential rational tail at depths 1–100, and exact finite endpoint/count inequalities for 4,088 odd starts across nine dyadic cutoffs \(X=2^4,\ldots,2^{12}\) (with repeats across cutoffs counted separately). All 2,530 good cases meet the stated rational endpoint envelope. The binomial count and direct simulation are independent checks.

The magnitude bound concerns an actual finite iterate for a density-one set, not monotone descent, empty exceptional sets, or simultaneous conclusions for every start. P1 and P2 remain open; no live pruning or frontier changes follow.
