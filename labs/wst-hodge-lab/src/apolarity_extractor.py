#!/usr/bin/env python3
# SPDX-License-Identifier: MIT OR Apache-2.0
"""Point-free Macaulay apolarity extractor for smooth quartic fourfolds.

Input is only cohomological data: a homogeneous quartic ``G`` in ``n``
variables and a degree-6 polynomial ``Sigma`` representing a primitive
(2,2)-class in the Jacobian ring ``R_G = S / Jac(G)`` (Griffiths residue
identification, ``H^{2,2}_{prim} ~= R_G(6)`` for a quartic fourfold).
For each degree ``e`` this computes, exactly over ``QQ``,

    ker( . Sigma : R_G(e) -> R_G(6 + e) ).

Carlson-Griffiths/Voisin apolarity says that if an algebraic surface
``Z`` represents the class, then ``I_e(Z) / Jac(G)_e`` is contained in
this kernel.  That is a *necessary* condition only: the kernel can also
contain parasitic apolar forms that do not come from any surface, and a
nonzero kernel does not prove algebraicity.  This module is a candidate
generator / exclusion frontend in the sense of
``docs/APOLARITY_EXTRACTOR.md``; geometric realization (monad syzygy
filtering, Porteous loci, nonzero pairing against an actual cycle)
remains a separate Gate-3 obligation.
"""
from __future__ import annotations

import json
from fractions import Fraction
from itertools import combinations_with_replacement

Poly = dict  # exponent tuple -> Fraction


def monomials(nvar: int, deg: int) -> list[tuple[int, ...]]:
    if deg < 0:
        return []
    out = []
    for combo in combinations_with_replacement(range(nvar), deg):
        e = [0] * nvar
        for i in combo:
            e[i] += 1
        out.append(tuple(e))
    return sorted(out)


def poly_add(a: Poly, b: Poly, s=Fraction(1)) -> Poly:
    out = dict(a)
    for k, v in b.items():
        out[k] = out.get(k, Fraction(0)) + s * v
        if out[k] == 0:
            del out[k]
    return out


def poly_mul(a: Poly, b: Poly) -> Poly:
    out: Poly = {}
    for ea, ca in a.items():
        for eb, cb in b.items():
            e = tuple(x + y for x, y in zip(ea, eb))
            out[e] = out.get(e, Fraction(0)) + ca * cb
    return {k: v for k, v in out.items() if v != 0}


def partial(poly: Poly, var: int) -> Poly:
    out: Poly = {}
    for e, c in poly.items():
        if e[var]:
            ne = list(e)
            ne[var] -= 1
            out[tuple(ne)] = out.get(tuple(ne), Fraction(0)) + c * e[var]
    return {k: v for k, v in out.items() if v != 0}


def _rref(rows: list[dict[int, Fraction]], ncols: int):
    """Sparse exact RREF with column indexing and shortest-row pivots.
    Returns (rows, pivot_cols) in increasing pivot order."""
    active = [dict(r) for r in rows if r]
    # column -> set of active row indices containing it
    col_rows: list[set] = [set() for _ in range(ncols)]
    for i, r in enumerate(active):
        for c in r:
            if c < ncols:
                col_rows[c].add(i)
    pivots: list[int] = []
    out: list[dict[int, Fraction]] = []
    used = [False] * len(active)
    for c in range(ncols):
        cand = [i for i in col_rows[c] if not used[i]]
        if not cand:
            continue
        piv = min(cand, key=lambda i: len(active[i]))
        used[piv] = True
        prow = active[piv]
        inv = Fraction(1) / prow[c]
        prow = {k: v * inv for k, v in prow.items()}
        # eliminate c from already-chosen pivot rows (back-substitution)
        for j, orow in enumerate(out):
            if orow.get(c):
                f = orow[c]
                for k, v in prow.items():
                    orow[k] = orow.get(k, Fraction(0)) - f * v
                    if orow.get(k) == 0:
                        orow.pop(k, None)
                out[j] = orow
        # eliminate c from remaining active rows containing c
        for i in list(col_rows[c]):
            if used[i] or i == piv:
                continue
            row = active[i]
            if not row.get(c):
                continue
            f = row[c]
            for k in list(row):
                col_rows[k].discard(i)
            for k, v in prow.items():
                row[k] = row.get(k, Fraction(0)) - f * v
                if row.get(k) == 0:
                    row.pop(k, None)
            active[i] = row
            for k in row:
                if k < ncols:
                    col_rows[k].add(i)
        out.append(prow)
        pivots.append(c)
    return out, pivots


