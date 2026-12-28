# Exact 2-adic constant-to-word decoder

## Scope

For the accelerated odd Collatz map (x_{i+1}=(3x_i+1)/2^{a_{i+1}}), where the valuation is exact and positive, define cumulative exponents (A_0=0), (A_j=sum_{i=1}^j a_i), total (A=A_k), and

```
S_j = sum_{i=0}^{j-1} 3^(j-1-i) 2^A_i
2^A_j x_j = 3^j n + S_j,   x_0=n.
```

Here and below all arithmetic is in the positive integers except intermediate remainders used to reject invalid inputs.

## Theorem (finite exact certificate)

Fix integers k >= 1, A >= k, and positive odd endpoints n,m. Put D=2^A, P=3^k, S=D*m-P*n.

A genuine length-k odd trajectory from n to m with total valuation A exists if and only if the following decoder accepts S:

1. Set R=S and previous=-1.
2. For j=0,..,k-1 require R>0. Let A_j=v2(R). Require A_j>previous, A_j<A, and A_0=0. Subtract 3^(k-1-j)*2^A_j from R and set previous=A_j.
3. Require R=0 after k subtractions. Append A_k=A. Return the differences a_i=A_i-A_(i-1).

The word is unique. The decoder specifically rejects nonpositive/even initials S, repeated or non-increasing prefix valuations, any prefix exponent reaching the supplied total A, and an unconsumed remainder. The positivity and oddness of the endpoints are part of the theorem, not optional postconditions.

## Proof

Necessity: the closed form gives S=sum_{j=0}^{k-1} 3^(k-1-j)*2^A_j. At step j the remaining sum has unique lowest 2-adic exponent A_j, because all later cumulative exponents are strictly greater and the coefficient 3^(k-1-j) is odd. Its valuation therefore recovers exactly A_j, and deducting that term leaves the next residual. These facts force the requested inequalities, exhaustion and uniqueness.

Sufficiency: acceptance produces strictly positive a_i, and the identity D*m=P*n+S exactly. For any j<k split it as

```
2^A m = 3^(k-j) (3^j n + S_j) + 2^A_j C_j,
C_j = sum_{i=j}^{k-1} 3^(k-1-i) 2^(A_i-A_j).
```

The term at i=j in C_j is odd and every later term is even; hence C_j is odd. As 3^(k-j) is odd and A>A_j, the identity first implies 2^A_j divides 3^j n+S_j. Divide by 2^A_j and reduce modulo 2. The left side is even and C_j is odd; therefore x_j=(3^j n+S_j)/2^A_j is odd. It is positive since its numerator is positive. At j=k the same formula gives m, positive and odd by hypothesis.

The closed-form recurrence now yields 2^a_(j+1)*x_(j+1)=3*x_j+1. As x_(j+1) is odd and a_(j+1)>0, the valuation is exact. Thus the decoded word really is the genuine odd trajectory.

## First crossing

To certify that k is the first crossing D_k>3^k, additionally require D>3^k and 2^A_j<3^j for every 1<=j<k. Equality at positive j cannot occur since powers of 2 and 3 have distinct prime divisors. The initial equality A_0=0 is not a crossing. These are computed integer comparisons.

For first-crossing non-descent investigations, set m=n+2t (t>=0) and supply independent bounds on t, n or S before decoding. This is a finite exact acceptance/rejection certificate and does not establish any such bounds, exclude all candidates, resolve P1/P2, or prove the general Collatz conjecture.

## Reproduction and adversarial cases

Run:

```sh
python3 labs/wst-collatz-lab/tools/check_exact_constant_word_decoder.py
```

The checker compares both the decoded word and first-crossing status against independent forward iteration for all odd n,m in 1..39, k=1..6 and A=k..3*k. This is exactly 19,200 tuples. The expected number of valid endpoint/word tuples is 95, of which 15 are first crossings, with zero mismatches. The checker also tests zero, negative and even endpoints; invalid depth/total exponents; invalid residuals; non-exhaustion; and the distinction between genuine words and first crossings. This covers the stated finite grid only; the theorem rests on the preceding exact argument, not extrapolation from the grid.

License: MIT for this original note and accompanying checker.
