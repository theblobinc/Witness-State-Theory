# P1 periodic survivor density and finite stopping-time decay

2026-12-27. An exact analytic decay bound for the finite survivor densities previously measured in the lab (STATE run 636, family 159). This is a lab-specific derivation of a classical finite-stopping-time density phenomenon, not a claim of new literature-level novelty or a proof of P1/P2 for every start.

## Periodic word classes and exact survivor counts

For a positive odd start \(n=x_0\), use \(x_j=(3x_{j-1}+1)/2^{a_j}\), \(a_j=v_2(3x_{j-1}+1)\ge1\), and \(A_j=\sum_{i=1}^j a_i\). Define \(B_j=\lfloor\log_2(3^j)\rfloor\), and the no-crossing-through-\(k\) set \(C_k\) by \(2^{A_j}<3^j\) for every \(1\le j\le k\), equivalently \(A_j\le B_j\).

Every finite positive exponent word of total exponent \(a\) determines precisely one odd residue class modulo \(2^{a+1}\). For completeness, induct on word length. Initially the odd class is \(1\bmod2\). If a prefix of total exponent \(a\) has representative \(r\) and endpoint \(x\), the starts \(r+2^{a+1}t\) have endpoints \(x+2\cdot3^jt\) by the affine identity for that prefix. To extend by exponent \(e\ge1\), require
\[
(3x+1)/2+3^{j+1}t\equiv 2^{e-1}\pmod{2^e}.
\]
The coefficient of \(t\) is odd, so this selects exactly one class of \(t\bmod2^e\), yielding exactly the extended odd class modulo \(2^{a+e+1}\). Different full words at the same length cannot share a positive start, since its exponent word is deterministic.

Let \(W_j(a)\) count the allowed words of length \(j\) with total exponent \(a\) and every prefix obeying the no-crossing constraints. Initialize \(W_0(0)=1\) (other entries zero). The exact finite recurrence is
\[
 W_j(a)=\sum_{b<a} W_{j-1}(b)\quad(1\le a\le B_j),
\]
and all other entries vanish. Every word of length \(k\) counted here has density \(2^{-a}\) relative to the odd positive integers, and the classes are disjoint. All periods divide \(2^{B_k+1}\). Thus \(C_k\) is periodic on odd starts, with exactly
\[
N_k=\sum_a W_k(a)2^{B_k-a}
\]
odd survivors per period of \(2^{B_k+1}\) integers, or \(N_k\) survivors per \(2^{B_k}\) consecutive odd starts. Its exact relative natural density is
\[
p_k=N_k/2^{B_k}=\sum_a W_k(a)2^{-a}.
\]

## Explicit exponential bound (no statistical independence assumption)

For \(0<u<1\), an allowed word has \(A_k\le B_k\), giving \(2^{-A_k}\le u^{-B_k}(u/2)^{A_k}\). Sum over allowed words, then relax to all \(k\)-tuples of positive exponents, a convergent geometric product:
\[
p_k\le u^{-B_k}\left(\sum_{e\ge1}(u/2)^e\right)^k
=u^{-B_k}\left(\frac{u}{2-u}\right)^k.
\]
With \(u=3/4\) and \(5B_k\le8k\) (since \(3^5<2^8\)), the purely integer/rational comparison is
\[
p_k^5\le \left(\frac{65536}{84375}\right)^k.
\]
Writing \(\rho=(65536/84375)^{1/5}<1\), we have \(p_k\le\rho^k\). The finite periodic classes, not a heuristic random orbit model, justify this bound. The exceptional set of odd starts having no ratio crossing at any finite depth therefore has relative upper natural density zero; it is not thereby shown empty.

## Actual no-descent survivor density

Let \(H_k\) consist of odd positive starts whose first \(k\) odd iterates all satisfy \(x_j\ge n\). We have \(C_k\subseteq H_k\) by the positive affine constant. If \(n\in H_k\setminus C_k\), its first ratio crossing is at some \(r\le k\), where
\[
D_r x_r=3^r n+S_r,\quad D_r>3^r,\quad
S_r\le U_r:=\sum_{j=0}^{r-1}3^{r-1-j}2^{B_j}.
\]
As \(x_r\ge n\), \((D_r-3^r)n\le S_r\). Also \(D_r\ge2^{\operatorname{bitlength}(3^r)}\). Define the finite cutoff
\[
T_k=\max_{1\le r\le k}\left\lfloor
\frac{U_r}{2^{\operatorname{bitlength}(3^r)}-3^r}
\right\rfloor.
\]
Then \(H_k\setminus C_k\subseteq[1,T_k]\), independently of whether P2 is true. Consequently the no-descent set through any fixed depth has the **same exact natural density** \(p_k\). This accounts for the lab's earlier empirical S1–S6 values without assuming the pointwise equality of the two survivor predicates. In particular, the set of odd starts never descending below their initial value also has relative upper natural density zero. The trivial start 1 does not affect density.

There is a quantitative finite-start bound: among the \(M=\lceil X/2\rceil\) positive odds at most integer \(X\), no more than \(p_k M+2^{B_k}\) lie in \(C_k\), by splitting into full periods and one remainder. Add at most \(T_k\) for \(H_k\). Since \(U_r\le r3^{r-1}\), we have \(T_k\le k3^{k-1}\). Choosing \(k=\lfloor\frac12\log_3 X\rfloor\) for \(X\ge9\) yields, for either infinite exception set, the valid upper count
\[
O(X^{1-\delta}+\sqrt X\log X),\qquad
\delta=-\frac{\log\rho}{2\log3}>0
\quad(\delta\ \text{approximately }0.023).
\]
This is a power-saving upper count, not a proof that there are no exceptions or that every orbit reaches 1.

## Reproducible exact checks

Run [check_periodic_survivor_density.py](../tools/check_periodic_survivor_density.py) using Python 3. It computes \(N_k,2^{B_k}\) independently by integer recurrence, confirms the first twelve pairs, directly simulates each odd residue for all depths 1–8 (and a second period), checks the finite-difference implication, and verifies both rational exponential inequalities at depths 1–100. For \(k=1,\ldots,6\) the exact densities are
\[
\frac12,\ \frac38,\ \frac4{16},\ \frac{13}{64},\ \frac{19}{128},\ \frac{64}{512},
\]
matching the prior empirical family-159 values up to finite sampling/exception effects. This establishes an analytic density bound for the specified survivor predicates, not the unresolved universal claims.

P1 and P2 remain open. No live frontier search or pruning changes are required for this note.
