#!/usr/bin/env python3
"""Carrier-route seed test at Fermat degree 114 (work_id fermat114-carrier-seed-20261231).

Question: do the classes of the verified carrier certificate (rStation paper 184,
Kang-free; adjudication docs/FERMAT-114-CARRIER-CERTIFICATE-ADJUDICATION-20261230.md)
determine profiles in the tree's signed-profile model (src/fermat114_rank38_37.py),
and if so, what are their pairings with the bridge obstruction vector z_lambda?

Exact integer/rational arithmetic only (Python standard library). Definitions:
- Profile coordinates: R_114/D_114 is free abelian on e_1..e_56 with
  e_{-a} = -e_a, e_57 = 0, e_0 = 0; a residue r (mod 114) contributes
  +e_r (r<57), -e_{114-r} (r>57), 0 (r in {0,57}). This is exactly the
  `profile` map of src/fermat114_rank38_37.py extended linearly to formal sums.
- K = ker(Stickleberger matrix S) in Q^56, dim 38 (S as in the tree script).
- lambda: the tree's integer separator functional (witnesses/fermat114-rank38-37.json).
- z_lambda: the dot-product representative of lambda|_K (witness JSON of the
  bridge construction); z_lambda.z_lambda = 40/9; for v in K, v.z_lambda = lambda(v).
- Standard elements (paper 184, via the adjudication doc):
  s_l(a) = sum_{j<l} e_{a + 114j/l} + e_{-l*a}; admissible iff, writing
  a = i*g with g = gcd(a,114), e = 114/g: l | e, l does not divide i, e/l >= 3.
- beta = chi_1+chi_2+chi_3+chi_4 with chi = (5,1,108), (25,57,32), (39,109,80),
  (43,82,103) (paper 184's Hodge four-tensor, adjudication item V1).
- rho = (23,41,64,66,71,77), MMRV's representative of xi_57.
"""
import json, sys
from fractions import Fraction
from math import gcd

M = 114
N = 56

def eres(r):
    """Coordinate vector (length 56, ints) of the symbol e_r, r taken mod 114."""
    r %= M
    v = [0] * N
    if r == 0 or r == 57:
        return v
    if r < 57:
        v[r - 1] += 1
    else:
        v[M - r - 1] -= 1
    return v

def vadd(*vs):
    return [sum(x) for x in zip(*vs)]

def vsub(a, b):
    return [x - y for x, y in zip(a, b)]

def profile_of_residues(residues):
    v = [0] * N
    for r in residues:
        v = vadd(v, eres(r))
    return v

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))

