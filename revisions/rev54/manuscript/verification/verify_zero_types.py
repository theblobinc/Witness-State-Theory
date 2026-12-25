"""Zero types: typed vanishing data and the collapse map (Tier Z1).

Implements the finite fragment of section 11.1.3: univariate polynomials
and rational functions over Q, at a rational point.  A zero type is the
pair (order, leading Taylor coefficient) -- order a nonnegative integer,
"inf" for the identically zero germ, negative for a pole of a rational
germ -- together with factor attribution when a factorization is declared
in the context.  Numerical evaluation at the point is the collapse map:
it sends every vanishing type to the same value 0, and this suite checks
mechanically that the collapse is many-to-one, that the product and
quotient rules for types hold exactly, that the sum rule holds only with
its cancellation side condition, and that forged zero-type records are
rejected.

Scope fence (as in the text): the analytic definitions of section 11.1.3
cover analytic, meromorphic and flat (C-infinity) germs; this checker
verifies only the exact polynomial/rational fragment.  Flat vanishing is
a labeled type in the text and is NOT assigned a finite order here.
"""
from fractions import Fraction as F
from itertools import product as iproduct
import copy

from verify_capstone import decode_q, encode_q

INF = "inf"

# --- polynomials over Q: tuple of Fractions, index = power of x -----------

def trim(p):
    p = list(p)
    while p and p[-1] == 0:
        p.pop()
    return tuple(p)

def padd(a, b):
    n = max(len(a), len(b))
    return trim(tuple((a[i] if i < len(a) else F(0)) + (b[i] if i < len(b) else F(0))
                      for i in range(n)))

def pmul(a, b):
    if not a or not b:
        return ()
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return trim(tuple(out))

def peval(p, a):
    v = F(0)
    for c in reversed(p):
        v = v * a + c
    return v

def taylor(p, a):
    """Coefficients of p in powers of (x - a), by exact synthetic division."""
    if not p:
        return ()
    coeffs = list(p)
    out = []
    while len(coeffs) > 1:
        # synthetic division by (x - a): quotient coeffs, remainder last
        q = [F(0)] * (len(coeffs) - 1)
        acc = F(0)
        for i in range(len(coeffs) - 1, 0, -1):
            acc = coeffs[i] + a * acc
            q[i - 1] = acc
        out.append(coeffs[0] + a * acc)
        coeffs = q
    out.append(coeffs[0])
    return trim(tuple(out))

def zero_type(p, a):
    """Zero type of polynomial germ p at rational point a.

    Returns (INF, None) for the zero polynomial, else (order, leading
    Taylor coefficient).  Nonvanishing germs have order 0.
    """
    t = taylor(p, a)
    if not t:
        return (INF, None)
    for i, c in enumerate(t):
        if c != 0:
            return (i, c)
    raise AssertionError("unreachable")

def rational_zero_type(num, den, a):
    """Zero type of num/den at a (den(a) may vanish: pole types, order < 0).

    An identically zero denominator germ makes the quotient undefined:
    raise ValueError BEFORE inspecting the numerator, so that 0/0 is
    rejected rather than typed as the zero germ (external review, Rev 50).
    The valid cases are retained: 0/x has the zero type and x/x is (0, 1).
    """
    on, cn = zero_type(num, a)
    od, cd = zero_type(den, a)
    if od == INF:
        raise ValueError("zero denominator germ")
    if on == INF:
        return (INF, None)
    return (on - od, cn / cd)

# --- records ---------------------------------------------------------------

def make_record(p, a, factors=None):
    order, lc = zero_type(p, a)
    rec = {
        "format": "wst-zero-type-v1",
        "point": encode_q(a),
        "coeffs": [encode_q(c) for c in p],
        "order": order,
        "leading": None if lc is None else encode_q(lc),
    }
    if factors is not None:
        rec["factors"] = [
            {"coeffs": [encode_q(c) for c in f], "power": k} for f, k in factors
        ]
    return rec

