# Exact signed endpoint-displacement dual

2026-12-27. An equivalent arithmetic test for the first-crossing P2 dual inequality, using a residue modulo the gap \(E=D-P\) instead of the usual least-realizer residue modulo \(2D\). It gives an independent verification route and explicit partial gcd/margin gates, not a proof that every first-crossing word passes.

## Exact signed displacement parameterization

Let \(a_1,\ldots,a_k\) be an abstract word of positive integer exponents and write \(A_j=\sum_{i=1}^j a_i,\ A_0=0,\ D_j=2^{A_j},\ P_j=3^j\). Let \(D=D_k>P=P_k\), \(E=D-P>0\), and \(S=\sum_{j=0}^{k-1}3^{k-1-j}D_j\). The initial and terminal odd values \(n,m\), if realized, obey \(D m=P n+S\). Put \(t=(m-n)/2\), a signed integer. This identity becomes
\[
S=En+2Dt.
\]
Since \(E\) is odd and \(\gcd(2D,E)=1\), any realization has
\[
t\equiv t_0:=S(2D)^{-1}\pmod E,\qquad 0\le t_0<E .
\]
For \(E=1\), take the unique class \(t_0=0\) without invoking an inverse. For larger \(E\), the residue can also be accumulated as \(\sum_{j=0}^{k-1}2^{A_j}3^{-j-1}2^{-1}\bmod E\), since \(D\equiv P\pmod E\) and \(3\) is a unit modulo \(E\).

Conversely take any integer \(t\equiv t_0\bmod E\) with \(n=(S-2Dt)/E>0\). Then \(n\) is odd since \(S,E\) are odd, and \(m=n+2t=(P n+S)/D>0\) is odd. These values realize **exactly** the given word, not just the terminal affine equation. To see this, set \(S_j=\sum_{\ell<j}3^{j-1-\ell}D_\ell\). For every proper prefix \(0\le j<k\),
\[
P n+S=3^{k-j}(P_j n+S_j)+
\sum_{\ell=j}^{k-1}3^{k-1-\ell}D_\ell .
\]
Modulo \(2D_j\), the left side \(Dm\) is zero, the first suffix term is congruent to \(D_j\), and the later suffix terms are zero. Cancelling the odd factor \(3^{k-j}\) gives \(P_j n+S_j\equiv D_j\bmod 2D_j\). Hence every intermediate \((P_j n+S_j)/D_j\) is a positive odd integer. The affine recurrence then forces the exact valuation \(a_{j+1}\), since the next quotient is odd. The final quotient is \(m\) by construction.

For a desired minimum odd start \(n_*\ge1\), put
\[
C=\left\lfloor\frac{S-n_*E}{2D}\right\rfloor,\qquad
t_{\max}=t_0+E\left\lfloor\frac{C-t_0}{E}\right\rfloor .
\]
This is the largest allowed signed displacement, corresponding to the smallest odd realizer at least \(n_*\) by \(n=(S-2Dt_{\max})/E\). All other allowed realizations increase \(n\) by multiples of \(2D\), decreasing \(t\) by the corresponding multiples of \(E\). In particular, \(t_{\max}\) is a second exact way to compute the least nontrivial realizer (take \(n_*=3\)); it agrees with the usual odd residue \((D-S)P^{-1}\bmod2D\), advanced if necessary to meet the minimum.

## Exact non-descent and margin tests

With \(n_*=3\), there exists a nontrivial realization with \(m\ge n\) precisely when
\[
\boxed{t_0\le C.}
\]
This is because \(t_0\) is the least nonnegative member of the displacement class, and all allowed displacements are at most \(C\). The least positive member for strict ascent is \(t_0\) if positive, otherwise \(E\); a cycle member exists exactly when \(t_0=0\) and \(C\ge0\).

For a genuine first-crossing word (all proper positive prefixes \(D_j<P_j\)), a realization has \(R=En/S=1-2Dt/S\). Thus the boxed test is precisely the existence of a P2 failure in that class, not a weaker heuristic. For words with an earlier crossing it tests endpoint non-descent only, **not** P2.

There is a cheap partial arithmetic gate. Write \(h=\gcd(S,E)\). Every displacement satisfies \(h=\gcd(t,E)\) and is divisible by \(h\). At a first crossing, \(S\le kP/3\); if \(t>0\) and \(n>0\), then
\[
t<S/(2D)\le kP/(6D)<k/6 .
\]
Thus the allowed positive integer displacement is at most \(H=\lfloor(k-1)/6\rfloor\). If \(H<h<E\), strict ascent is impossible by divisibility and a cycle is impossible because \(E\nmid S\), so that word has no nontrivial non-descent realization. If \(h=E\), the cycle test remains separate. This bound alone does not exclude all remaining words.

For descending realizations, the signed class gives \(-t\ge E-t_0>0\); since \(h\mid t\), also \(-t\ge h\). Accordingly the positive margin satisfies
\[
 R-1=2D(-t)/S\ge 2D(E-t_0)/S\ge 2Dh/S .
\]
The exact least-realizer margin is obtained from \(t_{\max}\); the last two inequalities are separable arithmetic lower bounds for any already descending realization, not circular claims that it descends.

## Regression and scope controls

Run [check_endpoint_displacement_dual.py](../tools/check_endpoint_displacement_dual.py) with Python 3. Over all 2,370 abstract first-crossing words with \(1\le k\le10\) and final \(A=\operatorname{bitlength}(3^k)+j,\ 0\le j\le2\), the displacement minimum and conventional residue minimum agree, and the resulting trajectory realizes the supplied word exactly. There are zero nontrivial non-descent realizations in that finite regression. The gcd partial gate is exercised on 373 words, and 308 descending words have \(h>1\), strengthening their elementary gcd margin bound. One word has \(E=1\); one conventional least positive realizer is 1 and is advanced to the least nontrivial realizer.

Two controls exercise otherwise unexercised positive branches. The excluded trivial word \((2)\), with minimum start 1, gives \(n=m=1\), \(t=0\). For a non-first-crossing word, take
\[
w=(4,1,1,1,1,2,2,1,2,1,1,2,1,1,1,2,3).
\]
At \(n=165\), it gives \(k=17,A=27,D=134217728,P=129140163,S=1106233681,E=5077565\), \(t_0=1,C=4\), and \(m=167\). This is a real endpoint strict ascent with \(D>P\), but its first step already has \(2^4>3\). It does **not** contradict P2; it demonstrates why the first-crossing hypothesis is essential and why a blanket endpoint assertion for arbitrary \(D>P\) words would be false.

The displacement formula gives a separate exact arithmetic representation of the joint margin, not a general analytic positive-margin mechanism or a new frontier result. P1/P2 remain open; no live pruning is changed.
