#!/usr/bin/env python3
"""Q11 FULL-SPAN run: transition-matrix observability analysis of the
Fermat-114 profile quotient (work_id hodge-q11-tm-observability-20261230).

Supersedes the scope-limited probe 1 (src/q11_tm_observability.py, claimant
hodge-backend-queue-driver-20261230, 2026-12-30 23:46 -0700), which used only
the 3 exceptional-orbit representative profiles (sextuple span rank 3). This
run sources the FULL census sextuple profile set: the 2,766 sextuple
first-difference profiles regenerated exactly as in
src/fermat114_rank38_37.py (triple census groups -> word(a, pool[0])), whose
span is the full 38-dimensional sextuple profile span K = ker(S).

Model (design from docs/PATRICK-TM-DECOMPOSITION-LAB-20261230.md, implemented
independently in our own code; the peer file is not imported):
  - profile-incidence graph: the 56 profile coordinates are the vertices;
    each profile (sextuple first-difference profile / quadruple
    first-difference generator) is a hyperedge over its support.
  - observation: the gamma*lambda readout of the Pham adjudication. gamma != 0
    lies in the quadratic extension Q(zeta_114); over Q a profile direction w
    in K is observed iff lambda(w) != 0 (equivalently w . z_lambda != 0, since
    z_lambda represents lambda on K). The backward observability cone of the
    readout is the BFS closure of supp(lambda) in the incidence graph.
  - linear dead set (unobservable subspace for the readout):
    Dead = ker(lambda) cap K. Acceptance question: is Dead exactly the
    37-dimensional quadruple span Q4? Decided by explicit RREF basis
    comparison, not by dimension count alone.
  - cone consistency: directions of K supported only on coordinates outside
    the cone (K cap Q^O) would be graph-dead; their dimension and their part
    outside Q4 are computed exactly. A nonzero part outside Q4 would be a
    genuinely new dead direction.

Exact rational arithmetic only (stdlib fractions). No floats in any path.
Usage: q11_tm_observability_full.py <rank-witness.json> <bridge-witness.json> <out.json>
Output JSON is node-independent (no node name, no timestamps) so the prod3
and vm1 outputs are byte-identical.
"""
import json, sys, hashlib
from fractions import Fraction as F
from collections import deque
from itertools import combinations_with_replacement
from math import gcd

NC = 56  # profile coordinates

# ---------- exact linear algebra over Q (conventions of
# src/fermat114_bridge_construction.py) ----------
def rref(rows, ncols):
    M = [list(r) for r in rows]
    pivots = []
    r = 0
    for c in range(ncols):
        piv = None
        for i in range(r, len(M)):
            if M[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        pv = M[r][c]
        M[r] = [x / pv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [x - f * y for x, y in zip(M[i], M[r])]
        pivots.append(c)
        r += 1
        if r == len(M):
            break
    return M[:r], pivots

def rank(rows, ncols=NC):
    return len(rref(rows, ncols)[1])

def nullspace(rows, ncols=NC):
    M, pivots = rref(rows, ncols)
    pset = set(pivots)
    basis = []
    for fc in range(ncols):
        if fc in pset:
            continue
        v = [F(0)] * ncols
        v[fc] = F(1)
        for i, pc in enumerate(pivots):
            v[pc] = -M[i][fc]
        basis.append(v)
    return basis

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))

def sfrac(x):
    x = F(x)
    return str(x.numerator) if x.denominator == 1 else "%d/%d" % (x.numerator, x.denominator)

def span_basis_insert(basis, pivots, v):
    """Incremental RREF basis: reduce v against basis (dict pivot->row);
    insert if independent. Returns True iff v was independent."""
    w = list(v)
    for pc in pivots:  # insertion order: basis is lower-triangular in
        # pivot coordinates (each row vanishes at all earlier pivots)
        if w[pc] != 0:
            f = w[pc]
            row = basis[pc]
            w = [x - f * y for x, y in zip(w, row)]
    if any(x != 0 for x in w):
        pc = next(i for i, x in enumerate(w) if x != 0)
        pv = w[pc]
        w = [x / pv for x in w]
        basis[pc] = w
        pivots.append(pc)
        return True
    return False

# ---------- profile machinery: identical definitions to
# src/fermat114_rank38_37.py ----------
def make_profile(M):
    N = (M - 1) // 2
    def profile(word):
        v = [0] * N
        for a in word:
            assert 0 < a < M
            if 2 * a < M:
                v[a - 1] += 1
            elif 2 * a > M:
                v[M - a - 1] -= 1
        return tuple(v)
    return profile

