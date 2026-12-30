"""Exact Jacobian-membership certificates for the scroll quartic.

For the MF supertrace polynomial P (degree 6, 461 terms, serialized in
witnesses/scroll-mf-matrices.json and reproducible from
scroll_monad), certifies over QQ by explicit polynomial identities:

  annihilator:  q_j * P = sum_i R_ji * dF/dx_i   (deg R_ji = 5)
    for each scroll quadric q_j, i.e. q_j * P = 0 in R_F(8);

  pairing:      729 * P^2 + 64 * det(Hess F) = sum_i T_i * dF/dx_i
    (deg T_i = 9), i.e. tau(729 P^2 + 64 detHess) = 0 in the socle.
    With tau(detHess) != 0 (smoothness) and the plane-calibrated
    normalized pairing Q(P,P) = -(729/4) * tau(P^2)/tau(detHess),
    this identity is exactly Q(P,P) = 16 over QQ.

Identities are synthesized modularly (GF solves + CRT rational
reconstruction with a holdout prime) or directly over QQ when the
sparse system is small enough, and are verified by exact polynomial
multiplication over QQ.  Verification is the certificate; synthesis
route is provenance only.
"""
import json
from fractions import Fraction
from pathlib import Path

from apolarity_extractor import (hessian_determinant, monomials, partial,
                                 poly_add, poly_mul, scroll_quadrics)
from scroll_monad import _solve_augmented, mf_supertrace_polynomial, scroll_resolution, folded_matrix_factorization
from scroll_quartic_certificate import scroll_quartic

_HERE = Path(__file__).resolve().parent


def supertrace_P():
    """Load serialized P if present (exact), else recompute."""
    wits = _HERE.parent / "witnesses/scroll-mf-matrices.json"
    if wits.exists():
        doc = json.loads(wits.read_text())
        return {tuple(e): Fraction(c) for e, c in doc["supertrace_P"]}
    res = scroll_resolution()
    F, pairs = scroll_quartic()
    fold = folded_matrix_factorization(res, F, pairs, return_matrices=True)
    return mf_supertrace_polynomial(fold["A"], fold["B"])["polynomial"]


def _membership_eqs(target, coeff_deg: int):
    """Shared sparse equation builder (Fraction coefficients)."""
    F, _ = scroll_quartic()
    partials = [partial(F, i) for i in range(6)]
    total_deg = coeff_deg + 3
    mons_u = monomials(6, coeff_deg)
    mons_t = monomials(6, total_deg)
    idx_t = {m: i for i, m in enumerate(mons_t)}

    def uidx(i, ci):
        return i * len(mons_u) + ci

    eqs: dict = {}
    for e, c in target.items():
        if c:
            d = eqs.setdefault(idx_t[e], {})
            d["rhs"] = d.get("rhs", Fraction(0)) + c
    for i, part in enumerate(partials):
        for e1, c1 in part.items():
            for ci, m1 in enumerate(mons_u):
                e = tuple(e1[t] + m1[t] for t in range(6))
                d = eqs.setdefault(idx_t[e], {})
                d[uidx(i, ci)] = d.get(uidx(i, ci), Fraction(0)) + c1
    return eqs, 6 * len(mons_u), mons_u


def _solve_eqs_gf(eqs, nunk: int, p: int):
    from sympy.polys.domains import GF
    from sympy.polys.matrices import DomainMatrix
    from scroll_quartic_certificate import _frac_mod
    dom = GF(p)
    keys = sorted(eqs, key=str)
    aug_rows = {}
    for rn, key in enumerate(keys):
        r = dict(eqs[key])
        rv = r.pop("rhs", Fraction(0))
        row = {j: dom(_frac_mod(v, p)) for j, v in r.items() if _frac_mod(v, p)}
        if _frac_mod(rv, p):
            row[nunk] = dom(_frac_mod(rv, p))
        if row:
            aug_rows[rn] = row
    dm = DomainMatrix(aug_rows, (len(keys), nunk + 1), dom)
    rref, pivots = dm.rref()
    rd = dict(rref.rep.items())
    flat = [0] * nunk
    for ri, pc in enumerate(pivots):
        if pc == nunk:
            return False, []
        flat[pc] = int(rd.get(ri, {}).get(nunk, 0)) % p
    return True, flat


def _crt_pair(a1, m1, a2, m2):
    t = ((a2 - a1) * pow(m1, -1, m2)) % m2
    return a1 + m1 * t, m1 * m2


