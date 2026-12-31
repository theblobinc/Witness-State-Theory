#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Polynomial determinants of the serialized scroll MF pair, via sympy.

Written Dec 30, 2026 (Muse serialization lane), companion to
scroll_mf_verify.py.  Reads ONLY a serialized witness file produced by
scroll_mf_serialize.py, rebuilds A and B as sympy matrices over ZZ[x0..x5]
(all 2,249 coefficients in A and B, and all 99 in F, are integers in the
serialized file), and computes det A and det B as polynomials with
sympy's fraction-free Bareiss determinant -- an implementation independent
of both the construction code and of scroll_mf_verify.py's hand-rolled
Bareiss (whose AB = BA = F*I_9 replay completed, and whose determinant
rounds were still running when this faster route was taken; its log is
preserved with the run receipts).  The determinant polynomials are written
out in the same serialized format so scroll_mf_replay.py can test them
against powers of F with plain exact arithmetic.

Usage: python3 scroll_mf_dets.py <witness_json> <dets_json_out>
"""
import hashlib
import json
import sys
from fractions import Fraction

import sympy as sp

x = sp.symbols("x0:6")


def parse_poly(ser):
    out = {}
    for e, cs in ser:
        c = Fraction(cs)
        if c:
            out[tuple(e)] = c
    return out


def to_sympy(poly):
    expr = sp.Integer(0)
    for e, c in poly.items():
        term = sp.Integer(c.numerator) // sp.Integer(c.denominator) \
            if c.denominator == 1 else sp.Rational(c.numerator, c.denominator)
        mon = sp.Integer(1)
        for i, k in enumerate(e):
            if k:
                mon *= x[i] ** k
        expr += term * mon
    return sp.expand(expr)


def from_sympy(expr):
    poly = sp.Poly(expr, *x, domain="QQ")
    out = {}
    for mon, c in poly.as_dict().items():
        f = Fraction(int(c.p), int(c.q))
        if f:
            out[mon] = f
    return out


def serialize_poly(poly):
    return [[list(e), "%d/%d" % (c.numerator, c.denominator)]
            for e, c in sorted(poly.items())]


def main() -> int:
    raw = open(sys.argv[1], "rb").read()
    w = json.loads(raw)
    A = [[parse_poly(e) for e in row] for row in w["A"]]
    B = [[parse_poly(e) for e in row] for row in w["B"]]
    MA = sp.Matrix(9, 9, lambda i, j: to_sympy(A[i][j]))
    MB = sp.Matrix(9, 9, lambda i, j: to_sympy(B[i][j]))
    print("computing det A (sympy bareiss) ...", flush=True)
    detA = from_sympy(MA.det(method="bareiss"))
    print("det A terms=%d degrees=%s" % (len(detA), sorted({sum(e) for e in detA})), flush=True)
    print("computing det B (sympy bareiss) ...", flush=True)
    detB = from_sympy(MB.det(method="bareiss"))
    print("det B terms=%d degrees=%s" % (len(detB), sorted({sum(e) for e in detB})), flush=True)
    out = {
        "witness_sha256": hashlib.sha256(raw).hexdigest(),
        "engine": "sympy %s Matrix.det(method='bareiss') over ZZ[x0..x5]" % sp.__version__,
        "detA": serialize_poly(detA),
        "detB": serialize_poly(detB),
        "detA_terms": len(detA),
        "detA_degrees": sorted({sum(e) for e in detA}),
        "detB_terms": len(detB),
        "detB_degrees": sorted({sum(e) for e in detB}),
    }
    with open(sys.argv[2], "w") as f:
        json.dump(out, f, indent=1)
    print("DETS WRITTEN", sys.argv[2], flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