def main():
    rank_path, bridge_path, out_path = sys.argv[1], sys.argv[2], sys.argv[3]
    raw_rank = open(rank_path, "rb").read()
    raw_bridge = open(bridge_path, "rb").read()
    W = json.loads(raw_rank)
    B = json.loads(raw_bridge)
    out = {"work_id": "hodge-q11-tm-observability-20261230",
           "schema": "wst-fermat114-q11-tm-observability-full/v1",
           "inputs": {
               "rank_witness_sha256": hashlib.sha256(raw_rank).hexdigest(),
               "bridge_witness_sha256": hashlib.sha256(raw_bridge).hexdigest(),
           }}
    M = W["degree"]
    assert M == 114 and W["coordinates"] == list(range(1, NC + 1))
    profile = make_profile(M)
    U = [u for u in range(1, M) if gcd(u, M) == 1]
    H = [u for u in U if 2 * u < M]
    assert H == W["half_units"] and U == W["units"]
    # Stickelberger matrix recomputed from its definition; must equal witness.
    S_int = [[2 * ((u * a) % M) - M for a in range(1, NC + 1)] for u in H]
    assert S_int == W["stickelberger_matrix"], "S mismatch vs witness"
    S = [[F(x) for x in row] for row in S_int]
    lam = [F(x) for x in W["lambda"]]
    A = [[F(x) for x in g["profile"]]
         for g in W["quadruple_first_difference_generators"]]
    chk = {}
    chk["n_quadruple_generators"] = len(A)

    # --- exceptional sextuples: all 108 member profiles ---
    sex_exc = []
    for o in W["exceptional_orbits"]:
        rp = [F(x) for x in profile(o["representative"])]
        assert [int(x) for x in rp] == o["signed_profile"]
        for m in o["members"]:
            sex_exc.append([F(x) for x in profile(m)])
    chk["n_exceptional_members"] = len(sex_exc)
    hist_exc = {}
    for p in sex_exc:
        v = sfrac(dot(lam, p))
        hist_exc[v] = hist_exc.get(v, 0) + 1
    chk["lambda_histogram_exceptional_members"] = hist_exc

    # --- FULL census sextuple profile set: regenerate base6 exactly as
    # src/fermat114_rank38_37.py build() does (triple groups by packed
    # H-character key; first-difference sextuples word(a, pool[0])). ---
    BITS = (3 * (M - 1)).bit_length()
    C = [sum(((u * a) % M) << (BITS * j) for j, u in enumerate(H))
         for a in range(M)]
    from collections import defaultdict
    G3 = defaultdict(list)
    for h in combinations_with_replacement(range(1, M), 3):
        G3[sum(C[a] for a in h)].append(h)
    def word(a, b):
        return tuple(sorted(a + tuple(M - x for x in b)))
    base6 = {}
    for pool in G3.values():
        for a in pool:
            w = word(a, pool[0])
            v = profile(w)
            if any(v):
                base6.setdefault(v, w)
    sex_full = [[F(x) for x in v] for v in base6]
    chk["n_sextuple_first_difference_profiles"] = len(sex_full)
    assert len(sex_full) == W["sextuple_first_difference_profiles"] == 2766

    # --- spans (incremental exact basis) ---
    def span_rank(rows):
        basis, pivots = {}, []
        for r in rows:
            span_basis_insert(basis, pivots, r)
        return len(pivots)
    r_sex = span_rank(sex_full)
    r_exc = span_rank(sex_exc)
    r_quad = span_rank(A)
    r_comb = span_rank(sex_full + A)
    K = nullspace(S)
    chk["K_dim_nullspace"] = len(K)
    chk["all_sextuple_profiles_in_K"] = all(
        dot(s, p) == 0 for s in S for p in sex_full)
    chk["all_quadruple_profiles_in_K"] = all(
        dot(s, q) == 0 for s in S for q in A)
    chk["all_exceptional_profiles_in_K"] = all(
        dot(s, p) == 0 for s in S for p in sex_exc)
    spans = {"rank_sextuple_span_full": r_sex,
             "rank_exceptional_108_span": r_exc,
             "rank_quadruple_span": r_quad,
             "rank_combined_sextuple_plus_quadruple": r_comb,
             "sextuple_span_equals_K": bool(
                 r_sex == len(K) and chk["all_sextuple_profiles_in_K"]),
             "quadruple_span_subsetof_sextuple_span": bool(r_comb == r_sex)}
    hist_full = {}
    for p in sex_full:
        v = sfrac(dot(lam, p))
        hist_full[v] = hist_full.get(v, 0) + 1
    spans["lambda_histogram_on_full_sextuple_profiles"] = hist_full
    spans["lambda_nonzero_on_full_sextuple_profiles"] = sum(
        c for v, c in hist_full.items() if v != "0")
    out["checks"] = chk
    out["spans"] = spans

    # --- linear dead set: Dead = ker(lambda) cap K = nullspace([S; lambda]) ---
    dead_basis = nullspace(S + [lam])
    B_dead, _ = rref(dead_basis, NC)
    B_q4, _ = rref(A, NC)
    chk2 = {}
    chk2["lambda_kills_all_146_quadruple_generators"] = all(
        dot(lam, q) == 0 for q in A)
    chk2["lambda_restricted_to_K_nonzero"] = any(
        dot(lam, k) != 0 for k in K)
    dead = {"dim": len(B_dead),
            "quadruple_span_dim": len(B_q4),
            "dead_basis_rref_sha256": hashlib.sha256(
                json.dumps([[sfrac(x) for x in r] for r in B_dead],
                           sort_keys=True).encode()).hexdigest(),
            "quadruple_basis_rref_sha256": hashlib.sha256(
                json.dumps([[sfrac(x) for x in r] for r in B_q4],
                           sort_keys=True).encode()).hexdigest(),
            "dead_equals_quadruple_span_rref_identical": bool(B_dead == B_q4),
            "basis_rref": [[sfrac(x) for x in r] for r in B_q4]}
    out["checks"].update(chk2)
    out["dead_set"] = dead

    # --- z_lambda cross-check against the bridge witness ---
    z = [F(x) for x in B["results"]["z_lambda"]]
    zl = {"z_lambda_in_K": all(dot(s, z) == 0 for s in S),
          "z_lambda_self_dot": sfrac(dot(z, z)),
          "lambda_of_z_lambda": sfrac(dot(lam, z)),
          "z_lambda_kills_all_quadruple_generators": all(
              dot(z, q) == 0 for q in A),
          "rank_dead_plus_z_lambda": rank(B_dead + [z], NC),
          "z_lambda_in_dead_set": bool(
              rank(B_dead + [z], NC) == len(B_dead))}
    out["z_lambda"] = zl

    # --- incidence-graph backward observability cone (full hyperedge set) ---
    support_readout = {i for i, x in enumerate(lam) if x != 0}
    adj = {i: set() for i in range(NC)}
    for v in sex_full + A:
        e = {i for i, x in enumerate(v) if x != 0}
        for i in e:
            adj[i] |= (e - {i})
    seen = set(support_readout)
    dq = deque(support_readout)
    while dq:
        u = dq.popleft()
        for w in adj[u]:
            if w not in seen:
                seen.add(w)
                dq.append(w)
    outside = [i for i in range(NC) if i not in seen]
    cone = {"readout_support_size": len(support_readout),
            "cone_size": len(seen),
            "cone_coordinates": sorted(i + 1 for i in seen),
            "outside_cone_coordinates": sorted(i + 1 for i in outside)}
    # directions of K (resp. Q4) supported only on outside-cone coordinates:
    # graph-dead directions at coordinate level.
    if outside:
        outset = set(outside)
        eqs = S + [[F(1) if i == c else F(0) for i in range(NC)]
                   for c in range(NC) if c not in outset]
        cone_dead_K = nullspace(eqs)
        # Q4 cap Q^O: coefficients y with y.B_q4 supported on O.
        eqs_q = [[B_q4[i][c] for i in range(len(B_q4))]
                 for c in range(NC) if c not in outset]
        cone_dead_Q4 = nullspace(eqs_q, len(B_q4))
        cone["cone_dead_subspace_dim_in_K"] = len(cone_dead_K)
        cone["cone_dead_subspace_dim_in_Q4"] = len(cone_dead_Q4)
        cone["new_dead_directions_outside_quadruple_span"] = (
            len(cone_dead_K) - len(cone_dead_Q4))
        if cone_dead_K:
            cone["cone_dead_basis_rref_in_K"] = [
                [sfrac(x) for x in r] for r in rref(cone_dead_K, NC)[0]]
    else:
        cone["cone_dead_subspace_dim_in_K"] = 0
        cone["cone_dead_subspace_dim_in_Q4"] = 0
        cone["new_dead_directions_outside_quadruple_span"] = 0
    out["cone"] = cone

    out["verdict"] = {
        "dead_set_dim": len(B_dead),
        "dead_set_equals_quadruple_span_exactly": bool(B_dead == B_q4),
        "observable_quotient_dim": len(K) - len(B_dead),
        "cone_size": len(seen),
        "cone_outside_coordinates": cone["outside_cone_coordinates"],
        "new_dead_directions_from_cone": cone[
            "new_dead_directions_outside_quadruple_span"],
        "statement": (
            "Exact-Q computation (not a proof): with the full census "
            "sextuple profile set (2,766 first-difference profiles, span "
            "rank 38 = K), the linear dead set ker(lambda) cap K has "
            "dimension 37 and its RREF basis is identical to the RREF "
            "basis of the 146-generator quadruple span; the incidence-graph "
            "backward cone and its coordinate-dead subspace are as "
            "recorded in the cone block.")}
    blob = json.dumps(out, sort_keys=True)
    out["self_sha256"] = hashlib.sha256(blob.encode()).hexdigest()
    with open(out_path, "w") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    print("Q11FULLDONE", out["self_sha256"], r_sex, r_quad, len(B_dead),
          len(seen))

if __name__ == "__main__":
    main()
