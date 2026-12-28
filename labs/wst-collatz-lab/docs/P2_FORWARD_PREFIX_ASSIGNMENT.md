# Forward-prefix assignment envelope

2026-12-27. A distinct positional lower-bound relaxation, independent of incoming exponent budgets, low-band pair closure, and predecessor matching. This is not a general P2 proof or qualification of a new live pruning rule.

## Pointwise forward bound

Let \(x_j\) be the accelerated odd trajectory from \(x_0=n>0\), with positive exponents \(a_i\), cumulative \(A_j=\sum_{i=1}^j a_i\), and \(D_j=2^{A_j}\), \(P_j=3^j\). Suppose the first ratio crossing has depth \(k\ge2\) and total exponent \(A=A_k\). For each proper positive prefix \(j<k\), \(D_j<P_j\), so
\[
 b_j=\min\{\lfloor\log_2(3^j)\rfloor,\ A-(k-j)\}
 \quad\text{satisfies}\quad A_j\le b_j .
\]
The second term is because each of the remaining \(k-j\) exponents is at least one. The usual affine identity is
\[
D_j x_j=P_j n+S_j,\qquad S_j=\sum_{\ell=0}^{j-1}3^{j-1-\ell}2^{A_\ell},\quad A_0=0.
\]
Since \(A_\ell\ge\ell\),
\[
 S_j\ge \sum_{\ell=0}^{j-1}3^{j-1-\ell}2^\ell=3^j-2^j .
\]
Consequently every proper prefix obeys the exact integer lower bound
\[
x_j\ge L_j(n,k,A):=
\left\lceil\frac{3^j n+3^j-2^j}{2^{b_j}}\right\rceil.
\]
This pointwise bound does not assume P2 failure or a terminal minimum. The ceiling is non-strict; equality is allowed. No numerical logarithm is needed: \(\lfloor\log_2(3^j)\rfloor=\operatorname{bitlength}(3^j)-1\).

## Position-aware product relaxation

Now impose the globally minimal-depth hypothetical P2 failure hypotheses of the [terminal-minimum lemma](P2_TERMINAL_MINIMUM_BOUND.md), with \(n>1\) and endpoint \(m=x_k\ge n\). All interior states are distinct, odd nonmultiples of three strictly above \(m\). The known first state is \(x_1=(3n+1)/2\), because \(a_1=1\) for \(k\ge2\). An eligible remaining interior value is odd, \(3\nmid y\), \(y>m\), \(y\ne x_1\); if \(3y<4m-1\), require \(y\equiv3\bmod4\) by the earlier low-band argument.

Let \(N=k-2\) and sort \(L_2,\ldots,L_{k-1}\) in ascending order \(l_1,\ldots,l_N\). Choose \(g_1\) the smallest eligible integer at least \(l_1\), and inductively \(g_r\) the smallest eligible integer at least \(l_r\) and strictly greater than \(g_{r-1}\). Take an empty product if \(N=0\).

This greedy assignment maximizes the product of \(f(y)=1+1/(3y)\) over all choices of distinct eligible values meeting the positional lower bounds, with order constraints other than the lower bounds ignored. Proof: for any feasible assignment, the sorted chosen values \(v_1<\cdots<v_N\) must satisfy \(v_r\ge l_r\). Otherwise the first \(r\) values are strictly below \(l_r\) and can be assigned to at most \(r-1\) bounds, a contradiction. Inductively \(g_r\le v_r\), because \(v_r\) is an eligible candidate above \(g_{r-1}\) and at least \(l_r\). As \(f\) decreases, the greedy product dominates every feasible product. The greedy values assigned to sorted thresholds themselves satisfy the relaxed constraints. This proves exact optimization of the relaxation, not realization as an ordered trajectory.

With \(J(n,m,k,A)=\prod_{r=1}^N f(g_r)\), the necessary condition is
\[
D/P \le (n/m) f(n) f(x_1) J(n,m,k,A).
\]
The same greedy calculation with every threshold replaced by \(m+1\) gives the fixed-first-state independent low-band product relaxation, so \(J\) is never larger. Earlier pair, quota and incoming budget envelopes are separate safe relaxations; no combined superiority is claimed here. Equality in the necessary condition is not an exclusion.

## Reproducible finite checks

Run [check_forward_prefix_assignment.py](../tools/check_forward_prefix_assignment.py) with Python 3. Exact rational arithmetic and independent integer cross-products agree for 552 parameter pairs \(n=m\), \(7\le m<150\), \(m\equiv3\bmod4\), \(3\nmid m\), \(3\le k\le25\), \(A=\operatorname{bitlength}(3^k)\). The positional bound strictly improves the fixed-first-state independent low-band product in 368 pairs. In this comparison only, the tuple \((m,k,A)=(107,17,27)\) is excluded where the independent product permits it; this example is also excluded by previous stronger relaxations, so it is not a new combined-frontier exclusion.

The checker also verifies the greedy maximum against explicit finite combination enumeration on four small parameter examples, and verifies the pointwise inequality and the underlying constant bound on all 141 proper prefixes of the 91 first crossings found within 24 odd steps from odd \(3\le n<200\). This is finite regression evidence, not a general proof of convergence; the pointwise and greedy lemmas above are the analytic results.

P1 and P2 remain open.
