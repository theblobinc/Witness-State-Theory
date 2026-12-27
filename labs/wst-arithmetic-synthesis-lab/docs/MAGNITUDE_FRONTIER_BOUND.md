# Magnitude-frontier lower bound for positive-integer synthesis

2026-12-27. A proved lower bound on continuation length for the positive-integer arithmetic instruction model; independent of register capacity (we relax capacity, not add constraints). No new optimum for the prize corpus is asserted.

Let $S$ be the current available positive integers and $T$ the distinct uncovered positive target values. Every target must be born for the first time in the remainder of the program. Operations are addition, subtraction when the result is positive, multiplication, and exact positive-integer division. If all available values are at most $x\ge1$, any one result is at most
$$f(x)=\max(2x,x^2).$$
The bound is monotone and does not require keeping overwritten registers. If other operations or negative intermediate values are allowed, re-establish the growth bound for that model.

## Threshold relaxation

For each $t\in T$, give every smaller uncovered target in $T\cap[1,t)$ for free, before the program runs. Put
$$M_t=\max(S\cup\{u\in T:u<t\}),\qquad
\ell_t=\min\{j\ge0:f^{(j)}(M_t)\ge t\}.$$
Assume the starting set is nonempty. Until the first birth of a target at least $t$, only instructions that are not first births of uncovered targets can raise the available magnitude beyond this relaxed starting maximum. A first birth of a smaller target cannot do so, because its value was already granted for free. Therefore at least $\max(0,\ell_t-1)$ extra instructions are needed *before* the first birth of a target at least $t$. The final instruction of that magnitude-growth chain is itself an uncovered target birth, counted separately.

Different target thresholds may share the same auxiliary instructions, so take the maximum, **not the sum**. The resulting valid bound is

$$C_{\rm rem}\ge |T|+\max_{t\in T}\max(0,\ell_t-1).$$

An instruction that recomputes a target already born in a prefix is an extra instruction for this proof. Only distinct first births of targets in the current uncovered set contribute to $|T|$. The relaxation therefore remains sound even with finite registers and overwriting, and no double counting of target births occurs. Take a maximum with other independently proven bounds unless a separate disjointness argument permits adding them.

## Integer-only evaluator

~~~python
def magnitude_bound(available, uncovered):
    S, T = set(available), sorted(set(uncovered))
    if not T:
        return 0
    assert S and min(S) >= 1 and T[0] >= 1
    M = max(S)
    extra = 0
    for t in T:
        x, ell = M, 0
        while x < t:
            x = min(t, max(2*x, x*x))
            ell += 1
        extra = max(extra, ell-1)
        M = max(M, t)  # grant this target free at subsequent thresholds
    return len(T) + extra

assert magnitude_bound({2}, {2**32, 2**33}) == 6
~~~

The cap at the threshold avoids constructing values beyond what the relaxed iteration needs (for huge integers an implementation can also use capped multiplication).

## Exact synthetic optimum

From $S=\{2\}$ with $T=\{2^{32},2^{33}\}$, the threshold $2^{32}$ needs five magnitude-growth steps:
2 → 4 → 16 → 256 → 65,536 → $2^{32}$.
Thus there must be at least four non-target births in addition to the two target births, for a lower bound of six operations. It is attained by the five squarings shown, retaining the original 2, then multiplying $2^{32}$ by 2. This is an exact six-operation optimum under a register capacity sufficient for that short program; the lower bound holds independently of capacity.

The earlier pair-bound ceiling for this two-target synthetic example is four; the magnitude-frontier lower bound can be stronger in this distinct regime. This is not a claim about every puzzle. Compare against existing WCAS bounds and verifier on actual instances before using it to prune any search.
