"""Eagon-Northcott resolution and matrix-factorization homotopies for
the scroll S(2,2) inside the seed-555 scroll quartic.

Computes the explicit linear syzygy matrix psi (6x8) and second
syzygy matrix theta (8x3) of the scroll quadrics over QQ, verifies
phi*psi = 0 and psi*theta = 0 exactly, certifies exactness through
the Hilbert-series identity against the scroll parametrization, and
checks generic ranks.  Then solves the first matrix-factorization
homotopy for multiplication by F on the resolution:

    psi * S1 + h0 * phi = F * I_6,   h0 = (h_i),  F = sum q_i h_i,

with S1 a matrix of cubic forms (homotopy O(-6)^6 -> O(-3)^8).  The alternating Chern character
of the ambient resolution through h^2 is exactly zero, formalizing
that ambient hyperplane-bundle monads alone carry no primitive
ch_2; the scroll class enters through the F-homotopy (matrix
factorization) data, not through ambient Chern characters.
"""
from fractions import Fraction

from apolarity_extractor import monomials, poly_add, poly_mul, scroll_quadrics
from scroll_quartic_certificate import scroll_quartic


def _dm_nullspace(rows, ncols):
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    dm = DomainMatrix(
        {i: {j: Rational(v.numerator, v.denominator) for j, v in r.items()}
         for i, r in enumerate(rows)}, (len(rows), ncols), QQ)
    return dm.rank(), dm.nullspace()


def module_syzygy_basis(columns, coeff_deg: int, entry_deg: int, nvar: int = 6):
    """Syzygies sum_j b_j * columns[j] = 0 with deg b_j = coeff_deg,
    columns[j] a list of polynomials of degree entry_deg.  Returns
    list of b-vectors (lists of polys)."""
    nrow = len(columns[0])
    total = entry_deg + coeff_deg
    mons_t = monomials(nvar, total)
    idx = {m: i for i, m in enumerate(mons_t)}
    mons_c = monomials(nvar, coeff_deg)
    cols = [(cj, m) for cj in range(len(columns)) for m in mons_c]
    eqs: dict = {}
    for cj, (col_j, m) in enumerate(cols):
        for ri in range(nrow):
            for e, c in poly_mul(columns[col_j][ri], {m: Fraction(1)}).items():
                eqs.setdefault((ri, idx[e]), {})[cj] = c
    rows = list(eqs.values())
    _, ns = _dm_nullspace(rows, len(cols))
    out = []
    for row in ns.to_Matrix().tolist():
        b = [dict() for _ in columns]
        for cj, val in enumerate(row):
            if val:
                col_j, m = cols[cj]
                b[col_j][m] = Fraction(str(val))
        out.append(b)
    return out


def scroll_resolution() -> dict:
    from apolarity_extractor import syzygy_basis
    Q = scroll_quadrics()
    psi_cols = syzygy_basis(Q, 1)  # each: list of 6 linear polys
    # verify phi*psi = 0
    phi_psi_zero = True
    for col in psi_cols:
        tot = {}
        for a, q in zip(col, Q):
            tot = poly_add(tot, poly_mul(a, q))
        phi_psi_zero &= (tot == {})
    theta_cols = module_syzygy_basis(psi_cols, 1, entry_deg=1)
    psi_theta_zero = True
    for b in theta_cols:
        for ri in range(6):
            tot = {}
            for bj, col in zip(b, psi_cols):
                tot = poly_add(tot, poly_mul(bj, col[ri]))
            psi_theta_zero &= (tot == {})
    # Hilbert exactness: h_S(d) = (2d+1)(d+1) from parametrization
    def sdim(d):
        return len(monomials(6, d)) if d >= 0 else 0
    hilbert_ok = all(
        sdim(d) - 6 * sdim(d - 2) + len(psi_cols) * sdim(d - 3)
        - len(theta_cols) * sdim(d - 4) == (2 * d + 1) * (d + 1)
        for d in range(10))
    return {"phi": Q, "psi_cols": psi_cols, "theta_cols": theta_cols,
            "phi_psi_zero": phi_psi_zero, "psi_theta_zero": psi_theta_zero,
            "betti": [1, 6, len(psi_cols), len(theta_cols)],
            "hilbert_exactness_degrees_0_to_9": hilbert_ok}