def admissible(l, a):
    g = gcd(a, M)
    e = M // g
    i = a // g
    return (e % l == 0) and (i % l != 0) and (e // l >= 3)

def s_element(l, a):
    residues = [a + (M * j) // l for j in range(l)] + [-l * a]
    return profile_of_residues(residues)

def main():
    wit_path, bridge_path, carrier_path = sys.argv[1], sys.argv[2], sys.argv[3]
    W = json.load(open(wit_path))
    B = json.load(open(bridge_path))
    C = json.load(open(carrier_path))
    lam = W["lambda"]
    assert len(lam) == N
    zlam = [Fraction(x) for x in B["results"]["z_lambda"]]
    assert dot(zlam, zlam) == Fraction(40, 9), "z_lambda self-dot control"
    # Stickelberger matrix, exactly as in src/fermat114_rank38_37.py
    U = [u for u in range(1, M) if gcd(u, M) == 1]
    H = [u for u in U if 2 * u < M]
    S = [[2 * (u * a % M) - M for a in range(1, N + 1)] for u in H]
    def in_K(v):
        return all(dot(row, v) == 0 for row in S)
    def frac_str(x):
        x = Fraction(x)
        return str(x.numerator) if x.denominator == 1 else "%d/%d" % (x.numerator, x.denominator)

    out = {}
    # Controls: the three exceptional orbit representatives (sextuples).
    reps = [[1, 7, 78, 79, 86, 91], [1, 13, 43, 72, 103, 110], [1, 13, 43, 80, 102, 103]]
    rep_rows = []
    for r in reps:
        p = profile_of_residues(r)
        rep_rows.append({"rep": r, "in_K": in_K(p), "lambda": dot(lam, p),
                         "dot_zlambda": frac_str(dot(p, zlam))})
    assert all(row["lambda"] == 2 and row["dot_zlambda"] == "2" and row["in_K"] for row in rep_rows), \
        "representative controls failed"
    out["controls_representatives"] = rep_rows

    # Carrier classes.
    chis = [(5, 1, 108), (25, 57, 32), (39, 109, 80), (43, 82, 103)]
    beta = profile_of_residues([x for chi in chis for x in chi])
    rho = profile_of_residues([23, 41, 64, 66, 71, 77])
    out["beta_profile"] = beta
    out["beta"] = {"in_K": in_K(beta), "lambda": dot(lam, beta),
                   "dot_zlambda": frac_str(dot(beta, zlam))}
    out["rho"] = {"in_K": in_K(rho), "lambda": dot(lam, rho),
                  "dot_zlambda": frac_str(dot(rho, zlam))}

    # Standard elements: enumerate admissible (l, a), a in 1..113.
    gens = {}          # (l, a) -> vector
    distinct = {}      # vector tuple -> first (l, a)
    for l in (2, 3, 19):
        for a in range(1, M):
            if admissible(l, a):
                v = s_element(l, a)
                gens[(l, a)] = v
                distinct.setdefault(tuple(v), (l, a))
    all_gens = {}
    for l in (2, 3, 6, 19, 38, 57):
        for a in range(1, M):
            if admissible(l, a):
                all_gens[(l, a)] = s_element(l, a)
    out["generator_counts"] = {"pairs_l_2_3_19": len(gens),
                               "distinct_l_2_3_19": len(distinct),
                               "pairs_all_l": len(all_gens)}
    grows = []
    for (l, a), v in sorted(gens.items()):
        grows.append({"l": l, "a": a, "in_K": in_K(v), "lambda": dot(lam, v),
                      "dot_zlambda": frac_str(dot(v, zlam))})
    out["generators_l_2_3_19"] = grows
    nz = [g for g in grows if g["dot_zlambda"] != "0"]
    out["generators_nonzero_pairing_count"] = len(nz)
    out["generators_nonzero_pairings"] = nz
    out["generators_all_in_K"] = all(g["in_K"] for g in grows)
    out["generators_lambda_values"] = sorted({g["lambda"] for g in grows})

    # Theorem B identity as vectors in Z^56 (validates the profile convention):
    # beta - rho = s2(1)+s2(25)+s2(39)+2*s2(43)+s2(37)-s2(11)-s2(23)-s2(41)
    #             + s3(4)-s3(8)+s3(10)+s3(14)-s3(26)+s3(32) + s19(2)
    thmB = [(2, 1, 1), (2, 25, 1), (2, 39, 1), (2, 43, 2), (2, 37, 1), (2, 11, -1),
            (2, 23, -1), (2, 41, -1), (3, 4, 1), (3, 8, -1), (3, 10, 1), (3, 14, 1),
            (3, 26, -1), (3, 32, 1), (19, 2, 1)]
    rhs = [0] * N
    for l, a, c in thmB:
        v = s_element(l, a)
        rhs = [x + c * y for x, y in zip(rhs, v)]
    out["theorem_B_vector_identity_holds"] = (vsub(beta, rho) == rhs)
    out["theorem_B_pairing_check"] = {
        "lhs_beta_minus_rho_dot_zlambda": frac_str(dot(beta, zlam) - dot(rho, zlam)),
        "rhs_terms_dot_zlambda": frac_str(sum(c * dot(s_element(l, a), zlam) for l, a, c in thmB)),
    }

    # Carrier lane's stored lattice relations, re-verified in profile coordinates:
    # sum of coeff * profile(s_l(a)) must equal the claimed difference vector.
    rel = C["S5_lattice"]["prime_ells_2_3_19"]["relations"]
    targets = {
        "beta_minus_rho": vsub(beta, rho),
        "rep0_minus_beta": vsub(profile_of_residues(reps[0]), beta),
        "rep1_minus_beta": vsub(profile_of_residues(reps[1]), beta),
        "rep2_minus_beta": vsub(profile_of_residues(reps[2]), beta),
    }
    rel_checks = {}
    for name, tgt in targets.items():
        coeffs = rel[name]
        acc = [0] * N
        for label, c in coeffs.items():
            # label like "s2(59)"
            l = int(label[1:label.index("(")])
            a = int(label[label.index("(") + 1:-1])
            v = s_element(l, a)
            acc = [x + c * y for x, y in zip(acc, v)]
        rel_checks[name] = {"holds": acc == tgt, "n_terms": len(coeffs)}
    out["carrier_lane_relations_reverified_in_profile_coordinates"] = rel_checks

    text = json.dumps(out, indent=1, sort_keys=True) + "\n"
    if len(sys.argv) > 4:
        with open(sys.argv[4], "w") as f:
            f.write(text)
    else:
        sys.stdout.write(text)

if __name__ == "__main__":
    main()
