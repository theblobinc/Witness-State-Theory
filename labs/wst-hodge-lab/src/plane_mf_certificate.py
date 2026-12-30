"""Plane Koszul matrix-factorization sign calibration.

Builds the canonical Koszul resolution of the plane
L = {x1 = x3 = x5 = 0} inside the non-Fermat paired-control quartic
F = sum_{i=0,2,4} (x_i^3 x_{i+1} + x_{i+1}^4), folds it with the
complete-intersection decomposition F = sum f_i g_i into a 4x4
matrix factorization A*B = B*A = F*I_4 (Shamash pattern, same block
conventions as the scroll MF in scroll_monad), and compares the
Polishchuk-Vaintrob style supertrace supertrace polynomial with the
Favero-Kelly complete-intersection Jacobian determinant Pz for the
same plane.  Agreement (exact equality, proportionality in the
Jacobian ring, or exact difference) calibrates the relative sign
and constant between the MF supertrace and CI determinant
conventions on a shared test cycle, without fitting the scroll's
expected intersection number.
"""
from fractions import Fraction

from apolarity_extractor import (_var, jacobian_determinant, monomials,
                                 nonfermat_quartic, poly_add, poly_mul)
from scroll_monad import _solve_augmented, mf_supertrace_polynomial


def _neg(poly):
    return {e: -c for e, c in poly.items()}


def _solve_entries(unknown_ids, unknown_deg, total_deg, equations):
    """Solve sum_t coeff_t * X_{id_t} = target per equation.

    equations: list of (key, target_poly, [(coeff_poly, unknown_id)]).
    Returns (solvable, {unknown_id: poly})."""
    mons_u = monomials(6, unknown_deg)
    mons_t = monomials(6, total_deg)
    idx_t = {m: i for i, m in enumerate(mons_t)}
    id_pos = {u: i for i, u in enumerate(unknown_ids)}

    def uidx(u, ci):
        return id_pos[u] * len(mons_u) + ci

    eqs: dict = {}
    for key, target, terms in equations:
        for e, c in target.items():
            if c:
                eqs.setdefault((key, idx_t[e]), {})["rhs"] = (
                    eqs.setdefault((key, idx_t[e]), {}).get("rhs", Fraction(0)) + c)
        for coeff, u in terms:
            for e1, c1 in coeff.items():
                for ci, m1 in enumerate(mons_u):
                    e = tuple(e1[t] + m1[t] for t in range(6))
                    d = eqs.setdefault((key, idx_t[e]), {})
                    d[uidx(u, ci)] = d.get(uidx(u, ci), Fraction(0)) + c1
    nunk = len(unknown_ids) * len(mons_u)
    solvable, flat = _solve_augmented(eqs, nunk)
    if not solvable:
        return False, {}
    out = {}
    for u in unknown_ids:
        entry = {}
        for ci, m1 in enumerate(mons_u):
            v = flat[uidx(u, ci)]
            if v:
                entry[m1] = v
        out[u] = entry
    return True, out


def _matmul(X, Y):
    n, m, p = len(X), len(Y), len(Y[0])
    out = [[dict() for _ in range(p)] for _ in range(n)]
    for i in range(n):
        for k in range(m):
            if not X[i][k]:
                continue
            for j in range(p):
                if Y[k][j]:
                    out[i][j] = poly_add(out[i][j], poly_mul(X[i][k], Y[k][j]))
    return out