class JacobianRing:
    """Exact graded pieces of S / Jac(G) for homogeneous G of degree d."""

    def __init__(self, G: Poly, nvar: int, gdeg: int = 4):
        self.nvar, self.gdeg = nvar, gdeg
        self.partials = [partial(G, i) for i in range(nvar)]
        self._pieces: dict[int, dict] = {}

    def piece(self, deg: int) -> dict:
        if deg in self._pieces:
            return self._pieces[deg]
        mons = monomials(self.nvar, deg)
        idx = {m: i for i, m in enumerate(mons)}
        rows: list[dict[int, Fraction]] = []
        pd = deg - (self.gdeg - 1)
        if pd >= 0:
            for p in self.partials:
                for m in monomials(self.nvar, pd):
                    prod = poly_mul(p, {m: Fraction(1)})
                    rows.append({idx[e]: c for e, c in prod.items()})
        if rows and all(len(r) == 1 for r in rows):
            # monomial Jacobian (e.g. Fermat): pivots are covered monomials
            pivots = sorted({next(iter(r)) for r in rows})
            rref = [{c: Fraction(1)} for c in pivots]
        else:
            rref, pivots = _rref(rows, len(mons))
        free = [c for c in range(len(mons)) if c not in set(pivots)]
        piece = {
            "mons": mons, "idx": idx, "rref": rref, "pivots": pivots,
            "free": free, "dim": len(free),
            "basis_mons": [mons[c] for c in free],
        }
        self._pieces[deg] = piece
        return piece

    def dim(self, deg: int) -> int:
        return self.piece(deg)["dim"]

    def reduce(self, poly: Poly, deg: int) -> dict[int, Fraction]:
        """Coordinates of ``poly`` in the quotient basis of R_G(deg)."""
        piece = self.piece(deg)
        vec = {piece["idx"][e]: c for e, c in poly.items() if e in piece["idx"]}
        for row, pc in zip(piece["rref"], piece["pivots"]):
            if vec.get(pc):
                f = vec[pc]
                for k, v in row.items():
                    vec[k] = vec.get(k, Fraction(0)) - f * v
                    if vec[k] == 0:
                        del vec[k]
        return {piece["free"].index(c) if False else i: vec[c]
                for i, c in enumerate(piece["free"]) if vec.get(c)}

    def reduce_poly(self, poly: Poly, deg: int) -> Poly:
        piece = self.piece(deg)
        coords = self.reduce(poly, deg)
        return {piece["basis_mons"][i]: c for i, c in coords.items()}

    def is_zero(self, poly: Poly, deg: int) -> bool:
        return not self.reduce(poly, deg)


def apolarity_kernel(ring: JacobianRing, sigma: Poly, e: int,
                     sigma_deg: int = 6) -> dict:
    """Exact kernel of multiplication by ``sigma``: R_G(e) -> R_G(e+sigma_deg)."""
    src = ring.piece(e)
    dst_deg = e + sigma_deg
    cols: list[dict[int, Fraction]] = []
    for m in src["basis_mons"]:
        cols.append(ring.reduce(poly_mul({m: Fraction(1)}, sigma), dst_deg))
    # kernel of the matrix with these columns: RREF of transpose-free form
    # Solve sum_i x_i col_i = 0 via RREF on rows = coordinates.
    ndst = ring.dim(dst_deg)
    mat_rows: list[dict[int, Fraction]] = []
    for r in range(ndst):
        row = {i: cols[i][r] for i in range(len(cols)) if cols[i].get(r)}
        if row:
            mat_rows.append(row)
    rref, pivots = _rref(mat_rows, len(cols))
    free = [c for c in range(len(cols)) if c not in set(pivots)]
    kernel: list[Poly] = []
    for fc in free:
        vec = {fc: Fraction(1)}
        for row, pc in zip(rref, pivots):
            if row.get(fc):
                vec[pc] = -row[fc]
        poly: Poly = {}
        for i, c in vec.items():
            poly = poly_add(poly, {src["basis_mons"][i]: c})
        kernel.append(poly)
    return {
        "e": e, "sigma_deg": sigma_deg,
        "src_dim": src["dim"], "dst_dim": ndst,
        "rank": len(pivots), "kernel_dim": len(free),
        "kernel_basis": [
            [[list(exp), f"{c.numerator}/{c.denominator}"] for exp, c in sorted(p.items())]
            for p in kernel
        ],
        "kernel_polys": kernel,
    }


def fermat_quartic(nvar: int = 6) -> Poly:
    return {tuple(4 if j == i else 0 for j in range(nvar)): Fraction(1)
            for i in range(nvar)}


def nonfermat_quartic() -> Poly:
    """F = sum_{i=0,2,4} (x_i^3 x_{i+1} + x_{i+1}^4); contains the plane
    x_1 = x_3 = x_5 = 0.  Positive control paired against Fermat."""
    F: Poly = {}
    for i in (0, 2, 4):
        e1 = [0] * 6; e1[i] = 3; e1[i + 1] = 1; F[tuple(e1)] = Fraction(1)
        e2 = [0] * 6; e2[i + 1] = 4; F[tuple(e2)] = Fraction(1)
    return F


def restrict_zero_vars(poly: Poly, zero_vars) -> Poly:
    """Set the given variables to 0 (restriction to a linear subspace)."""
    return {e: c for e, c in poly.items()
            if all(e[v] == 0 for v in zero_vars)}


