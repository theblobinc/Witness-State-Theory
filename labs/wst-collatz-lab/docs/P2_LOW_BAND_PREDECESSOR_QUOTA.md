# Low-band reverse predecessor quota

2026-12-27. A conditional strengthening of the previously published [outgoing pair-closure envelope](P2_LOW_BAND_PAIR_CLOSURE.md), using incoming rather than merely outgoing constraints. No universal P2 proof, actual census exclusion or changed pruning rule is claimed.

## Hypotheses

Use the same globally minimal-depth hypothetical P2 failure, \(k\ge2\), with \(x_0=n>1\), \(x_k=m\ge n\), \(D=2^{A_k}>P=3^k\), and the terminal-minimum lemma. The distinct interior odd states are strictly above \(m\) and nonzero modulo three. Since this is the first crossing at \(k\ge2\), \(2^{a_1}<3\), hence \(a_1=1\), \(n\equiv3\bmod4\), and \(x_1=(3n+1)/2>m\).

The outgoing pair-closure relaxation uses all eligible low \(x\) satisfying \(3x<4m-1\), \(x>m\), \(x\equiv3\bmod4\), \(3\nmid x\), paired with \(y=(3x+1)/2\). The pairs are disjoint, and all their high partners have \(y<2m\).

## Incoming quota lemma

Suppose an interior low state \(x\equiv2\bmod3\) is not \(x_1\). Its actual predecessor \(z\) is an interior value, with \(z>m\), and
\[
z=(2^a x-1)/3.
\]
Integrality forces \(a\) odd, because \(2^a x\equiv1\bmod3\). If \(a=1\), the low restriction gives \(z=(2x-1)/3<m\), a contradiction. Therefore \(a\ge3\), giving
\[
3z\ge8x-1>8m-1.
\]
In particular \(z>2m\) (as \(m>1\)); it is neither low nor any outgoing low partner. Different such low states require different predecessors because the accelerated map is deterministic. These predecessors are necessarily selected from the singleton high groups satisfying \(3z>8m-1\).

Consequently the number of chosen singleton highs above this threshold is at least the number of chosen low states congruent to 2 modulo 3 other than \(x_1\). This is a necessary quota; it does not claim that every satisfying assignment can realize the required predecessors. For low \(x=x_1\), the predecessor may be \(n\le m\), so that one demand must be omitted. The exception is exercised, for example, at \(n=23,m=29,x_1=35\), an eligible low (only a parameter example, not a failure trajectory).

## Exact relaxed envelope

Let \(N=k-1\), \(f(z)=1+1/(3z)\). Use the outgoing groups with an additional integer balance (supply minus demand):

- a selected singleton high \(z\) contributes one supply if \(3z>8m-1\), else zero;
- a selected low \(x\equiv2\bmod3\) different from \(x_1\) incurs one demand;
- selecting the high partner alone has no effect on balance.

Every possible interior set has cardinality \(N\) and final balance nonnegative. An exact dynamic program maximizes the product of \(f\) over the allowed options, with state (cardinality, balance). Retain all outgoing pairs and the smallest \(N\) free highs **within each of the two supply categories**. This truncation is exact: replacing any larger selected singleton by a smaller unused singleton of the same category preserves all constraints and increases the product. Temporary negative balance must be allowed. Take the largest product at cardinality \(N\), final balance nonnegative, denoting it \(G(n,m,k)\).

Thus \(G\) is no greater than the original outgoing pair envelope \(F(m,k)\), and the necessary non-descent condition sharpens to
\[
D/P\le(n/m) f(n)G(n,m,k).
\]
Equality is not an exclusion. No constraint requiring a specific predecessor, its incoming exponent, or the full ordered trajectory is imposed here.

## Reproducible exact comparison

Run [check_low_band_predecessor_quota.py](../tools/check_low_band_predecessor_quota.py) with Python 3. The independent cross-product implementation and exact rational Python regression agree on 552 parameter pairs \(n=m\), \(7\le m<150\), \(m\equiv3\bmod4\), \(3\nmid m\), \(3\le k\le25\). The quota bound strictly improves the preceding outgoing pair envelope in 406 cases. For \(D=2^{\mathrm{bitlength}(3^k)}\) it excludes one algebraic comparison tuple \((m,k,A_k)=(107,17,27)\) permitted by the outgoing pair envelope alone. This is not an actual failure or claim that other existing bounds permit that tuple. Invalid domains and a possible first-interior exception are also checked.

P1 and P2 remain open. This is a scoped mathematical reduction, not a qualified live search exclusion.
