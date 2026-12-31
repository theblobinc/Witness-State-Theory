#!/usr/bin/env python3
"""Fermat-114 Pham-route seed test (work_id fermat114-pham-seed-20261231).

Carries the Pham-marking classes into the tree's signed-profile model
(src/fermat114_rank38_37.py definitions used verbatim) and runs the decisive
pairing test of docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-AMENDMENT-20261230.md
section 5: exhibit one carried class profile z' with z'.z_lambda != 0.

Constructions (per exceptional orbit O with representative a, a_0 = 1):
  profile(E_a delta)      := p(a)            (character -> profile map)
  profile(z_O)            := sum_u p(u.a)    (rational orbit component)
  profile(c_O)            := sum_u (zeta^(76u) - zeta^(38u)) p(u.a)
      where c_O = (g_0^76 - g_0^38) z_O and g_0 (first-coordinate rotation)
      acts on the character line of a with eigenvalue zeta^(a_0), hence
      zeta^(u a_0) = zeta^u on E_{u.a}.  Convention fixed by the consistency
      check profile(c_O) . (gamma z_lambda) = 216 = ell_O(c_O) (PHAM sec.1).
Exact arithmetic only: Q via fractions.Fraction; Q(zeta_114) as polynomials
in zeta of degree < 36 over Q modulo Phi_114 (coefficients computed with
SymPy 1.12 cyclotomic_poly(114); the field is re-verified in-run by the
order checks and by reproducing PHAM's traces Tr(w_a) = 152, Tr(6) = 216).
SPDX-License-Identifier: MIT
"""
import json, sys
from fractions import Fraction as F

M = 114
N = 56
# Phi_114(x), coefficients in descending degree order (36..0), from
# SymPy 1.12 sympy.polys.specialpolys.cyclotomic_poly(114).
PHI_DESC = [1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0,
            1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1]
PHI_ASC = PHI_DESC[::-1]  # PHI_ASC[j] = coeff of x^j, j = 0..35; x^36 = -sum PHI_ASC[j] x^j
DEG = 36

# ---------- Q(zeta_114) arithmetic: element = tuple of 36 Fractions ----------
ZERO = tuple(F(0) for _ in range(DEG))
ONE = tuple(F(1) if i == 0 else F(0) for i in range(DEG))

def el(terms):
    """Element from {exponent: rational} sparse dict, exponents mod 114."""
    acc = [F(0)] * DEG
    for e, c in terms.items():
        p = zpow(e % M)
        for i in range(DEG):
            acc[i] += F(c) * p[i]
    return tuple(acc)

def zpow(e):
    """zeta^e as an element, e >= 0, by repeated multiplication by zeta."""
    r = [F(0)] * (DEG + 1)
    r[0] = F(1)
    cur_deg = 0
    for _ in range(e):
        nxt = [F(0)] * (DEG + 2)
        for i in range(cur_deg + 1):
            if r[i]:
                nxt[i + 1] += r[i]
        cur_deg += 1
        if cur_deg == DEG:
            c = nxt[DEG]
            if c:
                for j in range(DEG):
                    nxt[j] -= c * PHI_ASC[j]
            nxt = nxt[:DEG] + [F(0)]
            cur_deg = DEG - 1
            while cur_deg > 0 and nxt[cur_deg] == 0:
                cur_deg -= 1
        r = nxt[:DEG + 1]
    return tuple(r[:DEG])

ZPOW = [zpow(e) for e in range(M)]  # zeta^e, e = 0..113