def check_zero_type_record(rec):
    """Recompute the zero type from the coefficients; reject any forgery."""
    try:
        if not isinstance(rec, dict) or rec.get("format") != "wst-zero-type-v1":
            return False
        keys = {"format", "point", "coeffs", "order", "leading"}
        if "factors" in rec:
            keys.add("factors")
        if set(rec) != keys:
            return False
        a = decode_q(rec["point"])
        p = tuple(decode_q(w) for w in rec["coeffs"])
        if [encode_q(c) for c in p] != list(rec["coeffs"]):
            return False  # non-canonical encoding
        order, lc = zero_type(p, a)
        if rec["order"] != order:
            return False
        if (None if lc is None else encode_q(lc)) != rec["leading"]:
            return False
        if "factors" in rec:
            prod = (F(1),)
            total = 0
            for fac in rec["factors"]:
                if set(fac) != {"coeffs", "power"}:
                    return False
                f = tuple(decode_q(w) for w in fac["coeffs"])
                if [encode_q(c) for c in f] != list(fac["coeffs"]):
                    return False
                k = fac["power"]
                if not isinstance(k, int) or k < 1:
                    return False
                for _ in range(k):
                    prod = pmul(prod, f)
                fo, _ = zero_type(f, a)
                if fo == INF:
                    return False
                total += k * fo
            if prod != p:
                return False  # declared factors do not reconstruct the germ
            if order != INF and total != order:
                return False  # attribution does not sum to the total order
        return True
    except Exception:
        return False

# --- checks ------------------------------------------------------------------

def P(*cs):
    return trim(tuple(F(c) for c in cs))