def _eval_poly(poly, pt):
    tot = Fraction(0)
    for e, c in poly.items():
        t = c
        for i in range(6):
            t *= pt[i] ** e[i]
        tot += t
    return tot


def _numeric_rank(mat, nrow, ncol):
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    rows = {i: {j: Rational(mat[i][j].numerator, mat[i][j].denominator)
                for j in range(ncol) if mat[i][j]} for i in range(nrow)}
    return DomainMatrix(rows, (nrow, ncol), QQ).rank()


def generic_ranks(res) -> dict:
    pt = [Fraction(v) for v in (2, 3, 5, 7, 11, 13)]
    psi_num = [[_eval_poly(col[ri], pt) for col in res["psi_cols"]]
               for ri in range(6)]
    theta_num = [[_eval_poly(col[ri], pt) for col in res["theta_cols"]]
                 for ri in range(len(res["psi_cols"]))]
    return {"point": [str(x) for x in pt],
            "rank_psi_at_point": int(_numeric_rank(psi_num, len(psi_num), len(psi_num[0]))),
            "rank_theta_at_point": int(_numeric_rank(theta_num, len(theta_num), len(theta_num[0]))),
            "phi_nonzero_at_point": any(_eval_poly(q, pt) != 0 for q in res["phi"])}


def ambient_chern_through_h2(res) -> dict:
    """Alternating Chern character of 1, 6 e^{-2h}, 8 e^{-3h}, 3 e^{-4h}
    through h^2, exact."""
    from fractions import Fraction as Fr
    terms = [(1, 0, 1), (6, 2, -1), (len(res["psi_cols"]), 3, 1),
             (len(res["theta_cols"]), 4, -1)]
    coeffs = [Fr(0)] * 3
    for r, k, sign in terms:
        coeffs[0] += sign * r
        coeffs[1] += sign * r * Fr(-k)
        coeffs[2] += sign * r * Fr(k * k, 2)
    return {"ch0": str(coeffs[0]), "ch1_coeff": str(coeffs[1]),
            "ch2_coeff": str(coeffs[2]),
            "primitive_ch2_from_ambient_bundles": str(coeffs[2])}