def eadd(a, b): return tuple(x + y for x, y in zip(a, b))
def esub(a, b): return tuple(x - y for x, y in zip(a, b))
def escale(a, q): return tuple(F(q) * x for x in a)
def emul(a, b):
    tmp = [F(0)] * (2 * DEG - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y:
                    tmp[i + j] += x * y
    for k in range(2 * DEG - 2, DEG - 1, -1):
        c = tmp[k]
        if c:
            for j in range(DEG):
                tmp[k - DEG + j] -= c * PHI_ASC[j]
    return tuple(tmp[:DEG])

def sigma(u, a):
    """Galois automorphism zeta -> zeta^u applied to element a."""
    acc = [F(0)] * DEG
    for j, c in enumerate(a):
        if c:
            p = ZPOW[(u * j) % M]
            for i in range(DEG):
                acc[i] += c * p[i]
    return tuple(acc)

def trace(a, units):
    acc = ZERO
    for u in units:
        acc = eadd(acc, sigma(u, a))
    return acc

def is_rational(a):
    return all(x == 0 for x in a[1:])

def fstr(q):
    q = F(q)
    return str(q.numerator) if q.denominator == 1 else "%d/%d" % (q.numerator, q.denominator)

def estr(a):
    return [fstr(x) for x in a]

# ---------- profile model (definitions verbatim from fermat114_rank38_37.py) ----------
def profile(word):
    v = [0] * N
    for a in word:
        assert 0 < a < M
        if 2 * a < M: v[a - 1] += 1
        elif 2 * a > M: v[M - a - 1] -= 1
    return tuple(v)

def dotq(a, b): return sum(F(x) * F(y) for x, y in zip(a, b))
def matvec(S, v): return [dotq(row, v) for row in S]

def main():
    inp = json.load(open(sys.argv[1]))
    lam = [F(x) for x in inp["lambda"]]
    S = inp["S"]
    quads = [tuple(q["profile"]) for q in inp["quad_profiles"]]
    units = inp["units"]
    zl = tuple(F(x) for x in inp["z_lambda"])  # fractions encoded as strings
    out = {"work_id": "fermat114-pham-seed-20261231", "checks": {}, "orbits": []}
    C = out["checks"]

    # ---- field sanity: zeta has exact order 114 in Q[x]/(Phi_114) ----
    assert ZPOW[57] == escale(ONE, -1), "zeta^57 != -1"
    assert emul(ZPOW[38], ZPOW[38]) != ONE and ZPOW[38] != ONE
    omega = ZPOW[38]
    assert eadd(eadd(emul(omega, omega), omega), ONE) == ZERO, "omega^2+omega+1 != 0"
    for d in (1, 2, 3, 6, 19, 38, 57):
        assert ZPOW[d] != ONE, "zeta^%d == 1" % d
    gamma = esub(ZPOW[38], ZPOW[76])
    assert emul(gamma, gamma) == escale(ONE, -3), "gamma^2 != -3"
    C["gamma_squared"] = "-3"
    # gamma in the power basis: gamma = 2 zeta^19 - 1 (zeta^19 is a primitive
    # 6th root of unity; zeta^38 = zeta^19 - 1, zeta^76 = -zeta^19 there)
    gbasis = tuple(F(2) if i == 19 else (F(-1) if i == 0 else F(0)) for i in range(DEG))
    assert gamma == gbasis, "gamma != 2 zeta^19 - 1"
    C["gamma_power_basis"] = "2*zeta^19 - 1"
    def chi3(u): return 1 if u % 3 == 1 else -1
    for u in units:
        assert sigma(u, gamma) == escale(gamma, chi3(u)), "sigma_u(gamma) fails"
    C["sigma_u_gamma_equals_chi3_gamma_all_36_units"] = True
    assert trace(gamma, units) == ZERO
    # PHAM traces reproduced in this field implementation
    assert trace(escale(ONE, 6), units) == escale(ONE, 216)
    C["trace_6"] = "216"

    # ---- profile-model controls (bridge-construction receipts re-verified) ----
    assert matvec(S, zl) == [F(0)] * len(S), "z_lambda not in K"
    assert dotq(zl, zl) == F(40, 9), "z_lambda.z_lambda != 40/9"
    assert dotq(lam, zl) == F(40, 9)
    C["z_lambda_in_K"] = True
    C["z_lambda_self_dot"] = "40/9"
    assert all(dotq(lam, q) == 0 for q in quads), "lambda does not kill a quadruple"
    assert all(matvec(S, q) == [F(0)] * len(S) for q in quads), "quadruple outside K"
    C["lambda_kills_all_146_quadruple_generators"] = True
    C["all_146_quadruple_profiles_in_K"] = True

    hist = {}
    for orb in inp["orbits"]:
        rep = orb["representative"]
        assert tuple(profile(rep)) == tuple(orb["signed_profile"]), "signed profile mismatch"
        words = {}
        for u in units:
            w = tuple(sorted((u * a) % M for a in rep))
            words[u] = w
        assert {tuple(m) for m in orb["members"]} == set(words.values()), "member set mismatch"
        # member-by-member: lambda(p(u.a)) = 2 chi3(u)  (PHAM claim (1))
        for u in units:
            v = dotq(lam, profile(words[u]))
            assert v == 2 * chi3(u), "lambda(p(u.a)) != 2 chi3(u)"
            hist[fstr(v)] = hist.get(fstr(v), 0) + 1
        # PHAM trace control: Tr(w_a) = 152 for w_a = prod (1 - zeta^{a_nu})
        wa = ONE
        for a in rep:
            wa = emul(wa, esub(ONE, ZPOW[a]))
        assert trace(wa, units) == escale(ONE, 152), "Tr(w_a) != 152"

        # ---- the Pham-marked classes in profile form ----
        P = [0] * N   # profile(z_O)  = sum_u p(u.a)                (rational)
        V = [0] * N   # sum_u chi3(u) p(u.a)                        (rational)
        Cf = [[F(0)] * N for _ in range(DEG)]  # profile(c_O), field-valued vector
        for u in units:
            p = profile(words[u])
            coeff = esub(ZPOW[(76 * u) % M], ZPOW[(38 * u) % M])
            assert coeff == escale(gamma, -chi3(u)), "g0-eigenvalue != -chi3(u) gamma"
            for i in range(N):
                P[i] += p[i]
                V[i] += chi3(u) * p[i]
                if p[i]:
                    for j in range(DEG):
                        Cf[j][i] += coeff[j] * p[i]
        Cvec = [tuple(Cf[j][i] for j in range(DEG)) for i in range(N)]  # per-coordinate elements
        # C_O = -gamma * V_O as field vectors
        for i in range(N):
            assert Cvec[i] == escale(gamma, -V[i]), "C_O != -gamma V_O"
        assert matvec(S, P) == [F(0)] * len(S) and matvec(S, V) == [F(0)] * len(S)
        pair_P = dotq(P, zl)          # rational
        pair_V = dotq(V, zl)          # rational
        pair_C = ZERO                 # field element: C_O . z_lambda
        for i in range(N):
            if zl[i]:
                pair_C = eadd(pair_C, escale(Cvec[i], zl[i]))
        pair_C_zgl = ZERO             # field element: C_O . (gamma z_lambda)
        for i in range(N):
            if zl[i]:
                pair_C_zgl = eadd(pair_C_zgl, escale(emul(Cvec[i], gamma), zl[i]))
        assert pair_C == escale(gamma, -72), "C_O . z_lambda != -72 gamma"
        assert pair_C_zgl == escale(ONE, 216), "C_O . (gamma z_lambda) != 216"
        # decomposition: C_O = t * z_lambda + (-gamma) * q_O, q_O in Q4 over Q
        t = escale(pair_C, F(9, 40))
        q = [F(V[i]) - F(81, 5) * zl[i] for i in range(N)]
        assert matvec(S, q) == [F(0)] * len(S) and dotq(lam, q) == 0, "remainder not in Q4"
        for i in range(N):
            lhs = Cvec[i]
            rhs = eadd(escale(t, zl[i]), escale(gamma, -q[i]))
            assert lhs == rhs, "decomposition fails"
        out["orbits"].append({
            "representative": rep,
            "profile_of_z_O_dot_z_lambda": fstr(pair_P),
            "profile_of_chi3_signed_orbit_sum_V_O_dot_z_lambda": fstr(pair_V),
            "profile_of_c_O_dot_z_lambda": estr(pair_C),
            "profile_of_c_O_dot_gamma_z_lambda": estr(pair_C_zgl),
            "t_equals_minus_81_gamma_over_5": t == escale(gamma, F(-81, 5)),
            "remainder_in_Q4_over_Q": True,
        })
    assert hist == {"2": 54, "-2": 54}, hist
    C["lambda_member_histogram"] = hist
    C["Tr_w_a_equals_152_all_representatives"] = True

    # ---- the functional side: z_{gamma lambda} = gamma z_lambda induces gamma*lambda ----
    zgl = [escale(gamma, zl[i]) for i in range(N)]
    pair_zgl = ZERO
    for i in range(N):
        if zl[i]:
            pair_zgl = eadd(pair_zgl, escale(zgl[i], zl[i]))
    assert pair_zgl == escale(gamma, F(40, 9)), "z_{gamma lambda}.z_lambda != 40 gamma/9"
    tests = [profile(o["representative"]) for o in inp["orbits"]] + quads[:5] + [zl]
    for s in tests:
        lhs = ZERO
        for i in range(N):
            if s[i]:
                lhs = eadd(lhs, escale(zgl[i], s[i]))
        assert lhs == escale(gamma, dotq(lam, s)), "z_{gamma lambda} does not induce gamma lambda"
    C["z_gamma_lambda_dot_z_lambda"] = estr(pair_zgl)
    C["z_gamma_lambda_induces_gamma_lambda_on_test_vectors"] = True

    out["verdict"] = {
        "profile_of_z_O_dot_z_lambda": "0 for all three orbits (rational orbit components do not detect z_lambda)",
        "profile_of_c_O_dot_z_lambda": "-72*gamma != 0 for all three orbits, over Q(zeta_114); C_O = -gamma * V_O with V_O rational and V_O . z_lambda = 72 over Q",
        "gamma_lambda_in_span": "YES over Q(zeta_114): Phi_{C_O} = -(81/5) gamma*lambda + (functional from Q4), i.e. gamma*lambda lies in the Q(zeta_114)-span of the quadruple functionals together with Phi_{C_O}",
        "scope": "Pham-marking classes are marked Betti data, not algebraic cycles; this discharges the gamma-lambda span question of Amendment sec.5 in the profile model and does NOT discharge step 2 (a seed algebraic cycle) or leaf 92.",
    }
    json.dump(out, open(sys.argv[2], "w"), sort_keys=True, indent=1)
    print("PHAMSEEDDONE", out["orbits"][0]["profile_of_c_O_dot_z_lambda"][:3],
          out["orbits"][0]["profile_of_c_O_dot_gamma_z_lambda"][:2])

if __name__ == "__main__":
    main()
