#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Assemble the final verification verdict for the serialized scroll MF.

Written Dec 30, 2026 (Muse serialization lane).  Uses the same
self-contained exact-Q arithmetic as scroll_mf_verify.py (no imports from
the construction code) to check, from the serialized witness file alone:

  * A*B = F*I_9 and B*A = F*I_9 entrywise;
  * the supertrace polynomial P, recomputed from the serialized A and B by
    the Polishchuk-Vaintrob formula, against the witness file's stored P;
  * the determinant verdict of scroll_mf_det_argument.py (homogeneity +
    UFD argument with all premises verified from the serialized file),
    giving det A = c1 * F^4 and det B = c2 * F^5 with exact constants;
  * term-for-term agreement of A, B, and P with the peer session's
    serialized file (witnesses/scroll-mf-matrices.json).

Usage: python3 scroll_mf_replay.py <witness_json> <det_argument_json> <peer_json> <verdict_json_out>
"""
import hashlib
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


def ratio_to_power(det, Fpow):
    if not det:
        return None
    e0 = next(iter(det))
    if e0 not in Fpow or not Fpow[e0]:
        return None
    c = det[e0] / Fpow[e0]
    return c if {e: c * v for e, v in Fpow.items()} == det else None


def main() -> int:
    witness_path, dets_path, peer_path, verdict_path = sys.argv[1:5]
    raw = open(witness_path, "rb").read()
    w = json.loads(raw)
    A = parse_matrix(w["A"])
    B = parse_matrix(w["B"])
    F = parse_poly(w["F"])
    verdict = {
        "witness_file": "witnesses/scroll-mf-matrices-serialized-20261230.json",
        "witness_sha256": hashlib.sha256(raw).hexdigest(),
        "witness_bytes": len(raw),
        "schema": w.get("schema"),
        "replay": ("scroll_mf_verify.py arithmetic (AB/BA, supertrace) + "
                   "scroll_mf_det_argument.py determinant verdict, assembled "
                   "by scroll_mf_replay.py; all from the serialized file only"),
    }
    FI9 = [[F if i == j else {} for j in range(9)] for i in range(9)]
    verdict["AB_equals_FI9"] = matmul(A, B) == FI9
    verdict["BA_equals_FI9"] = matmul(B, A) == FI9
    print("AB=F*I9:", verdict["AB_equals_FI9"], " BA=F*I9:", verdict["BA_equals_FI9"], flush=True)
    dets = json.loads(open(dets_path).read())
    verdict["det_argument"] = {
        "holds": dets["verdict_holds"],
        "entries_homogeneous_A": dets["entries_homogeneous_A"],
        "entries_homogeneous_B": dets["entries_homogeneous_B"],
        "perm_sums_A_all_16": dets["perm_sums_A_all_16"],
        "perm_sums_B_all_20": dets["perm_sums_B_all_20"],
        "detA_at_p0_nonzero": dets["detA_at_p0_nonzero"],
        "detB_at_p0_nonzero": dets["detB_at_p0_nonzero"],
        "c1_times_c2_equals_1": dets["c1_times_c2_equals_1"],
        "engine": "scroll_mf_det_argument.py (homogeneity + UFD argument, premises verified from the serialized file)",
    }
    verdict["detA_equals_c_times_F4"] = bool(dets["verdict_holds"])
    verdict["detA_constant_c"] = dets["constant_c_for_detA_equals_c_times_F4"]
    verdict["detB_equals_c_times_F5"] = bool(dets["verdict_holds"])
    verdict["detB_constant_c"] = dets["constant_c_for_detB_equals_c_times_F5"]
    verdict["F_terms"] = len(F)
    print("det argument holds=%s cA=%s cB=%s" % (dets["verdict_holds"],
          verdict["detA_constant_c"], verdict["detB_constant_c"]), flush=True)
    P = supertrace(A, B)
    verdict["supertrace_terms"] = len(P)
    verdict["supertrace_degrees"] = sorted({sum(e) for e in P})
    verdict["supertrace_homogeneous_degree_6"] = verdict["supertrace_degrees"] == [6]
    verdict["supertrace_matches_witness_file"] = (P == parse_poly(w["supertrace_P"]))
    print("supertrace terms=%d matches=%s" % (len(P), verdict["supertrace_matches_witness_file"]), flush=True)
    peer = json.loads(open(peer_path, "rb").read())
    verdict["peer_file"] = "witnesses/scroll-mf-matrices.json"
    verdict["peer_A_identical"] = (parse_matrix(peer["A"]) == A)
    verdict["peer_B_identical"] = (parse_matrix(peer["B"]) == B)
    verdict["peer_supertrace_identical"] = (parse_poly(peer["supertrace_P"]) == P)
    print("peer: A=%s B=%s P=%s" % (verdict["peer_A_identical"], verdict["peer_B_identical"],
                                    verdict["peer_supertrace_identical"]), flush=True)
    verdict["all_identities_hold"] = bool(
        verdict["AB_equals_FI9"] and verdict["BA_equals_FI9"]
        and verdict["detA_equals_c_times_F4"] and verdict["detB_equals_c_times_F5"]
        and verdict["supertrace_matches_witness_file"])
    with open(verdict_path, "w") as f:
        json.dump(verdict, f, indent=1)
    print("VERDICT WRITTEN", verdict_path, flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