def checks():
    z = F(0)

    # 1. Collapse is many-to-one: distinct zero types, one collapsed value.
    germs = {
        "x": P(0, 1), "x^2": P(0, 0, 1), "2x": P(0, 2), "-x": P(0, -1),
        "x+x^2": P(0, 1, 1), "identically zero": (),
    }
    types = {}
    for name, p in germs.items():
        assert peval(p, z) == 0, name  # every germ collapses to the value 0
        types[name] = zero_type(p, z)
    assert types["x"] == (1, F(1))
    assert types["x^2"] == (2, F(1))
    assert types["2x"] == (1, F(2))
    assert types["-x"] == (1, F(-1))       # direction is part of the type
    assert types["identically zero"] == (INF, None)
    distinct = {types[n] for n in ("x", "x^2", "2x", "-x", "identically zero")}
    assert len(distinct) == 5
    print("PASS collapse many-to-one: 5 distinct zero types over the value 0")

    # x and x + x^2 share (order, leading) but differ at the next jet; the
    # type granularity is declared in context -- with the order-2 jet
    # recorded they are distinguished.  (Honesty check on the fragment.)
    assert taylor(germs["x"], z)[:3] != taylor(germs["x+x^2"], z)[:3]
    print("PASS jet refinement distinguishes x from x + x^2 at order 2")

    # 2. Product rule, brute force over a finite exact grid.
    grid = [P(*cs) for cs in iproduct((-1, 0, 1, 2), repeat=3)]
    grid = [p for p in grid if p]
    n_prod = 0
    for f in grid:
        for g in grid:
            of, cf = zero_type(f, z)
            og, cg = zero_type(g, z)
            op, cp = zero_type(pmul(f, g), z)
            assert op == of + og and cp == cf * cg
            n_prod += 1
    print("PASS product rule ord(fg)=ord f+ord g, lc multiplies:", n_prod, "pairs")

    # 3. Sum rule: holds exactly when leading jets do not cancel; the
    # cancellation case is flagged, not silently typed.
    f, g = P(0, 1, 1), P(0, -1, 1)          # x + x^2, -x + x^2
    s = padd(f, g)
    assert zero_type(f, z) == (1, F(1)) and zero_type(g, z) == (1, F(-1))
    assert zero_type(s, z) == (2, F(2))     # order jumped: cancellation
    assert zero_type(s, z)[0] > min(zero_type(f, z)[0], zero_type(g, z)[0])
    f2, g2 = P(0, 1), P(0, 0, 3)            # different orders: no cancellation
    assert zero_type(padd(f2, g2), z) == (1, F(1))
    print("PASS sum rule with cancellation flag: ord(x+x^2 + -x+x^2)=2 > min=1")

    # 4. Quotient rule, including a pole type (negative order).
    num, den = P(0, 0, 1), P(0, 1)          # x^2 / x
    assert rational_zero_type(num, den, z) == (1, F(1))
    assert rational_zero_type(den, num, z) == (-1, F(1))   # pole, residue 1
    assert rational_zero_type(P(0, 2), num, z) == (-1, F(2))
    print("PASS quotient rule: pole types carry negative order and residue data")

    # 4b. Undefined quotient (external review regression, Rev 50): an
    # identically zero denominator is rejected before the numerator is
    # inspected; the removable cases 0/x and x/x keep their types.
    try:
        rational_zero_type(P(0), P(0), z)
        raise AssertionError("0/0 quotient was accepted")
    except ValueError:
        pass
    assert rational_zero_type(P(0), P(0, 1), z) == (INF, None)   # 0/x
    assert rational_zero_type(P(0, 1), P(0, 1), z) == (0, F(1))  # x/x
    print("PASS undefined quotient: 0/0 raises ValueError; 0/x and x/x typed")

    # 5. The section 11.1.1 family eps*z^N: one collapsed bound on [-1,1],
    # distinct zero types (N, eps), distinct continuations at z = 2.
    eps = F(1, 10)
    fam = []
    for n in range(1, 9):
        p = tuple(F(0) for _ in range(n)) + (eps,)
        assert zero_type(p, z) == (n, eps)
        assert abs(peval(p, F(1))) == eps and abs(peval(p, F(-1))) == eps
        fam.append(peval(p, F(2)))
    assert len(set(fam)) == 8  # eps*2^N all distinct: types detect what
    print("PASS eps*z^N family: 8 distinct zero types, one bound, 8 values at 2")

    # 6. Factor attribution: (x)(x-1)^2 vanishes through different factors
    # at different points; attribution must reconstruct and sum.
    x = P(0, 1)
    xm1 = P(-1, 1)
    f = pmul(x, pmul(xm1, xm1))
    r0 = make_record(f, F(0), factors=[(x, 1), (xm1, 2)])
    r1 = make_record(f, F(1), factors=[(x, 1), (xm1, 2)])
    assert check_zero_type_record(r0) and check_zero_type_record(r1)
    assert zero_type(f, F(0)) == (1, F(1))   # attributed to the x factor
    assert zero_type(f, F(1)) == (2, F(1))   # attributed to the (x-1) factor
    print("PASS factor attribution at 0 (order 1, x) and at 1 (order 2, x-1)")

    # 7. Finite model of the moment collapse (the section 11.3.2 pattern):
    # two states on a 3-point grid with the same collapsed moment but
    # different vanishing behaviour at the distinguished point.
    def moment(v):
        return sum(v)  # uniform weights
    a_state = (F(0), F(1), F(-1))
    b_state = (F(0), F(2), F(-2))
    assert moment(a_state) == moment(b_state) == 0
    assert a_state[0] == b_state[0] == 0 and a_state[1] != b_state[1]
    print("PASS finite moment model: equal collapsed moment, distinct states")

    # 8. Honest records accepted; forged records rejected.
    good = [make_record(germs[n], z) for n in germs]
    good += [r0, r1]
    assert all(check_zero_type_record(r) for r in good)
    bad = []

    def variant(fn, base):
        r = copy.deepcopy(base)
        fn(r)
        bad.append(r)

    base = make_record(germs["x^2"], z)
    variant(lambda r: r.__setitem__("order", 1), base)                 # wrong order
    variant(lambda r: r.__setitem__("leading", encode_q(F(2))), base)  # wrong leading
    variant(lambda r: r.__setitem__("order", INF), base)               # false inf
    variant(lambda r: r.__setitem__("format", "wst-zero-type-v0"), base)
    variant(lambda r: r.__setitem__("extra", 1), base)                 # extra field
    variant(lambda r: r.pop("leading"), base)                          # missing field
    zrec = make_record((), z)
    variant(lambda r: r.__setitem__("order", 3), zrec)                 # zero germ, finite order
    variant(lambda r: r["factors"][0].__setitem__("power", 3), r0)     # attribution breaks product
    variant(lambda r: r["factors"][1].__setitem__("coeffs", [encode_q(F(5))]), r0)
    assert all(not check_zero_type_record(r) for r in bad)
    print("PASS zero-type records: honest accepted,", len(bad), "forged rejected")
    print("PASS zero types checker: verify_zero_types.py:check_zero_type_record")

if __name__ == "__main__":
    checks()