def verify_ci_decomposition(F: Poly, pairs) -> bool:
    """Exact check F == sum_i f_i g_i.  If it holds, V(f_1..f_r) lies in
    V(F): a support-containment certificate (dimension of the support
    still requires its own check)."""
    total: Poly = {}
    for f, g in pairs:
        total = poly_add(total, poly_mul(f, g))
    return total == F


def jacobian_determinant(polys, nvar: int) -> Poly:
    """det( d polys_i / d x_j ) exactly, by permutation expansion."""
    from itertools import permutations
    jac = [[partial(p, j) for j in range(nvar)] for p in polys]
    total: Poly = {}
    for perm in permutations(range(nvar)):
        inv = sum(1 for a in range(nvar) for b in range(a + 1, nvar)
                  if perm[a] > perm[b])
        term: Poly = {tuple([0] * nvar): Fraction(-1 if inv % 2 else 1)}
        for i in range(nvar):
            term = poly_mul(term, jac[i][perm[i]])
            if not term:
                break
        total = poly_add(total, term)
    return total


def socle_pairing(ring: JacobianRing, a: Poly, b: Poly,
                  deg_a: int = 6, deg_b: int = 6) -> dict:
    """Reduce a*b in the socle degree.  Nonvanishing is basis-invariant;
    the coordinate value itself depends on the chosen quotient basis."""
    top = deg_a + deg_b
    coords = ring.reduce(poly_mul(a, b), top)
    return {"socle_degree": top, "socle_dim": ring.dim(top),
            "coords": {str(i): f"{c.numerator}/{c.denominator}"
                       for i, c in sorted(coords.items())},
            "nonzero": bool(coords)}


def proportional_in_quotient(ring: JacobianRing, a: Poly, b: Poly,
                             deg: int = 6):
    """Return scalar c with a = c*b in R_G(deg), or None."""
    ca, cb = ring.reduce(a, deg), ring.reduce(b, deg)
    if not cb:
        return None
    i0 = next(iter(cb))
    if i0 not in ca:
        return None
    c = ca[i0] / cb[i0]
    keys = set(ca) | set(cb)
    return c if all(ca.get(k, Fraction(0)) == c * cb.get(k, Fraction(0))
                    for k in keys) else None


def fermat_rational_qualification(exp, m: int = 4, k: int = 2) -> dict:
    """For a Fermat-degree-m Jacobian monomial: Hodge-character check
    over all units and the rational (Galois-orbit) qualification.
    A single monomial is generally only a cyclotomic eigenspace class;
    the rational Betti class is its unit-orbit sum."""
    a = tuple(e + 1 for e in exp)
    target = (k + 1) * m
    units = [t for t in range(1, m) if _gcd(t, m) == 1]
    def age(t):
        return sum(((t * x - 1) % m) + 1 for x in a)
    orbit = sorted({tuple(((t * x - 1) % m) + 1 - 1 for x in a) for t in units})
    return {"character_word": list(a),
            "is_hodge_character": all(age(t) == target for t in units),
            "unit_orbit_exponents": [list(o) for o in orbit],
            "orbit_size": len(orbit),
            "single_monomial_is_rational": len(orbit) == 1}


def _gcd(a, b):
    while b:
        a, b = b, a % b
    return a


def fermat_monomial_rational_hodge(exp, hyp_deg: int) -> bool:
    """Rational Betti admission gate for a Fermat middle monomial.

    The monomial x^exp in the Fermat Jacobian ring (exp_i <= d-2,
    sum exp = 3(d-2)) carries character alpha_i = exp_i + 1.  It lies
    in a rational Hodge (2,2) class on the Fermat fourfold iff every
    Galois conjugate is again of type (2,2): for every unit t mod d,
    sum_i ((t*alpha_i) mod d) == 3d.  A rational-coefficient Jacobian
    polynomial failing this for some monomial is a complex Hodge
    object at best, not a rational Betti target."""
    from math import gcd
    alpha = [e + 1 for e in exp]
    if any(a < 1 or a > hyp_deg - 1 for a in alpha):
        return False
    if sum(exp) != 3 * (hyp_deg - 2):
        return False
    return all(sum((t * a) % hyp_deg for a in alpha) == 3 * hyp_deg
               for t in range(1, hyp_deg) if gcd(t, hyp_deg) == 1)


def poly_passes_hodge_orbit_support_gate(poly, hyp_deg: int) -> bool:
    """True iff every monomial lies in an entirely Hodge-type Galois
    orbit.  This is a SUPPORT condition only: it does NOT imply the
    polynomial represents a rational Betti class (a single monomial
    in a nontrivial orbit passes here but is not rational)."""
    return bool(poly) and all(
        fermat_monomial_rational_hodge(e, hyp_deg) for e in poly)


# DEPRECATED alias (kept only for import compatibility): despite its
# name it tests orbit SUPPORT only and must not be read as rational
# Betti membership.  New callers must use
# poly_passes_hodge_orbit_support_gate / rational_betti_gate_level.
poly_is_rational_hodge_target = poly_passes_hodge_orbit_support_gate