def first_homotopy(res, F=None, pairs=None, return_matrix: bool = False) -> dict:
    """Solve psi*S1 + h0*phi = F*I_6 for cubic-form matrix S1 (8x6)."""
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    if F is None:
        F, pairs = scroll_quartic()
    Q = res["phi"]
    h0 = [h for _, h in pairs]
    psi = res["psi_cols"]  # psi[j][i] entry row i col j
    npsi = len(psi)
    mons1 = monomials(6, 3)
    mons4 = monomials(6, 4)
    idx4 = {m: i for i, m in enumerate(mons4)}
    # unknowns: (k in 0..npsi-1, j in 0..5, monomial coeff index)
    def uidx(k, j, ci):
        return (k * 6 + j) * len(mons1) + ci
    eqs: dict = {}
    for i in range(6):
        for j in range(6):
            # target entry poly: delta_ij F - h_i q_j
            target = {}
            if i == j:
                for e, c in F.items():
                    target[e] = target.get(e, Fraction(0)) + c
            for e, c in poly_mul(h0[i], Q[j]).items():
                target[e] = target.get(e, Fraction(0)) - c
            for e, c in target.items():
                if c:
                    eqs.setdefault((i, j, idx4[e]), {})["rhs"] = c
            for k in range(npsi):
                for e1, c1 in psi[k][i].items():
                    for ci, m1 in enumerate(mons1):
                        e = tuple(e1[t] + m1[t] for t in range(6))
                        eqs.setdefault((i, j, idx4[e]), {})[uidx(k, j, ci)] = (
                            eqs.setdefault((i, j, idx4[e]), {}).get(uidx(k, j, ci), Fraction(0)) + c1)
    keys = sorted(eqs, key=str)
    rows = {}
    rhs = []
    for rn, key in enumerate(keys):
        r = dict(eqs[key])
        rhs.append(r.pop("rhs", Fraction(0)))
        rows[rn] = {j: Rational(v.numerator, v.denominator)
                    for j, v in r.items() if v}
    nunk = npsi * 6 * len(mons1)
    # Solve via rref of the augmented matrix (free variables set to 0).
    aug_rows = {}
    for rn in range(len(keys)):
        r = dict(rows.get(rn, {}))
        if rhs[rn]:
            r[nunk] = Rational(rhs[rn].numerator, rhs[rn].denominator)
        if r:
            aug_rows[rn] = r
    dm = DomainMatrix(aug_rows, (len(keys), nunk + 1), QQ)
    rref, pivots = dm.rref()
    rd = dict(rref.rep.items())
    flat = [Fraction(0)] * nunk
    solvable = True
    for ri, pc in enumerate(pivots):
        if pc == nunk:
            solvable = False
            break
        flat[pc] = Fraction(str(rd.get(ri, {}).get(nunk, 0)))
    if not solvable:
        flat = []
    # exact verification
    verified = False
    S1 = None
    if solvable:
        S1 = [[dict() for _ in range(6)] for _ in range(npsi)]
        for k in range(npsi):
            for j in range(6):
                for ci, m1 in enumerate(mons1):
                    v = flat[uidx(k, j, ci)]
                    if v:
                        S1[k][j][m1] = v
        verified = True
        for i in range(6):
            for j in range(6):
                tot = poly_mul(h0[i], Q[j])
                for k in range(npsi):
                    tot = poly_add(tot, poly_mul(psi[k][i], S1[k][j]))
                target = F if i == j else {}
                verified &= (tot == target)
    out = {"homotopy_solvable": solvable, "homotopy_verified_exactly": verified,
           "unknowns": nunk, "equations": len(keys),
           "identity": "psi*S1 + h0*phi = F*I_6 with S1 cubic, h0 from F=sum q_i h_i"}
    if return_matrix:
        out["S1"] = S1
    return out


