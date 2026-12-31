#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Polynomial determinants of the serialized scroll MF pair, via sympy.

Written Dec 30, 2026 (Muse serialization lane), companion to
scroll_mf_verify.py.  Reads ONLY a serialized witness file produced by
scroll_mf_serialize.py, rebuilds A and B as sympy DomainMatrices over the
polynomial ring ZZ[x0..x5] (all 2,249 coefficients in A and B, and all 99
in F, are integers in the serialized file), and computes det A and det B
as polynomials with the domain-matrix determinant -- an implementation
independent of both the construction code and of scroll_mf_verify.py's
hand-rolled Bareiss (whose AB = BA = F*I_9 replay completed from the
serialized file; its slower determinant rounds were superseded by this
route, and its log is preserved with the run receipts).  The determinant
polynomials are written out in the same serialized format so
scroll_mf_replay.py can test them against powers of F with plain exact
arithmetic.

Usage: python3 scroll_mf_dets.py <witness_json> <dets_json_out>
"""
import hashlib
import json
import sys
from fractions import Fraction

import sympy as sp
from sympy.polys.domains import ZZ
from sympy.polys.matrices import DomainMatrix
from sympy.polys.rings import ring

R, x0, x1, x2, x3, x4, x5 = ring("x0,x1,x2,x3,x4,x5", ZZ)
DOM = R.to_domain()


def parse_poly(ser):
    out = {}
    for e, cs in ser:
        c = Fraction(cs)
        if c:
            out[tuple(e)] = c
    return out


def to_ring(poly):
    d = {}
    for e, c in poly.items():
        if c.denominator != 1:
            raise ValueError("non-integer coefficient in serialized matrix: %s" % c)
        d[e] = int(c)
    return R.from_dict(d)


def from_ring(elem):
    out = {}
    for mon, coeff in elem.terms():
        if coeff:
            out[tuple(mon)] = Fraction(int(coeff))
    return out


def serialize_poly(poly):
    return [[list(e), "%d/%d" % (c.numerator, c.denominator)]
            for e, c in sorted(poly.items())]


def main() -> int:
    raw = open(sys.argv[1], "rb").read()
    w = json.loads(raw)
    A = [[parse_poly(e) for e in row] for row in w["A"]]
    B = [[parse_poly(e) for e in row] for row in w["B"]]
    MA = DomainMatrix.from_list([[to_ring(A[i][j]) for j in range(9)] for i in range(9)], DOM)
    MB = DomainMatrix.from_list([[to_ring(B[i][j]) for j in range(9)] for i in range(9)], DOM)
    print("computing det A (DomainMatrix over ZZ[x]) ...", flush=True)
    detA = from_ring(MA.det())
    print("det A terms=%d degrees=%s" % (len(detA), sorted({sum(e) for e in detA})), flush=True)
    print("computing det B (DomainMatrix over ZZ[x]) ...", flush=True)
    detB = from_ring(MB.det())
    print("det B terms=%d degrees=%s" % (len(detB), sorted({sum(e) for e in detB})), flush=True)
    out = {
        "witness_sha256": hashlib.sha256(raw).hexdigest(),
        "engine": "sympy %s DomainMatrix.det() over ZZ[x0..x5]" % sp.__version__,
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
