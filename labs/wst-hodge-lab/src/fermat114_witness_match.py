#!/usr/bin/env python3
"""Fermat-114 witness-match check (work_id fermat114-witness-match-20261231).

Question (named by docs/FERMAT-114-SHIODA-IDENTIFICATION-20261231.md item 2):
is our c_O equal, in B_114/(D_114 + S_114), to a nonzero multiple of MMRV's
length-6 representative of xi_57?

Representative of record: rho = (23,41,64,66,71,77), recorded as "MMRV's
representative of xi_57" in docs/FERMAT-114-CARRIER-CERTIFICATE-ADJUDICATION-
20261230.md item V2 (paper 184, Theorem B), cross-checked against
results/fermat114-carrier-seed-test-20261231.json.

Model: the tree's signed-profile model (src/fermat114_rank38_37.py definitions
used verbatim). B_114 maps to the sextuple span K (dim 38). D_114 = span of
profiles of decomposable Hodge sextuples (tree's census definition, Q10 doc:
a proper nonempty sub-multiset of residues summing to 114 or 228); S_114 =
span of profiles of standard Hodge sextuples (Aoki lifts: gcd of the entries
and 114 exceeds 1). The check computes span(D+S) exactly and compares it with
the quadruple span Q4 (span of the 146 recorded first-difference generator
profiles, rank 37, = K cap ker lambda).

c_O is handled over Q(zeta_114) exactly (power basis, Phi_114 computed by
Mobius recursion). The scalar tested is mu = 36*gamma, gamma = zeta^38-zeta^76,
forced by lambda(profile(c_O)) = -72*gamma and lambda(profile(rho)) = -2.

Pure Python standard library; exact arithmetic only; deterministic output.
Usage: fermat114_witness_match.py <input_dir> <output_json>
input_dir must contain the staged files (names with '__' separators).
SPDX-License-Identifier: MIT
"""
import json, sys
from fractions import Fraction
from math import gcd
from itertools import combinations_with_replacement, combinations
from collections import defaultdict

M = 114
N = 56
U = tuple(u for u in range(1, M) if gcd(u, M) == 1)
H = tuple(u for u in U if 2 * u < M)
BITS = (3 * (M - 1)).bit_length()
CPACK = [sum((u * a % M) << (BITS * j) for j, u in enumerate(H)) for a in range(M)]
RHO = (23, 41, 64, 66, 71, 77)


def profile(word):
    v = [0] * N
    for a in word:
        if 2 * a < M:
            v[a - 1] += 1
        elif 2 * a > M:
            v[M - a - 1] -= 1
    return tuple(v)


def hodge(word):
    return all(0 < a < M for a in word) and all(
        2 * sum(u * a % M for a in word) == len(word) * M for u in U)


