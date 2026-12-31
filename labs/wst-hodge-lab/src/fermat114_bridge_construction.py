#!/usr/bin/env python3
"""Fermat-114 bridge, direct linear-algebra route (work_id
fermat114-bridge-construction-20261230).

Exact rational arithmetic only (fractions.Fraction), standard library only.

Question (spec FERMAT-114-BRIDGE-OBLIGATION-SPEC-20261230, step 1):
assemble the signed profiles of the families of KNOWN algebraic classes at
degree 114 that the tree carries in profile form, form the pairing
functionals they induce on the sextuple span K (rank 38), and decide
whether lambda lies in their rational span.

Families assembled:
  (Q) the 146 recorded quadruple first-difference generator profiles
      (span Q4, rank 37) -- the divisor-generated / induced family;
  (H) hyperplane powers / divisor classes on X: profile correspondent is
      the zero vector (the profile map is defined on words with entries
      in 1..113; the hyperplane class is G-invariant, supported on the
      trivial character, whose word is all-zero) -> induced functional 0;
  (AS) Aoki-Shioda standard sextuples: EMPTY at 114 (witness records
      aoki_d4 = aoki_d5 = 0; 4 and 5 do not divide 114);
  (L) linear-cycle profiles: not carried by the tree in profile form.
Additionally the surface-divisor characters S_2(a), S_3(a) of
FERMAT_114_EXPLICIT_STANDARD_DIVISORS.md are checked to be Hodge
4-words with lambda-component 0 (they land inside family (Q)).

Usage: bridge_compute.py <witness.json> <out.json>
"""
import json, sys
from fractions import Fraction as F
from math import gcd

# ---------- exact linear algebra over Q ----------
def rref(rows, ncols):
    M = [row[:] for row in rows]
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

def rank(rows, ncols):
    return len(rref(rows, ncols)[1])

def nullspace(rows, ncols):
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

def solve_square(G, b):
    """Solve G x = b (G invertible over Q); verify by substitution."""
    n = len(G)
    M = [row[:] + [b[i]] for i, row in enumerate(G)]
    R, pivots = rref(M, n + 1)
    assert pivots == list(range(n)), "singular system"
    x = [R[i][n] for i in range(n)]
    assert all(sum(G[i][j] * x[j] for j in range(n)) == b[i] for i in range(n))
    return x

def solve_underdetermined(rows, rhs, ncols):
    """One solution of A x = rhs (rows = equations), or None."""
    M = [row[:] + [rhs[i]] for i, row in enumerate(rows)]
    R, pivots = rref(M, ncols + 1)
    for i, row in enumerate(R):
        if all(v == 0 for v in row[:ncols]) and row[ncols] != 0:
            return None
    x = [F(0)] * ncols
    for i, pc in enumerate(pivots):
        if pc < ncols:
            x[pc] = R[i][ncols]
    assert all(sum(rows[i][j] * x[j] for j in range(ncols)) == rhs[i]
               for i in range(len(rows)))
    return x

def dot(a, b):
    return sum(x * y for x, y in zip(a, b))

def sfrac(x):
    return str(x.numerator) if x.denominator == 1 else "%d/%d" % (x.numerator, x.denominator)

# ---------- profile model (mirrors src/fermat114_rank38_37.py) ----------
M114 = 114
def profile(word, d=114):
    N = (d - 1) // 2
    v = [0] * N
    for a in word:
        assert 0 < a < d
        if 2 * a < d:
            v[a - 1] += 1
        elif 2 * a > d:
            v[d - a - 1] -= 1
    return v

def units(d):
    return [u for u in range(1, d) if gcd(u, d) == 1]

def balance_sums(word, d):
    """Least-residue sums over all units -- the Hodge (n/2,n/2) gate.
    The SAME function gates the degree-114 data and the quintic control."""
    return {u: sum((u * a) % d for a in word) for u in units(d)}

def balance_ok(word, d):
    target = len(word) * d // 2
    return all(s == target for s in balance_sums(word, d).values())

