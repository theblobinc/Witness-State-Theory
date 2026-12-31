# A7 — Residue cross-check of the scroll normalization scalar

**Status: VERIFIED — all four residues of the exact rational λ′² match
the independently computed finite-field values.**

The exact rational normalization scalar λ′² (Route 1 of A6; Dixon
p-adic lifting over ℚ, exact identity verification) reduces mod p to:

| prime p | λ′² mod p (from ℚ) | λ′² from GF(p) left-null route | match | Legendre |
|---------|--------------------:|-------------------------------:|:-----:|:--------:|
| 10007   | 2379 | 2379 | ✓ | +1 |
| 10009   | 7628 | 7628 | ✓ | +1 |
| 10037   | 1006 | 1006 | ✓ | +1 |
| 10039   | 3784 | 3784 | ✓ | +1 |

The finite-field column was computed first (exp5, Dec 30, 2026) from
the modular annihilator line at each prime: the left null vector y of
the degree-12 Jacobian system mod p (yᵀA ≡ 0 verified at every prime),
φ_p = τ_p(Σ_p·m₀)/τ_p(hess), s_p = τ_p(Σ_p²)/τ_p(hess),
Q_p = −(729/4)s_p, λ′²_p = 16φ_p²/Q_p, with
(φ_p, s_p, Q_p) = (5388, 3582, 2639), (331, 221, 2261),
(5238, 6186, 1764), (2453, 4506, 6999) at the four primes.

Agreement at four independent primes between a rational number obtained
by exact lifting and four separate modular computations is a strong
consistency certificate: a single wrong digit in either route would
destroy the match with overwhelming probability, and the rational
number itself is additionally certified by the exact identities of A6
Route 1 (the residues are a cross-check, not the proof).

Receipts: `exp5-result.json`, `exp5-sigmas.json` (share
`fu44verify-20261230/`); exact values in
`witnesses/scroll-sigma-witness.json` and
`witnesses/scroll-normalization-scalars.json`.
