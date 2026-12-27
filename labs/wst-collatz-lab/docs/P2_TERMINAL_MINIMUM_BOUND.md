# P2 terminal-minimum lemma and joint exact pruning bound

2026-12-27. A mathematical reduction for the **minimal-depth hypothetical P2 failure**. It is not a proof of P2 or a qualified new pruning result on the finite SGR classes.

## Definitions and scope

Use the accelerated odd Collatz map $x_{j+1}=(3x_j+1)/2^{a_{j+1}}$, with positive odd $x_j$, $a_{j+1}=v_2(3x_j+1)$. Write $P_i=3^i$, $D_i=2^{\sum_{j=1}^i a_j}$. The first-crossing property P2 asks whether the first index $k$ with $D_k>P_k$ must satisfy $x_k<x_0$.

Suppose P2 fails and choose a failure with globally minimal first-crossing depth $k$. Thus $D_i<P_i$ for $0<i<k$, $D_k>P_k$, and $x_k\ge x_0=n$. Equality $D_i=P_i$ is impossible for $i>0$.

## Terminal-minimum lemma

For every $1\le i<k$ the suffix starting at $x_i$ has cumulative ratio at its final step
$$\frac{D_k/D_i}{P_k/P_i}=\frac{D_k/P_k}{D_i/P_i}>1.$$
It therefore has a first-crossing index $j$ with $i<j\le k$. That suffix crossing has smaller depth than $k$ and, by global minimality, descends: $x_j<x_i$. Backwards induction on $i$ now gives $x_k<x_i$ for every $1\le i<k$: at $i=k-1$ one has $j=k$; otherwise if $j<k$ the later induction hypothesis gives $x_k<x_j<x_i$.

In particular the interior odd states are distinct: a repeated interior state would force the deterministic suffix to repeat its endpoint at an earlier interior index, contradicting its strict minimum. They are all nonmultiples of three (every positive iterate of the accelerated odd map is nonzero mod 3). This is stronger than merely knowing that interior states exceed the original start.

## Pair-product inequality

For $y>0$,
$$\left(1+\frac1{3(y+2)}\right)^9
  \left(1+\frac1{3(y+6)}\right)^9 < \frac{y+6}{y}.$$
After clearing positive denominators, the difference polynomial is

    (y+6)(3y+6)^9(3y+18)^9 - y(3y+7)^9(3y+19)^9.

It has 18 strictly positive coefficients in degrees 0 through 17; the coefficients of degrees 18 and 19 vanish. This is checkable exactly by the following short integer polynomial calculation, with ascending coefficient lists:

~~~python
def mul(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c
def power(a, n):
    p = [1]
    for _ in range(n):
        p = mul(p, a)
    return p
a = mul([6, 1], mul(power([6, 3], 9), power([18, 3], 9)))
b = mul([0, 1], mul(power([7, 3], 9), power([19, 3], 9)))
d = [x-y for x,y in zip(a,b)]
assert all(x > 0 for x in d[:18]) and d[18:] == [0,0]
~~~

Set $x_k=n+2t$ ($t\ge0$ an integer) and $m=\lfloor k/2\rfloor$. The $k-1$ interior states are distinct odd nonmultiples of three strictly above $x_k$; since $x_k$ is also a nonmultiple of three, their sorted values are bounded below pairwise by $x_k+6r+2,\ x_k+6r+6$ for $r=0,\dots,m-1$. Pad with an extra fictitious term in the odd-count case; all factors exceed one. The pair-product inequality telescopes, leaving the start state factor separate. For $k\ge2$:
$$\left(\frac{D_k}{P_k}\right)^9
\le\prod_{j=0}^{k-1}\left(1+\frac1{3x_j}\right)^9
<\left(1+\frac1{3n}\right)^9\frac{x_k+6m}{x_k}.$$
The first weak inequality comes from the exact product expression for $x_k/n$ and the non-descent assumption.

Let $D=D_k$, $P=P_k$, $A=D^9(3n)^9$, $C=P^9(3n+1)^9$. Then the strictly necessary condition is
$$(A-C)(n+2t)<6mC.$$
When $A>C$, it yields the **integer-only** cutoff
$$t\le\left\lfloor\frac{\lfloor(6mC-1)/(A-C)\rfloor-n}{2}\right\rfloor.$$
If that bound is negative, the hypothetical minimal-depth failure is excluded at that start. Intersect it with the existing exact closed-form envelope and CRT constraints. For $A\le C$, this particular inequality supplies no upper cutoff on $t$.

For a later interior state $x_j$ with $j\ge1$, every successor is at least $x_k$; hence $x_j<(2^b x_k-1)/3$ forces $a_{j+1}<b$. This likewise sharpens the low-band sieve whenever the minimal-depth hypothesis has been established.

## Relation to the current SGR investigation

The lemma is conditional on *global minimal depth*, not merely membership in a finite sample of first-crossing words. No SGR margin result, pruning exclusion, residual count, or Lean qualification is inferred by this note alone. Before changing pruning, instantiate the hypothesis correctly and check the new exact inequality against the SGR margin identity and class realizers. The reported finite minimum $M=2,228,224$ at depth 10 is empirical evidence, not the missing analytic lower-bound theorem. P1 and P2 remain open.