def chi3(u):
    return 1 if u % 3 == 1 else -1


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def span_rank(vectors):
    """Rank over Q of a set of integer vectors, fraction-free echelon."""
    basis = []
    for v0 in vectors:
        v = list(v0)
        for pc, row in basis:
            if v[pc] != 0:
                pv, t = row[pc], v[pc]
                v = [pv * x - t * y for x, y in zip(v, row)]
                g = 0
                for x in v:
                    g = gcd(g, x)
                if g > 1:
                    v = [x // g for x in v]
        pc = next((i for i, x in enumerate(v) if x != 0), None)
        if pc is None:
            continue
        if v[pc] < 0:
            v = [-x for x in v]
        basis.append((pc, v))
        basis.sort(key=lambda br: br[0])
    return len(basis)


# ---------- cyclotomic field Q(zeta_114) ----------
def poly_mul(a, b):
    r = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    r[i + j] += x * y
    return r


def poly_divmod(a, b):
    a = list(a)
    q = [0] * max(1, len(a) - len(b) + 1)
    while len(a) >= len(b) and any(a):
        k = len(a) - len(b)
        c = a[-1]
        assert c % b[-1] == 0
        c //= b[-1]
        q[k] = c
        for j in range(len(b)):
            a[k + j] -= c * b[j]
        while a and a[-1] == 0:
            a.pop()
    return q, a


_PHI = {}


def cyclotomic(n):
    if n in _PHI:
        return _PHI[n]
    num = [-1] + [0] * (n - 1) + [1]  # x^n - 1
    den = [1]
    d = 1
    divs = [e for e in range(1, n) if n % e == 0]
    for e in divs:
        den = poly_mul(den, cyclotomic(e))
    q, r = poly_divmod(num, den)
    assert not any(r), (n, r)
    _PHI[n] = q
    return q


PHI = cyclotomic(114)  # low -> high, degree 36, monic
DEG = len(PHI) - 1
assert DEG == 36 and PHI[-1] == 1


def fred(p):
    """Reduce an integer/Fraction coefficient list (low->high) mod Phi_114."""
    p = [Fraction(x) for x in p]
    while len(p) > DEG:
        c = p.pop()
        k = len(p) - DEG  # p now has length deg_of_term; term was x^(DEG+k)
        # x^(DEG+k) = x^k * x^DEG = -x^k * sum_{i<DEG} PHI[i] x^i
        for i in range(DEG):
            p[k + i] -= c * PHI[i]
    p += [Fraction(0)] * (DEG - len(p))
    return tuple(p)


def fadd(a, b):
    return tuple(x + y for x, y in zip(a, b))


def fsub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def fmul(a, b):
    r = [Fraction(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    r[i + j] += x * y
    return fred(r)


def fscale(a, s):
    s = Fraction(s)
    return tuple(x * s for x in a)


F0 = tuple([Fraction(0)] * DEG)
F1 = tuple([Fraction(1)] + [Fraction(0)] * (DEG - 1))
ZETA = tuple([Fraction(0), Fraction(1)] + [Fraction(0)] * (DEG - 2))
ZPOW = [F1]
for _ in range(2 * M):
    ZPOW.append(fmul(ZPOW[-1], ZETA))
ZPOW = ZPOW[:2 * M]


def fsig(w, e):
    """Galois conjugate sigma_w of field element e (coeffs in power basis)."""
    out = F0
    for i, c in enumerate(e):
        if c:
            out = fadd(out, fscale(ZPOW[(w * i) % M], c))
    return out


def fmt_f(e):
    return [str(x) for x in e]


def fdot(vec_f, vec_i):
    acc = F0
    for j, x in enumerate(vec_i):
        if x:
            acc = fadd(acc, fscale(vec_f[j], x))
    return acc


# ---------- linear solve over Q (for the generator-basis certificate) ----------
def solve_square(A, b):
    n = len(A)
    Mx = [row[:] + [b[i]] for i, row in enumerate(A)]
    for col in range(n):
        piv = next(r for r in range(col, n) if Mx[r][col] != 0)
        Mx[col], Mx[piv] = Mx[piv], Mx[col]
        pv = Mx[col][col]
        Mx[col] = [x / pv for x in Mx[col]]
        for r in range(n):
            if r != col and Mx[r][col] != 0:
                f = Mx[r][col]
                Mx[r] = [x - f * y for x, y in zip(Mx[r], Mx[col])]
    return [Mx[i][n] for i in range(n)]


def main():
    indir, outpath = sys.argv[1], sys.argv[2]
    W = json.load(open(indir + "/witnesses__fermat114-rank38-37.json"))
    PH = json.load(open(indir + "/results__fermat114-pham-seed-test-20261231.json"))
    CA = json.load(open(indir + "/results__fermat114-carrier-seed-test-20261231.json"))
    BR = json.load(open(indir + "/witnesses__fermat114-bridge-construction-20261230.json"))
    lam = W["lambda"]
    S = W["stickelberger_matrix"]
    gens = [tuple(g["profile"]) for g in W["quadruple_first_difference_generators"]]
    gen_words = [tuple(g["word"]) for g in W["quadruple_first_difference_generators"]]
    minor = W["quadruple_minor"]
    out = {"work_id": "fermat114-witness-match-20261231", "controls": {}}
    C = out["controls"]

    # --- field controls ---
    gamma = fsub(ZPOW[38], ZPOW[76])
    gamma_alt = fadd(fscale(ZPOW[19], 2), fscale(F1, -1))
    C["gamma_equals_2_zeta19_minus_1"] = (gamma == gamma_alt)
    C["gamma_squared_equals_minus3"] = (fmul(gamma, gamma) == fscale(F1, -3))
    C["zeta_order_114"] = (ZPOW[114] == F1 and ZPOW[57] == fscale(F1, -1))
    mu = fscale(gamma, 36)

    # --- census of Hodge sextuples ---
    pools = defaultdict(list)
    for t in combinations_with_replacement(range(1, M), 3):
        pools[sum(CPACK[a] for a in t)].append(t)

    def word(a, b):
        return tuple(sorted(a + tuple(M - x for x in b)))

    census = set()
    for pool in pools.values():
        for i, a in enumerate(pool):
            for b in pool[i:]:
                census.add(word(a, b))
    C["census_count"] = len(census)
    C["census_all_hodge"] = all(hodge(w) for w in census)
    prof = {w: profile(w) for w in census}
    lamv = {w: dot(lam, prof[w]) for w in census}
    exc = {w for w in census if lamv[w] != 0}
    wit_members = {tuple(m) for o in W["exceptional_orbits"] for m in o["members"]}
    C["exceptional_count"] = len(exc)
    C["exceptional_set_equals_witness_members"] = (exc == wit_members)
    C["exceptional_lambda_histogram"] = {
        str(v): sum(1 for w in exc if lamv[w] == v) for v in sorted({lamv[w] for w in exc})}
    C["lambda_galois_rule_all_exceptionals"] = all(
        dot(lam, profile(tuple(sorted((u * x) % M for x in w)))) == chi3(u) * lamv[w]
        for w in exc for u in U)
    C["sextuple_profile_rank"] = span_rank({prof[w] for w in census})

    # --- rho: the representative of record ---
    # The tuple is recorded in the adjudication doc, item V2 (checked below
    # against the staged doc text); the carrier results JSON stores rho's
    # summary values (lambda, in_K, dot_zlambda), checked here.
    ADJ = open(indir + "/docs__FERMAT-114-CARRIER-CERTIFICATE-ADJUDICATION-20261230.md",
               encoding="utf-8").read()
    C["rho_tuple_in_adjudication_doc_V2"] = ("(23,41,64,66,71,77)" in ADJ
                                             and "MMRV's representative" in ADJ)
    C["rho_summary_matches_carrier_results_json"] = (
        CA["rho"]["lambda"] == -2 and CA["rho"]["in_K"] is True
        and CA["rho"]["dot_zlambda"] == "-2")
    C["rho_in_census"] = RHO in census
    prho = prof[RHO]
    C["rho_length"] = sum(1 for x in RHO if x % M != 0)
    C["rho_in_K"] = all(dot(s, prho) == 0 for s in S)
    C["rho_lambda"] = lamv[RHO]
    out["rho"] = {"tuple": list(RHO), "profile": list(prho), "lambda": lamv[RHO]}
    rho_orbit = {tuple(sorted((u * x) % M for x in RHO)) for u in U}
    out["rho_orbit_representative"] = None
    for o in W["exceptional_orbits"]:
        if rho_orbit == {tuple(m) for m in o["members"]}:
            out["rho_orbit_representative"] = o["representative"]
    C["rho_orbit_matched"] = out["rho_orbit_representative"] is not None
    zlam = [Fraction(x) for x in BR["results"]["z_lambda"]]
    C["rho_dot_z_lambda"] = str(dot([Fraction(x) for x in prho], zlam))

    # --- D and S spans ---
    def decomposable(w):
        for r in (2, 3, 4):
            for idx in combinations(range(6), r):
                s = sum(w[i] for i in idx)
                if s in (114, 228):
                    return True
        return False

    def decomposable_blockhodge(w):
        # split into Hodge blocks of even length: (2,4) with the pair summing
        # to 114 and the complementary 4-word Hodge, or (2,2,2) all pairs 114.
        for idx in combinations(range(6), 2):
            if sum(w[i] for i in idx) != 114:
                continue
            rest = tuple(w[i] for i in range(6) if i not in idx)
            if hodge(rest):
                return True
        for p1 in combinations(range(6), 2):
            if sum(w[i] for i in p1) != 114:
                continue
            rem = [i for i in range(6) if i not in p1]
            for p2 in combinations(rem, 2):
                if sum(w[i] for i in p2) == 114:
                    return True
        return False

    def standard(w):
        g = M
        for x in w:
            g = gcd(g, x)
        return g > 1

    dec_words = [w for w in census if decomposable(w)]
    dec2_words = [w for w in census if decomposable_blockhodge(w)]
    std_words = [w for w in census if standard(w)]
    C["decomposable_count"] = len(dec_words)
    C["decomposable_blockhodge_count"] = len(dec2_words)
    C["standard_count"] = len(std_words)
    C["dec_std_all_in_K"] = all(
        all(dot(s, prof[w]) == 0 for s in S) for w in dec_words + std_words)
    C["dec_std_all_lambda_zero"] = all(lamv[w] == 0 for w in dec_words + std_words)
    rank_DS = span_rank({prof[w] for w in dec_words} | {prof[w] for w in std_words})
    rank_DS2 = span_rank({prof[w] for w in dec2_words} | {prof[w] for w in std_words})
    rank_D = span_rank({prof[w] for w in dec_words})
    rank_S = span_rank({prof[w] for w in std_words})
    out["ranks"] = {"sextuple_span_K": C["sextuple_profile_rank"],
                    "quadruple_span_Q4_generators": span_rank(gens),
                    "D_plus_S": rank_DS, "D_blockhodge_plus_S": rank_DS2,
                    "D_only": rank_D, "S_only": rank_S}
    # padding: every quadruple generator profile is a decomposable sextuple profile
    pad_ok = True
    for gw, gp in zip(gen_words, gens):
        padded = tuple(sorted(gw + (1, M - 1)))
        if padded not in census or not decomposable(padded) or prof[padded] != gp:
            pad_ok = False
    C["quadruple_generators_padded_into_decomposable_sextuples"] = pad_ok
    C["span_DS_equals_Q4"] = (rank_DS == 37 and C["dec_std_all_in_K"]
                              and C["dec_std_all_lambda_zero"] and pad_ok)

    # --- per-orbit witness match ---
    rows_idx = minor["row_indices"]
    cols_idx = minor["column_indices"]
    basis_gens = [gens[i] for i in rows_idx]
    A = [[Fraction(basis_gens[i][cols_idx[j]]) for i in range(37)] for j in range(37)]
    # A[j][i] = basis_gens[i][cols[j]]; solve A^T c = W[cols] -> use matrix with
    # rows = coordinates, cols = generators:
    Amat = [[Fraction(basis_gens[i][cols_idx[j]]) for i in range(37)] for j in range(37)]
    orbits_out = []
    all_match = True
    conj_ok = True
    for o in W["exceptional_orbits"]:
        a = tuple(o["representative"])
        V = [0] * N
        pcO = [F0] * N
        for u in U:
            wu = tuple(sorted((u * x) % M for x in a))
            pu = profile(wu)
            cu = chi3(u)
            for j in range(N):
                if pu[j]:
                    V[j] += cu * pu[j]
            coeff = fsub(ZPOW[(76 * u) % M], ZPOW[(38 * u) % M])
            for j in range(N):
                if pu[j]:
                    pcO[j] = fadd(pcO[j], fscale(coeff, pu[j]))
        pcO_neg_gamma_V = [fscale(gamma, -vj) for vj in V]
        ident = (pcO == pcO_neg_gamma_V)
        lam_pcO = fdot(pcO, lam)
        lam_ok = (lam_pcO == fscale(gamma, -72))
        s_ok = all(fdot(pcO, srow) == F0 for srow in S)
        Wvec = [V[j] + 36 * prho[j] for j in range(N)]
        w_in_k = all(dot(s, Wvec) == 0 for s in S)
        w_lam = dot(lam, Wvec)
        rhs = [Fraction(Wvec[cols_idx[j]]) for j in range(37)]
        coef = solve_square(Amat, rhs)
        recon = [Fraction(0)] * N
        for i, c in enumerate(coef):
            if c:
                for j in range(N):
                    recon[j] += c * basis_gens[i][j]
        cert_ok = all(recon[j] == Wvec[j] for j in range(N))
        diff = [fsub(pcO[j], fscale(mu, prho[j])) for j in range(N)]
        diff_ok = (diff == [fscale(gamma, -x) for x in Wvec])
        # Galois conjugates: sigma_w(c_O) vs w.rho with the same mu
        for wu_ in U:
            pcOw = [fsig(wu_, e) for e in pcO]
            wrho = tuple(sorted((wu_ * x) % M for x in RHO))
            pwr = profile(wrho)
            dw = [fsub(pcOw[j], fscale(mu, pwr[j])) for j in range(N)]
            lam_dw = fdot(dw, lam)
            s_dw_ok = all(fdot(dw, srow) == F0 for srow in S)
            if not (lam_dw == F0 and s_dw_ok):
                conj_ok = False
        match = ident and lam_ok and s_ok and w_in_k and w_lam == 0 and cert_ok and diff_ok
        all_match = all_match and match
        orbits_out.append({
            "representative": list(a),
            "profile_cO_equals_minus_gamma_V": ident,
            "lambda_profile_cO_equals_minus72_gamma": lam_ok,
            "profile_cO_in_K_over_field": s_ok,
            "W_equals_V_plus_36_profile_rho": Wvec,
            "W_in_K": w_in_k, "W_lambda": w_lam,
            "W_certificate_coefficients_in_minor_basis": [str(c) for c in coef],
            "W_certificate_verifies": cert_ok,
            "difference_equals_minus_gamma_W_over_field": diff_ok,
            "match": match,
        })
    out["orbits"] = orbits_out
    C["galois_conjugates_all_match_same_mu"] = conj_ok
    out["mu"] = {"scalar": "36*gamma", "gamma": fmt_f(gamma), "mu_coeffs": fmt_f(mu),
                 "mu_nonzero": mu != F0}
    out["verdict"] = "MATCH" if (all_match and conj_ok
                                  and C["span_DS_equals_Q4"]) else "NO-MATCH"
    out["scope"] = ("MATCH identifies our witness c_O with MMRV's length-6 "
                    "representative of xi_57 in B_114/(D_114+S_114); it does NOT "
                    "prove algebraicity of either class (MMRV Prop. 4.3 / Kang "
                    "gap); leaf 92's premise remains open.")
    with open(outpath, "w") as f:
        f.write(json.dumps(out, sort_keys=True, indent=1) + "\n")
    print("verdict:", out["verdict"])


if __name__ == "__main__":
    main()
