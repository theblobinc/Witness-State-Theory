#!/usr/bin/env python3
"""Ramanujan-Bernoulli inversion probe (exact, stdlib fractions only).

Reading (a): reciprocal series (e^t - 1)/t = sum a_n t^n/n!, a_n = 1/(n+1),
  vs Bernoulli numbers B_n (EGF coefficients of t/(e^t - 1), B_1 = -1/2).
  Positional coincidences B_n == a_n for n <= 60; value-set intersection.
Reading (b): phi(t) = (e^t - 1)/t - 1 (ordinary series, phi(0)=0, phi'(0)=1/2);
  compositional inverse coefficients c_n to n <= 40; positional coincidences
  vs B_n/n! and vs a_n.
Cross-checks on known Bernoulli values are asserted before any table is used.
Output: one JSON object on stdout.
"""
import json
from fractions import Fraction
from math import comb, factorial

N_A = 60
N_B = 40

# Bernoulli numbers from the EGF recurrence:
# sum_{j=0}^{m} C(m+1, j) B_j = 0 for m >= 1, B_0 = 1. Gives B_1 = -1/2.
B = [Fraction(0)] * (N_A + 1)
B[0] = Fraction(1)
for m in range(1, N_A + 1):
    s = Fraction(0)
    for j in range(m):
        s += comb(m + 1, j) * B[j]
    B[m] = -s / (m + 1)

# Cross-checks against known values before trusting the table.
known = {
    1: Fraction(-1, 2),
    2: Fraction(1, 6),
    4: Fraction(-1, 30),
    6: Fraction(1, 42),
    12: Fraction(-691, 2730),
}
for n, v in known.items():
    assert B[n] == v, f"B[{n}] = {B[n]} != {v}"
# Structural zeros: B_n = 0 for odd n >= 3.
for n in range(3, N_A + 1, 2):
    assert B[n] == 0, f"B[{n}] = {B[n]} != 0"

def fs(x):
    return f"{x.numerator}/{x.denominator}"

# ---- Reading (a) ----
a = [Fraction(1, n + 1) for n in range(N_A + 1)]
pos_a = [n for n in range(N_A + 1) if B[n] == a[n]]
val_hits = []
for n in range(N_A + 1):
    v = B[n]
    if v > 0:
        inv = 1 / v
        if inv.denominator == 1:  # v = 1/(m+1) with m+1 = inv
            val_hits.append({"n": n, "B_n": fs(v), "m": int(inv) - 1, "a_m": fs(Fraction(1, int(inv)))})

# ---- Reading (b) ----
# phi(t) = sum_{n>=1} t^n/(n+1)!  (ordinary coefficients p_n = 1/(n+1)!)
p = [Fraction(0)] * (N_B + 1)
for n in range(1, N_B + 1):
    p[n] = Fraction(1, factorial(n + 1))
# Series reversion: find c with sum_{k} ... use Newton-free O(N^3) composition.
# psi(t) = sum c_n t^n, psi(0)=0; solve phi(psi(t)) = t coefficient by coefficient.
c = [Fraction(0)] * (N_B + 1)
# powers of psi: pw[k][n] = coeff of t^n in psi^k
pw = [[Fraction(0)] * (N_B + 1) for _ in range(N_B + 1)]
pw[0][0] = Fraction(1)
for n in range(1, N_B + 1):
    # coefficient of t^n in phi(psi): sum_k p_k * pw[k][n]; only k=1 term involves c_n (times p_1)
    # first update pw using current c (c_n unknown yet): compute pw with c_n as the only unknown.
    # Simpler: iterate n ascending; maintain pw for psi with c_n treated as variable at the end.
    # We use the standard recurrence: c_n = -(1/p_1) * [t^n] (phi(psi) - p_1 psi) with c_n set 0 in psi.
    # Build psi0 = psi with c_n = 0 (c_j known for j < n).
    psi0 = c[:]
    psi0[n] = Fraction(0)
    # powers of psi0
    pw0 = [[Fraction(0)] * (N_B + 1) for _ in range(N_B + 1)]
    pw0[0][0] = Fraction(1)
    for k in range(1, N_B + 1):
        for i in range(N_B + 1):
            if psi0[i] == 0:
                continue
            for j in range(N_B + 1 - i):
                if pw0[k - 1][j] != 0:
                    pw0[k][i + j] += psi0[i] * pw0[k - 1][j]
    acc = Fraction(0)
    for k in range(2, N_B + 1):
        acc += p[k] * pw0[k][n]
    # [t^n] phi(psi0) = p_1 * 0 (psi0 has no t^n term... wait psi0[n]=0) + acc; need total 0 for n>=2, and:
    # phi(psi) t^n coeff = p_1 * c_n + acc  (since psi^k for k>=2 at order n uses only c_j, j<n when one factor is c_n? No:
    # psi^k, k>=2, min index sum >= 2, a c_n factor forces the rest to be c_0=0 factors, so no c_n contribution.)
    # For n = 1: phi(psi) coeff = p_1 c_1 = 1.
    target = Fraction(1) if n == 1 else Fraction(0)
    c[n] = (target - acc) / p[1]

assert c[1] == 2, f"c_1 = {c[1]} != 2 (1/phi'(0))"

bern_ord = [B[n] / factorial(n) for n in range(N_B + 1)]  # ordinary coeffs of t/(e^t-1)
a_short = [Fraction(1, n + 1) for n in range(N_B + 1)]
pos_b_vs_bern = [n for n in range(N_B + 1) if c[n] == bern_ord[n]]
pos_b_vs_a = [n for n in range(N_B + 1) if c[n] == a_short[n]]

out = {
    "bernoulli_crosschecks": {str(n): fs(v) for n, v in known.items()},
    "reading_a": {
        "range": N_A,
        "positional_coincidences_Bn_eq_1_over_nplus1": pos_a,
        "value_set_intersection": val_hits,
        "B_table": {str(n): fs(B[n]) for n in range(N_A + 1)},
    },
    "reading_b": {
        "range": N_B,
        "c1_check": fs(c[1]),
        "inverse_coefficients": {str(n): fs(c[n]) for n in range(N_B + 1)},
        "positional_vs_Bn_over_nfact": pos_b_vs_bern,
        "positional_vs_a_n": pos_b_vs_a,
    },
}
print(json.dumps(out))