def second_homotopy(res, F=None, pairs=None, return_matrix: bool = False) -> dict:
    """Solve simultaneously theta*h2 + S1*psi = F*I_8 and h2*theta =
    F*I_3 for cubic-entry h2 (3x8), completing the null-homotopy of
    multiplication by F on the scroll resolution."""
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    if F is None:
        F, pairs = scroll_quartic()
    first = first_homotopy(res, F, pairs, return_matrix=True)
    if not first["homotopy_verified_exactly"]:
        return {"solvable": False, "reason": "first homotopy unavailable"}
    S1 = first["S1"]            # S1[k][j], k in 0..7, j in 0..5
    psi = res["psi_cols"]       # psi[j][i]
    theta = res["theta_cols"]   # theta[l][a], l in 0..2, a in 0..7
    npsi, nth = len(psi), len(theta)
    mons3 = monomials(6, 3)
    mons4 = monomials(6, 4)
    idx4 = {m: i for i, m in enumerate(mons4)}

    def uidx(k, a, ci):
        return (k * npsi + a) * len(mons3) + ci

    eqs: dict = {}

    def add_term(key, u, coeff):
        d = eqs.setdefault(key, {})
        d[u] = d.get(u, Fraction(0)) + coeff

    def add_rhs(key, poly_delta):
        for e, c in poly_delta.items():
            kk = key + (idx4[e],)
            d = eqs.setdefault(kk, {})
            d["rhs"] = d.get("rhs", Fraction(0)) + c

    # (1) theta*h2 = F*I_8 - S1*psi  (entries a,b in 0..7)
    for a in range(npsi):
        for b in range(npsi):
            rhs_poly = {}
            if a == b:
                for e, c in F.items():
                    rhs_poly[e] = rhs_poly.get(e, Fraction(0)) + c
            for j in range(6):
                for e, c in poly_mul(S1[a][j], psi[b][j]).items():
                    rhs_poly[e] = rhs_poly.get(e, Fraction(0)) - c
            add_rhs(("A", a, b), rhs_poly)
            for k in range(nth):
                for e1, c1 in theta[k][a].items():
                    for ci, m1 in enumerate(mons3):
                        e = tuple(e1[t] + m1[t] for t in range(6))
                        add_term(("A", a, b, idx4[e]), uidx(k, b, ci), c1)
    # (2) h2*theta = F*I_3  (entries k,l in 0..2)
    for k in range(nth):
        for l in range(nth):
            if k == l:
                add_rhs(("B", k, l), dict(F))
            for a in range(npsi):
                for e1, c1 in theta[l][a].items():
                    for ci, m1 in enumerate(mons3):
                        e = tuple(e1[t] + m1[t] for t in range(6))
                        add_term(("B", k, l, idx4[e]), uidx(k, a, ci), c1)
    keys = sorted(eqs, key=str)
    nunk = nth * npsi * len(mons3)
    aug_rows = {}
    rhs = []
    for rn, key in enumerate(keys):
        r = dict(eqs[key])
        rv = r.pop("rhs", Fraction(0))
        rhs.append(rv)
        row = {j: Rational(v.numerator, v.denominator)
               for j, v in r.items() if v}
        if rv:
            row[nunk] = Rational(rv.numerator, rv.denominator)
        if row:
            aug_rows[rn] = row
    dm = DomainMatrix(aug_rows, (len(keys), nunk + 1), QQ)
    rref, pivots = dm.rref()
    rd = dict(rref.rep.items())
    flat = [Fraction(0)] * nunk
    solvable = True
    for ri, pc in enumerate(pivots):
        if pc == nunk:
            solvable = False
            break
        flat[pc] = Fraction(str(rd.get(ri, {}).get(nunk, 0)))
    verified = False
    h2 = None
    if solvable:
        h2 = [[dict() for _ in range(npsi)] for _ in range(nth)]
        for k in range(nth):
            for a in range(npsi):
                for ci, m1 in enumerate(mons3):
                    v = flat[uidx(k, a, ci)]
                    if v:
                        h2[k][a][m1] = v
        verified = True
        for a in range(npsi):
            for b in range(npsi):
                tot = {}
                for k in range(nth):
                    tot = poly_add(tot, poly_mul(theta[k][a], h2[k][b]))
                for j in range(6):
                    tot = poly_add(tot, poly_mul(S1[a][j], psi[b][j]))
                verified &= (tot == (F if a == b else {}))
        for k in range(nth):
            for l in range(nth):
                tot = {}
                for a in range(npsi):
                    tot = poly_add(tot, poly_mul(h2[k][a], theta[l][a]))
                verified &= (tot == (F if k == l else {}))
    out = {"solvable": solvable, "verified_exactly": verified,
           "unknowns": nunk, "equations": len(keys),
           "identities": "theta*h2 + S1*psi = F*I_8 and h2*theta = F*I_3"}
    if return_matrix:
        out["h2"] = h2
        out["S1"] = S1
    return out


def _solve_augmented(eqs, nunk):
    """Solve sparse exact linear system eqs: key -> {unknown: coeff,
    'rhs': value}; returns (solvable, flat solution list)."""
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    keys = sorted(eqs, key=str)
    aug_rows = {}
    for rn, key in enumerate(keys):
        r = dict(eqs[key])
        rv = r.pop("rhs", Fraction(0))
        row = {j: Rational(v.numerator, v.denominator)
               for j, v in r.items() if v}
        if rv:
            row[nunk] = Rational(rv.numerator, rv.denominator)
        if row:
            aug_rows[rn] = row
    dm = DomainMatrix(aug_rows, (len(keys), nunk + 1), QQ)
    rref, pivots = dm.rref()
    rd = dict(rref.rep.items())
    flat = [Fraction(0)] * nunk
    for ri, pc in enumerate(pivots):
        if pc == nunk:
            return False, []
        flat[pc] = Fraction(str(rd.get(ri, {}).get(nunk, 0)))
    return True, flat


