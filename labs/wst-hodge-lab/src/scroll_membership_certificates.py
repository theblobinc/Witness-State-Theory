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


def _membership_matrix(coeff_deg: int):
    """Coefficient matrix rows (dict col -> Fraction) for
    sum_i T_i * dF/dx_i at total degree coeff_deg+3, shared by all
    targets of that degree."""
    F, _ = scroll_quartic()
    partials = [partial(F, i) for i in range(6)]
    mons_u = monomials(6, coeff_deg)
    mons_t = monomials(6, coeff_deg + 3)
    idx_t = {m: i for i, m in enumerate(mons_t)}

    def uidx(i, ci):
        return i * len(mons_u) + ci

    eqs: dict = {}
    for i, part in enumerate(partials):
        for e1, c1 in part.items():
            for ci, m1 in enumerate(mons_u):
                e = tuple(e1[t] + m1[t] for t in range(6))
                d = eqs.setdefault(idx_t[e], {})
                d[uidx(i, ci)] = d.get(uidx(i, ci), Fraction(0)) + c1
    return eqs, 6 * len(mons_u), mons_u, idx_t


def _solve_gf_numpy(eqs, nunk: int, rhs_list, idx_t, p: int):
    """Dense numpy GF(p) RREF solve for multiple RHS sharing one
    matrix.  rhs_list: list of dict monomial-exponent -> Fraction.
    Returns list of flat solutions (free vars 0) or None if any RHS
    is inconsistent.  Requires p < 2^31 (int64 products < p^2)."""
    import numpy as np
    from scroll_quartic_certificate import _frac_mod
    keys = sorted(eqs)
    nrow = len(keys)
    nrhs = len(rhs_list)
    A = np.zeros((nrow, nunk + nrhs), dtype=np.int64)
    for rn, key in enumerate(keys):
        for j, v in eqs[key].items():
            A[rn, j] = _frac_mod(v, p)
    key_pos = {k: i for i, k in enumerate(keys)}
    for ri, rhs in enumerate(rhs_list):
        for e, c in rhs.items():
            v = _frac_mod(c, p) if c else 0
            if v:
                if idx_t[e] not in key_pos:
                    return None  # zero matrix row, nonzero RHS at this prime
                A[key_pos[idx_t[e]], nunk + ri] = v
    pivots = []
    r = 0
    for col in range(nunk):
        nz = np.nonzero(A[r:, col])[0]
        if nz.size == 0:
            continue
        piv = r + int(nz[0])
        if piv != r:
            A[[r, piv]] = A[[piv, r]]
        inv = pow(int(A[r, col]), -1, p)
        A[r] = (A[r] * inv) % p
        others = np.nonzero(A[:, col])[0]
        others = others[others != r]
        if others.size:
            factors = A[others, col].copy()
            A[others] = (A[others] - factors[:, None] * A[r][None, :]) % p
        pivots.append(col)
        r += 1
        if r >= nrow:
            break
    # consistency: zero coefficient rows must have zero RHS
    for row in range(nrow):
        if not A[row, :nunk].any() and A[row, nunk:].any():
            return None
    sols = []
    for ri in range(nrhs):
        flat = [0] * nunk
        for i, pc in enumerate(pivots):
            flat[pc] = int(A[i, nunk + ri])
        sols.append(flat)
    return sols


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


DEFAULT_PRIMES = (10007, 10009, 10037, 10039)


def annihilator_certificates(P=None, primes=DEFAULT_PRIMES,
                             return_certificates: bool = False,
                             max_primes: int = 60) -> dict:
    """Shared-matrix modular synthesis: one GF solve per prime covers
    all six quadric targets; primes are added until CRT/Farey
    reconstruction succeeds for every coefficient, then each
    identity is verified by exact QQ polynomial multiplication."""
    from sympy import nextprime
    if P is None:
        P = supertrace_P()
    targets = [poly_mul(q, P) for q in scroll_quadrics()]
    eqs, nunk, mons_u, idx_t = _membership_matrix(5)
    prime_list = list(primes)
    residues = []  # per prime: list over targets of flat solutions
    solved = None
    stats = {"unknowns": nunk, "equations": len(eqs)}
    while len(residues) < max_primes:
        while len(prime_list) <= len(residues):
            prime_list.append(int(nextprime(prime_list[-1])))
        p = prime_list[len(residues)]
        sols = _solve_gf_numpy(eqs, nunk, targets, idx_t, p)
        if sols is None:
            stats["inconsistent_prime"] = p
            break
        residues.append((p, sols))
        # attempt reconstruction
        flat_all = []
        feasible = True
        for ti in range(len(targets)):
            flat_qq = []
            for j in range(nunk):
                x, M = residues[0][1][ti][j], residues[0][0]
                for pp, ss in residues[1:]:
                    x, M = _crt_pair(x, M, ss[ti][j], pp)
                v = _farey(x, M)
                if v is None:
                    feasible = False
                    break
                flat_qq.append(v)
            if not feasible:
                break
            flat_all.append(flat_qq)
        if feasible:
            solved = flat_all
            stats["primes_used"] = [pp for pp, _ in residues]
            stats["modulus_bits"] = M.bit_length()
            break
    out = {}
    certs = {}
    all_ok = solved is not None
    if solved is not None:
        for j, target in enumerate(targets):
            T = []
            for i in range(6):
                entry = {}
                for ci, m1 in enumerate(mons_u):
                    v = solved[j][i * len(mons_u) + ci]
                    if v:
                        entry[m1] = v
                T.append(entry)
            verified = verify_membership(target, T)
            all_ok &= verified
            out[f"q{j}"] = {"verified_exactly_over_qq": verified,
                            "certificate_terms": sum(len(t) for t in T)}
            if return_certificates:
                certs[f"q{j}"] = T
    result = {"all_verified": bool(all_ok), "per_quadric": out, **stats,
              "identity": "q_j * P = sum_i R_ji dF/dx_i, deg R_ji = 5",
              "synthesis": "shared-matrix numpy GF solves + CRT/Farey; "
                           "verification by exact QQ polynomial "
                           "multiplication is the certificate"}
    if return_certificates:
        result["certificates"] = certs
    return result


def pairing_certificate(P=None, primes=DEFAULT_PRIMES,
                        return_certificate: bool = False) -> dict:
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
    ok, T, stats = _membership_solve_modular(target, 9, primes)
    verified = bool(ok and verify_membership(target, T))
    out = {"reconstructed_modular": ok,
           "verified_exactly_over_qq": verified, **stats,
           "certificate_terms": sum(len(t) for t in T),
           "identity": "729 P^2 + 64 detHess(F) = sum_i T_i dF/dx_i, deg T_i = 9",
           "consequence": ("with tau(detHess) != 0 (smoothness certificate) "
                           "this gives tau(P^2)/tau(detHess) = -64/729 over QQ, "
                           "hence Q(P,P) = 16 under the plane-calibrated "
                           "normalized pairing")}
    if return_certificate:
        out["certificate"] = T
    return out


def audit() -> dict:
    P = supertrace_P()
    return {"P_terms": len(P),
            "annihilator": annihilator_certificates(P),
            "pairing": pairing_certificate(P)}
