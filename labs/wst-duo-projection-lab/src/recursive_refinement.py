"""Recursive witness refinement + cost optimization (adopted directive B.6,
on top of B.5 task-relative witnesses b_min(P,f)).

Finite domains, set semantics. A refinement sequence applies witnesses
W1..Wk in stages; each stage refines the current partition, so the task
ambiguity b_min (max over fibres of ceil(log2 |task image of fibre|)) is
nonincreasing along every refinement sequence. Staged worst-case cost of
resolving (W1,W2) never exceeds cA + max-fibre cB. Greedy adaptive
witness selection (max ambiguity reduction) is a HEURISTIC: step 459's
local exhaustive comparison found counterexamples to its optimality in
general (22/1950 small cases); it is never claimed optimal here.
Exact integer arithmetic only.
"""
import math


def bmin_of_partition(part, f):
    """Max over fibres of ceil(log2 |{f(x): x in fibre}|); 0 if all <= 1."""
    m = 0
    for fib in part:
        k = len({f[x] for x in fib})
        if k > 1:
            m = max(m, math.ceil(math.log2(k)))
    return m


def refine_partition(part, W):
    """Split each fibre by the values of witness W."""
    out = []
    for fib in part:
        d = {}
        for x in fib:
            d.setdefault(W[x], []).append(x)
        out.extend(d.values())
    return out


def bits_needed(partition, key):
    """Worst-case fixed-length bits to reveal key within each fibre."""
    m = 0
    for fib in partition:
        k = len({key[x] for x in fib})
        if k > 1:
            m = max(m, math.ceil(math.log2(k)))
    return m


def staged_joint_bound(part0, W1, W2):
    """Return (cA, cB, cJ): stage-A cost, worst stage-B cost, joint cost.
    Invariant (verified in tests): cJ <= cA + cB."""
    p1 = refine_partition(part0, W1)
    cA = bits_needed(part0, W1)
    cB = max((bits_needed([fib], W2) for fib in p1), default=0)
    cJ = 0
    for fib in part0:
        k = len({(W1[x], W2[x]) for x in fib})
        if k > 1:
            cJ = max(cJ, math.ceil(math.log2(k)))
    return cA, cB, cJ