def folded_matrix_factorization(res, F=None, pairs=None,
                                return_matrices: bool = False) -> dict:
    """Fold the resolution + complete null-homotopy into explicit
    9x9 matrix-factorization maps (Shamash folding):

        A = [[h0, psi], [u, h2]],  B = [[phi, 0], [S1, theta]]

    on odd part C1+C3 (6+3) and even part C0+C2 (1+8), where the
    second-order homotopy u (3 quartic entries) solves simultaneously
    theta*u = -S1*h0 and u*phi + h2*S1 = 0.  The identities
    A*B = B*A = F*I_9 are then verified entrywise over QQ.  Graded
    twist bookkeeping for the associated MCM sheaf on X is recorded
    as provenance; Chern extraction is the next step."""
    if F is None:
        F, pairs = scroll_quartic()
    second = second_homotopy(res, F, pairs, return_matrix=True)
    if not second["verified_exactly"]:
        return {"solvable": False, "reason": "null-homotopy unavailable"}
    S1, h2 = second["S1"], second["h2"]
    Q = res["phi"]
    psi, theta = res["psi_cols"], res["theta_cols"]
    h0 = [h for _, h in pairs]
    npsi, nth = len(psi), len(theta)
    mons4 = monomials(6, 4)

    def uidx(k, ci):
        return k * len(mons4) + ci

    eqs: dict = {}
    # theta*u + S1*h0 = 0  (entries a in 0..7, degree 5)
    mons5 = monomials(6, 5)
    idx5 = {m: i for i, m in enumerate(mons5)}
    for a in range(npsi):
        rhs_poly = {}
        for j in range(6):
            for e, c in poly_mul(S1[a][j], h0[j]).items():
                rhs_poly[e] = rhs_poly.get(e, Fraction(0)) - c
        for e, c in rhs_poly.items():
            if c:
                eqs.setdefault(("U1", a, idx5[e]), {})["rhs"] = c
        for k in range(nth):
            for e1, c1 in theta[k][a].items():
                for ci, m1 in enumerate(mons4):
                    e = tuple(e1[t] + m1[t] for t in range(6))
                    d = eqs.setdefault(("U1", a, idx5[e]), {})
                    d[uidx(k, ci)] = d.get(uidx(k, ci), Fraction(0)) + c1
    # u*phi + h2*S1 = 0  (entries k in 0..2, j in 0..5, degree 6)
    mons6 = monomials(6, 6)
    idx6 = {m: i for i, m in enumerate(mons6)}
    for k in range(nth):
        for j in range(6):
            rhs_poly = {}
            for a in range(npsi):
                for e, c in poly_mul(h2[k][a], S1[a][j]).items():
                    rhs_poly[e] = rhs_poly.get(e, Fraction(0)) - c
            for e, c in rhs_poly.items():
                if c:
                    eqs.setdefault(("U2", k, j, idx6[e]), {})["rhs"] = c
            for e1, c1 in Q[j].items():
                for ci, m1 in enumerate(mons4):
                    e = tuple(e1[t] + m1[t] for t in range(6))
                    d = eqs.setdefault(("U2", k, j, idx6[e]), {})
                    d[uidx(k, ci)] = d.get(uidx(k, ci), Fraction(0)) + c1
    nunk = nth * len(mons4)
    solvable, flat = _solve_augmented(eqs, nunk)
    verified = False
    if solvable:
        u = []
        for k in range(nth):
            entry = {}
            for ci, m1 in enumerate(mons4):
                v = flat[uidx(k, ci)]
                if v:
                    entry[m1] = v
            u.append(entry)

        def matmul(A, B):
            n, m, p = len(A), len(B), len(B[0])
            out = [[dict() for _ in range(p)] for _ in range(n)]
            for i in range(n):
                for kk in range(m):
                    if not A[i][kk]:
                        continue
                    for j in range(p):
                        if B[kk][j]:
                            out[i][j] = poly_add(out[i][j],
                                                 poly_mul(A[i][kk], B[kk][j]))
            return out

        zero = {}
        # A: rows C1(6)+C3(3), cols C0(1)+C2(8)
        A = [[zero] * 9 for _ in range(9)]
        for i in range(6):
            A[i][0] = h0[i]
            for a in range(npsi):
                A[i][1 + a] = psi[a][i]
        for k in range(nth):
            A[6 + k][0] = u[k]
            for a in range(npsi):
                A[6 + k][1 + a] = h2[k][a]
        # B: rows C0(1)+C2(8), cols C1(6)+C3(3)
        B = [[zero] * 9 for _ in range(9)]
        for j in range(6):
            B[0][j] = Q[j]
        for a in range(npsi):
            for j in range(6):
                B[1 + a][j] = S1[a][j]
            for k in range(nth):
                B[1 + a][6 + k] = theta[k][a]
        FI9 = [[F if i == j else zero for j in range(9)] for i in range(9)]
        verified = (matmul(A, B) == FI9 and matmul(B, A) == FI9)
    out = {"solvable": solvable, "mf_identities_verified_exactly": verified,
           "unknowns": nunk, "equations": len(eqs),
           "mf_size": 9,
           "odd_part": "C1(6) + C3(3)", "even_part": "C0(1) + C2(8)",
           "scope": ("explicit polynomial MF pair A*B=B*A=F*I_9 over QQ; "
                     "graded twists and MCM sheaf Chern extraction next")}
    if return_matrices and solvable:
        out["A"] = A
        out["B"] = B
    return out


