# Collatz W5 — distinct-state residue envelope and record-time exponent deficit
Dec 31, 2026. Independent conditional necessary condition for the aperiodic never-descending branch; not a Collatz proof.

Use accelerated odd map x_(i+1)=(3x_i+1)/2^a_(i+1), A_k=sum a_j, x_0=n odd positive. Assume x_0,...,x_k are pairwise distinct and x_i>=n. Then x_i>n for i>0 and gcd(x_i,6)=1 for i>0 (3x+1 is 1 mod 3, and division by 2 preserves nonzero mod 3). Let y_1<y_2<... be the positive odd integers strictly above n not divisible by 3. The sorted interior states x_1,...,x_(k-1) dominate y_1,...,y_(k-1) coordinatewise. The function (3t+1)/t is decreasing for positive t.

Exact telescoping gives 2^A_k x_k = (3n+1) product_{i=1}^{k-1} ((3x_i+1)/x_i). Therefore the following integer-only constraint is necessary, with empty products equal to 1:

  2^A_k x_k product_{j=1}^{k-1} y_j <= (3n+1) product_{j=1}^{k-1} (3y_j+1).

At a record time x_k>max(x_0,...,x_(k-1)), x_k>=y_k, so replacing x_k by y_k gives a necessary bound independent of the endpoint. In an infinite aperiodic never-descending trajectory, record times are unbounded because distinct positive integers cannot remain bounded. Since y_j=3j+O_n(1), summing log(1+1/(3y_j)) <= sum 1/(3y_j) = (1/9)log k+O_n(1) yields A_k <= k log_2 3 + (1/9)log_2 k+O_n(1) generally, and at infinitely many record times A_k <= k log_2 3 - (8/9)log_2 k+O_n(1). This is sharper than using all odds and an endpoint-free correction, but does not exclude sufficiently low-drift valuation words.

Independent finite sanity check in exact BigInt arithmetic: odd n=3,...,9999, stop at first x<=n or repeat or 200 steps; 12,248 qualifying prefixes, 7,228 record prefixes, maximal depth 50, zero failures of exact integer inequalities. This is a local sanity check, not a fleet or Lean qualification. The analytic deduction above is the reason for the bound.

Suggested integration: compare against existing W4-G2-CORE / W5 terminal-minimum bounds for redundancy, then add the record-only constraint to the CRT realizability filter and formalize it separately if useful. The condition requires distinctness and no crossing; do not prune periodic branches with it. It does not prove that an arbitrary aperiodic never-descending valuation word has no finite positive realizer. P1/P2 and the desk step remain open; no desk action.
