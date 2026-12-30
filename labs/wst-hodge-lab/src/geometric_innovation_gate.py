#!/usr/bin/env python3
"""Geometric innovation gate: exact rank-deficit accounting.

Millennium frontier items 66-74 (recursive witness generation).
Given a rational coordinate model of a Hodge space H (for Fermat
hypersurfaces: Jacobian-ring Hodge-monomial coefficients from
favero_kelly_frontend.project_hodge_coefficients) and a list of
certified algebraic class vectors, this gate computes exactly
over Q:

  * the deficit D = dim H - dim span(certified),
  * whether a candidate vector is a genuine innovation
    (rank increase), with its quotient coordinates,
  * dual separator functionals: a basis of the annihilator of
    the certified span; a candidate is detected iff some
    separator pairs nontrivially with it,
  * strict rank descent bookkeeping for batches.

This is exact linear algebra only.  The missing universal
theorem -- D > 0 implies an algebraic witness outside the span
exists -- is the Hodge existence problem itself and is NOT
asserted or assumed here.  The gate measures progress; it does
not manufacture witnesses.

SPDX-License-Identifier: MIT OR Apache-2.0
"""

from __future__ import annotations

import json
from fractions import Fraction

import sympy as sp


def _matrix(vectors, ambient_dim):
    if not vectors:
        return sp.zeros(0, ambient_dim)
    return sp.Matrix([[sp.Rational(x) for x in v] for v in vectors])


def deficit(certified, ambient_dim: int) -> dict:
    mat = _matrix(certified, ambient_dim)
    rank = mat.rank()
    return {"ambient_dim": ambient_dim, "certified_count": len(certified),
            "certified_rank": int(rank),
            "deficit": int(ambient_dim - rank)}


def dual_separators(certified, ambient_dim: int) -> list[list[str]]:
    """Basis of {w : w.v = 0 for all certified v}, exact rationals."""
    mat = _matrix(certified, ambient_dim)
    if mat.rows == 0:
        return [[str(int(i == j)) for j in range(ambient_dim)]
                for i in range(ambient_dim)]
    basis = mat.nullspace()  # column vectors x with mat*x = 0
    return [[str(x) for x in vec] for vec in basis]


def innovation(certified, candidate, ambient_dim: int) -> dict:
    before = _matrix(certified, ambient_dim).rank()
    after = _matrix(list(certified) + [candidate], ambient_dim).rank()
    seps = dual_separators(certified, ambient_dim)
    pairings = []
    cand = [sp.Rational(x) for x in candidate]
    for w in seps:
        pairings.append(str(sum(sp.Rational(x) * y
                                for x, y in zip(w, cand))))
    return {
        "rank_before": int(before), "rank_after": int(after),
        "is_innovation": bool(after > before),
        "deficit_before": int(ambient_dim - before),
        "deficit_after": int(ambient_dim - after),
        "separator_pairings": pairings,
        "detected_by_separator": any(p != "0" for p in pairings),
        "consistency": bool((after > before)
                            == any(p != "0" for p in pairings)),
    }


def batch_descent(initial, batches, ambient_dim: int) -> dict:
    """Strict rank-descent ledger over successive witness batches."""
    cur = list(initial)
    ledger = [{"batch": 0, **deficit(cur, ambient_dim)}]
    for i, batch in enumerate(batches, start=1):
        results = []
        for cand in batch:
            res = innovation(cur, cand, ambient_dim)
            results.append(res["is_innovation"])
            if res["is_innovation"]:
                cur.append(cand)
        ledger.append({"batch": i, "innovations": results,
                       **deficit(cur, ambient_dim)})
    return {"ledger": ledger,
            "final_deficit": ledger[-1]["deficit"],
            "exhausted": ledger[-1]["deficit"] == 0}


def fermat_jacobian_model(m: int, k: int, character_tuples) -> dict:
    """Coordinate model: one basis direction per listed Fermat
    character tuple (its Jacobian monomial).  Certified vectors
    are supplied by callers (e.g. FK projections); this helper
    only fixes the indexing and validates the tuples lie in the
    Hodge monomial set for (m, k)."""
    from favero_kelly_frontend import hodge_degree
    total = hodge_degree(m, k)
    valid = []
    for tup in character_tuples:
        exps = tuple(a - 1 for a in tup)
        valid.append({
            "character": list(tup),
            "exponents": list(exps),
            "in_hodge_monomial_set":
                sum(exps) == total
                and all(0 <= d <= m - 2 for d in exps)
                and len(tup) == 2 * k + 2})
    return {"m": m, "k": k, "ambient_dim": len(character_tuples),
            "index": valid}


def build_report() -> dict:
    # Abstract positive/negative controls in Q^4.
    e = [[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]
    return {
        "schema": "wst-hodge-geometric-innovation-gate/v1",
        "control_deficit": deficit(e[:2], 4),
        "control_innovation_new": innovation(e[:2], e[2], 4),
        "control_innovation_span": innovation(
            e[:2], [1, 1, 0, 0], 4),
        "control_batch": batch_descent([], [e[:2], e[2:]], 4),
        "universal_existence_asserted": False,
    }


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2, sort_keys=True))
