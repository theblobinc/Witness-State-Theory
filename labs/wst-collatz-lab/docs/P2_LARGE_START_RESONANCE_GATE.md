# Large-start relative-gap resonance gate and margin bound

2026-12-27. A scoped all-depth arithmetic reduction for the SGR margin problem. Earlier STATE runs used Legendre's continued-fraction criterion for the absolute tiny-gap equation \(2^A-3^k=G\), \(G\le2000\). Here the gate instead concerns the **relative gap** forced by a large initial state or a small dual margin; no bound on the absolute gap is assumed. This is neither a general P2 proof nor a new finite trajectory census.

## Margins away from resonant slopes

Consider any genuine first \(D>P\) crossing of depth \(k\ge1\), positive odd start \(n\), and \(A=A_k\); \(D=2^A\), \(P=3^k\), \(E=D-P>0\), \(g=E/P\). With the affine constant \(S=\sum_{j=0}^{k-1}3^{k-1-j}2^{A_j}>0\), \(A_0=0\),
\[
 D x_k=P n+S,\qquad S\le U_k:=
 \sum_{j=0}^{k-1}3^{k-1-j}2^{\lfloor\log_2 3^j\rfloor}
 \le kP/3 .
\]
The prefix bound follows from \(2^{A_j}<3^j\) at proper positive prefixes; the last inequality bounds each summand by \(P/3\). Define the dual ratio \(R=En/S\), corresponding to \(R_g/U_Q\) at a least realizer \(n=R_g\). It is at most one exactly for non-descent at the crossing.

Let \(d=\gcd(A,k)\), \(p=A/d\), \(q=k/d\), and \(\lambda=\log_2 3\), which is irrational by unique prime factorization. We have \(p/q>\lambda\). If \(p/q\) is **not** a continued-fraction convergent of \(\lambda\), Legendre's criterion gives
\[
p/q-\lambda\ge1/(2q^2),\qquad
\log_2(D/P)=k(p/q-\lambda)\ge d^2/(2k).
\]
Since \(2^t-1\ge t\log2\) for \(t\ge0\), and \(\log2>2/3\) (strict convexity of \(1/x\) on \([1,2]\)), this implies \(g>d^2/(3k)\). Therefore
\[
\boxed{R> d^2 n/k^2=n/q^2.}
\]
Thus any hypothetical low-margin class \(R\le c\), \(c>0\), with \(n\ge c q^2\) must have reduced slope \(p/q\) an upper convergent. This bound is not asserted for resonant slopes, and it does not give a positive universal margin separation for small \(n\).

## Large-start P2 gate and finite multiplier cap

If \(x_k\ge n\), then \(En\le S\). When additionally \(n\ge k^2\),
\[
3kE\le P.
\]
In particular the total exponent must be \(A=\operatorname{bitlength}(3^k)\) (the unique power of two satisfying \(P<D<2P\)). The nonconvergent margin bound above would yield \(R>1\), so \(p/q\) must be an upper convergent. Write \(\epsilon=(2^p-3^q)/3^q>0\). Since \(k=dq\) and \(D/P=(1+\epsilon)^d\), Bernoulli's inequality gives \(g\ge d\epsilon\). The relative-gap gate \(3kE\le P\) now gives
\[
3d^2q(2^p-3^q)\le 3^q,\qquad
d\le\left\lfloor \sqrt{\frac{3^q}{3q(2^p-3^q)}}\right\rfloor .
\]
The cap is exact integer arithmetic; if zero, that convergent cannot contribute. Conversely neither membership in the convergent list nor passing the cap guarantees a failure. The same relative-gap gate holds for any ratio \(R\le c\) with \(n\ge c k^2\), even when \(c>1\). The large-start restriction does not require a globally minimal-depth failure.

## Continued-fraction criterion and exact enumeration

For completeness, let \(P_i/Q_i\) be the simple continued-fraction convergents of an irrational \(\lambda\). Adjacent convergent vectors form an integer basis (determinant of absolute value one), and their errors \(Q_i\lambda-P_i\) have opposite signs. For a reduced nonconvergent \(p/q\), choose \(i\) with \(Q_i\le q<Q_{i+1}\). Express \((p,q)=u(P_i,Q_i)+v(P_{i+1},Q_{i+1})\) with integers \(u,v\). Necessarily \(v\ne0\), and since \(0<q<Q_{i+1}\), \(u,v\) have opposite signs and \(u\ne0\). Thus \(|q\lambda-p|\ge|Q_i\lambda-P_i|\). The nonzero integer determinant \(pQ_i-qP_i\) obeys
\[
1\le |pQ_i-qP_i|
\le Q_i|q\lambda-p|+q|Q_i\lambda-P_i|
\le2q|q\lambda-p|.
\]
This proves the criterion used above.

The standard continued-fraction recurrence can enumerate the convergents without floating logits: at step \(i\), fractions \((tP_{i-1}+P_{i-2})/(tQ_{i-1}+Q_{i-2})\) for integer \(t\ge1\) lie on the current convergent side of \(\lambda\) up to the partial quotient, then cross to the other side. This follows by writing \(\lambda\) by the same fractional-linear expression with its complete quotient in place of \(t\); the determinant identity makes the expression monotone. For \(\lambda=\log_2 3\), comparison with any \(p/q\) uses only the sign of \(2^p-3^q\). A denominator cap makes this a finite, exact enumeration.

## Reproducible arithmetic checks

Run [check_large_start_resonance_gate.py](../tools/check_large_start_resonance_gate.py) with Python 3. For denominator \(q\le1000\) the exact upper convergents \((p,q)\) and multiplier caps are
\[
(2,1):1,\quad (8,5):1,\quad (65,41):0,\quad (485,306):1.
\]
Thus the cap leaves \((k,A)=(1,2),(5,8),(306,485)\) within depth 1000. Independent direct integer gap comparisons over depths 1–1000 give exactly the same list for \(3kE\le P\). Their sharper prefix-constant cutoffs \(\lfloor U_k/E\rfloor\) are 1, 24, 72058 respectively. The last two are strictly below \(k^2\); the first admits only the trivial start 1. This reproduces only the **large-start** arithmetic gate over that finite depth range, not a fresh trajectory qualification or proof for smaller starts.

The checker additionally compares \(E k^2>d^2 U_k\) on all 2,927 nonconvergent parameter pairs among \(1\le k\le1000\) and the three exponent buckets \(A=\operatorname{bitlength}(3^k)+h\), \(h=0,1,2\). All pass exact integer comparison. This supports the analytic margin bound without simulating or modifying the frontier.

P1/P2 remain open. The reduction distinguishes nonresonant slopes from upper-convergent ones at all depths, but the latter and the small-start regime retain the unresolved analytic margin problem.
