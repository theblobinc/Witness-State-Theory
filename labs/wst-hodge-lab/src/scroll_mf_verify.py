#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Independent exact-Q replay of the serialized scroll matrix factorization.

Written Dec 30, 2026 (Muse serialization lane).  This verifier is
deliberately independent of the construction code: it imports nothing from
scroll_monad, apolarity_extractor, or scroll_quartic_certificate.  It reads
ONLY a serialized witness file (JSON, exact rational coefficients), rebuilds
the polynomial matrices with its own arithmetic over QQ, and checks:

  * A*B = F*I_9 and B*A = F*I_9 entrywise, exactly;
  * det A and det B as polynomials, by fraction-free Bareiss elimination
    over QQ[x0..x5] with exact polynomial division -- the check that
    scroll_monad.determinant_certificate does not perform (it evaluates at
    one rational point and argues from homogeneity and irreducibility);
  * whether det B = c * F^5 and det A = c' * F^4 as polynomials, with the
    constants determined exactly (the peer claim, from the FU43 replay, is
    det A = F^4 and det B = F^5, i.e. c = c' = 1);
  * the Polishchuk-Vaintrob supertrace polynomial P, recomputed from the
    serialized A and B by the formula stated in scroll_monad's docstring
    (P = tr(dB0 dA1 dB2 dA3 dB4 dA5) - tr(dA0 dB1 dA2 dB3 dA4 dB5)),
    its term count and homogeneity;
  * optionally, term-for-term agreement with a second serialized file
    (used to compare against the peer session's witnesses/scroll-mf-matrices.json).

Usage: python3 scroll_mf_verify.py <witness_json> [peer_json] <verdict_json_out>
"""
import hashlib
import json
import sys
from fractions import Fraction

ZERO = {}


def parse_poly(ser):
    """[[exp, "num/den"], ...] -> {exp_tuple: Fraction}."""
    out = {}
    for e, cs in ser:
        c = Fraction(cs)
        if c:
            out[tuple(e)] = c
    return out


def parse_matrix(ser):
    return [[parse_poly(entry) for entry in row] for row in ser]


def padd(p, q):
    if not p:
        return dict(q)
    if not q:
        return dict(p)
    out = dict(p)
    for e, c in q.items():
        v = out.get(e, Fraction(0)) + c
        if v:
            out[e] = v
        elif e in out:
            del out[e]
    return out


def pneg(p):
    return {e: -c for e, c in p.items()}


def pmul(p, q):
    if not p or not q:
        return {}
    out = {}
    for e1, c1 in p.items():
        for e2, c2 in q.items():
            e = tuple(a + b for a, b in zip(e1, e2))
            out[e] = out.get(e, Fraction(0)) + c1 * c2
    return {e: c for e, c in out.items() if c}


def ppartial(p, i):
    out = {}
    for e, c in p.items():
        if e[i]:
            ne = list(e)
            ne[i] -= 1
            out[tuple(ne)] = c * e[i]
    return out


def matmul(X, Y):
    n, m, p = len(X), len(Y), len(Y[0])
    out = [[{} for _ in range(p)] for _ in range(n)]
    for i in range(n):
        for k in range(m):
            if not X[i][k]:
                continue
            for j in range(p):
                if Y[k][j]:
                    out[i][j] = padd(out[i][j], pmul(X[i][k], Y[k][j]))
    return out


def _lt(p):
    """Leading term under graded lex order (total degree, then lex)."""
    e = max(p, key=lambda t: (sum(t), t))
    return e, p[e]


def pdiv_exact(num, den):
    """Exact quotient num/den in QQ[x]; raises if not exactly divisible."""
    if not num:
        return {}
    if not den:
        raise ZeroDivisionError("polynomial division by zero")
    de, dc = _lt(den)
    quot = {}
    rem = dict(num)
    while rem:
        re_, rc = _lt(rem)
        if any(a < b for a, b in zip(re_, de)):
            raise ArithmeticError("inexact polynomial division")
        te = tuple(a - b for a, b in zip(re_, de))
        tc = rc / dc
        quot[te] = quot.get(te, Fraction(0)) + tc
        rem = padd(rem, pneg(pmul({te: tc}, den)))
    return {e: c for e, c in quot.items() if c}


def bareiss_det(M):
    """Determinant of a matrix of polynomials, fraction-free Bareiss."""
    n = len(M)
    A = [[dict(M[i][j]) for j in range(n)] for i in range(n)]
    sign = 1
    prev = {(): Fraction(1)}
    for k in range(n - 1):
        if not A[k][k]:
            swap = None
            for r in range(k + 1, n):
                if A[r][k]:
                    swap = r
                    break
            if swap is None:
                return {}
            A[k], A[swap] = A[swap], A[k]
            sign = -sign
        pivot = A[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                num = padd(pmul(A[i][j], pivot), pneg(pmul(A[i][k], A[k][j])))
                A[i][j] = pdiv_exact(num, prev) if prev != {(): Fraction(1)} else num
            A[i][k] = {}
        prev = pivot
        print("  bareiss round %d done (pivot terms=%d)" % (k, len(pivot)), flush=True)
    det = A[n - 1][n - 1]
    return pneg(det) if sign < 0 else det


def poly_pow(p, n):
    out = {(): Fraction(1)}
    for _ in range(n):
        out = pmul(out, p)
    return out


def ratio_to_power(det, Fpow):
    """Return c (Fraction) with det == c * Fpow exactly, else None."""
    if not det:
        return None
    e0 = next(iter(det))
    if e0 not in Fpow or not Fpow[e0]:
        return None
    c = det[e0] / Fpow[e0]
    scaled = {e: c * v for e, v in Fpow.items()}
    return c if scaled == det else None


def supertrace(A, B):
    dA = [[[ppartial(e, i) for e in row] for row in A] for i in range(6)]
    dB = [[[ppartial(e, i) for e in row] for row in B] for i in range(6)]

    def trace(M):
        tot = {}
        for i in range(len(M)):
            tot = padd(tot, M[i][i])
        return tot

    E = dB[0]
    for M in (dA[1], dB[2], dA[3], dB[4], dA[5]):
        E = matmul(E, M)
    O = dA[0]
    for M in (dB[1], dA[2], dB[3], dA[4], dB[5]):
        O = matmul(O, M)
    return padd(trace(E), pneg(trace(O)))


def canon(poly):
    return sorted((list(e), "%d/%d" % (c.numerator, c.denominator))
                  for e, c in poly.items())


def main() -> int:
    witness_path = sys.argv[1]
    peer_path = sys.argv[2] if len(sys.argv) > 3 else None
    verdict_path = sys.argv[-1]
    raw = open(witness_path, "rb").read()
    w = json.loads(raw)
    A = parse_matrix(w["A"])
    B = parse_matrix(w["B"])
    F = parse_poly(w["F"])
    verdict = {
        "witness_file": witness_path,
        "witness_sha256": hashlib.sha256(raw).hexdigest(),
        "witness_bytes": len(raw),
        "schema": w.get("schema"),
    }
    # 1. MF identities
    FI9 = [[F if i == j else {} for j in range(9)] for i in range(9)]
    verdict["AB_equals_FI9"] = matmul(A, B) == FI9
    verdict["BA_equals_FI9"] = matmul(B, A) == FI9
    print("AB=F*I9:", verdict["AB_equals_FI9"], " BA=F*I9:", verdict["BA_equals_FI9"], flush=True)
    # 2. Polynomial determinants
    print("computing det A ...", flush=True)
    detA = bareiss_det(A)
    print("computing det B ...", flush=True)
    detB = bareiss_det(B)
    F4 = poly_pow(F, 4)
    F5 = pmul(F4, F)
    cA = ratio_to_power(detA, F4)
    cB = ratio_to_power(detB, F5)
    verdict["detA_terms"] = len(detA)
    verdict["detA_degrees"] = sorted({sum(e) for e in detA})
    verdict["detA_equals_c_times_F4"] = cA is not None
    verdict["detA_constant_c"] = ("%d/%d" % (cA.numerator, cA.denominator)) if cA is not None else None
    verdict["detB_terms"] = len(detB)
    verdict["detB_degrees"] = sorted({sum(e) for e in detB})
    verdict["detB_equals_c_times_F5"] = cB is not None
    verdict["detB_constant_c"] = ("%d/%d" % (cB.numerator, cB.denominator)) if cB is not None else None
    verdict["F_terms"] = len(F)
    print("detA: terms=%d degrees=%s c=%s" % (len(detA), verdict["detA_degrees"], verdict["detA_constant_c"]), flush=True)
    print("detB: terms=%d degrees=%s c=%s" % (len(detB), verdict["detB_degrees"], verdict["detB_constant_c"]), flush=True)
    # 3. Supertrace
    P = supertrace(A, B)
    verdict["supertrace_terms"] = len(P)
    verdict["supertrace_degrees"] = sorted({sum(e) for e in P})
    verdict["supertrace_homogeneous_degree_6"] = verdict["supertrace_degrees"] == [6]
    P_file = parse_poly(w["supertrace_P"])
    verdict["supertrace_matches_witness_file"] = (P == P_file)
    print("supertrace: terms=%d degrees=%s matches file=%s"
          % (len(P), verdict["supertrace_degrees"], verdict["supertrace_matches_witness_file"]), flush=True)
    # 4. Peer comparison
    if peer_path:
        peer = json.loads(open(peer_path, "rb").read())
        pA = parse_matrix(peer["A"])
        pB = parse_matrix(peer["B"])
        pP = parse_poly(peer["supertrace_P"])
        verdict["peer_file"] = peer_path
        verdict["peer_A_identical"] = (pA == A)
        verdict["peer_B_identical"] = (pB == B)
        verdict["peer_supertrace_identical"] = (pP == P)
        print("peer comparison: A=%s B=%s P=%s"
              % (verdict["peer_A_identical"], verdict["peer_B_identical"],
                 verdict["peer_supertrace_identical"]), flush=True)
    verdict["all_identities_hold"] = bool(
        verdict["AB_equals_FI9"] and verdict["BA_equals_FI9"]
        and verdict["supertrace_matches_witness_file"])
    with open(verdict_path, "w") as f:
        json.dump(verdict, f, indent=1)
    print("VERDICT WRITTEN", verdict_path, flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
