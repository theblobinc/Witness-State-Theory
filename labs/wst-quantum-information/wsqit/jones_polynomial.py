"""Exact Jones polynomials via the Kauffman bracket, with exact
cyclotomic evaluation at roots of unity.

The input is an explicit oriented diagram record: a tuple of crossings
(each with a sign, +1 or -1) and, per component, the strand sequence of
passages through the crossings in order, each passage marked 'o' (the
strand passes over) or 'u' (under).  Every crossing is visited exactly
twice, once over and once under.  Ports at a crossing are numbered
0, 1, 2, 3 cyclically; the over passage joins ports 0 and 2, the under
passage ports 1 and 3, and consecutive passages in a strand sequence are
joined exit-to-entry, which fixes the arc pairing completely.

The bracket is the exact state sum over all 2^n smoothings in
Z[A, A^-1]: a state contributes A^(a-b) (-A^2 - A^-2)^(loops-1), where
the A-smoothing of a positive crossing joins ports (3, 0) and (1, 2),
the B-smoothing joins (0, 1) and (2, 3), and the two exchange for a
negative crossing (the sign selects which pairing carries the A
exponent; the pairings themselves are fixed).  Loop counts are cycles
of the composed smoothing/arc permutation, halved.  The Jones
polynomial is the writhe-normalized bracket X = (-A)^(-3w) <D> with
A = t^(-1/4), so its exponents are exact rationals (quarters) and its
coefficients integers; for a knot they land in Z[t, t^-1].

Cyclotomic evaluation is exact in Q(zeta_m): the normalized bracket is
evaluated at A = zeta_m^r by reducing exponents mod m and the resulting
polynomial mod the cyclotomic polynomial Phi_m (computed exactly by
the divisor recursion), returning coefficients in the power basis
1, zeta, ..., zeta^(phi(m)-1).  The level evaluation uses the SU(2)
convention q = exp(2 pi i / (k + 2)) (the body's k + h with h = 2):
t is set to q, so A = zeta_{4(k+2)}^-1, and the value returned is the
Jones value at t = q, in Q(zeta_{4(k+2)}).
"""
from fractions import Fraction

from .multivariate_wire import _q
from .wst_scalar import pack

MAX_CROSSINGS = 14

_PAIRINGS = (((3, 0), (1, 2)), ((0, 1), (2, 3)))


def _diagram(components, signs):
    if type(signs) is not tuple or not 0 <= len(signs) <= MAX_CROSSINGS:
        raise ValueError("bounded crossing sign tuple required")
    for s in signs:
        if type(s) is not int or s not in (1, -1):
            raise ValueError("crossing signs are +1 or -1")
    n = len(signs)
    if type(components) is not tuple or not components:
        raise ValueError("explicit component tuple required")
    visits = {}
    conn = {}
    total = 0
    for comp in components:
        if type(comp) is not tuple:
            raise ValueError("component strand sequence tuple required")
        if n == 0 and comp:
            raise ValueError("passages declared with no crossings")
        m = len(comp)
        seq = []
        for visit in comp:
            if (type(visit) is not tuple or len(visit) != 2
                    or type(visit[0]) is not int
                    or not 0 <= visit[0] < n
                    or visit[1] not in ("o", "u")):
                raise ValueError("passage is (crossing, 'o' or 'u')")
            c, kind = visit
            visits.setdefault(c, []).append(kind)
            seq.append((c, 0 if kind == "o" else 1))
            total += 1
        for k in range(m):
            c, off = seq[k]
            c2, off2 = seq[(k + 1) % m]
            exit_port = 4 * c + off + 2
            entry_port = 4 * c2 + off2
            conn[exit_port] = entry_port
            conn[entry_port] = exit_port
    if n and total != 2 * n:
        raise ValueError("each crossing is visited exactly twice")
    for c in range(n):
        if sorted(visits.get(c, [])) != ["o", "u"]:
            raise ValueError("each crossing has one over and one under passage")
    return conn


def _loops(conn, smooth):
    seen = set()
    cycles = 0
    for p in conn:
        if p in seen:
            continue
        cycles += 1
        q = p
        while q not in seen:
            seen.add(q)
            q = smooth[conn[q]]
    if cycles % 2:
        raise ArithmeticError("smoothing cycle parity")
    return cycles // 2


def _bracket_terms(components, signs):
    """The Kauffman bracket as {A-exponent: integer coefficient}."""
    conn = _diagram(components, signs)
    n = len(signs)
    if n == 0:
        mu = len(components)
        if mu == 1:
            return {0: 1}
        out = {0: 1}
        for _ in range(mu - 1):
            nxt = {}
            for e, c in out.items():
                for de in (2, -2):
                    nxt[e + de] = nxt.get(e + de, 0) - c
            out = {e: c for e, c in nxt.items() if c}
        return out
    total = {}
    for state in range(1 << n):
        smooth = {}
        ab = 0
        for c in range(n):
            bit = (state >> c) & 1
            for a, b in _PAIRINGS[bit]:
                smooth[4 * c + a] = 4 * c + b
                smooth[4 * c + b] = 4 * c + a
            ab += 1 if (bit == 0) == (signs[c] > 0) else -1
        loops = _loops(conn, smooth)
        # (-A^2 - A^-2)^(loops-1) expanded exactly.
        from math import comb
        for j in range(loops):
            e = ab + 2 * (loops - 1 - j) - 2 * j
            coef = comb(loops - 1, j) * (-1) ** (loops - 1)
            total[e] = total.get(e, 0) + coef
    return {e: c for e, c in total.items() if c}