def serialize_matrix(M) -> list:
    """JSON-able form: entries as [[exp, coeff_str], ...]."""
    out = []
    for row in M:
        orow = []
        for entry in row:
            orow.append([[list(e), f"{c.numerator}/{c.denominator}"]
                         for e, c in sorted(entry.items())])
        out.append(orow)
    return out



def _numeric_det(mat, pt) -> Fraction:
    from sympy import Matrix, Rational
    n = len(mat)
    M = Matrix([[Rational(str(_eval_poly(mat[i][j], pt)))
                 for j in range(n)] for i in range(n)])
    return Fraction(str(M.det()))


def _rank_at_point(mat, pt) -> int:
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    n, m = len(mat), len(mat[0])
    rows = {}
    for i in range(n):
        r = {}
        for j in range(m):
            v = _eval_poly(mat[i][j], pt)
            if v:
                r[j] = Rational(v.numerator, v.denominator)
        if r:
            rows[i] = r
    return int(DomainMatrix(rows, (n, m), QQ).rank())


def _line_degree(mat, p0, p1, max_deg: int) -> int:
    """Exact degree of det(mat) restricted to line p0 + t*p1, from
    values at t=0..max_deg via finite differences."""
    vals = []
    for t in range(max_deg + 1):
        pt = [p0[i] + t * p1[i] for i in range(6)]
        vals.append(_numeric_det(mat, pt))
    deg = 0
    cur = vals
    while len(cur) > 1 and any(v != 0 for v in cur):
        nxt = [cur[i + 1] - cur[i] for i in range(len(cur) - 1)]
        if all(v == 0 for v in nxt):
            break
        cur = nxt
        deg += 1
    return deg


