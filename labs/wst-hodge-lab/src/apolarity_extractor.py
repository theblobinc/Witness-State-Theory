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
    """Sparse exact RREF. Returns (rows, pivot_cols)."""
    rows = [dict(r) for r in rows if r]
    pivots: list[int] = []
    r = 0
    for c in range(ncols):
        piv = next((i for i in range(r, len(rows)) if rows[i].get(c)), None)
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        inv = Fraction(1) / rows[r][c]
        rows[r] = {k: v * inv for k, v in rows[r].items()}
        for i in range(len(rows)):
            if i != r and rows[i].get(c):
                f = rows[i][c]
                for k, v in rows[r].items():
                    rows[i][k] = rows[i].get(k, Fraction(0)) - f * v
                    if rows[i][k] == 0:
                        del rows[i][k]
        pivots.append(c)
        r += 1
        if r == len(rows):
            break
    return rows[:r], pivots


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
    return out


if __name__ == "__main__":
    print(json.dumps(build_report(), indent=2))
