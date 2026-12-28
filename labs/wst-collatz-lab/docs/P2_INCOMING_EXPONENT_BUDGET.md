# Incoming exponent-budget envelope

2026-12-27. An independent exact relaxation for hypothetical globally minimal-depth P2 failures, using incoming exponent costs and parity rather than outgoing pair closure or predecessor counts. No universal P2 proof or live pruning qualification is claimed.

## Hypotheses

As in the [terminal-minimum lemma](P2_TERMINAL_MINIMUM_BOUND.md), suppose a globally minimal-depth P2 failure has \(k\ge2\), initial \(n>1\), endpoint \(m=x_k\ge n\), and \(D=2^A>3^k=P\). The \(k-1\) interiors \(x_1,\ldots,x_{k-1}\) are distinct positive odd nonmultiples of three, strictly greater than \(m\). The first-crossing property gives \(a_1=1\), hence \(n\equiv3\bmod4\) and \(x_1=(3n+1)/2\). The endpoint is likewise odd and nonzero mod three.

The actual incoming exponent for each target \(y=x_j\), \(2\le j\le k\), satisfies
\[
2^a y=3z+1,\qquad z=x_{j-1}>m,\qquad 3\nmid z.
\]
Therefore it is drawn from exponents with \(2^a y\equiv1\bmod3\), \(2^a y\not\equiv1\bmod9\), and \(2^a y-1>3m\).

## Incoming cost and parity

For any odd \(y\ge m\), \(3\nmid y\), define \(c(y,m)\) to be the least positive exponent satisfying the three preceding conditions. Every actual incoming exponent is at least this cost and has the same parity as it: integrality mod three fixes the parity of \(a\) given \(y\). Consequently \(a-c(y,m)\) is a nonnegative even integer.

The cost exists with \(c\le5\). For \(a\ge2\), magnitude is automatically satisfied because \(2^a y-1\ge4m-1>3m\) for \(m>1\). For even parity, test \(2,4\); for odd parity, test \(3,5\). In each pair the second modular product is four times the first modulo nine, so they cannot both equal one. Mod three is preserved. For \(y>(3m+1)/2\), the magnitude condition already holds at \(a=1\); odd parity then needs only \(1,3\), giving \(c\le4\). Beyond this threshold each of the four costs occurs on infinitely many eligible odd targets: for example the residue classes \(y\equiv2,1,5,7\bmod9\) attain costs \(1,2,3,4\) respectively.

Set \(N=k-2\) and \(C=A-1-c(m,m)\). After separating the known first state \(x_1\) and the endpoint cost, the remaining \(N\) interior states necessarily satisfy
\[
\sum_{j=2}^{k-1}c(x_j,m)\le C,\qquad
\sum_{j=2}^{k-1}c(x_j,m)\equiv C\pmod2 .
\]
Negative \(C\), or an impossible cardinality/cost/parity assignment, excludes the parameters under the stated hypothesis. The endpoint's cost must be included even though it is not itself an interior product factor.

## Exact relaxation

Use eligible odd interior targets \(y>m\), \(3\nmid y\), \(y\ne x_1\), maintaining the basic outgoing low-band restriction \(y\equiv3\bmod4\) when \(3y<4m-1\). Ignore further ordering, mandatory pair and predecessor matching constraints here. For each cost class \(c\in\{1,\ldots,5\}\), retain only the \(N\) smallest eligible values (or all if fewer). Replacing a larger chosen target by an unused smaller one of the same cost preserves cardinality and cost/parity and increases \(f(y)=1+1/(3y)\), so this truncation is exact for the relaxation. The cost-five class ends by \((3m+1)/2\); the other four classes eventually fill.

A subset DP with state (cardinality, cost sum) stores the maximum rational product, allowing each retained value once. Take the maximum \(H(n,m,k,A)\) at cardinality \(N\), cost at most \(C\), and cost parity equal to \(C\). If no such state exists, the relaxed envelope is infeasible. Otherwise the telescoping product supplies the necessary condition
\[
D/P\le(n/m) f(n) f(x_1)H(n,m,k,A).
\]
Equality does not exclude. This condition is necessary only, and can be intersected with the other scoped bounds after independent review. It is not a claim that all cost-feasible subsets admit the required exponents or form trajectories.

## Reproducible finite comparison

Run [check_incoming_exponent_budget.py](../tools/check_incoming_exponent_budget.py) with Python 3. Exact rational regression and an independent integer cross-product implementation agree on 552 parameter pairs \(n=m\), \(7\le m<150\), \(m\equiv3\bmod4\), \(3\nmid m\), \(3\le k\le25\), \(A=\operatorname{bitlength}(3^k)\). Sixteen have infeasible budget/parity; all 536 remaining cases strictly tighten the independent fixed-\(x_1\) low-band product relaxation (same eligible targets without incoming costs). Five finite feasible tuples additionally violate the new product condition where that independent relaxation alone permits them: \((m,k,A)=(19,10,16),(43,22,35),(95,17,27),(103,17,27),(107,17,27)\). These are algebraic comparison cases, not actual failure trajectories, claims of new census exclusions, or comparisons against the strongest combined existing bound. Domain errors and representative terminal costs are also checked.

P1 and P2 remain open.