def _normalized_terms(components, signs):
    """X = (-A)^(-3w) <D> as {A-exponent: integer coefficient}."""
    bracket = _bracket_terms(components, signs)
    k = -3 * sum(signs)
    # (-1)^k as an exact integer sign: (-1) ** k with negative k would
    # be a float in Python, which the exact scalar carrier rejects.
    sign = -1 if k % 2 else 1
    return {e + k: c * sign for e, c in bracket.items()}


def _jones_terms(components, signs):
    """The Jones polynomial as {t-exponent (Fraction): coefficient}."""
    return {Fraction(-e, 4): c
            for e, c in _normalized_terms(components, signs).items()}


def _terms_wire(terms, rational_exp=False):
    out = []
    for e in sorted(terms):
        out.append({"exp": _q(Fraction(e)) if rational_exp else pack("Z", e),
                    "coeff": pack("Z", terms[e])})
    return out


def jones_polynomial(components, signs):
    """Exact bracket, normalized bracket, and Jones polynomial records
    for one explicit diagram."""
    bracket = _bracket_terms(components, signs)
    normalized = _normalized_terms(components, signs)
    jones = {Fraction(-e, 4): c for e, c in normalized.items()}
    return {"profile": "wsqit-jones-polynomial/v1",
            "crossing_count": pack("Z", len(signs)),
            "component_count": pack("Z", len(components)),
            "writhe": pack("Z", sum(signs)),
            "bracket_terms": _terms_wire(bracket),
            "normalized_terms": _terms_wire(normalized),
            "jones_terms": _terms_wire(jones, rational_exp=True)}


def _phi_poly(n):
    """The cyclotomic polynomial Phi_n as an integer coefficient list
    (low to high), by exact recursion over the divisors of n."""
    if n == 1:
        return [-1, 1]
    den = [1]
    for d in range(1, n):
        if n % d == 0:
            p = _phi_poly(d)
            nxt = [0] * (len(den) + len(p) - 1)
            for i, x in enumerate(den):
                for j, y in enumerate(p):
                    nxt[i + j] += x * y
            den = nxt
    num = [-1] + [0] * (n - 1) + [1]
    q = [0] * max(1, len(num) - len(den) + 1)
    num = list(num)
    while len(num) >= len(den) and any(num):
        k = len(num) - len(den)
        c = num[-1] // den[-1]
        q[k] = c
        for i in range(len(den)):
            num[k + i] -= c * den[i]
        while num and num[-1] == 0:
            num.pop()
    if any(num):
        raise ArithmeticError("cyclotomic division not exact")
    return q


def _eval_normalized_at_root(components, signs, m, r):
    """Coefficients of X(zeta_m^r) in the power basis of Q(zeta_m)."""
    if type(m) is not int or m < 2 or type(r) is not int:
        raise ValueError("root order m >= 2 and integer r required")
    terms = _normalized_terms(components, signs)
    acc = {}
    for e, c in terms.items():
        key = (e * r) % m
        acc[key] = acc.get(key, 0) + c
    phi = _phi_poly(m)
    d = len(phi) - 1
    deg = max(acc) if acc else 0
    poly = [Fraction(acc.get(i, 0)) for i in range(deg + 1)]
    while len(poly) > d:
        k = len(poly) - 1 - d
        c = poly[-1] / phi[-1]
        for i in range(len(phi)):
            poly[k + i] -= c * phi[i]
        poly.pop()
    return poly + [Fraction(0)] * (d - len(poly))


def cyclotomic_evaluation(components, signs, m, r=1):
    """Exact value of the normalized bracket at A = zeta_m^r, in
    Q(zeta_m), coefficients in the basis 1, zeta, ..., zeta^(phi(m)-1)."""
    coeffs = _eval_normalized_at_root(components, signs, m, r)
    return {"profile": "wsqit-cyclotomic-evaluation/v1",
            "m": pack("Z", m),
            "r": pack("Z", r),
            "degree": pack("Z", len(coeffs)),
            "coeffs": [_q(c) for c in coeffs]}


def jones_level_evaluation(components, signs, k):
    """Exact Jones value at t = q = exp(2 pi i / (k + 2)) (SU(2) level
    k, dual Coxeter h = 2), computed as the normalized bracket at
    A = zeta_{4(k+2)}^-1 and returned in Q(zeta_{4(k+2)})."""
    if type(k) is not int or k < 1:
        raise ValueError("level k >= 1 required")
    m = 4 * (k + 2)
    coeffs = _eval_normalized_at_root(components, signs, m, -1)
    return {"profile": "wsqit-jones-level-evaluation/v1",
            "level": pack("Z", k),
            "q_order": pack("Z", k + 2),
            "a_order": pack("Z", m),
            "degree": pack("Z", len(coeffs)),
            "coeffs": [_q(c) for c in coeffs]}