def fermat_character_orbit(exp, hyp_deg: int) -> list:
    """Galois orbit of the monomial's character alpha=exp+1 under
    multiplication by units mod hyp_deg (as exponent tuples)."""
    from math import gcd
    alpha = tuple(e + 1 for e in exp)
    orbit = []
    for t in range(1, hyp_deg):
        if gcd(t, hyp_deg) == 1:
            orb = tuple((t * a) % hyp_deg - 1 for a in alpha)
            if orb not in orbit:
                orbit.append(orb)
    return orbit


def single_monomial_is_rational(exp, hyp_deg: int) -> bool:
    """A single Fermat monomial spans a Galois-stable (rational) LINE
    iff its Galois orbit is a singleton and it is Hodge type.  This
    certifies rationality of the line only; it does not by itself
    normalize a particular residue representative as a rational
    Betti vector."""
    return (fermat_monomial_rational_hodge(exp, hyp_deg)
            and len(fermat_character_orbit(exp, hyp_deg)) == 1)


def rational_betti_gate_level(poly, hyp_deg: int) -> str:
    """Classify a Fermat Jacobian polynomial's rationality evidence:
    - FAILS_ORBIT_SUPPORT: some monomial is outside Hodge-type orbits.
      This excludes rational Betti Hodge membership for the polynomial
      as written in the monomial residue basis; it does NOT by itself
      exclude complex Hodge type in every conceivable basis;
    - SINGLE_MONOMIAL_RATIONAL: one monomial, singleton orbit;
    - ORBIT_CONSTANT_CANDIDATE: support is a union of full orbits with
      constant coefficients on each orbit.  NOTE: in Griffiths-residue
      normalization, true Betti descent also requires Gauss-sum
      coefficient compatibility between orbit members; that descent is
      NOT certified here, so this level is a candidate, not a proof of
      rational Betti membership;
    - PARTIAL_ORBIT: orbit support holds but coefficients/support are
      not orbit-constant.  This is not promoted to a rationality
      claim; note unequal orbit coefficients are also not proof of
      irrationality, since residue-basis period normalization
      (Gauss-sum factors) can relate unequal coefficients."""
    if not poly or not poly_passes_hodge_orbit_support_gate(poly, hyp_deg):
        return "FAILS_ORBIT_SUPPORT"
    if len(poly) == 1:
        exp = next(iter(poly))
        return ("SINGLE_MONOMIAL_RATIONAL"
                if single_monomial_is_rational(exp, hyp_deg)
                else "PARTIAL_ORBIT")
    seen = set()
    for exp, coeff in poly.items():
        if exp in seen:
            continue
        orbit = fermat_character_orbit(exp, hyp_deg)
        if any(o not in poly or poly[o] != coeff for o in orbit):
            return "PARTIAL_ORBIT"
        seen.update(orbit)
    return "ORBIT_CONSTANT_CANDIDATE"


def strong_lefschetz_sigma(hyp_deg: int) -> Poly:
    """(x0+...+x5)^{3(d-2)} in the polynomial ring (unreduced)."""
    lin: Poly = {}
    for i in range(6):
        e = [0] * 6
        e[i] = 1
        lin[tuple(e)] = Fraction(1)
    out: Poly = {tuple([0] * 6): Fraction(1)}
    for _ in range(3 * (hyp_deg - 2)):
        out = poly_mul(out, lin)
    return out


def _bounded_series_coeff(c: int, k: int, e: int) -> int:
    """Coefficient of t^e in (1 + t + ... + t^c)^k by exact DP."""
    poly = [1]
    for _ in range(k):
        nxt = [0] * (len(poly) + c)
        for i, v in enumerate(poly):
            for j in range(c + 1):
                nxt[i + j] += v
        poly = nxt
    return poly[e] if e < len(poly) else 0


def complementary_kernel_dim_closed_form(hyp_deg: int, e: int) -> int:
    """Closed-form apolar kernel dimension for the complementary-support
    pair Sigma = x0^c x2^c x4^c + x1^c x3^c x5^c (c = d-2) in the Fermat
    Jacobian ring: for e < 3c the two multiplication images have
    disjoint monomial supports, giving rank 2*[t^e](1+..+t^c)^3; at the
    endpoint e = 3c both images are the socle line, giving rank 1.
    An independent oracle for the general extractor, valid only for
    this structured family."""
    c = hyp_deg - 2
    src = _bounded_series_coeff(c, 6, e)
    if e < 3 * c:
        return src - 2 * _bounded_series_coeff(c, 3, e)
    if e == 3 * c:
        return src - 1
    raise ValueError("closed form stated only for e <= 3c")


def complementary_sigma(hyp_deg: int) -> Poly:
    c = hyp_deg - 2
    a = [0] * 6; b = [0] * 6
    for i in (0, 2, 4):
        a[i] = c
    for i in (1, 3, 5):
        b[i] = c
    return {tuple(a): Fraction(1), tuple(b): Fraction(1)}


