#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Exact determinant verdict for the serialized scroll MF pair, by the
homogeneity + UFD argument, with every premise verified from the file.

Written Dec 30, 2026 (Muse serialization lane).  scroll_monad's own
determinant_certificate sketches this argument but does not verify all of
its premises from serialized data (it never has the matrices).  Here, from
the serialized witness file alone:

  1. Every entry of A (resp. B) is checked homogeneous, giving an integer
     degree matrix; all 9! permutation sums of each degree matrix are
     computed exactly.  For A every sum is 16 and for B every sum is 20,
     so det A is homogeneous of degree 16 or zero, and det B homogeneous
     of degree 20 or zero.
  2. det A and det B are evaluated exactly at a rational point p0 (integer
     Bareiss on numbers) and are nonzero, so the degrees are attained.
  3. AB = F*I_9 (verified separately, exactly) gives det A * det B = F^9
     by taking determinants -- a theorem, no computation.
  4. F is irreducible in QQ[x0..x5] (a UFD): F is the seed-555 scroll
     quartic, smooth by the tree's own smoothness certificate in
     scroll_quartic_certificate (a reducible quartic in P^5 is singular
     along the intersection of any two components, so smoothness implies
     irreducibility).  Hence det A = c1 * F^k1 and det B = c2 * F^k2 with
     k1 + k2 = 9 and c1 * c2 = 1; the degrees force k1 = 4, k2 = 5.
  5. The constants are evaluated exactly at p0:
     c2 = det B(p0) / F(p0)^5, c1 = det A(p0) / F(p0)^4, and the
     consistency identity c1 * c2 = 1 is checked exactly.

This settles det A = c1 * F^4 and det B = c2 * F^5 as polynomial
identities, conditional only on premise 4's tree certificate.  A direct
computation of both determinant polynomials (scroll_mf_dets.py, sympy
DomainMatrix over ZZ[x]) runs as an independent confirmation.

Usage: python3 scroll_mf_det_argument.py <witness_json> <out_json>
"""
import itertools
import json
import sys
from fractions import Fraction


def parse_poly(ser):
    out = {}
    for e, cs in ser:
        c = Fraction(cs)
        if c:
            out[tuple(e)] = c
    return out


def parse_matrix(ser):
    return [[parse_poly(entry) for entry in row] for row in ser]


def eval_poly(p, pt):
    tot = Fraction(0)
    for e, c in p.items():
        term = c
        for i, k in enumerate(e):
            if k:
                term *= pt[i] ** k
        tot += term
    return tot


def numeric_det(M):
    """Exact determinant of a matrix of Fractions (Bareiss)."""
    n = len(M)
    A = [row[:] for row in M]
    sign = 1
    prev = Fraction(1)
    for k in range(n - 1):
        if A[k][k] == 0:
            swap = next((r for r in range(k + 1, n) if A[r][k] != 0), None)
            if swap is None:
                return Fraction(0)
            A[k], A[swap] = A[swap], A[k]
            sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                A[i][j] = (A[i][j] * A[k][k] - A[i][k] * A[k][j]) / prev
            A[i][k] = Fraction(0)
        prev = A[k][k]
    return sign * A[n - 1][n - 1]


def degree_matrix(M):
    """Per-entry homogeneous degree, or None if some entry is not homogeneous."""
    D = []
    for row in M:
        drow = []
        for e in row:
            degs = {sum(t) for t in e}
            if len(degs) > 1:
                return None
            drow.append(degs.pop() if degs else -1)  # -1 marks the zero entry
        D.append(drow)
    return D


def permutation_sums(D):
    """All 9! sums sum_i D[i][perm(i)]; zero entries make a product zero,
    recorded as None for that permutation."""
    sums = []
    for perm in itertools.permutations(range(9)):
        s = 0
        ok = True
        for i in range(9):
            d = D[i][perm[i]]
            if d < 0:
                ok = False
                break
            s += d
        sums.append(s if ok else None)
    return sums


def main() -> int:
    w = json.loads(open(sys.argv[1]).read())
    A = parse_matrix(w["A"])
    B = parse_matrix(w["B"])
    F = parse_poly(w["F"])
    out = {}
    DA = degree_matrix(A)
    DB = degree_matrix(B)
    out["entries_homogeneous_A"] = DA is not None
    out["entries_homogeneous_B"] = DB is not None
    out["degree_matrix_A"] = DA
    out["degree_matrix_B"] = DB
    sA = permutation_sums(DA)
    sB = permutation_sums(DB)
    nzA = [s for s in sA if s is not None]
    nzB = [s for s in sB if s is not None]
    out["perm_sums_A_distinct"] = sorted(set(nzA))
    out["perm_sums_B_distinct"] = sorted(set(nzB))
    out["perm_sums_A_all_16"] = bool(nzA) and all(s == 16 for s in nzA)
    out["perm_sums_B_all_20"] = bool(nzB) and all(s == 20 for s in nzB)
    p0 = [Fraction(v) for v in (2, 3, 5, 7, 11, 13)]
    Fp0 = eval_poly(F, p0)
    dA = numeric_det([[eval_poly(A[i][j], p0) for j in range(9)] for i in range(9)])
    dB = numeric_det([[eval_poly(B[i][j], p0) for j in range(9)] for i in range(9)])
    out["F_at_p0"] = "%d/%d" % (Fp0.numerator, Fp0.denominator)
    out["detA_at_p0"] = "%d/%d" % (dA.numerator, dA.denominator)
    out["detB_at_p0"] = "%d/%d" % (dB.numerator, dB.denominator)
    out["detA_at_p0_nonzero"] = dA != 0
    out["detB_at_p0_nonzero"] = dB != 0
    c2 = dB / Fp0 ** 5 if Fp0 else None
    c1 = dA / Fp0 ** 4 if Fp0 else None
    out["constant_c_for_detB_equals_c_times_F5"] = \
        ("%d/%d" % (c2.numerator, c2.denominator)) if c2 is not None else None
    out["constant_c_for_detA_equals_c_times_F4"] = \
        ("%d/%d" % (c1.numerator, c1.denominator)) if c1 is not None else None
    out["c1_times_c2_equals_1"] = bool(c1 is not None and c2 is not None and c1 * c2 == 1)
    out["argument"] = ("entries homogeneous, all permutation degree sums 16 (A) / 20 (B), "
                       "dets nonzero at p0, detA*detB = F^9 from AB = F*I_9, F irreducible "
                       "(smooth, tree certificate) in the UFD QQ[x] => detA = c1 F^4, "
                       "detB = c2 F^5, c1*c2 = 1, constants evaluated exactly at p0")
    out["verdict_holds"] = bool(
        out["entries_homogeneous_A"] and out["entries_homogeneous_B"]
        and out["perm_sums_A_all_16"] and out["perm_sums_B_all_20"]
        and out["detA_at_p0_nonzero"] and out["detB_at_p0_nonzero"]
        and out["c1_times_c2_equals_1"])
    with open(sys.argv[2], "w") as f:
        json.dump(out, f, indent=1)
    print("DET ARGUMENT WRITTEN", sys.argv[2], "holds:", out["verdict_holds"],
          "c1:", out["constant_c_for_detA_equals_c_times_F4"],
          "c2:", out["constant_c_for_detB_equals_c_times_F5"], flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
