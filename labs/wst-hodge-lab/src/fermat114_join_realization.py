#!/usr/bin/env python3
"""Fermat-114: join-route realization test for the Pham witness class
(work_id fermat114-join-realization-20261231).

Question: Bhattacharjee's join construction (prop:joindivisor(a) of
arXiv-style preprint Zenodo 10.5281/zenodo.23401546 v1.8.0) makes the
ten-entry multiset beta = alpha_1 ⊎ alpha_2, alpha_1 = (1,25,43,57,102),
alpha_2 = (39,63,68,80,92), algebraic on the Fermat eightfold X^8_114:
the line V(alpha_1 * alpha_2) = f(V(alpha_1) ⊗ V(alpha_2)) is algebraic,
f = psi_* j_* varpi^* (Shioda inductive structure, r = s = 4), the tensor
classes being algebraic by coniveau N^1 (thm:uniruled via the verified
(P1)-(P3) block patterns) plus Lefschetz (1,1) on the surface product.
By cor:B114, B_114 = S_114 + Z[beta]; by lem:transfer every balanced even
multiset is then algebraic, the exceptional sextuples [a] in particular,
with the gamma certificates (docs/BHATTACHARJEE-GAMMA-WITNESSES-20261230.json)
as the explicit R_114 identities.

This script computes, exactly, the image of that story in the tree's
signed-profile model (src/fermat114_rank38_37.py definitions verbatim):
the profile map prof: R_114 -> Z^56, (y) -> fold(y), kills every pair and
(57), so each gamma identity descends to an exact profile identity
  prof(a) = sum_sigma gamma_sigma prof(sigma) + gamma_beta * prof(beta).
It computes prof(beta), its lambda-value and K/Q4 decomposition, verifies
the three descended identities, recomputes the Pham data (V_O,
profile(c_O) = -gamma * V_O over Q(zeta_114)), and compares prof(beta)
against V_O and profile(c_O) as vectors, up to scalars, up to Galois
conjugates, and in the quotient K/Q4.

Exact arithmetic only: integers, fractions.Fraction, and Q(zeta_114) as
polynomials of degree < 36 over Q modulo Phi_114 (coefficients as in
src/fermat114_pham_seed_test.py, SymPy 1.12 cyclotomic_poly(114)).
Pure standard library. Deterministic output (sorted keys) so the prod3
and vm1 runs are byte-identical.
SPDX-License-Identifier: MIT
"""
import hashlib, json, re, sys
from fractions import Fraction as F
from math import gcd

M = 114
N = 56
U = [u for u in range(1, M) if gcd(u, M) == 1]
H = [u for u in U if 2 * u < M]

# ---------- profile model (verbatim from fermat114_rank38_37.py) ----------
def profile(word):
    v = [0] * N
    for a in word:
        assert 0 < a < M
        if 2 * a < M: v[a - 1] += 1
        elif 2 * a > M: v[M - a - 1] -= 1
    return tuple(v)

def doti(a, b): return sum(x * y for x, y in zip(a, b))
def dotq(a, b): return sum(F(x) * F(y) for x, y in zip(a, b))
def matvec(S, v): return [dotq(row, v) for row in S]
def fstr(q):
    q = F(q)
    return str(q.numerator) if q.denominator == 1 else "%d/%d" % (q.numerator, q.denominator)
def vstr(v): return [fstr(x) for x in v]

# ---------- exact rational linear algebra ----------
def rref(mat):
    A = [[F(x) for x in row] for row in mat]
    rows = len(A); cols = len(A[0]) if rows else 0
    piv = []; r = 0
    for c in range(cols):
        p = next((i for i in range(r, rows) if A[i][c] != 0), None)
        if p is None: continue
        A[r], A[p] = A[p], A[r]
        pv = A[r][c]
        A[r] = [x / pv for x in A[r]]
        for i in range(rows):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [x - f * y for x, y in zip(A[i], A[r])]
        piv.append(c); r += 1
        if r == rows: break
    return A, piv

def rank_of(rows): return len(rref(rows)[1])

def nullspace(mat):
    A, piv = rref(mat)
    cols = len(mat[0])
    free = [c for c in range(cols) if c not in piv]
    basis = []
    for fc in free:
        v = [F(0)] * cols; v[fc] = F(1)
        for i, pc in enumerate(piv): v[pc] = -A[i][fc]
        basis.append(tuple(v))
    return basis

