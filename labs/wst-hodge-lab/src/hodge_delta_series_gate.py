#!/usr/bin/env python3
"""Finite exact admission gate for delta-series/correspondence-pool proposals.

This tool does not prove the Hodge conjecture.  It separates three things
that informal "delta series" proposals often conflate:

* the binomial dimension series appearing in the R3 self-product nodes,
  h_j = sum_l binom(j,l) 2^l u_{j-l};
* generation of further *candidate* classes by supplied exact linear
  operations (partial traces, correspondences, finite-difference words);
* the actual support-lowering requirement in
  R2.H3.R3.H1.R2.H2: one eligible generated class, on one support of
  dimension at most j, with nonzero value under the detecting functional.

All coordinates, supports, operators and geometric realizations in an input
are assumptions supplied to the gate.  A dimensional identity is reported
as a consistency check only; it never promotes an annihilated pool to a
detector.
"""
import argparse
import json
from collections import deque
from math import comb
from pathlib import Path

import sympy as s


def exact_matrix(rows, *, name):
    if not isinstance(rows, list) or not rows:
        raise ValueError(f"{name} must be a nonempty list of rows")
    width = len(rows[0])
    if width == 0 or any(not isinstance(r, list) or len(r) != width for r in rows):
        raise ValueError(f"{name} must be rectangular")
    if any(isinstance(x, (float, bool)) for r in rows for x in r):
        raise ValueError("exact rational input required")
    return s.Matrix([[s.Rational(x) for x in r] for r in rows])


def exact_vector(row, *, name):
    if not isinstance(row, list) or not row:
        raise ValueError(f"{name} must be a nonempty list")
    if any(isinstance(x, (float, bool)) for x in row):
        raise ValueError("exact rational input required")
    return s.Matrix([[s.Rational(x) for x in row]]).T


def integer_sequence(values, *, name):
    if not isinstance(values, list) or not values:
        raise ValueError(f"{name} must be a nonempty list")
    out = []
    for x in values:
        if isinstance(x, (float, bool)):
            raise ValueError("exact integer input required")
        q = s.Rational(x)
        if q.q != 1:
            raise ValueError(f"{name} must contain integers")
        out.append(int(q))
    return out


def binomial_forward_2(u):
    """h_j = sum_l binom(j,l) 2^l u_{j-l}."""
    return [sum(comb(j, l) * (2 ** l) * u[j - l] for l in range(j + 1))
            for j in range(len(u))]


def binomial_inverse_2(h):
    """Recover u from h in binomial_forward_2, over Z.

    Exponential generating functions satisfy H(t)=exp(2t) U(t), hence
    u_j = sum_l binom(j,l) (-2)^l h_{j-l}.
    """
    return [sum(comb(j, l) * ((-2) ** l) * h[j - l] for l in range(j + 1))
            for j in range(len(h))]


def series_report(spec):
    h = integer_sequence(spec["hodge_dimensions"], name="hodge_dimensions")
    a = integer_sequence(spec["algebraic_dimensions"], name="algebraic_dimensions")
    if len(h) != len(a):
        raise ValueError("dimension series must have equal lengths")
    if h[0] != 1 or a[0] != 1:
        raise ValueError("the m=0 convention in the R3 nodes is h_0=a_0=1")
    if any(x < 0 for x in h + a):
        raise ValueError("dimensions must be nonnegative")
    if any(y > x for x, y in zip(h, a)):
        raise ValueError("algebraic dimensions cannot exceed Hodge dimensions")
    hu = binomial_inverse_2(h)
    au = binomial_inverse_2(a)
    defect = [x - y for x, y in zip(h, a)]
    return {
        "levels_checked": list(range(len(h))),
        "hodge_dimensions": h,
        "algebraic_dimensions": a,
        "dimension_defect": defect,
        "hodge_binomial_inverse_2": hu,
        "algebraic_binomial_inverse_2": au,
        "hodge_inverse_nonnegative": all(x >= 0 for x in hu),
        "algebraic_inverse_nonnegative": all(x >= 0 for x in au),
        "dimensions_equal_on_checked_levels": h == a,
        "interpretation": (
            "finite-level consistency only; dimension equality on these "
            "levels does not prove equality for all product powers or "
            "produce a supported cycle"),
    }


def _key(v):
    return tuple(str(x) for x in v)


def _span_basis(vectors, n):
    if not vectors:
        return s.zeros(n, 0)
    m = s.Matrix.hstack(*vectors)
    pivots = m.rref()[1]
    return m[:, list(pivots)]


