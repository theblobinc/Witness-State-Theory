# WCAS Cartan cokernel ladder and Collatz branch census (2026-12-28)

Reported exact integer computations; computational evidence only. Source-note SHA-256: `822b365bf09dccdccc774b23145a3627469b45178b9308ba4ef322ee1640bc2c`.

## Cartan matrix Smith normal forms

For type A_55, determinant 56 and non-unit Smith entries [56] give cokernel Z/56. For D_56, determinant 4 and non-unit entries [2,2] give Z/2 × Z/2. Controls A_54 and D_55 give Z/55 and Z/4 respectively. The reported ladder now covers A_n for n=8..55 and D_n for n=11..56. Predictions A_56 -> Z/57 and D_57 -> Z/4 are not checked in this note. The typed signature is cyclic Z/(n+1) for A_n, cyclic Z/4 for odd D_n and Z/2 × Z/2 for even D_n. No transport to the witness-state projection model is claimed.

## Collatz crossing branch

At first crossing k, let t_k=min{A:2^A>3^k} and s=t_k−A_{k−1}. In the new odd-start interval 2,600,003..2,800,001 (100,000 starts), 30,371 classified crossings with a_{k−1}=1 have minimum s=3 and zero s≤2 violations. The first example is n0=2,600,003, k=2, exponent tail [1,4], s=3. The other branch has 19,629 classified crossings and minimum s=2. The combined reported tested odd-start range is 3..2,800,001. The implication a_{k−1}=1 => s≥3 remains unproved in general; the results are bounded evidence.

## Update: A58/D59 and 3,400,001-start frontier (2026-12-28)

Source-note SHA-256: `6ed2c2934de73fb00b6c0875250b1764a6e0143b5616d4e0754aaf254bcfa87a`.

Exact integer Smith normal forms now give A_58 determinant 59 and non-unit entry [59], cokernel Z/59; D_59 determinant 4 and non-unit entry [4], cokernel Z/4. Controls A_57 and D_58 reproduce Z/58 and Z/2 × Z/2. The reported ladder now covers A_n for n=8..58 and D_n for n=11..59. Next predictions A_59 -> Z/60 and D_60 -> Z/2 × Z/2 are not yet checked in this note. No witness-state projection transport is claimed.

The exact odd-start census in 3,200,003..3,400,001 (100,000 starts) reports 30,476 classified crossings in the a_{k−1}=1 branch, minimum s=3 and zero s≤2 exceptions; witness n0=3,200,003, k=2 attains s=3. The other branch has 19,524 classified crossings and minimum s=2 (example n0=3,200,011). The cumulative reported tested range is 3..3,400,001. This is bounded computational evidence, not a general proof.

## Update: A60/D61 and 3,800,001-start frontier (2026-12-28)

Source-note SHA-256: `f4d5914c1593ed310785cd18126699d4d8d018e6335eb15b31d41965bf5504ed`.

Exact integer Smith normal forms give A_60 determinant 61, non-unit entry [61] and cokernel Z/61; D_61 determinant 4, non-unit entry [4] and cokernel Z/4. Controls A_59 and D_60 reproduce Z/60 and Z/2 × Z/2 respectively. The reported ladder now covers A_n for n=8..60 and D_n for n=11..61. Predictions A_61 -> Z/62 and D_62 -> Z/2 × Z/2 are not checked in this note. No witness-state projection transport is claimed.

The exact odd-start census over 3,600,003..3,800,001 (100,000 starts) reports 30,442 classified crossings in the a_{k−1}=1 branch, minimum s=3 and zero s≤2 exceptions; n0=3,600,003, k=2, exponent tail [1,4] attains s=3. The other branch has 19,558 classified crossings and minimum s=2 (example n0=3,600,011, k=3, exponent tail [1,2,3]). The cumulative reported tested range is 3..3,800,001. The general implication remains unproved.


## Update: A95/D96 and 10,600,001-start frontier (2026-12-28)

Source-note SHA-256: `0c2cf6569e0b8cd8ff4d13b42680ce32e6281bcc4614189aa594361fbf389f5d`.

The reported exact integer Smith normal forms give A_95 determinant 96,
non-unit entry [96], cokernel Z/96; D_96 determinant 4, non-unit entries
[2,2], cokernel Z/2 x Z/2. Controls A_94 and D_95 reproduce Z/95 and
Z/4. The reported ladder covers A_n for n=8..95 and D_n for n=11..96.
The next predictions A_96 -> Z/97 and D_97 -> Z/4 are not checked here.
No witness-state projection transport is claimed.

The reported exact odd-start census in 10,400,003..10,600,001
(100,000 starts) has 30,394 in the a_(k-1)=1 branch, minimum s=3 and zero
exceptions s<=2; the other branch has minimum s=2. Combined reported
range 3..10,600,001. The original computation was not rerun in this
summary; the general branch bound is now proved separately below.

## Exact first-crossing branch lemma (new proof)

Let a_j be the positive exponents of an accelerated odd Collatz trajectory,
A_j = sum_{i=1}^j a_i, A_0 = 0, and let k be the **first** index with
2^A_k > 3^k. Define t_k to be the least nonnegative integer t with
2^t > 3^k, and s = t_k - A_(k-1).

Every first crossing has 2^A_(k-1) <= 3^(k-1). Therefore

    2^(A_(k-1)+1) <= 2 * 3^(k-1) < 3^k,

giving s >= 2.

If k >= 2 and a_(k-1) = 1, first-crossing minimality also gives
2^A_(k-2) <= 3^(k-2). Hence

    2^(A_(k-1)+2) = 2^(A_(k-2)+3)
                  <= 8 * 3^(k-2) < 9 * 3^(k-2) = 3^k.

It follows immediately that t_k >= A_(k-1)+3, i.e. s >= 3.
This proves the previously tested branch lower bound for **every finite
positive-exponent word with a first crossing**, not just a sampled
trajectory. No assumption about the existence of a crossing is introduced.

Both bounds are sharp on actual odd starts: 3 has crossing k=2,
exponents [1,4], s=3; 11 has crossing k=3, exponents [1,2,3], s=2.
These small witnesses were replayed exactly.

More generally, for every 1 <= r <= k and integer j >= 0 with
2^j <= 3^r, first-crossing minimality yields

    t_k >= A_(k-r) + j + 1,
    s >= j + 1 - sum_{i=k-r+1}^{k-1} a_i.

The empty tail sum for r=1 is zero. Taking r=1, j=1 and r=2, j=3
recovers both bounds.

This exact integer tail inequality does NOT establish universal
first-crossing existence (P1), descent at a first crossing (P2), the
closed-form margin conjecture, or any witness-state projection transport.
It is a classical arithmetic derivation, not a new Lean kernel qualification.
