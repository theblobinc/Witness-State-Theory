#!/usr/bin/env python3
"""Exact independent audit of the z=-1 Kalmár recurrence.

This is a finite regression oracle, not a proof of the all-n theorem.
It uses only Python's standard library and integer arithmetic.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path
from typing import Iterable


def smallest_prime_factors(limit: int) -> list[int]:
    """Return spf[n], the smallest prime factor of n (spf[0] = spf[1] = 1)."""
    spf = list(range(limit + 1))
    if limit >= 0:
        spf[0] = 1
    if limit >= 1:
        spf[1] = 1
    p = 2
    while p * p <= limit:
        if spf[p] == p:
            for k in range(p * p, limit + 1, p):
                if spf[k] == k:
                    spf[k] = p
        p += 1
    return spf


def factorization(n: int, spf: list[int]) -> list[tuple[int, int]]:
    if n < 1:
        raise ValueError("factorization is defined here only for n >= 1")
    out: list[tuple[int, int]] = []
    while n > 1:
        p = spf[n]
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        out.append((p, e))
    return out


def divisors_from_factorization(factors: list[tuple[int, int]]) -> list[int]:
    ds = [1]
    for p, e in factors:
        old = ds
        ds = []
        power = 1
        for _ in range(e + 1):
            ds.extend(d * power for d in old)
            power *= p
    return sorted(ds)


def euler_phi_from_factorization(factors: list[tuple[int, int]]) -> int:
    result = 1
    for p, e in factors:
        result *= (p - 1) * (p ** (e - 1))
    return result


def candidate_weight(factors: list[tuple[int, int]]) -> int:
    """Product of (1-p) over distinct prime divisors."""
    result = 1
    for p, _ in factors:
        result *= 1 - p
    return result


def prime_grid_rows(
    recurrence: list[int],
    pairs: Iterable[tuple[int, int]],
    max_exponent: int,
) -> list[dict[str, int | list[int]]]:
    rows: list[dict[str, int | list[int]]] = []
    for p, q in pairs:
        for i in range(max_exponent + 1):
            for j in range(max_exponent + 1):
                n = (p ** i) * (q ** j)
                if n >= len(recurrence):
                    raise ValueError(
                        f"prime-grid point {p}^{i} * {q}^{j} = {n} exceeds --max-n"
                    )
                a_i = 1 if i == 0 else 1 - p
                a_j = 1 if j == 0 else 1 - q
                expected = a_i * a_j
                actual = recurrence[n]
                if actual != expected:
                    raise AssertionError(
                        f"prime-grid mismatch at ({p},{q},{i},{j}): "
                        f"K={actual}, expected={expected}"
                    )
                rows.append({
                    "p": p,
                    "q": q,
                    "i": i,
                    "j": j,
                    "n": n,
                    "K_minus_one": actual,
                    "formula": expected,
                })
    return rows


def run(max_n: int, max_exponent: int) -> dict[str, object]:
    if max_n < 1:
        raise ValueError("--max-n must be at least 1")
    if max_exponent < 0:
        raise ValueError("--max-exponent must be nonnegative")

    spf = smallest_prime_factors(max_n)
    factors_by_n: list[list[tuple[int, int]]] = [[] for _ in range(max_n + 1)]
    divisors_by_n: list[list[int]] = [[] for _ in range(max_n + 1)]
    phi = [0] * (max_n + 1)
    weight = [0] * (max_n + 1)

    for n in range(1, max_n + 1):
        factors = factorization(n, spf)
        factors_by_n[n] = factors
        divisors_by_n[n] = divisors_from_factorization(factors)
        phi[n] = euler_phi_from_factorization(factors)
        weight[n] = candidate_weight(factors)

    # Original univariate recurrence at z = -1:
    # K(1) = 1, K(n) = -sum_{d|n, d>1} phi(d) K(n/d).
    # All K(n/d) on the right have n/d < n, so increasing n is well-founded.
    K = [0] * (max_n + 1)
    K[1] = 1
    recurrence_residuals = [0] * (max_n + 1)
    convolution_residuals = [0] * (max_n + 1)

    for n in range(2, max_n + 1):
        proper_quotient_sum = 0
        for d in divisors_by_n[n]:
            if d > 1:
                proper_quotient_sum += phi[d] * K[n // d]
        K[n] = -proper_quotient_sum
        recurrence_residuals[n] = K[n] + proper_quotient_sum

    # Independent check of the proposed Dirichlet-convolution inverse:
    # sum_{d|n} phi(d) * w(n/d) = 1 if n=1, otherwise 0.
    for n in range(1, max_n + 1):
        convolution_residuals[n] = sum(
            phi[d] * weight[n // d] for d in divisors_by_n[n]
        ) - (1 if n == 1 else 0)

    mismatches = [
        {"n": n, "recurrence_value": K[n], "candidate": weight[n]}
        for n in range(1, max_n + 1)
        if K[n] != weight[n]
    ]
    if mismatches:
        raise AssertionError(f"global formula failed; first mismatches: {mismatches[:5]}")

    bad_convolution = [
        n for n in range(1, max_n + 1) if convolution_residuals[n] != 0
    ]
    if bad_convolution:
        raise AssertionError(f"convolution identity failed at {bad_convolution[:10]}")

    # Pair list is deliberately small enough that the whole grid lies below max_n.
    candidate_pairs = [(2, 3), (2, 5), (3, 5), (3, 7), (5, 7)]
    grid_rows = prime_grid_rows(K, candidate_pairs, max_exponent)

    sample_ns = [1, 2, 4, 6, 12, 30, 60, 210, 2310]
    samples = []
    for n in sample_ns:
        if n <= max_n:
            samples.append({
                "n": n,
                "prime_factorization": [list(x) for x in factors_by_n[n]],
                "K_minus_one": K[n],
                "prime_product": weight[n],
            })

    script_bytes = Path(__file__).read_bytes()
    return {
        "schema": "wst-kalmar-global-inverse-oracle-v1",
        "scope": (
            "Finite exact-integer replay only. This is regression evidence, not a "
            "proof of the all-n theorem and not Lean kernel verification."
        ),
        "parameters": {"max_n": max_n, "max_exponent": max_exponent},
        "formula_tested": "K_{-1}(n) = product_{p prime, p|n} (1-p), for n >= 1",
        "recurrence": "K(1)=1; K(n)=-sum_{d|n,d>1} phi(d)*K(n/d), n>1",
        "counts": {
            "positive_integers_checked": max_n,
            "global_formula_mismatches": len(mismatches),
            "dirichlet_convolution_residuals_checked": max_n,
            "nonzero_convolution_residuals": len(bad_convolution),
            "prime_grid_points_checked": len(grid_rows),
        },
        "prime_grid": grid_rows,
        "samples": samples,
        "script_sha256": hashlib.sha256(script_bytes).hexdigest(),
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-n", type=int, default=50_000)
    parser.add_argument("--max-exponent", type=int, default=3)
    parser.add_argument("--json-out", type=Path, required=True)
    args = parser.parse_args()

    result = run(args.max_n, args.max_exponent)
    args.json_out.parent.mkdir(parents=True, exist_ok=True)
    args.json_out.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result["counts"], sort_keys=True))
    print(f"wrote {args.json_out}")


if __name__ == "__main__":
    main()