def sparse_socle_pairing_fermat(a: Poly, b: Poly, hyp_deg: int,
                                nvar: int = 6) -> Fraction:
    """Socle coefficient of ``a*b`` in the Fermat Jacobian ring by the
    complementary-exponent dot product: the socle monomial is
    ``(d-2, ..., d-2)``, so the coefficient is
    ``sum_nu a_nu * b_{(d-2,...,d-2)-nu}``.  Precondition: ``a`` and
    ``b`` are represented with exponents `<= d-2` (quotient basis).
    This is the raw socle coordinate `tau`, not the Betti-normalized
    intersection pairing."""
    top = tuple([hyp_deg - 2] * nvar)
    total = Fraction(0)
    for e, c in a.items():
        comp = tuple(top[i] - e[i] for i in range(nvar))
        if comp in b:
            total += c * b[comp]
    return total


def hessian_determinant(F: Poly, nvar: int = 6) -> Poly:
    second = [[partial(partial(F, i), j) for j in range(nvar)] for i in range(nvar)]
    from itertools import permutations
    total: Poly = {}
    for perm in permutations(range(nvar)):
        inv = sum(1 for a in range(nvar) for b in range(a + 1, nvar)
                  if perm[a] > perm[b])
        term: Poly = {tuple([0] * nvar): Fraction(-1 if inv % 2 else 1)}
        for i in range(nvar):
            term = poly_mul(term, second[i][perm[i]])
            if not term:
                break
        total = poly_add(total, term)
    return total


def normalized_primitive_pairing(ring: JacobianRing, F: Poly, a: Poly, b: Poly,
                                 hyp_deg: int = 4) -> dict:
    """Candidate Betti-normalized primitive pairing
    ``-(mu/d) * tau(a*b) / tau(hess_F)`` where ``tau`` is the socle
    coordinate and ``mu`` the total Jacobian dimension.  Calibrated so
    the non-Fermat paired-control plane gives exactly
    ``[L]_prim^2 = 27/4`` (normal-bundle formula ``d^2-3d+3-1/d`` at
    ``d=4``).  Universality of the constant is a recorded conjecture
    pending a second independent calibration (scroll benchmark)."""
    sigma_deg = hodge_sigma_degree(hyp_deg)
    top = 2 * sigma_deg
    tau_ab = ring.reduce(poly_mul(a, b), top)
    tau_h = ring.reduce(hessian_determinant(F, ring.nvar), top)
    assert len(tau_h) == 1, "socle must be one-dimensional (smoothness)"
    (idx_h, th), = tau_h.items()
    tab = tau_ab.get(idx_h, Fraction(0))
    mu = sum(ring.dim(d) for d in range(top + 1))
    return {"tau_ab": str(tab), "tau_hess": str(th), "mu": mu,
            "normalized": str(-Fraction(mu, hyp_deg) * tab / th)}


def fermat_hypersurface(deg: int, nvar: int = 6) -> Poly:
    return {tuple(deg if j == i else 0 for j in range(nvar)): Fraction(1)
            for i in range(nvar)}


def hodge_sigma_degree(hyp_deg: int) -> int:
    """Jacobian degree of a primitive (2,2)-class on a degree-d fourfold
    in P^5: (2+1)*d - 6."""
    return 3 * hyp_deg - 6


def syzygy_basis(gens: list, coeff_deg: int, nvar: int = 6) -> list:
    """Basis of syzygies sum_i a_i gens_i = 0 with deg a_i = coeff_deg,
    returned as lists of polynomials (one list per basis syzygy).
    Exact over QQ via sympy DomainMatrix nullspace."""
    from sympy import Rational
    from sympy.polys.domains import QQ
    from sympy.polys.matrices import DomainMatrix
    if not gens:
        return []
    gdeg = sum(next(iter(gens[0])))
    total = gdeg + coeff_deg
    mons_t = monomials(nvar, total)
    idx = {m: i for i, m in enumerate(mons_t)}
    mons_c = monomials(nvar, coeff_deg)
    cols = [(gi, m) for gi in range(len(gens)) for m in mons_c]
    rows: dict = {}
    rn = 0
    eqs: dict = {}
    for cj, (gi, m) in enumerate(cols):
        for e, c in poly_mul(gens[gi], {m: Fraction(1)}).items():
            eqs.setdefault(idx[e], {})[cj] = c
    for r in eqs.values():
        rows[rn] = {j: Rational(v.numerator, v.denominator)
                    for j, v in r.items()}
        rn += 1
    dm = DomainMatrix(rows, (rn, len(cols)), QQ)
    ns = dm.nullspace()
    out = []
    for row in ns.to_Matrix().tolist():
        syz = [dict() for _ in gens]
        for cj, val in enumerate(row):
            if val:
                gi, m = cols[cj]
                syz[gi][m] = Fraction(str(val))
        out.append(syz)
    return out