# ---------- main ----------
def main():
    W = json.load(open(sys.argv[1]))
    out = {"work_id": "fermat114-bridge-construction-20261230"}
    S = [[F(x) for x in row] for row in W["stickelberger_matrix"]]     # 18 x 56
    lam = [F(x) for x in W["lambda"]]                                   # 56
    A = [[F(x) for x in g["profile"]]
         for g in W["quadruple_first_difference_generators"]]           # 146 x 56
    orbits = W["exceptional_orbits"]

    # --- sanity: reproduce the witness's verified facts ---
    chk = {}
    chk["stickelberger_rank"] = rank(S, 56)
    chk["quadruple_rank"] = rank(A, 56)
    chk["all_quad_profiles_in_kernel"] = all(dot(s, a) == 0 for s in S for a in A)
    chk["lambda_kills_all_146_quadruple_generators"] = all(dot(lam, a) == 0 for a in A)
    rep_profiles = []
    member_hist = {}
    n_members = 0
    all_balanced = True
    for o in orbits:
        rp = [F(x) for x in profile(o["representative"])]
        rep_profiles.append(rp)
        assert [int(x) for x in rp] == o["signed_profile"]
        for m in o["members"]:
            n_members += 1
            v = dot(lam, [F(x) for x in profile(m)])
            member_hist[sfrac(v)] = member_hist.get(sfrac(v), 0) + 1
            if not balance_ok(m, 114):
                all_balanced = False
    chk["lambda_on_representatives"] = [sfrac(dot(lam, rp)) for rp in rep_profiles]
    chk["lambda_member_histogram"] = member_hist
    chk["exceptional_members"] = n_members
    chk["all_108_members_balance_ok"] = all_balanced
    out["witness_checks"] = chk

    # --- the sextuple span K and lambda's representative inside it ---
    K = nullspace(S, 56)                       # basis of K, 38 vectors in Q^56
    out["kernel_dim"] = len(K)
    assert all(dot(s, rp) == 0 for s in S for rp in rep_profiles)
    G = [[dot(bi, bj) for bj in K] for bi in K]         # 38x38 Gram of K
    lvec = [dot(lam, b) for b in K]                     # lambda as functional on K
    c = solve_square(G, lvec)
    zlam = [sum(c[i] * K[i][j] for i in range(len(K))) for j in range(56)]
    # zlam represents lambda on K: zlam.s == lam.s for all s in K
    assert all(dot(zlam, b) == dot(lam, b) for b in K)
    assert all(dot(s, zlam) == 0 for s in S)            # zlam in K
    assert all(dot(zlam, a) == 0 for a in A)            # zlam kills Q4
    nlam = dot(lam, zlam)
    out["z_lambda"] = [sfrac(x) for x in zlam]
    out["lambda_of_z_lambda"] = sfrac(nlam)
    out["z_lambda_self_dot"] = sfrac(dot(zlam, zlam))
    assert nlam == dot(zlam, zlam)

    # --- radical of the dot product on Q4 ---
    Q4, _ = rref(A, 56)                                  # 37 basis rows
    out["q4_basis_dim"] = len(Q4)
    G4 = [[dot(x, y) for y in Q4] for x in Q4]
    out["q4_gram_rank"] = rank(G4, len(Q4))
    rad_coeffs = nullspace(G4, len(Q4))
    radical = [[sum(d[i] * Q4[i][j] for i in range(len(Q4))) for j in range(56)]
               for d in rad_coeffs]
    out["q4_radical_dim"] = len(radical)
    out["radical_values_on_representatives"] = [
        [sfrac(dot(r, rp)) for rp in rep_profiles] for r in radical]

    # --- the prescribed span test ---
    # functional induced by z on K, in the basis K:  f_z = (z.b_i)_i
    Fmat = [[dot(z, b) for b in K] for z in A]           # 146 x 38
    rankF = rank(Fmat, 38)
    rankF_aug = rank(Fmat + [lvec], 38)
    out["span_test"] = {
        "functionals_from_146_quadruple_generators_rank": rankF,
        "rank_with_lambda_appended": rankF_aug,
        "lambda_in_span_of_quadruple_functionals": rankF == rankF_aug,
        "hyperplane_functional": "identically zero (zero profile)",
    }

    eta = None
    if rankF == rankF_aug:
        # solve sum_j x_j f_{z_j} = lambda on K  (38 equations, 146 unknowns)
        FT = [[Fmat[j][i] for j in range(len(A))] for i in range(38)]
        x = solve_underdetermined(FT, lvec, len(A))
        assert x is not None
        eta = [sum(x[j] * A[j][k] for j in range(len(A))) for k in range(56)]
        assert all(dot(eta, b) == dot(lam, b) for b in K)
        out["eta_profile"] = [sfrac(v) for v in eta]
        out["eta_coefficients_over_146_generators"] = [sfrac(v) for v in x]
        out["eta_lambda_value_on_representatives"] = [
            sfrac(dot(eta, rp)) for rp in rep_profiles]
        out["eta_values_on_all_108_members"] = [
            sfrac(dot(eta, [F(t) for t in profile(m)]))
            for o in orbits for m in o["members"]]
        out["eta_kills_all_146_quadruple_generators"] = all(
            dot(eta, a) == 0 for a in A)
    out["eta_found"] = eta is not None

    # --- surface-divisor characters S_2(a), S_3(a): inside family (Q)? ---
    fam = {}
    for name, mk in [("S2", lambda a: (a, (a + 57) % 114, (-2 * a) % 114, 57)),
                     ("S3", lambda a: (a, (a + 38) % 114, (a + 76) % 114, (-3 * a) % 114))]:
        adm = hod = lam_nz = 0
        for a in range(1, 114):
            w = mk(a)
            if any(e == 0 for e in w):
                continue
            adm += 1
            if balance_ok(w, 114):
                hod += 1
                if dot(lam, [F(t) for t in profile(w)]) != 0:
                    lam_nz += 1
        fam[name] = {"admissible": adm, "hodge_4words": hod,
                     "lambda_nonzero_profiles": lam_nz}
    out["surface_divisor_characters"] = fam

    # --- C6 negative control: Fermat quintic Sigma, same gate ---
    sigma = (1, 2, 2, 2, 4, 4)
    sums = balance_sums(sigma, 5)
    out["sigma_control"] = {
        "character": list(sigma), "degree": 5,
        "balance_sums_by_unit": {str(u): s for u, s in sums.items()},
        "hodge_target_all_units": 15,
        "balance_ok": balance_ok(sigma, 5),
        "profile_at_degree_5": profile(sigma, 5),
        "promoted_by_pipeline": False,
    }

    json.dump(out, open(sys.argv[2], "w"), indent=1, sort_keys=True)
    print("kernel_dim", out["kernel_dim"], "q4_rank", chk["quadruple_rank"],
          "span_rank", rankF, "aug", rankF_aug, "eta", out["eta_found"],
          "lambda(z_lambda)", out["lambda_of_z_lambda"],
          "radical_dim", out["q4_radical_dim"],
          "sigma_ok", out["sigma_control"]["balance_ok"])

if __name__ == "__main__":
    main()