def span_solve(rows, v):
    """Return coefficients x with sum_i x_i rows[i] == v, or None."""
    n = len(rows)
    # system B x = v with B[j][i] = rows[i][j]; rref of augmented B
    B = [[F(rows[i][j]) for i in range(n)] + [F(v[j])] for j in range(len(v))]
    A, piv = rref(B)
    for i, row in enumerate(A):
        if all(x == 0 for x in row[:n]) and row[n] != 0: return None
    x = [F(0)] * n
    for i, pc in enumerate(piv):
        if pc < n: x[pc] = A[i][n]
    return x

# ---------- Q(zeta_114) (as in fermat114_pham_seed_test.py) ----------
PHI_DESC = [1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0,
            1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1]
PHI_ASC = PHI_DESC[::-1]
DEG = 36
ZERO = tuple(F(0) for _ in range(DEG))
ONE = tuple(F(1) if i == 0 else F(0) for i in range(DEG))

def zpow(e):
    r = [F(0)] * (DEG + 1); r[0] = F(1); cur = 0
    for _ in range(e):
        nxt = [F(0)] * (DEG + 2)
        for i in range(cur + 1):
            if r[i]: nxt[i + 1] += r[i]
        cur += 1
        if cur == DEG:
            c = nxt[DEG]
            if c:
                for j in range(DEG): nxt[j] -= c * PHI_ASC[j]
            nxt = nxt[:DEG] + [F(0)]; cur = DEG - 1
            while cur > 0 and nxt[cur] == 0: cur -= 1
        r = nxt[:DEG + 1]
    return tuple(r[:DEG])