def determinant_certificate(A, B, F) -> dict:
    """Exact determinant admission certificate for the folded MF.

    Entry homogeneity gives deg det A <= 16 and deg det B <= 20 with
    every permutation term of exactly those degrees; line restriction
    certifies the degrees are attained; det A * det B = F^9 (from
    A*B = F*I_9) with F irreducible (smoothness certificate) then
    forces det B = c F^5 and det A = c^{-1} F^4 in the UFD QQ[x],
    with c evaluated exactly at a rational point.  Rank of B at a
    scroll point of X certifies generic coker rank 5 on X there."""
    def entry_deg(poly):
        return {sum(e) for e in poly} if poly else set()
    hom_A = all(len(entry_deg(A[i][j])) <= 1 for i in range(9) for j in range(9))
    hom_B = all(len(entry_deg(B[i][j])) <= 1 for i in range(9) for j in range(9))
    p0 = [Fraction(v) for v in (2, 3, 5, 7, 11, 13)]
    p1 = [Fraction(v) for v in (1, 1, 2, 3, 5, 8)]
    Fp0 = _eval_poly(F, p0)
    dA = _numeric_det(A, p0)
    dB = _numeric_det(B, p0)
    c = dB / Fp0 ** 5 if Fp0 else None
    pt_scroll = [Fraction(v) for v in (1, 2, 4, 1, 2, 4)]
    return {
        "entries_homogeneous_A": hom_A,
        "entries_homogeneous_B": hom_B,
        "detA_at_p0_nonzero": dA != 0,
        "detB_at_p0_nonzero": dB != 0,
        "line_degree_detA": _line_degree(A, p0, p1, 16),
        "line_degree_detB": _line_degree(B, p0, p1, 20),
        "constant_c_detB_over_F5": f"{c.numerator}/{c.denominator}" if c else None,
        "detA_times_c_equals_F4_at_p0": bool(c is not None and dA * c == Fp0 ** 4),
        "F_at_scroll_point": str(_eval_poly(F, pt_scroll)),
        "rank_B_at_scroll_point": _rank_at_point(B, pt_scroll),
        "predicted_coker_rank_on_X": 5,
        "argument": ("homogeneous degrees 16/20 attained on a line + "
                     "detA*detB=F^9 + F irreducible (smooth) => "
                     "detB=cF^5, detA=c^{-1}F^4 as polynomials"),
    }


def mf_chern_predictions() -> dict:
    """Paper-level Chern predictions for E = coker B from the review's
    Shamash/syzygy identification [E] = 6[O_X(2)] - [O_X(4)] +
    [O_S(4)], computed in exact arithmetic from the resolution Betti
    data.  The sheaf identification itself is provenance-labelled
    paper-level (not formalized); the h-power coefficients below are
    exact consequences of that K0 identity plus ch(O_S) from the
    Eagon-Northcott resolution on P^5."""
    from fractions import Fraction as Fr
    # ch(O_S) on P^5 from 1 - 6 e^{-2h} + 8 e^{-3h} - 3 e^{-4h}
    chS = [Fr(0)] * 5
    for r, k, sign in [(1, 0, 1), (6, 2, -1), (8, 3, 1), (3, 4, -1)]:
        for d in range(5):
            from math import factorial
            chS[d] += sign * r * Fr((-k) ** d, factorial(d))
    # twist O_S(4): multiply by e^{4h}; [E] = 6 e^{2h} - e^{4h} + ch(O_S) e^{4h}
    def exp_series(k, n=3):
        from math import factorial
        return [Fr(k ** d, factorial(d)) for d in range(n)]
    chS_tw = [Fr(0)] * 3
    e4 = exp_series(4)
    for d in range(3):
        chS_tw[d] = sum(chS[i] * e4[d - i] for i in range(d + 1))
    e2 = exp_series(2)
    chE = [6 * e2[d] - e4[d] + chS_tw[d] for d in range(3)]
    return {
        "ch_OS_on_P5_through_h4": [str(x) for x in chS],
        "scroll_degree_from_ch3": str(chS[3]),
        "predicted_rank_E": str(chE[0]),
        "predicted_c1_E_over_H": str(chE[1]),
        "predicted_ch2_E_h2_coefficient": str(chE[2]),
        "predicted_ch2_E": "4H^2 + [S] (h^2 coefficient plus primitive [S] part)",
        "predicted_ch2_prim_E": "[S]_prim = [S] - H^2",
        "predicted_primitive_self_pairing": 16,
        "provenance": ("review-derived Shamash identification "
                       "E = Omega^2(O_S)(4) (paper-level, unformalized); "
                       "coefficients are exact consequences of the stated "
                       "K0 identity and the verified Betti data"),
    }


