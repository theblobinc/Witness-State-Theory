# WCAS Cartan cokernel ladder and Collatz branch census (2026-12-28)

Reported exact integer computations; computational evidence only. Source-note SHA-256: `822b365bf09dccdccc774b23145a3627469b45178b9308ba4ef322ee1640bc2c`.

## Cartan matrix Smith normal forms

For type A_55, determinant 56 and non-unit Smith entries [56] give cokernel Z/56. For D_56, determinant 4 and non-unit entries [2,2] give Z/2 × Z/2. Controls A_54 and D_55 give Z/55 and Z/4 respectively. The reported ladder now covers A_n for n=8..55 and D_n for n=11..56. Predictions A_56 -> Z/57 and D_57 -> Z/4 are not checked in this note. The typed signature is cyclic Z/(n+1) for A_n, cyclic Z/4 for odd D_n and Z/2 × Z/2 for even D_n. No transport to the witness-state projection model is claimed.

## Collatz crossing branch

At first crossing k, let t_k=min{A:2^A>3^k} and s=t_k−A_{k−1}. In the new odd-start interval 2,600,003..2,800,001 (100,000 starts), 30,371 classified crossings with a_{k−1}=1 have minimum s=3 and zero s≤2 violations. The first example is n0=2,600,003, k=2, exponent tail [1,4], s=3. The other branch has 19,629 classified crossings and minimum s=2. The combined reported tested odd-start range is 3..2,800,001. The implication a_{k−1}=1 => s≥3 remains unproved in general; the results are bounded evidence.