def pool_report(spec):
    f = exact_vector(spec["detecting_pairing"], name="detecting_pairing").T
    n = f.cols
    target = exact_vector(spec["target"], name="target")
    if target.rows != n:
        raise ValueError("bad target dimension")
    if (f * target)[0] == 0:
        raise ValueError("the supplied functional does not detect the target")
    max_j = spec["max_support_dimension"]
    max_word_length = spec.get("max_word_length", 3)
    max_generated = spec.get("max_generated", 512)
    if (not isinstance(max_j, int) or isinstance(max_j, bool) or max_j < 0 or
            not isinstance(max_word_length, int) or max_word_length < 0 or
            not isinstance(max_generated, int) or max_generated < 1):
        raise ValueError("bad support/search bound")

    seeds = []
    for i, seed in enumerate(spec["seed_vectors"]):
        v = exact_vector(seed["vector"], name=f"seed_vectors[{i}].vector")
        if v.rows != n:
            raise ValueError("bad seed dimension")
        support = seed["support_dimension"]
        if not isinstance(support, int) or isinstance(support, bool) or support < 0:
            raise ValueError("bad seed support dimension")
        seeds.append((v, support, seed.get("label", f"seed{i+1}")))

    ops = []
    for i, op in enumerate(spec.get("operations", [])):
        m = exact_matrix(op["matrix"], name=f"operations[{i}].matrix")
        if m.rows != n or m.cols != n:
            raise ValueError("operations must be square on the coordinate space")
        delta = op["support_delta"]
        if not isinstance(delta, int) or isinstance(delta, bool):
            raise ValueError("bad operation support_delta")
        ops.append((m, delta, op.get("label", f"op{i+1}")))

    # Breadth-first words in the supplied operations.  Linear combinations
    # are not silently treated as one support; only recorded words can be
    # returned as an eligible detector.
    generated = []
    seen = set()
    queue = deque()
    for v, support, label in seeds:
        if v == s.zeros(n, 1):
            continue
        item = (v, support, label, 0)
        generated.append(item)
        seen.add((_key(v), support))
        queue.append(item)
    saturated = True
    while queue:
        v, support, label, depth = queue.popleft()
        if depth >= max_word_length:
            continue
        for m, delta, oplabel in ops:
            w = m * v
            if w == s.zeros(n, 1):
                continue
            nsupport = support + delta
            if nsupport < 0:
                continue
            key = (_key(w), nsupport)
            if key in seen:
                continue
            if len(generated) >= max_generated:
                saturated = False
                queue.clear()
                break
            item = (w, nsupport, f"{oplabel}({label})", depth + 1)
            generated.append(item)
            seen.add(key)
            queue.append(item)

    detector = None
    for v, support, label, _depth in generated:
        value = (f * v)[0]
        if support <= max_j and value != 0:
            detector = {
                "word": label,
                "support_dimension": support,
                "vector": [str(x) for x in v],
                "pairing": str(value),
            }
            break

    basis = _span_basis([v for v, _s, _l, _d in generated], n)
    annihilated = generated != [] and f * basis == s.zeros(1, basis.cols)
    if detector:
        status = "detector_found_in_supplied_pool"
    elif saturated and annihilated:
        status = "pool_annihilated_no_detector"
    else:
        status = "inconclusive_within_search_bounds"
    return {
        "status": status,
        "generated_word_count": len(generated),
        "generated_span_dimension": basis.cols,
        "search_saturated_at_bounds": saturated,
        "max_support_dimension": max_j,
        "max_word_length": max_word_length,
        "detector": detector,
        "annihilator_certificate": bool(annihilated),
        "interpretation": (
            "a found word is a finite coordinate-model detector only; "
            "geometric realization, SmallSupport and chain comparison are "
            "separate inputs. An annihilated result rules out this finite "
            "pool/search bound, not another geometric construction"),
    }


def analyze(spec):
    return {"schema": "wst-hodge-delta-series-gate/v1",
            "series": series_report(spec), "pool": pool_report(spec)}


CONTROLS = {
    "trace_lowers_to_detector": {
        "hodge_dimensions": [1, 4, 13],
        "algebraic_dimensions": [1, 3, 10],
        "detecting_pairing": [0, 1, 0],
        "target": [0, 1, 0],
        "max_support_dimension": 1,
        "max_word_length": 2,
        "seed_vectors": [
            {"label": "segre_seed", "support_dimension": 2,
             "vector": [1, 0, 0]}],
        "operations": [
            {"label": "partial_trace", "support_delta": -1,
             "matrix": [[0, 0, 0], [1, 0, 0], [0, 0, 1]]}],
    },
    "annihilated_series_pool": {
        "hodge_dimensions": [1, 4, 13],
        "algebraic_dimensions": [1, 4, 13],
        "detecting_pairing": [0, 1, 0],
        "target": [0, 1, 0],
        "max_support_dimension": 1,
        "max_word_length": 3,
        "seed_vectors": [
            {"label": "ambient_seed", "support_dimension": 1,
             "vector": [1, 0, 0]}],
        "operations": [
            {"label": "delta", "support_delta": 0,
             "matrix": [[1, 0, 0], [0, 0, 0], [0, 0, 0]]}],
    },
}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--control", choices=sorted(CONTROLS))
    p.add_argument("input", nargs="?", type=Path)
    p.add_argument("--json-out", type=Path)
    a = p.parse_args()
    if bool(a.control) == bool(a.input):
        p.error("give exactly one of --control or an input JSON path")
    spec = CONTROLS[a.control] if a.control else json.loads(a.input.read_text())
    out = analyze(spec)
    if a.control:
        out["control"] = a.control
    text = json.dumps(out, indent=2, sort_keys=True) + "\n"
    if a.json_out:
        a.json_out.write_text(text)
    else:
        print(text, end="")


if __name__ == "__main__":
    main()