def _farey(x: int, M: int):
    from math import isqrt
    bound = isqrt(M // 2)
    a, b = M, x % M
    u, v = 0, 1
    while b > bound:
        q = a // b
        a, b = b, a - q * b
        u, v = v, u - q * v
    p_, q_ = b, v
    if q_ < 0:
        p_, q_ = -p_, -q_
    if q_ == 0 or abs(q_) > bound or abs(p_) > bound:
        return None
    if (p_ * pow(q_, -1, M)) % M != x % M:
        return None
    return Fraction(p_, q_)


def _membership_solve_modular(target, coeff_deg: int, primes):
    """Solve membership via GF solves + CRT/Farey reconstruction.
    Returns (reconstructed, T, stats); caller must verify over QQ."""
    eqs, nunk, mons_u = _membership_eqs(target, coeff_deg)
    residues = []
    for p in primes:
        ok, flat = _solve_eqs_gf(eqs, nunk, p)
        if not ok:
            return False, [], {"unknowns": nunk, "equations": len(eqs),
                                "failed_prime": p}
        residues.append((p, flat))
    flat_qq = []
    for j in range(nunk):
        x, M = residues[0][1][j], residues[0][0]
        for p, fl in residues[1:]:
            x, M = _crt_pair(x, M, fl[j], p)
        v = _farey(x, M)
        if v is None:
            return False, [], {"unknowns": nunk, "equations": len(eqs),
                                "farey_failed_at": j, "modulus_bits": M.bit_length()}
        flat_qq.append(v)
    T = []
    for i in range(6):
        entry = {}
        for ci, m1 in enumerate(mons_u):
            v = flat_qq[i * len(mons_u) + ci]
            if v:
                entry[m1] = v
        T.append(entry)
    return True, T, {"unknowns": nunk, "equations": len(eqs),
                     "primes": list(primes),
                     "modulus_bits": M.bit_length()}


def _membership_solve_qq(target, coeff_deg: int):
    """Solve target = sum_i T_i * dF/dx_i with deg T_i = coeff_deg over
    QQ. Returns (solvable, [T_0..T_5], stats)."""
    F, _ = scroll_quartic()
    partials = [partial(F, i) for i in range(6)]
    total_deg = coeff_deg + 3
    mons_u = monomials(6, coeff_deg)
    mons_t = monomials(6, total_deg)
    idx_t = {m: i for i, m in enumerate(mons_t)}

    def uidx(i, ci):
        return i * len(mons_u) + ci

    eqs: dict = {}
    for e, c in target.items():
        if c:
            eqs.setdefault(idx_t[e], {})["rhs"] = eqs.setdefault(
                idx_t[e], {}).get("rhs", Fraction(0)) + c
    for i, part in enumerate(partials):
        for e1, c1 in part.items():
            for ci, m1 in enumerate(mons_u):
                e = tuple(e1[t] + m1[t] for t in range(6))
                d = eqs.setdefault(idx_t[e], {})
                d[uidx(i, ci)] = d.get(uidx(i, ci), Fraction(0)) + c1
    nunk = 6 * len(mons_u)
    solvable, flat = _solve_augmented(eqs, nunk)
    if not solvable:
        return False, [], {"unknowns": nunk, "equations": len(eqs)}
    T = []
    for i in range(6):
        entry = {}
        for ci, m1 in enumerate(mons_u):
            v = flat[uidx(i, ci)]
            if v:
                entry[m1] = v
        T.append(entry)
    return True, T, {"unknowns": nunk, "equations": len(eqs)}


def verify_membership(target, T) -> bool:
    F, _ = scroll_quartic()
    tot = {}
    for Ti, part in zip(T, (partial(F, i) for i in range(6))):
        tot = poly_add(tot, poly_mul(Ti, part))
    return tot == {e: c for e, c in target.items() if c}


def annihilator_certificates(P=None) -> dict:
    if P is None:
        P = supertrace_P()
    out = {}
    all_ok = True
    for j, q in enumerate(scroll_quadrics()):
        target = poly_mul(q, P)
        ok, T, stats = _membership_solve_qq(target, 5)
        verified = bool(ok and verify_membership(target, T))
        all_ok &= verified
        out[f"q{j}"] = {"solvable_qq": ok, "verified_exactly": verified,
                        **stats,
                        "certificate_terms": sum(len(t) for t in T)}
    return {"all_verified": all_ok, "per_quadric": out,
            "identity": "q_j * P = sum_i R_ji dF/dx_i, deg R_ji = 5"}


def pairing_certificate(P=None) -> dict:
    if P is None:
        P = supertrace_P()
    F, _ = scroll_quartic()
    hess = hessian_determinant(F, 6)
    target: dict = {}
    for e, c in poly_mul(P, P).items():
        target[e] = target.get(e, Fraction(0)) + 729 * c
    for e, c in hess.items():
        target[e] = target.get(e, Fraction(0)) + 64 * c
    target = {e: c for e, c in target.items() if c}
    ok, T, stats = _membership_solve_qq(target, 9)
    verified = bool(ok and verify_membership(target, T))
    return {"solvable_qq": ok, "verified_exactly": verified, **stats,
            "certificate_terms": sum(len(t) for t in T),
            "identity": "729 P^2 + 64 detHess(F) = sum_i T_i dF/dx_i, deg T_i = 9",
            "consequence": ("with tau(detHess) != 0 (smoothness certificate) "
                            "this gives tau(P^2)/tau(detHess) = -64/729 over QQ, "
                            "hence Q(P,P) = 16 under the plane-calibrated "
                            "normalized pairing")}


def audit() -> dict:
    P = supertrace_P()
    return {"P_terms": len(P),
            "annihilator": annihilator_certificates(P),
            "pairing": pairing_certificate(P)}
