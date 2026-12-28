# Collatz finite checkpoint and exact tail inequality (2026-12-28)

Selected verified/reported mathematical checkpoints, not a comprehensive
transcription of research runs. The previous public STATE summary covered
runs 832–833. Source-ledger snapshot SHA-256:
`2b288955e1f8afe59595bdddeedb7d3bdcbb44654299fa73f9cd08975e053d66`.

## P1 finite attainment

Run 914 reported a new envelope attainment at k=252, A_k=400, odd
start 16,670,963,135. Independent exact integer recurrence replay in this
checkpoint confirms that this is the first crossing and that
2^399 <= 3^252 < 2^400. The odd endpoint is 11,079,460,537.

The same run reports the following 13 lengths still unattained after its
bounded search through 16.688 billion:
235,236,238,239,240,241,243,244,245,246,247,248,254.
These are range-limited nonattainments, not universal obstructions.
The full range search was not independently replayed in this checkpoint.

## P2 finite margin checks

Run 916 reported minimum v2(N) values k=83 -> 133, k=85 -> 136,
k=86 -> 141 in the odd starts below one million; k=84 was unexercised
in that unit and is not assigned a floor. The reported out-of-sample
floors at k=79,80,81,82 were 128,129,130,131, respectively.
These are finite reported scans, not universal bounds.

For direct odd-start witnesses, the independent integer recurrence
confirms that n0=756,903 first crosses at k=83, A=132, last exponent 5,
odd endpoint 554,813 and v2(N)=133; n0=434,223 first crosses at k=86,
A=139, last exponent 5, odd endpoint 67,139 and v2(N)=141. Here
N=n0(2^A-3^k)-S=2^A(n0-n_k); S is the closed-form numerator sum.
Both witnesses have N>0. This verifies the particular start margins;
it does not certify a global minimum or the least-realizer assertion.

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