def linear_syzygy_dimension(quadrics, nvar: int = 6) -> dict:
    """Exact dimension of linear syzygies sum_i l_i f_i = 0 (l_i linear)
    among the given quadrics.  Determinantal (Eagon-Northcott) quadric
    sets carry many linear syzygies; generic apolar quadrics carry few.
    This is a candidate filter only: linear syzygies are necessary for
    a linear determinantal presentation, not sufficient for geometric
    realization."""
    cubics = monomials(nvar, 3)
    cidx = {m: i for i, m in enumerate(cubics)}
    rows: list[dict[int, Fraction]] = [dict() for _ in cubics]
    col = 0
    for f in quadrics:
        for v in range(nvar):
            prod = poly_mul(f, _var(v, nvar))
            for e, c in prod.items():
                rows[cidx[e]][col] = c
            col += 1
    rref, pivots = _rref([r for r in rows if r], col)
    return {"n_quadrics": len(quadrics), "unknowns": col,
            "rank": len(pivots), "linear_syzygy_dim": col - len(pivots)}


def _span_rank(polys, deg: int, nvar: int = 6) -> int:
    mons = monomials(nvar, deg)
    idx = {m: i for i, m in enumerate(mons)}
    rows = [{idx[e]: c for e, c in p.items()} for p in polys]
    _, pivots = _rref([r for r in rows if r], len(mons))
    return len(pivots)


def spans_equal(a_polys, b_polys, deg: int, nvar: int = 6) -> bool:
    return (_span_rank(a_polys, deg, nvar) == _span_rank(b_polys, deg, nvar)
            == _span_rank(list(a_polys) + list(b_polys), deg, nvar))


def linear_syzygy_vectors(quadrics, nvar: int = 6) -> list:
    """Basis of linear syzygies: each vector is a list, per quadric, of
    the linear-form coefficients l_i with sum_i l_i f_i = 0."""
    cubics = monomials(nvar, 3)
    cidx = {m: i for i, m in enumerate(cubics)}
    rows: list[dict[int, Fraction]] = [dict() for _ in cubics]
    col = 0
    for f in quadrics:
        for v in range(nvar):
            for e, c in poly_mul(f, _var(v, nvar)).items():
                rows[cidx[e]][col] = c
            col += 1
    rref, pivots = _rref([r for r in rows if r], col)
    free = [c for c in range(col) if c not in set(pivots)]
    vecs = []
    for fc in free:
        vec = {fc: Fraction(1)}
        for row, pc in zip(rref, pivots):
            if row.get(fc):
                vec[pc] = -row[fc]
        per = []
        for qi in range(len(quadrics)):
            per.append({tuple(1 if j == v else 0 for j in range(nvar)):
                        vec[qi * nvar + v]
                        for v in range(nvar) if vec.get(qi * nvar + v)})
        vecs.append(per)
    return vecs


def verify_syzygy_vector(quadrics, per_quadric_linears) -> bool:
    total: Poly = {}
    for f, l in zip(quadrics, per_quadric_linears):
        total = poly_add(total, poly_mul(f, l))
    return total == {}


def minors_2x2(matrix) -> list:
    """All 2x2 minors of a 2 x r matrix of linear forms."""
    out = []
    r = len(matrix[0])
    for a in range(r):
        for b in range(a + 1, r):
            out.append(poly_add(poly_mul(matrix[0][a], matrix[1][b]),
                                poly_mul(matrix[0][b], matrix[1][a]),
                                s=Fraction(-1)))
    return out


def determinantal_verify(matrix, quadrics, nvar: int = 6) -> bool:
    """Exact check: span of the matrix's 2x2 minors == span of quadrics."""
    return spans_equal(minors_2x2(matrix), quadrics, 2, nvar)


def reconstruct_hankel_2x4(quadrics, nvar: int = 6):
    """Search variable permutations for a Hankel-block 2x4 matrix
    [[v0,v1,v3,v4],[v1,v2,v4,v5]] whose 2x2 minors span the quadrics.
    Returns the permutation or None.  This recovers determinantal
    presentations of rational-normal-scroll type in monomial
    coordinates; it is not a general determinantal reconstruction."""
    from itertools import permutations
    for perm in permutations(range(nvar)):
        v = [_var(perm[i], nvar) for i in range(6)]
        mat = [[v[0], v[1], v[3], v[4]], [v[1], v[2], v[4], v[5]]]
        if determinantal_verify(mat, quadrics, nvar):
            return perm
    return None


def thickened_plane_quadrics() -> list:
    """Generators of (x0,x1,x2)^2: same syzygy signature as the scroll,
    nonreduced geometry (adversarial control)."""
    out = []
    for a in range(3):
        for b in range(a, 3):
            e = [0] * 6
            e[a] += 1; e[b] += 1
            out.append({tuple(e): Fraction(1)})
    return out


