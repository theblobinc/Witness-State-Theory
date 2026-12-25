"""Extension of the decidable zero-type fragment (Tier T3.7).

Sections 11.1.3-11.1.6 registered the finite fragment of zero types
for polynomial/rational germs over Q: product, quotient/reciprocal,
nonzero scale, square, and addition under its non-cancellation side
condition, with the Lean kernel (ZeroTypeKernel.lean) covering the
unconditional operations.  This suite (Section 11.1.9) extends the
fragment by two operations, verifies one exclusion, and records the
extended type arithmetic in both the Python checker and the Lean
kernel:

  * POWER (deterministic, class D): for a finite type (k, c) and a
    natural exponent n >= 1, the type of f^n is (n*k, c^n); f^0 is
    the constant germ 1, of type (0, 1), for every f including the
    zero germ (the polynomial convention p^0 = 1); for n >= 1 the
    zero germ keeps type inf.  Verified against exact polynomial
    powers on the full germ grid.  The square rule of Proposition
    11.1a is the case n = 2.
  * COMPOSITION (conditional, class C): for polynomial germs with
    the INNER germ vanishing at the point (order >= 1, finite) and
    the outer germ of finite type (m, cf) at 0 -- pole types
    included, via rational outer germs -- the composed germ has
    type (m * ord(inner), cf * lead(inner)^m), the integer power
    taken in Q.  Verified exactly on the grid.  The side condition
    is necessary: the inner germs 1 + x and 1 + 2x have the same
    type (0, 1) at 0, yet composing the outer germ (t - 1)^2 with
    them gives x^2 and 4x^2, of distinct types (2, 1) and (2, 4) --
    without inner vanishing, composition is not a function of the
    two zero types at the point.
  * DERIVATIVE (excluded): differentiation is not a type function
    on the whole fragment.  On the subdomain of types with order
    >= 1 (and on inf) it is: the derivative has type
    (k - 1, k * c).  But at order 0 the germs 1 + x and 1 + 2x share
    the type (0, 1) while their derivatives have the distinct types
    (0, 1) and (0, 2): the derivative reads the NEXT jet coefficient,
    which a zero type does not carry.  The derivative is therefore
    NOT admitted as an operation of the extended fragment; it is
    registered as excluded, with the order >= 1 rule recorded as a
    conditional fact, not an operation.

Record format "wst-zero-type-extension-v1": accepted only with
status "extended", the operation registry exactly as above, and
the factual booleans exactly True.  No operation beyond power and
conditional composition is added.
"""
from fractions import Fraction as F
import copy
from itertools import product as iproduct

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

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

def ppow(p, n):
    out = (F(1),)
    for _ in range(n):
        out = pmul(out, p)
    return out

def pcompose(f, g):
    """f(g(x)) for polynomials f, g (coefficients in x, resp. in t)."""
    out = ()
    for c in reversed(f):
        out = padd(pmul(out, g), (c,) if c != 0 else ())
    return trim(out)

def pderiv(p):
    return trim(tuple(F(i) * p[i] for i in range(1, len(p))))

def taylor(p, a):
    if not p:
        return ()
    coeffs = list(p)
    out = []
    while len(coeffs) > 1:
        q = [F(0)] * (len(coeffs) - 1)
        acc = F(0)
        for i in range(len(coeffs) - 1, 0, -1):
            acc = coeffs[i] + a * acc
            q[i - 1] = acc
        out.append(coeffs[0] + a * acc)
        coeffs = q
    out.append(coeffs[0])
    return trim(tuple(out))

def zero_type(p, a=F(0)):
    t = taylor(p, a)
    if not t:
        return (INF, None)
    for i, c in enumerate(t):
        if c != 0:
            return (i, c)
    raise AssertionError("unreachable")

def rational_zero_type(num, den, a=F(0)):
    # Denominator checked first, as in verify_zero_types.py: an
    # identically zero denominator makes the quotient undefined
    # even when the numerator also vanishes (external review,
    # Rev 50); 0/x keeps the zero type and x/x stays (0, 1).
    on, cn = zero_type(num, a)
    od, cd = zero_type(den, a)
    if od == INF:
        raise ValueError("zero denominator germ")
    if on == INF:
        return (INF, None)
    return (on - od, cn / cd)

def zpow(c, m):
    """c^m for integer m, c != 0, in Q."""
    if m >= 0:
        return c ** m
    return F(1) / (c ** (-m))

# germ grid: polynomials of degree <= 2 with coefficients in {-2..2},
# plus degree-3 representatives; at the point 0.
VALS = [F(-2), F(-1), F(0), F(1), F(2)]
GERMS = [trim(tuple(c)) for c in iproduct(VALS, repeat=3)]
GERMS += [trim((F(0), F(0), F(0), F(1))), trim((F(0), F(1), F(0), F(-1))),
          trim((F(1), F(0), F(0), F(2)))]

def main_power():
    for p in GERMS:
        t = zero_type(p)
        for n in range(0, 5):
            got = zero_type(ppow(p, n))
            if n == 0:
                want = (0, F(1))            # p^0 = 1, even for p = 0
            elif t[0] == INF:
                want = (INF, None)
            else:
                want = (n * t[0], t[1] ** n)
            ok(got == want)
    # square rule of Prop. 11.1a is the case n = 2
    for p in GERMS:
        t = zero_type(p)
        if t[0] != INF:
            ok(zero_type(ppow(p, 2)) == (2 * t[0], t[1] ** 2))

