# Global twisted Kalmár inverse at z = −1

**Status:** mathematical proof for every positive integer; integer regression
independently checked to 50,000. The Lean recurrence, uniqueness lemma, Dirichlet inverse, and global
prime-factor product theorem are now kernel-certified. See
KALMAR_GLOBAL_INVERSE_LEAN_STATUS.md for the exact build receipt. This arithmetic theorem does not furnish a Hodge cycle.

Let `1_d(n)` be the Dirichlet-convolution identity (one at n=1 and zero
otherwise), let `u(n)=1`, `I(n)=n`, and let μ be the Möbius function.
All arithmetic functions here are on positive integers, with their extension
at zero taken as zero. Write * for Dirichlet convolution and juxtaposition
with I in parentheses for pointwise multiplication.

The twisted recurrence from `HodgeKalmarTwistedRecurrence.lean` at z=−1 is

    K(1)=1,
    K(n)=−Σ_{d|n,d>1} φ(d) K(n/d)     (n>1).

Moving the d=1 term gives φ*K=1_d. This identifies K uniquely: for each
n>1 only smaller arguments n/d occur in the displayed recursion.

Since φ*u=I (the divisor sum of Euler's totient) and μ*u=1_d, the
complete multiplicativity of I gives

    ((I μ)*I)(n)
     = Σ_{d|n} d μ(d) (n/d)
     = n Σ_{d|n} μ(d)
     = 1_d(n).

Consequently the arithmetic function W=u*(I μ) satisfies

    φ*W = (φ*u)*(I μ) = I*(I μ) = 1_d.

The uniqueness argument now gives K=W. Finally only squarefree divisors
contribute to W, and their inclusion-exclusion expansion yields

    K(n)=Σ_{d|n} d μ(d)=∏_{p|n}(1−p),  n≥1.

This includes n=1 by the empty product. At zero the Lean definition sets
K(0)=0; no product over prime divisors of zero is asserted.

For a Lean extension, either construct `W` in `ArithmeticFunction ℤ`
and use convolution identities, or prove the direct divisor sum identity

    Σ_{d|n} (φ(d):ℤ) * W(n/d) = if n = 1 then 1 else 0

for n>0. Separate the d=1 term, transport the remaining sum to the filtered
range used by `eval_recurrence`, then apply `eval_unique`. This isolates
the exact remaining formal obligation, rather than axiomatizing it.

## Consequences and scope

For prime powers p^a, a≥1, the value is 1−p, independent of a. For distinct
primes p,q and positive a,b, the grid value is (p−1)(q−1). The product
formula extends both to arbitrary support, without any cutoff or asymptotic
assumptions. It is stronger than matching the finite grid and remains
separate from the period, divisor, and geometric realization lanes.