def quadric_classification(quadrics, nvar: int = 6) -> dict:
    """Exact numerical/geometric signature of a quadric set.  The
    linear-square count distinguishes the thickened plane from the
    scroll in the paired control; it is not a general reducedness test."""
    syz = linear_syzygy_dimension(quadrics, nvar)
    squares = []
    for i in range(nvar):
        e = [0] * nvar; e[i] = 2
        sq = {tuple(e): Fraction(1)}
        if _span_rank(list(quadrics) + [sq], 2, nvar) == _span_rank(quadrics, 2, nvar):
            squares.append(i)
    hilb = {}
    for d in range(4):
        if d < 2:
            hilb[d] = len(monomials(nvar, d))
        else:
            gens = [poly_mul(f, {m: Fraction(1)})
                    for f in quadrics for m in monomials(nvar, d - 2)]
            hilb[d] = len(monomials(nvar, d)) - _span_rank(gens, d, nvar)
    return {"linear_syzygy_dim": syz["linear_syzygy_dim"], "rank": syz["rank"],
            "variable_squares_in_span": squares,
            "hilbert_dims_0_to_3": hilb,
            "hankel_2x4_permutation": reconstruct_hankel_2x4(quadrics, nvar)}


def _kernel_basis(rows, ncols):
    rref, pivots = _rref([r for r in rows if r], ncols)
    free = [c for c in range(ncols) if c not in set(pivots)]
    vecs = []
    for fc in free:
        vec = {fc: Fraction(1)}
        for row, pc in zip(rref, pivots):
            if row.get(fc):
                vec[pc] = -row[fc]
        vecs.append(vec)
    return vecs


def syzygy_space(quadrics, deg: int, nvar: int = 6) -> list:
    """Basis of syzygies with coefficients of degree ``deg``:
    list of per-quadric polynomial lists with sum_i a_i f_i = 0."""
    mons_d = monomials(nvar, deg)
    out_mons = monomials(nvar, deg + 2)
    oidx = {m: i for i, m in enumerate(out_mons)}
    rows: list[dict[int, Fraction]] = [dict() for _ in out_mons]
    col = 0
    for f in quadrics:
        for m in mons_d:
            for e, c in poly_mul(f, {m: Fraction(1)}).items():
                rows[oidx[e]][col] = c
            col += 1
    per_vec = []
    for vec in _kernel_basis(rows, col):
        per = []
        for qi in range(len(quadrics)):
            per.append({mons_d[v]: vec[qi * len(mons_d) + v]
                        for v in range(len(mons_d))
                        if vec.get(qi * len(mons_d) + v)})
        per_vec.append(per)
    return per_vec


def _vec_rank(vecs, ncols):
    _, pivots = _rref([dict(v) for v in vecs if v], ncols)
    return len(pivots)


def graded_second_betti(quadrics, nvar: int = 6, max_deg: int = 2) -> dict:
    """Graded second Betti candidates beta_{2,2+d}: syzygies of
    coefficient-degree d modulo those generated by lower syzygies."""
    out = {}
    lower_gens = []  # (deg, per-quadric poly list)
    for d in range(0, max_deg + 1):
        space = syzygy_space(quadrics, d, nvar)
        mons_d = monomials(nvar, d)
        ncols = len(quadrics) * len(mons_d)
        def coords(per):
            v = {}
            for qi, p in enumerate(per):
                for e, c in p.items():
                    v[qi * len(mons_d) + mons_d.index(e)] = c
            return v
        gen_vecs = []
        for gdeg, per in lower_gens:
            for m in monomials(nvar, d - gdeg):
                gen_vecs.append(coords([poly_mul(p, {m: Fraction(1)})
                                        for p in per]))
        gen_rank = _vec_rank(gen_vecs, ncols) if gen_vecs else 0
        out[d] = {"syzygy_dim": len(space), "generated_rank": gen_rank,
                  "betti": len(space) - gen_rank}
        # basis of new generators at this degree: all space basis vectors
        for per in space:
            lower_gens.append((d, per))
    return out


def presentation_complex(quadrics, nvar: int = 6) -> dict:
    """Exact linear presentation fragment: Phi (linear syzygies) and
    Psi (syzygies among Phi's columns with linear coefficients), with
    Phi * F = 0 and Phi * Psi = 0 verified by expansion.  This is a
    verified complex fragment, not a full free resolution or monad."""
    phi = linear_syzygy_vectors(quadrics, nvar)  # per syzygy: per-quadric linear
    nq, ns = len(quadrics), len(phi)
    # unknowns: for each syzygy j, a linear form w_j; equations per quadric
    quad_mons = monomials(nvar, 2)
    qidx = {m: i for i, m in enumerate(quad_mons)}
    rows: list[dict[int, Fraction]] = [dict() for _ in range(nq * len(quad_mons))]
    for j, per in enumerate(phi):
        for v in range(nvar):
            col = j * nvar + v
            for qi in range(nq):
                for e, c in poly_mul(per[qi], _var(v, nvar)).items():
                    rows[qi * len(quad_mons) + qidx[e]][col] = c
    psi = []
    for vec in _kernel_basis(rows, ns * nvar):
        psi.append([{tuple(1 if jj == v else 0 for jj in range(nvar)):
                     vec[j * nvar + v] for v in range(nvar)
                     if vec.get(j * nvar + v)} for j in range(ns)])
    phi_F_zero = all(verify_syzygy_vector(quadrics, per) for per in phi)
    psi_phi_zero = True
    for w in psi:
        for qi in range(nq):
            tot: Poly = {}
            for j in range(ns):
                tot = poly_add(tot, poly_mul(phi[j][qi], w[j]))
            if tot != {}:
                psi_phi_zero = False
    return {"phi_columns": ns, "psi_columns": len(psi),
            "phi_F_zero": phi_F_zero, "psi_phi_zero": psi_phi_zero}


