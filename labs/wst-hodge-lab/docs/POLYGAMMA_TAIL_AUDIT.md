# Analytic certificate audit: polygamma tails and composed sigmoids

2026-12-27. Input: user-supplied Z.ai research note, *Asymptotic Tail Certificates: Polygamma Pole Ladders, the Composed Sigmoid Riccati Stratum, and the Live NN Wall Firing*. This is an independent mathematical follow-up, not a claim of authorship of that note or a replay of its unpublished neural stream. It belongs to the analytic QCR lane and does not discharge any geometric Hodge obligation.

## Exact duplication, without a limiting numerical lock

For real s>1 let S_s(a)=sum_{j>=0}(a+j)^(-s), a>0. Absolute convergence permits splitting even and odd indices:
S_s(a)+S_s(a+1/2)=2^s S_s(2a). At a=1/6 and 1/3 this gives

    S_s(1/6)+S_s(2/3)=2^s S_s(1/3)
    S_s(1/3)+S_s(5/6)=2^s S_s(2/3).

Subtract and rearrange to obtain exactly

    S_s(1/6)-S_s(5/6)=(2^s+1)(S_s(1/3)-S_s(2/3)).

Thus trigamma (s=2) has weight 5, tetragamma (s=3) has weight 9, and order m>=1 polygamma has weight 2^(m+1)+1 (its common normalization (-1)^(m+1)m! cancels). The relation does not imply algebraic independence of other coordinates or identify a complex algebraic cycle. For a Lean proof, isolate summability and even/odd reindexing; finite numerical collinearity is unnecessary.

## A proof of the sharpened tail enclosure

The note's basic integral-comparison bound is correct. Its Bernoulli refinement needs a separate argument, not just the monotonic integral comparison. For x>=0,

    1 + x^2/3 - x^4/45 <= x coth(x) <= 1 + x^2/3

with the continuous value at zero. For x>0 multiply by sinh(x). In the upper difference (1+x^2/3)sinh(x)-x cosh(x), the coefficient of x^(2n+1), multiplied by (2n+1)!, equals 2n(2n-2)/3 for n>=1 (and zero for n=0). In the lower difference x cosh(x)-(1+x^2/3-x^4/45)sinh(x), it equals 2n(2n-2)(4n^2-16)/45 for n>=2 (zero for n=0,1). All are nonnegative. Absolute convergence proves both bounds.

With x=t/2 and t/(1-exp(-t))=t/2+x coth(x), integrate against exp(-yt) for y>0. The Laplace representation of trigamma follows by expanding the positive geometric series and exchanging sum/integral by monotone convergence. Integrating each monomial gives

    1/y+1/(2y^2)+1/(6y^3)-1/(30y^5)
      <= trigamma(y) <= 1/y+1/(2y^2)+1/(6y^3).

The enclosure width is 1/(30 y^5). At y~8193 the actual positive tail is of order 2^-13, and this enclosure is of width about 2^-70, **not** 2^-220. A 2^220 fixed-point scale controls rounding, not the analytic tail or the stated enclosure width.

## Reproducible exact anchor replay

Run `python3 src/analytic_tail_audit.py`. For each k=1,...,5, sum 512 terms using integer floors of 2^100*36/(6j+k)^2, and bound their rounding sum by 512/2^100. Apply the proved enclosure at y=512+k/6. Exact rational comparisons verify every strict cell (n/2^44,(n+1)/2^44), with numerators

    656514225221589, 177603622859984, 86813958404375,
    53900266218349, 37997442013414.

The two published strict breaker lower bounds also pass. This is ~16x fewer summands than the reported 8193-term implementation, without claiming identical runtime or a Lean qualification.

## Sigmoid and neural-law scope

The Riccati identities follow globally on their analytic domains by the chain rule, and in Q[[z]] by formal composition and differentiation. For F'=g(A+BF+CF^2), a prescribed F(0) determines the coefficients recursively by dividing by n+1. Exact coefficient discovery followed by this identity and uniqueness is stronger than a finite order-15 fit. It is differential algebraicity, not algebraicity over Q(z), nor algebraic independence of two gamma/sigmoid germs. An algebraic-cycle construction needs an explicit geometric correspondence that identifies the resulting class.

The displayed spectral cubic factorization is correct by expansion, but for positive alpha=2 two factors become constant, so only one finite equilibrium remains. The F17 relation is an identity of its parametrization, not independent evidence that live learned records satisfy an unconditioned law; the 77 raw records and their receipts were not supplied. The winding claim also needs precisely specified contours and an argument-principle proof. Keep these as analytic/synthesis work, not dependencies of the existing sextic integral closure.

## Priorities

1. Formalize summability, even/odd reindexing, and the exact duplication equality (all orders).
2. Formalize the Laplace kernel inequalities and integration, then bind the finite anchor data.
3. Reuse the Riccati recursion as an arithmetic-synthesis discovery/verification benchmark; keep holdout and degenerate parameter cases.
4. Leave the Betti/residue, Chow, gluing, kernel-rank, and final geometric obligations unchanged.
