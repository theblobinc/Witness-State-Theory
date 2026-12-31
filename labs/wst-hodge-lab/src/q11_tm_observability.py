#!/usr/bin/env python3
"""Q11. Transition-matrix observability analysis of the Fermat-114 profile quotient.
work_id: hodge-q11-tm-observability-20261230 (claimant hodge-backend-queue-driver-20261230)
Exact rational arithmetic only (stdlib fractions). No floats in any verdict path.

Model (from docs/PATRICK-TM-DECOMPOSITION-LAB-20261230.md design, implemented
independently here): the profile-incidence graph has the 56 profile coordinates
as vertices; each profile (sextuple signed profile / quadruple first-difference
generator) is a hyperedge over its support. The readout is the gamma*lambda
functional (Pham adjudication): gamma != 0 in its quadratic extension, so over Q
a profile direction is observed iff lambda pairs nonzero with it. The backward
observability cone of the readout is computed on the incidence graph from the
readout's coordinate support; the linear dead set is ker(lambda) intersected
with the sextuple profile span. Verdict compares the dead set against the
37-dimensional quadruple span.
"""
import json, sys, hashlib
from fractions import Fraction
from collections import deque

SRC = sys.argv[1]
OUT = sys.argv[2]
NODE = sys.argv[3]

def rank_q(rows):
    """Rank over Q of a list of Fraction vectors (gaussian elimination)."""
    m = [list(r) for r in rows if any(r)]
    if not m:
        return 0
    n = len(m[0]); r = 0
    for c in range(n):
        piv = None
        for i in range(r, len(m)):
            if m[i][c] != 0:
                piv = i; break
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        pv = m[r][c]
        m[r] = [x / pv for x in m[r]]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
        if r == len(m):
            break
    return r

def in_span_q(basis_rows, v):
    return rank_q(basis_rows + [v]) == rank_q(basis_rows)

def main():
    d = json.load(open(SRC))
    out = {"work_id": "hodge-q11-tm-observability-20261230", "node": NODE}
    out["top_level_keys"] = sorted(d.keys())
    coords = d.get("coordinates", [])
    out["n_coordinates"] = len(coords)
    n = len(coords)
    orbits = d.get("exceptional_orbits", [])
    sex = []
    for o in orbits:
        sp = o.get("signed_profile")
        if sp:
            sex.append([Fraction(x) for x in sp])
    out["n_exceptional_orbits"] = len(orbits)
    out["n_sextuple_profiles"] = len(sex)
    gens = d.get("quadruple_first_difference_generators", [])
    quad = []
    for g in gens:
        p = g.get("profile")
        if p:
            quad.append([Fraction(x) for x in p])
    out["n_quadruple_generators"] = len(quad)
    out["hodge_profile_kernel_dimension"] = d.get("hodge_profile_kernel_dimension")
    out["lambda_kills_every_quadruple_recorded"] = d.get("lambda_kills_every_quadruple")
    lam_raw = d.get("lambda")
    out["lambda_type"] = type(lam_raw).__name__
    out["lambda_raw"] = lam_raw if not isinstance(lam_raw, list) else "LIST len=%d" % len(lam_raw)
    r_sex = rank_q(sex)
    r_quad = rank_q(quad)
    r_all = rank_q(sex + quad)
    out["rank_sextuple_span"] = r_sex
    out["rank_quadruple_span"] = r_quad
    out["rank_combined"] = r_all
    out["quadruple_span_subsetof_sextuple_span"] = (r_all == r_sex)
    # lambda as a functional on profile space, if it is a coordinate vector
    verdict = {}
    if isinstance(lam_raw, list) and len(lam_raw) == n:
        lam = [Fraction(x) for x in lam_raw]
        def pair(v):
            return sum(a * b for a, b in zip(lam, v))
        out["lambda_quadruple_pairings_all_zero"] = all(pair(g) == 0 for g in quad)
        sex_pairings = [pair(s) for s in sex]
        out["lambda_sextuple_pairings_nonzero_count"] = sum(1 for x in sex_pairings if x != 0)
        out["lambda_sextuple_pairings_values"] = sorted(set(str(x) for x in sex_pairings))
        # dead set = ker(lambda) cap sextuple span: dim = r_sex - rank of lambda restricted
        # lambda restricted to span(sex) is nonzero iff some pairing != 0
        dead_dim = r_sex - (1 if any(x != 0 for x in sex_pairings) else 0)
        verdict["dead_set_dim_linear"] = dead_dim
        verdict["dead_set_equals_quadruple_span"] = bool(
            dead_dim == r_quad and r_all == r_sex)
        # incidence graph backward cone from readout support
        support_readout = {i for i, x in enumerate(lam) if x != 0}
        edges = []
        for v in sex + quad:
            edges.append({i for i, x in enumerate(v) if x != 0})
        adj = {i: set() for i in range(n)}
        for e in edges:
            for i in e:
                adj[i] |= (e - {i})
        seen = set(support_readout); dq = deque(support_readout)
        while dq:
            u = dq.popleft()
            for w in adj[u]:
                if w not in seen:
                    seen.add(w); dq.append(w)
        verdict["cone_size"] = len(seen)
        verdict["cone_coordinates"] = sorted(coords[i] for i in seen)
        verdict["outside_cone_coordinates"] = sorted(coords[i] for i in range(n) if i not in seen)
    else:
        verdict["lambda_functional_vector_available"] = False
    out["verdict"] = verdict
    blob = json.dumps(out, sort_keys=True)
    out["self_sha256"] = hashlib.sha256(blob.encode()).hexdigest()
    with open(OUT, "w") as f:
        json.dump(out, f, indent=1, sort_keys=True)
    print("Q11DONE", NODE, out["self_sha256"], r_sex, r_quad, r_all)

if __name__ == "__main__":
    main()