def scroll_quadrics() -> list:
    """The six quadrics recovered for the S(2,2) scroll (2x2 minors)."""
    def mon(*pairs):
        e = [0] * 6
        for i, k in pairs:
            e[i] = k
        return tuple(e)
    def q(a, b):
        return {a: Fraction(1), b: Fraction(-1)}
    return [
        q(mon((0, 1), (2, 1)), mon((1, 2))),
        q(mon((0, 1), (4, 1)), mon((1, 1), (3, 1))),
        q(mon((0, 1), (5, 1)), mon((2, 1), (3, 1))),
        q(mon((1, 1), (4, 1)), mon((2, 1), (3, 1))),
        q(mon((1, 1), (5, 1)), mon((2, 1), (4, 1))),
        q(mon((3, 1), (5, 1)), mon((4, 2))),
    ]


def build_report() -> dict:
    ring = JacobianRing(fermat_quartic(6), 6)
    dims = {d: ring.dim(d) for d in range(13)}
    # Special class: monomial (2,2,2,0,0,0); in the Fermat Jacobian ring
    # x_i^3 = 0, so its e=2 apolar kernel is combinatorially predictable.
    sigma_special = {(2, 2, 2, 0, 0, 0): Fraction(1)}
    # Generic class: fixed rational combination of all degree-6 quotient
    # basis monomials with small distinct coefficients.
    basis6 = ring.piece(6)["basis_mons"]
    sigma_generic = {m: Fraction(i + 1, 7) for i, m in enumerate(basis6)}
    out = {"schema": "wst-hodge-apolarity-extractor/v1",
           "scope": "necessary-condition candidate frontend only; "
                    "nonzero apolar kernel does not prove algebraicity",
           "jacobian_dims_fermat_quartic": dims, "cases": {}}
    for name, sigma in (("special_monomial_222000", sigma_special),
                        ("generic_rational_combo", sigma_generic)):
        case = {}
        for e in (1, 2, 3):
            k = apolarity_kernel(ring, sigma, e)
            replay = all(ring.is_zero(poly_mul(p, sigma), e + 6)
                         for p in k["kernel_polys"])
            case[f"e{e}"] = {"src_dim": k["src_dim"], "dst_dim": k["dst_dim"],
                             "rank": k["rank"], "kernel_dim": k["kernel_dim"],
                             "kernel_replay_annihilates": replay}
        out["cases"][name] = case
    out["controls"] = paired_controls()
    return out


def _var(i, nvar=6, e=1):
    v = [0] * nvar; v[i] = e
    return {tuple(v): Fraction(1)}


def paired_controls() -> dict:
    """Positive (non-Fermat) / negative (Fermat) paired control for the
    same Sigma = x0^2 x2^2 x4^2, plus the complete-intersection
    certificate for the positive plane."""
    sigma = {(2, 0, 2, 0, 2, 0): Fraction(1)}
    out = {}
    for name, F, cand in (("nonfermat_positive", nonfermat_quartic(), (1, 3, 5)),
                          ("fermat_negative", fermat_quartic(6), (0, 2, 4))):
        ring = JacobianRing(F, 6)
        case = {"jacobian_dims": {d: ring.dim(d) for d in (1, 2, 3, 6, 12)}}
        for e in (1, 2, 3):
            kk = apolarity_kernel(ring, sigma, e)
            case[f"e{e}_kernel_dim"] = kk["kernel_dim"]
            if e == 1:
                case["e1_kernel_basis"] = [sorted(p.keys())
                                           for p in kk["kernel_polys"]]
        rest = restrict_zero_vars(F, cand)
        case["candidate_plane_vars"] = list(cand)
        case["candidate_plane_contained"] = rest == {}
        case["restriction_remainder_terms"] = len(rest)
        out[name] = case
    # CI certificate for the positive plane: F = sum f_i g_i
    F = nonfermat_quartic()
    pairs = []
    polys = []
    for i in (0, 2, 4):
        f = _var(i + 1)
        g = poly_add(_var(i, e=3), _var(i + 1, e=3))
        pairs.append((f, g)); polys += [f, g]
    ring = JacobianRing(F, 6)
    pz = jacobian_determinant(polys, 6)
    ratio = proportional_in_quotient(ring, pz, sigma, 6)
    out["ci_certificate"] = {
        "decomposition_verified": verify_ci_decomposition(F, pairs),
        "pz_terms": len(pz),
        "pz_proportional_to_sigma_in_R6": (
            None if ratio is None else f"{ratio.numerator}/{ratio.denominator}"),
        "socle_pairing_sigma_pz": socle_pairing(ring, sigma, pz),
        "fermat_rational_qualification_sigma":
            fermat_rational_qualification((2, 0, 2, 0, 2, 0)),
    }
    return out


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2))