def main_composition():
    vanishing = [g for g in GERMS
                 if zero_type(g)[0] != INF and zero_type(g)[0] >= 1]
    ok(len(vanishing) == 26)
    # polynomial outer germs
    for f in GERMS:
        tf = zero_type(f)
        for g in vanishing:
            tg = zero_type(g)
            got = zero_type(pcompose(f, g))
            if tf[0] == INF:
                want = (INF, None)          # f identically zero
            else:
                want = (tf[0] * tg[0], tf[1] * zpow(tg[1], tf[0]))
            ok(got == want)
    # rational outer germs (pole types included): f = num/den at 0,
    # composed germ is num(g)/den(g) as a rational germ.
    rats = []
    for num in GERMS:
        for den in GERMS:
            if zero_type(den)[0] == INF:
                continue
            rats.append((num, den))
    for num, den in rats[::37]:             # deterministic subsample
        tf = rational_zero_type(num, den)
        for g in vanishing[::7]:
            tg = zero_type(g)
            got = rational_zero_type(pcompose(num, g), pcompose(den, g))
            if tf[0] == INF:
                want = (INF, None)
            else:
                want = (tf[0] * tg[0], tf[1] * zpow(tg[1], tf[0]))
            ok(got == want)
    # side condition is necessary: same inner type (0, 1) at 0,
    # distinct composed types.
    f = trim((F(1), F(-2), F(1)))           # (t - 1)^2
    g1 = trim((F(1), F(1)))                 # 1 + x
    g2 = trim((F(1), F(2)))                 # 1 + 2x
    ok(zero_type(g1) == zero_type(g2) == (0, F(1)))
    ok(zero_type(pcompose(f, g1)) == (2, F(1)))
    ok(zero_type(pcompose(f, g2)) == (2, F(4)))
    ok(zero_type(pcompose(f, g1)) != zero_type(pcompose(f, g2)))

def main_derivative():
    # conditional rule on order >= 1 (and inf)
    for p in GERMS:
        t = zero_type(p)
        dt = zero_type(pderiv(p))
        if t[0] == INF:
            ok(dt == (INF, None))
        elif t[0] >= 1:
            ok(dt == (t[0] - 1, t[0] * t[1]))
    # exclusion witness at order 0: same type, distinct derivative types
    p1 = trim((F(1), F(1)))                 # 1 + x
    p2 = trim((F(1), F(2)))                 # 1 + 2x
    ok(zero_type(p1) == zero_type(p2) == (0, F(1)))
    ok(zero_type(pderiv(p1)) == (0, F(1)))
    ok(zero_type(pderiv(p2)) == (0, F(2)))
    ok(zero_type(pderiv(p1)) != zero_type(pderiv(p2)))

OPS = {
    "power": "included-deterministic",
    "composition": "included-conditional-inner-vanishing",
    "derivative": "excluded-not-a-type-function",
    "addition": "conditional-non-cancellation-unchanged",
}
FACTS = {
    "power_rule_holds_on_grid": True,
    "square_is_power_two": True,
    "composition_rule_holds_under_inner_vanishing": True,
    "composition_fails_without_inner_vanishing": True,
    "derivative_rule_holds_at_order_at_least_one": True,
    "derivative_is_not_a_function_of_zero_type_at_order_zero": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "operations", "facts"}:
        return False
    if rec["format"] != "wst-zero-type-extension-v1":
        return False
    if rec["operations"] != OPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "extended"

def honest_records():
    base = {"format": "wst-zero-type-extension-v1", "status": "extended",
            "operations": dict(OPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_power()
    main_composition()
    main_derivative()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "complete"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["operations"]["derivative"] = "included-deterministic"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["operations"]["composition"] = "included-deterministic"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["operations"]["power"] = "excluded-not-a-type-function"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["derivative_is_not_a_function_of_zero_type_at_order_zero"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["composition_fails_without_inner_vanishing"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-zero-type-extension-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"ZERO_TYPE_EXTENSION_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_zero_type_extension: {CHECKS} checks passed; {len(recs)} honest "
                 f"extension records accepted, {len(forged)} forged records rejected. "
                 f"Section 11.1.9 extends the decidable zero-type fragment: the power "
                 f"rule (n*k, c^n) is verified on the germ grid for n = 0..4 (the "
                 f"square rule is n = 2); the composition rule (m * ord(inner), "
                 f"cf * lead(inner)^m) is verified for polynomial and rational outer "
                 f"germs under the inner-vanishing side condition, and the condition "
                 f"is shown necessary by 1 + x vs 1 + 2x composed with (t - 1)^2 "
                 f"giving types (2, 1) vs (2, 4); the derivative is excluded as an "
                 f"operation (at order 0 the germs 1 + x and 1 + 2x share type "
                 f"(0, 1) with derivative types (0, 1) and (0, 2)), its rule "
                 f"(k - 1, k*c) holding only conditionally at order >= 1.\n")

if __name__ == "__main__":
    main()