def mf_supertrace_polynomial(A, B) -> dict:
    """Polishchuk-Vaintrob style supertrace
    str(dD/dx0 ... dD/dx5) for D = [[0, A], [B, 0]], computed exactly
    over QQ via the two diagonal 9x9 block products.  For the folded
    scroll MF the result is homogeneous of degree 6.  The comparison
    with the projective Griffiths residue class (sign and PV
    normalization constant) is calibrated empirically against the
    annihilator route; see mf_supertrace_certificate."""
    from apolarity_extractor import partial as _partial

    def dmat(M, i):
        return [[_partial(e, i) for e in row] for row in M]

    def matmul(X, Y):
        n, m, p = len(X), len(Y), len(Y[0])
        out = [[dict() for _ in range(p)] for _ in range(n)]
        for i in range(n):
            for k in range(m):
                if not X[i][k]:
                    continue
                for j in range(p):
                    if Y[k][j]:
                        out[i][j] = poly_add(out[i][j],
                                             poly_mul(X[i][k], Y[k][j]))
        return out

    def trace(M):
        tot = {}
        for i in range(len(M)):
            tot = poly_add(tot, M[i][i])
        return tot

    dA = [dmat(A, i) for i in range(6)]
    dB = [dmat(B, i) for i in range(6)]
    E = dB[0]
    for M in (dA[1], dB[2], dA[3], dB[4], dA[5]):
        E = matmul(E, M)
    O = dA[0]
    for M in (dB[1], dA[2], dB[3], dA[4], dB[5]):
        O = matmul(O, M)
    P = poly_add(trace(E), {e: -c for e, c in trace(O).items()})
    degs = sorted({sum(e) for e in P})
    return {"polynomial_terms": len(P),
            "degrees_present": degs,
            "homogeneous_degree_6": degs == [6],
            "polynomial": P}


def audit() -> dict:
    res = scroll_resolution()
    F, pairs = scroll_quartic()
    folded = folded_matrix_factorization(res, F, pairs, return_matrices=True)
    det_cert = (determinant_certificate(folded["A"], folded["B"], F)
                if folded.get("mf_identities_verified_exactly") else None)
    strace = (mf_supertrace_polynomial(folded["A"], folded["B"])
              if folded.get("mf_identities_verified_exactly") else None)
    if strace is not None:
        strace.pop("polynomial", None)
    folded.pop("A", None)
    folded.pop("B", None)
    return {"betti": res["betti"],
            "phi_psi_zero": res["phi_psi_zero"],
            "psi_theta_zero": res["psi_theta_zero"],
            "hilbert_exactness_degrees_0_to_9": res["hilbert_exactness_degrees_0_to_9"],
            "generic_ranks": generic_ranks(res),
            "ambient_chern": ambient_chern_through_h2(res),
            "first_homotopy": first_homotopy(res, F, pairs),
            "second_homotopy": second_homotopy(res, F, pairs),
            "folded_mf": folded,
            "determinant_certificate": det_cert,
            "mf_supertrace": strace,
            "mf_supertrace_gf_receipts_recorded": {
                "10007": {"norm_PP": 16, "kappa2": 1, "lambda2_primed": 2379},
                "10009": {"norm_PP": 16, "kappa2": 1, "lambda2_primed": 7628},
                "provenance": ("follow-up 43 GF probes (mf_supertrace_check); "
                               "recompute via GFPiece machinery, not in audit path; "
                               "sign of kappa pending a shared FK/PV test cycle"),
            },
            "mf_chern_predictions": mf_chern_predictions(),
            "scope": ("exact resolution + complete null-homotopy + folded "
                      "9x9 MF with determinant certificate over QQ; "
                      "graded sheaf identification is paper-level "
                      "provenance; MF supertrace extraction next")}