ZPOW = [zpow(e) for e in range(M)]
def eadd(a, b): return tuple(x + y for x, y in zip(a, b))
def esub(a, b): return tuple(x - y for x, y in zip(a, b))
def escale(a, q): return tuple(F(q) * x for x in a)
def emul(a, b):
    tmp = [F(0)] * (2 * DEG - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y: tmp[i + j] += x * y
    for k in range(2 * DEG - 2, DEG - 1, -1):
        c = tmp[k]
        if c:
            for j in range(DEG): tmp[k - DEG + j] -= c * PHI_ASC[j]
    return tuple(tmp[:DEG])
def estr(a): return [fstr(x) for x in a]

# ---------- Aoki standard multisets (paper, ssec:aokigroups) ----------
def sigma_multiset(p, i):
    if p == 2:
        els = [i, i + 57, (-2 * i) % M, 57]
    else:
        d = M // p
        els = [i + j * d for j in range(p)] + [(-p * i) % M]
    assert all(0 < e < M for e in els), (p, i, els)
    return els

ALPHA1 = (1, 25, 43, 57, 102)
ALPHA2 = (39, 63, 68, 80, 92)
BETA = tuple(sorted(ALPHA1 + ALPHA2))

def mult_vec(word):
    v = [0] * (M - 1)
    for a in word: v[a - 1] += 1
    return v

def gen_vec(name):
    v = [0] * (M - 1)
    m = re.fullmatch(r"pair\(y=(\d+)\)", name)
    if m:
        y = int(m.group(1)); v[y - 1] += 1; v[M - y - 1] += 1; return v
    m = re.fullmatch(r"sigma_(\d+)\(i=(\d+)\)", name)
    if m:
        for e in sigma_multiset(int(m.group(1)), int(m.group(2))): v[e - 1] += 1
        return v
    if name == "(57)": v[56] += 1; return v
    if name == "[beta]":
        for e in BETA: v[e - 1] += 1
        return v
    raise ValueError("unknown generator " + name)

def balanced(word):
    return all(2 * sum((u * a) % M for a in word) == len(word) * M for u in U)

def chi3(u): return 1 if u % 3 == 1 else -1

def main():
    inp_dir, out_path = sys.argv[1], sys.argv[2]
    def load(fn):
        with open(inp_dir + "/" + fn, "rb") as fh: raw = fh.read()
        return json.loads(raw), hashlib.sha256(raw).hexdigest()
    rankj, sha_rank = load("fermat114-rank38-37.json")
    bridgej, sha_bridge = load("fermat114-bridge-construction-20261230.json")
    gammaj, sha_gamma = load("BHATTACHARJEE-GAMMA-WITNESSES-20261230.json")
    phamj, sha_pham = load("fermat114-pham-seed-test-20261231.json")

    out = {"work_id": "fermat114-join-realization-20261231",
           "input_sha256": {"rank38_37": sha_rank, "bridge_witness": sha_bridge,
                            "gamma_witnesses": sha_gamma, "pham_results": sha_pham},
           "checks": {}, "join_class": {}, "standards": {}, "orbits": [], "verdict": {}}
    C = out["checks"]

    lam = [int(x) for x in rankj["lambda"]]
    S = rankj["stickelberger_matrix"]
    S_formula = [[2 * ((u * a) % M) - M for a in range(1, N + 1)] for u in H]
    assert S == S_formula, "recorded S != formula S"
    C["S_matches_formula"] = True
    quads = [tuple(q["profile"]) for q in rankj["quadruple_first_difference_generators"]]
    assert len(quads) == 146
    assert all(matvec(S, q) == [0] * 18 for q in quads)
    assert all(doti(lam, q) == 0 for q in quads)
    C["all_146_quadruple_generators_in_K_and_killed_by_lambda"] = True
    assert rank_of(quads) == 37
    C["quadruple_span_rank"] = 37
    Kbasis = nullspace(S)
    assert len(Kbasis) == 38
    C["K_dimension"] = 38

    zl = tuple(F(x) for x in bridgej["results"]["z_lambda"])
    assert matvec(S, zl) == [0] * 18
    assert dotq(zl, zl) == F(40, 9) and dotq(lam, zl) == F(40, 9)
    C["z_lambda_in_K"] = True
    C["z_lambda_self_dot"] = "40/9"
    def lam_of(v):
        lv = doti(lam, v)
        assert dotq(zl, v) == F(lv), "lambda != z_lambda pairing on a K vector"
        return lv

    model_orbits = {tuple(o["representative"]): o for o in rankj["exceptional_orbits"]}
    for rep, o in model_orbits.items():
        assert profile(rep) == tuple(o["signed_profile"])
        assert doti(lam, profile(rep)) == 2 == o["lambda"]
    C["model_orbit_profiles_and_lambda_2"] = True

    # ---------- the join class beta ----------
    J = out["join_class"]
    J["alpha_1"] = list(ALPHA1); J["alpha_2"] = list(ALPHA2); J["beta"] = list(BETA)
    for u in U:
        s1 = sum((u * a) % M for a in ALPHA1); s2 = sum((u * a) % M for a in ALPHA2)
        assert s1 in (228, 342) and s2 in (228, 342), (u, s1, s2)
        assert s1 + s2 == 570, (u, s1, s2)
    C["lem_twochars_a_angle_values_in_2_3_and_sum_5_all_units"] = True
    assert balanced(BETA)
    C["beta_balanced"] = True
    ord19 = [b for b in BETA if b % 6 == 0]
    J["order_19_entries"] = ord19
    assert len(ord19) % 2 == 1
    C["nu_19_of_beta_is_1"] = True
    assert all((BETA[i] + BETA[j]) % M != 0 for i in range(10) for j in range(i + 1, 10))
    C["beta_contains_no_pair"] = True
    pA1, pA2 = profile(ALPHA1), profile(ALPHA2)
    pB = profile(BETA)
    assert tuple(x + y for x, y in zip(pA1, pA2)) == pB
    J["profile_alpha_1"] = list(pA1); J["profile_alpha_2"] = list(pA2)
    J["profile_beta"] = list(pB)
    assert matvec(S, pB) == [0] * 18
    C["profile_beta_in_K"] = True
    lamB = lam_of(pB)
    J["lambda_of_profile_beta"] = lamB
    tB = F(lamB) / F(40, 9)
    J["t_beta_in_pB_eq_tB_z_lambda_plus_Q4"] = fstr(tB)
    qB = tuple(F(x) - tB * z for x, z in zip(pB, zl))
    assert matvec(S, qB) == [0] * 18 and dotq(lam, qB) == 0
    J["q_beta"] = vstr(qB)
    solB = span_solve(quads, qB)
    assert solB is not None
    J["q_beta_in_quadruple_span_direct_solve"] = True
    J["q_beta_span_solution_nonzero_coefficients"] = sum(1 for x in solB if x != 0)
    # Galois conjugates of beta
    conj = {}
    lam_hist = {}
    for u in U:
        Bu = tuple(sorted((u * b) % M for b in BETA))
        pu = profile(Bu)
        assert matvec(S, pu) == [0] * 18
        lu = doti(lam, pu)
        lam_hist[lu] = lam_hist.get(lu, 0) + 1
        conj[u] = pu
    J["conjugate_lambda_histogram"] = {str(k): v for k, v in sorted(lam_hist.items())}
    J["distinct_conjugate_profiles"] = len(set(conj.values()))
    out["conjugate_profiles"] = {str(u): list(conj[u]) for u in U}

    # ---------- standards ----------
    gens = gammaj["generators_in_order"]
    assert len(gens) == 213 and gens[211] == "(57)" and gens[212] == "[beta]"
    std_info = {}
    nonzero_lam_std = []
    for idx, name in enumerate(gens):
        if name.startswith("sigma_"):
            p, i = (int(x) for x in re.fullmatch(r"sigma_(\d+)\(i=(\d+)\)", name).groups())
            els = sigma_multiset(p, i)
            assert balanced(els), name
            pv = profile(els)
            assert matvec(S, pv) == [0] * 18, name
            lv = doti(lam, pv)
            std_info[idx] = {"name": name, "multiset": els, "profile": list(pv), "lambda": lv}
            if lv != 0: nonzero_lam_std.append(name)
    out["standards"]["all_98_balanced_and_profiles_in_K"] = True
    out["standards"]["lambda_values"] = {v["name"]: v["lambda"] for v in std_info.values()}
    out["standards"]["standards_with_nonzero_lambda"] = nonzero_lam_std
    assert all(profile((y, M - y)) == (0,) * N for y in range(1, M))
    assert profile((57,)) == (0,) * N
    C["every_pair_and_57_have_zero_profile"] = True

    # field controls for the Pham layer
    assert ZPOW[57] == escale(ONE, -1)
    GAMMA = esub(ZPOW[38], ZPOW[76])
    assert emul(GAMMA, GAMMA) == escale(ONE, -3)
    gbasis = tuple(F(2) if i == 19 else (F(-1) if i == 0 else F(0)) for i in range(DEG))
    assert GAMMA == gbasis
    C["gamma_squared_minus_3_and_power_basis"] = True

    gvecs = [gen_vec(nm) for nm in gens]
    pham_by_rep = {tuple(o["representative"]): o for o in phamj["orbits"]}

    for key in sorted(gammaj["orbits"]):
        orb = gammaj["orbits"][key]
        rep = tuple(orb["representative_sextuple"])
        gam = orb["gamma"]
        O = {"orbit": key, "representative": list(rep)}
        # exact R_114 identity
        acc = [0] * (M - 1)
        for gi, gv in zip(gam, gvecs):
            if gi:
                for j in range(M - 1): acc[j] += gi * gv[j]
        assert acc == mult_vec(rep), key
        O["gamma_identity_in_R114_verified"] = True
        O["gamma_beta_coefficient"] = gam[212]
        O["gamma_57_coefficient"] = gam[211]
        O["gamma_57_coefficient_even"] = (gam[211] % 2 == 0)
        # descended profile identity: prof(rep) = s_k + gamma_beta * prof(beta)
        s_k = [0] * N
        for idx, info in std_info.items():
            if gam[idx]:
                for j in range(N): s_k[j] += gam[idx] * info["profile"][j]
        prep = profile(rep)
        rhs = tuple(s_k[j] + gam[212] * pB[j] for j in range(N))
        assert rhs == prep, key
        O["profile_identity_prof_rep_eq_s_plus_gamma_beta_prof_beta"] = True
        O["standards_combination_s_k"] = s_k
        lam_s = doti(lam, s_k)
        O["lambda_of_s_k"] = lam_s
        assert matvec(S, s_k) == [0] * 18
        O["s_k_in_K"] = True
        O["s_k_in_Q4_by_kernel_criterion"] = (lam_s == 0)
        sol_s = span_solve(quads, [F(x) for x in s_k])
        O["s_k_in_quadruple_span_direct_solve"] = sol_s is not None
        assert doti(lam, prep) == lam_s + gam[212] * lamB

        # ---------- Pham layer ----------
        words = {u: tuple(sorted((u * a) % M for a in rep)) for u in U}
        V = [0] * N
        zO = [0] * N
        for u in U:
            pw = profile(words[u])
            for j in range(N):
                V[j] += chi3(u) * pw[j]; zO[j] += pw[j]
        V = tuple(V); zO = tuple(zO)
        assert matvec(S, V) == [0] * 18
        assert lam_of(V) == 72 and doti(lam, zO) == 0
        O["V_O"] = list(V)
        O["lambda_of_V_O"] = 72
        qO = tuple(F(x) - F(81, 5) * z for x, z in zip(V, zl))
        assert matvec(S, qO) == [0] * 18 and dotq(lam, qO) == 0
        O["q_O_in_Q4"] = True
        # profile(c_O) over Q(zeta_114)
        pcO = []
        for j in range(N):
            acc_e = ZERO
            for u in U:
                c = profile(words[u])[j]
                if c:
                    coef = esub(ZPOW[(76 * u) % M], ZPOW[(38 * u) % M])
                    acc_e = eadd(acc_e, escale(coef, c))
            pcO.append(acc_e)
        neg_gamma_V = [escale(GAMMA, -x) for x in V]
        assert all(pcO[j] == neg_gamma_V[j] for j in range(N))
        O["profile_c_O_equals_minus_gamma_times_V_O"] = True
        pair_zl = ZERO
        for j in range(N): pair_zl = eadd(pair_zl, escale(pcO[j], zl[j]))
        assert pair_zl == tuple(F(72) if i == 0 else (F(-144) if i == 19 else F(0)) for i in range(DEG))
        O["profile_c_O_dot_z_lambda"] = estr(pair_zl)
        pair_gzl = ZERO
        for j in range(N): pair_gzl = eadd(pair_gzl, escale(emul(pcO[j], GAMMA), zl[j]))
        assert pair_gzl == escale(ONE, 216)
        O["profile_c_O_dot_gamma_z_lambda"] = "216"
        prec = pham_by_rep[rep]
        assert prec["profile_of_c_O_dot_z_lambda"] == estr(pair_zl)
        assert prec["profile_of_chi3_signed_orbit_sum_V_O_dot_z_lambda"] == "72"
        O["cross_check_against_pham_results_json"] = True
        O["profile_c_O"] = [estr(e) for e in pcO]

        # ---------- comparisons ----------
        diffBV = tuple(pB[j] - V[j] for j in range(N))
        O["difference_profile_beta_minus_V_O"] = list(diffBV)
        O["lambda_of_difference_beta_minus_V_O"] = lamB - 72
        c_ratio = F(lamB, 72)
        is_scalar = all(F(pB[j]) == c_ratio * F(V[j]) for j in range(N))
        O["profile_beta_equals_scalar_times_V_O"] = {"is_scalar_multiple": is_scalar,
                                                      "scalar": fstr(c_ratio)}
        d_mod = tuple(F(pB[j]) - c_ratio * F(V[j]) for j in range(N))
        in_q4 = matvec(S, d_mod) == [0] * 18 and dotq(lam, d_mod) == 0
        O["profile_beta_minus_ratio_V_O_in_Q4"] = in_q4
        O["difference_mod_Q4_representative"] = vstr(d_mod)
        conj_hit = []
        for u in U:
            pu = conj[u]
            lu = doti(lam, pu)
            if lu != 0:
                cu = F(lu, 72)
                if all(F(pu[j]) == cu * F(V[j]) for j in range(N)): conj_hit.append(u)
        O["galois_conjugates_of_beta_that_are_scalar_multiples_of_V_O"] = conj_hit
        diffBR = tuple(pB[j] - prep[j] for j in range(N))
        O["difference_profile_beta_minus_profile_rep"] = list(diffBR)
        O["lambda_of_difference_beta_minus_rep"] = lamB - 2
        out["orbits"].append(O)

    Vd = out["verdict"]
    Vd["lambda_of_profile_beta"] = lamB
    Vd["join_profile_detects_obstruction_direction"] = (lamB != 0)
    Vd["profile_beta_equals_V_O_for_some_orbit"] = any(
        all(x == 0 for x in o["difference_profile_beta_minus_V_O"]) for o in out["orbits"])
    Vd["profile_beta_scalar_multiple_of_V_O_for_some_orbit"] = any(
        o["profile_beta_equals_scalar_times_V_O"]["is_scalar_multiple"] for o in out["orbits"])
    Vd["profile_beta_equals_V_O_mod_Q4_up_to_lambda_ratio_for_all_orbits"] = all(
        o["profile_beta_minus_ratio_V_O_in_Q4"] for o in out["orbits"])
    Vd["gamma_identities_verified_all_orbits"] = all(
        o["gamma_identity_in_R114_verified"] for o in out["orbits"])
    Vd["profile_identities_verified_all_orbits"] = all(
        o["profile_identity_prof_rep_eq_s_plus_gamma_beta_prof_beta"] for o in out["orbits"])
    Vd["standards_combinations_in_quadruple_span_all_orbits"] = all(
        o["s_k_in_quadruple_span_direct_solve"] for o in out["orbits"])

    with open(out_path, "w") as fh:
        fh.write(json.dumps(out, sort_keys=True, separators=(",", ":")) + "\n")
    print("OK lamB=", lamB, "tB=", fstr(tB))

if __name__ == "__main__":
    main()