def plane_mf() -> dict:
    F = nonfermat_quartic()
    f = [_var(1), _var(3), _var(5)]
    g = [poly_add(_var(0, e=3), _var(1, e=3)),
         poly_add(_var(2, e=3), _var(3, e=3)),
         poly_add(_var(4, e=3), _var(5, e=3))]
    decomposition = {}
    for fi, gi in zip(f, g):
        decomposition = poly_add(decomposition, poly_mul(fi, gi))
    decomposition_ok = decomposition == F
    a, b, c = f
    empty: dict = {}
    # Canonical Koszul maps: psi columns (each a 3-vector), theta 3x1.
    psi_cols = [[_neg(b), a, empty],
                [_neg(c), empty, a],
                [empty, _neg(c), b]]
    theta_col = [c, _neg(b), a]
    phi_psi_zero = True
    for col in psi_cols:
        tot = {}
        for entry, fi in zip(col, f):
            tot = poly_add(tot, poly_mul(entry, fi))
        phi_psi_zero &= tot == {}
    # psi * theta: sum over columns k of psi_cols[k][ri] * theta_col[k]
    psi_theta_zero = True
    for ri in range(3):
        tot = {}
        for k in range(3):
            tot = poly_add(tot, poly_mul(psi_cols[k][ri], theta_col[k]))
        psi_theta_zero &= tot == {}
    h0 = g
    # S1: psi*S1 + h0*phi = F I_3, S1[k][j] cubic.
    ids = [(k, j) for k in range(3) for j in range(3)]
    eqs = []
    for i in range(3):
        for j in range(3):
            target = {}
            if i == j:
                for e, cc in F.items():
                    target[e] = target.get(e, Fraction(0)) + cc
            for e, cc in poly_mul(h0[i], f[j]).items():
                target[e] = target.get(e, Fraction(0)) - cc
            eqs.append((("S1", i, j), target,
                        [(psi_cols[k][i], (k, j)) for k in range(3)]))
    ok1, sol1 = _solve_entries(ids, 3, 4, eqs)
    S1 = [[sol1.get((k, j), {}) for j in range(3)] for k in range(3)]
    # h2: theta*h2 + S1*psi = F I_3 and h2*theta = F, h2[0][a] cubic.
    ids2 = [(0, a) for a in range(3)]
    eqs2 = []
    for aa in range(3):
        for bb in range(3):
            target = {}
            if aa == bb:
                for e, cc in F.items():
                    target[e] = target.get(e, Fraction(0)) + cc
            for j in range(3):
                for e, cc in poly_mul(S1[aa][j], psi_cols[bb][j]).items():
                    target[e] = target.get(e, Fraction(0)) - cc
            eqs2.append((("H2A", aa, bb), target, [(theta_col[aa], (0, bb))]))
    eqs2.append((("H2B",), dict(F),
                 [(theta_col[a], (0, a)) for a in range(3)]))
    ok2, sol2 = _solve_entries(ids2, 3, 4, eqs2)
    h2 = [sol2.get((0, a), {}) for a in range(3)]
    # u: single quintic; theta*u + S1*h0 = 0 and u*phi + h2*S1 = 0.
    eqs3 = []
    for aa in range(3):
        target = {}
        for j in range(3):
            for e, cc in poly_mul(S1[aa][j], h0[j]).items():
                target[e] = target.get(e, Fraction(0)) - cc
        eqs3.append((("U1", aa), target, [(theta_col[aa], "u")]))
    for j in range(3):
        target = {}
        for aa in range(3):
            for e, cc in poly_mul(h2[aa], S1[aa][j]).items():
                target[e] = target.get(e, Fraction(0)) - cc
        eqs3.append((("U2", j), target, [(f[j], "u")]))
    ok3, sol3 = _solve_entries(["u"], 5, 6, eqs3)
    u = sol3.get("u", {})
    # Fold 4x4: odd rows C1(3)+C3(1), even cols C0(1)+C2(3).
    A = [[empty] * 4 for _ in range(4)]
    B = [[empty] * 4 for _ in range(4)]
    for i in range(3):
        A[i][0] = h0[i]
        for k in range(3):
            A[i][1 + k] = psi_cols[k][i]
    A[3][0] = u
    for aa in range(3):
        A[3][1 + aa] = h2[aa]
    for j in range(3):
        B[0][j] = f[j]
    for k in range(3):
        for j in range(3):
            B[1 + k][j] = S1[k][j]
        B[1 + k][3] = theta_col[k]
    FI4 = [[F if i == j else empty for j in range(4)] for i in range(4)]
    mf_ok = bool(ok1 and ok2 and ok3
                 and _matmul(A, B) == FI4 and _matmul(B, A) == FI4)
    return {"F": F, "f": f, "g": g, "A": A, "B": B,
            "decomposition_verified": decomposition_ok,
            "phi_psi_zero": phi_psi_zero, "psi_theta_zero": psi_theta_zero,
            "homotopies_solvable": [ok1, ok2, ok3],
            "mf_identities_verified_exactly": mf_ok}


def sign_calibration() -> dict:
    mf = plane_mf()
    polys = []
    for fi, gi in zip(mf["f"], mf["g"]):
        polys += [fi, gi]
    pz = jacobian_determinant(polys, 6)
    st = mf_supertrace_polynomial(mf["A"], mf["B"])
    P = st.pop("polynomial")
    # Exact proportionality ratio set over shared monomials.
    ratios = set()
    for e, c in pz.items():
        if e in P and c:
            ratios.add(P[e] / c)
    proportional = bool(pz) and set(P) == set(pz) and len(ratios) == 1
    ratio = next(iter(ratios)) if len(ratios) == 1 else None
    return {"decomposition_verified": mf["decomposition_verified"],
            "phi_psi_zero": mf["phi_psi_zero"],
            "psi_theta_zero": mf["psi_theta_zero"],
            "mf_identities_verified_exactly": mf["mf_identities_verified_exactly"],
            "supertrace_terms": st["polynomial_terms"],
            "supertrace_degrees": st["degrees_present"],
            "pz_terms": len(pz),
            "supertrace_equals_pz_exactly": P == pz,
            "supertrace_equals_minus_pz": P == _neg(pz),
            "proportional_over_qq": proportional,
            "ratio_P_over_Pz": (f"{ratio.numerator}/{ratio.denominator}"
                                if ratio is not None else None),
            "scope": ("exact QQ comparison for the Koszul MF built with "
                      "canonical Koszul maps and rref homotopy gauges; "
                      "projective PV comparison theorem remains paper-level")}


def audit() -> dict:
    return sign_calibration()
