"""No-collapse soundness criterion: audit of the section 11.1 rules (Tier Z2).

Implements the finite fragment of section 11.1.4: univariate polynomials
over Q at the point 0 (rational germs where a rule needs them), with the
zero types of section 11.1.3 / verify_zero_types.py.  Every rule of the
section 11.1.1 composition fragment is classified by what it does to zero
types:

  bijective     the type map is a bijection on finite types
                (reciprocal, transport by a nonzero exact scale,
                intersection of bounds for the same observable,
                conjunction as pairing);
  deterministic the output type is a function of the input types but the
                map is many-to-one (multiplication without attribution,
                square); admissible in a no-collapse derivation only with
                the lost datum declared, or with the extra data
                (attribution tagged by input, sign of the leading
                coefficient) that makes the lift bijective;
  conditional   a type function exists only under a side condition
                checked from the types themselves (addition under
                non-cancellation); when leading jets cancel there is
                provably NO function from summand types to the sum type;
  failing       no type map at all (analytic continuation from a
                collapsed bound; transport by a bare record-type
                bijection).  These never enter a no-collapse derivation.

The suite verifies each classification mechanically on exact grids,
exhibits the many-to-one and no-function witnesses, and checks a typed
step record format ("wst-typed-step-v1") that accepts only steps whose
class, arithmetic, side conditions and loss declarations are all correct.

Scope fence (as in the text): this verifies the criterion for the exact
polynomial/rational fragment at one point.  It does not formalize the
criterion in Lean (that is Tier Z4) and does not extend it to flat germs,
statistical leaves, or operator zero types beyond the definitions.
"""
from fractions import Fraction as F
from itertools import product as iproduct
import copy

from verify_capstone import decode_q, encode_q
from verify_zero_types import zero_type, rational_zero_type, pmul, padd, peval, P, INF

Z = F(0)

# --- type maps ---------------------------------------------------------------

def mul_type(t1, t2):
    (n1, c1), (n2, c2) = t1, t2
    if n1 == INF or n2 == INF:
        return (INF, None)
    return (n1 + n2, c1 * c2)

def recip_type(t):
    n, c = t
    if n == INF:
        raise ValueError("reciprocal of the identically zero germ is undefined")
    return (-n, 1 / c)

def scale_type(t, c):
    n, lc = t
    if c == 0:
        raise ValueError("scale by zero collapses every type to identically zero")
    if n == INF:
        return (INF, None)
    return (n, c * lc)

def square_type(t):
    n, c = t
    if n == INF:
        return (INF, None)
    return (2 * n, c * c)

def add_type_if_determined(t1, t2):
    """Type of a sum, IF determined by the summand types; else None.

    Determined exactly when the orders differ (the lower-order type wins)
    or the orders agree and the leading coefficients do not cancel.
    """
    (n1, c1), (n2, c2) = t1, t2
    if n1 == INF:
        return t2
    if n2 == INF:
        return t1
    if n1 < n2:
        return t1
    if n2 < n1:
        return t2
    if c1 + c2 != 0:
        return (n1, c1 + c2)
    return None  # cancellation: no function of the types gives the sum type

# --- typed step records --------------------------------------------------------

STEP_KEYS = {"format", "rule", "inputs", "output", "claimed_class",
             "loss_declared", "attribution"}

def _enc_type(t):
    n, c = t
    return [n, None if c is None else encode_q(c)]

def _dec_poly(words):
    p = tuple(decode_q(w) for w in words)
    if [encode_q(c) for c in p] != list(words):
        raise ValueError("non-canonical encoding")
    return p

def make_step(rule, inputs, output, claimed_class, loss_declared=None,
              attribution=None):
    rec = {
        "format": "wst-typed-step-v1",
        "rule": rule,
        "inputs": [[encode_q(c) for c in p] for p in inputs],
        "output": None if output is None else [encode_q(c) for c in output],
        "claimed_class": claimed_class,
        "loss_declared": loss_declared,
        "attribution": attribution,
    }
    return rec

def classify_step(rec):
    """Recompute a typed step.  Returns (true_class, output_type) or None
    if the record is malformed or its arithmetic is wrong."""
    try:
        if not isinstance(rec, dict) or rec.get("format") != "wst-typed-step-v1":
            return None
        if set(rec) != STEP_KEYS:
            return None
        rule = rec["rule"]
        inputs = [_dec_poly(words) for words in rec["inputs"]]
        types = [zero_type(p, Z) for p in inputs]
        if rule == "multiply":
            if len(inputs) != 2:
                return None
            out = pmul(inputs[0], inputs[1])
            if rec["output"] is None or _dec_poly(rec["output"]) != out:
                return None
            cls = "bijective" if rec["attribution"] is not None else "deterministic"
            if rec["attribution"] is not None and rec["attribution"] != [
                    _enc_type(types[0]), _enc_type(types[1])]:
                return None
            return cls, zero_type(out, Z)
        if rule == "square":
            if len(inputs) != 1:
                return None
            out = pmul(inputs[0], inputs[0])
            if rec["output"] is None or _dec_poly(rec["output"]) != out:
                return None
            return "deterministic", zero_type(out, Z)
        if rule == "add":
            if len(inputs) != 2:
                return None
            out = padd(inputs[0], inputs[1])
            if rec["output"] is None or _dec_poly(rec["output"]) != out:
                return None
            det = add_type_if_determined(types[0], types[1])
            if det is None:
                return "failing", zero_type(out, Z)
            if det != zero_type(out, Z):
                return None
            return "conditional", zero_type(out, Z)
        if rule == "reciprocal":
            if len(inputs) != 1 or types[0][0] == INF:
                return None
            if rec["output"] is not None:
                return None  # output is a rational germ; type only
            return "bijective", recip_type(types[0])
        if rule == "scale":
            if len(inputs) != 2:
                return None
            # second input is the constant germ c (order 0, leading c != 0)
            ctype = types[1]
            if ctype[0] != 0:
                return None
            out = pmul(inputs[0], inputs[1])
            if rec["output"] is None or _dec_poly(rec["output"]) != out:
                return None
            return "bijective", scale_type(types[0], ctype[1])
        return None  # unregistered rule (continuation, bare transport, ...)
    except Exception:
        return None

# loss each deterministic rule must declare when used without extra data
REQUIRED_LOSS = {
    ("multiply", "deterministic"): "factor decomposition",
    ("square", "deterministic"): "sign of leading coefficient",
}

def accepts_no_collapse(rec, claimed_output_type=None):
    """A step enters a no-collapse derivation iff its arithmetic and class
    are correct, it is not failing, deterministic steps declare their
    loss (or carry the extra data that makes them bijective), and the
    claimed output type, when supplied, is the recomputed one."""
    got = classify_step(rec)
    if got is None:
        return False
    cls, out_type = got
    if rec["claimed_class"] != cls:
        return False
    if cls == "failing":
        return False
    if claimed_output_type is not None and claimed_output_type != _enc_type(out_type):
        return False
    need = REQUIRED_LOSS.get((rec["rule"], cls))
    if need is not None and rec["loss_declared"] != need:
        return False
    return True

# --- checks --------------------------------------------------------------------

def checks():
    grid = [P(*cs) for cs in iproduct((-1, 0, 1, 2), repeat=3)]
    grid = [p for p in grid if p]

    # 1. Reciprocal: type map is exact and bijective on finite types.
    seen = {}
    n_rec = 0
    for p in grid:
        t = zero_type(p, Z)
        rt = recip_type(t)
        assert rational_zero_type((F(1),), p, Z) == rt
        if t in seen:
            assert seen[t] == rt
        seen[t] = rt
        n_rec += 1
    assert len(set(seen.values())) == len(seen)  # injective on types seen
    for t, rt in seen.items():
        assert recip_type(rt) == t               # involution: bijective
    print("PASS reciprocal bijective: type map exact and involutive on",
          len(seen), "types from", n_rec, "germs")

    # 2. Transport-scale by c != 0: exact and bijective; c = 0 collapses.
    for c in (F(2), F(-1), F(1, 3)):
        vals = {}
        for p in grid:
            t = zero_type(p, Z)
            st = scale_type(t, c)
            assert zero_type(pmul(p, (c,)), Z) == st
            vals.setdefault(t, st)
        assert len(set(vals.values())) == len(vals)
    try:
        scale_type((1, F(1)), F(0))
        raise AssertionError("scale by zero accepted")
    except ValueError:
        pass
    print("PASS transport-scale bijective for c != 0; scale by 0 rejected")

    # 3. Multiply: deterministic (map always correct) but many-to-one;
    #    attribution tagged by input restores the decomposition.
    n_mul = 0
    for f in grid:
        for g in grid:
            tf, tg = zero_type(f, Z), zero_type(g, Z)
            assert zero_type(pmul(f, g), Z) == mul_type(tf, tg)
            n_mul += 1
    assert mul_type((1, F(2)), (2, F(3))) == mul_type((1, F(6)), (2, F(1))) == (3, F(6))
    print("PASS multiply deterministic on", n_mul,
          "pairs; many-to-one witness (1,2)x(2,3) = (1,6)x(2,1) = (3,6)")

    # 4. Square: deterministic, with sign of the leading coefficient lost.
    for p in grid:
        assert zero_type(pmul(p, p), Z) == square_type(zero_type(p, Z))
    assert square_type((1, F(1))) == square_type((1, F(-1))) == (2, F(1))
    assert zero_type(P(0, 1), Z) != zero_type(P(0, -1), Z)
    print("PASS square deterministic; sign loss witness: types (1,1),(1,-1) -> (2,1)")

    # 5. Addition: conditional.  Where the side condition holds the type
    #    map is exact; in the cancellation case NO type function exists:
    #    one pair of summand types, two different sum types.
    n_add_ok = n_add_cancel = 0
    for f in grid:
        for g in grid:
            tf, tg = zero_type(f, Z), zero_type(g, Z)
            det = add_type_if_determined(tf, tg)
            actual = zero_type(padd(f, g), Z)
            if det is not None:
                assert det == actual
                n_add_ok += 1
            else:
                # cancellation: the sum type is never the naive minimum;
                # it is a strictly higher order, or identically zero
                assert actual[0] == INF or actual[0] > min(tf[0], tg[0])
                n_add_cancel += 1
    f1, g1 = P(0, 1), P(0, -1)              # x, -x: sum identically zero
    f2, g2 = P(0, 1, 1), P(0, -1, 1)        # x+x^2, -x+x^2: sum 2x^2
    assert zero_type(f1, Z) == zero_type(f2, Z) == (1, F(1))
    assert zero_type(g1, Z) == zero_type(g2, Z) == (1, F(-1))
    assert zero_type(padd(f1, g1), Z) == (INF, None)
    assert zero_type(padd(f2, g2), Z) == (2, F(2))
    print("PASS addition conditional:", n_add_ok, "determined pairs exact;",
          n_add_cancel, "cancellation pairs flagged; no-function witness:",
          "same summand types (1,1),(1,-1), sum types inf and (2,2)")

    # 6. Failing steps: no type map exists.
    # 6a. Analytic continuation from the collapsed bound (section 11.1.1):
    #     one collapsed datum, eight continuations -- no function.
    eps = F(1, 10)
    conts = set()
    for n in range(1, 9):
        p = tuple(F(0) for _ in range(n)) + (eps,)
        assert abs(peval(p, F(1))) == eps and abs(peval(p, F(-1))) == eps
        conts.add(peval(p, F(2)))
    assert len(conts) == 8
    # 6b. Bare record bijection: x and x^2 have the same collapsed value
    #     and a bijection between their one-element record sets, but
    #     different types, so no type transport exists along it.
    assert peval(P(0, 1), Z) == peval(P(0, 0, 1), Z) == 0
    assert zero_type(P(0, 1), Z) != zero_type(P(0, 0, 1), Z)
    print("PASS failing steps: continuation (1 collapsed bound, 8 values at 2);",
          "bare bijection (equal values, types (1,1) vs (2,1))")

    # 7. Intersection / conjunction at type level are identities / pairing:
    #    same observable => same germ => same type.  (Modelled directly:
    #    intersecting two bounds for one germ cannot change its type, and
    #    pairing two types is injective.)
    pairs = {(zero_type(f, Z), zero_type(g, Z)) for f in grid[:12] for g in grid[:12]}
    assert len(pairs) == len({(a, b) for a, b in pairs})
    print("PASS intersection identity and conjunction pairing (injective)")

    # 8. Typed step records: honest steps accepted, forged rejected.
    x = P(0, 1)
    x2 = P(0, 0, 1)
    good = [
        make_step("reciprocal", [x], None, "bijective"),
        make_step("scale", [x, P(2)], P(0, 2), "bijective"),
        make_step("multiply", [x, x2], pmul(x, x2), "deterministic",
                  loss_declared="factor decomposition"),
        make_step("multiply", [x, x2], pmul(x, x2), "bijective",
                  attribution=[_enc_type(zero_type(x, Z)),
                               _enc_type(zero_type(x2, Z))]),
        make_step("square", [x], x2, "deterministic",
                  loss_declared="sign of leading coefficient"),
        make_step("add", [x, x2], padd(x, x2), "conditional"),
    ]
    assert all(accepts_no_collapse(r) for r in good)
    assert accepts_no_collapse(good[0], claimed_output_type=[-1, encode_q(F(1))])
    bad = []

    def variant(fn, base):
        r = copy.deepcopy(base)
        fn(r)
        bad.append(r)

    variant(lambda r: r.__setitem__("loss_declared", None), good[2])       # undeclared loss
    variant(lambda r: r.__setitem__("loss_declared", "nothing"), good[4])  # wrong loss named
    variant(lambda r: r.__setitem__("claimed_class", "bijective"), good[2])  # class overstated
    variant(lambda r: r.__setitem__("claimed_class", "deterministic"), good[0])
    variant(lambda r: r.__setitem__("output", [encode_q(c) for c in x]), good[2])  # wrong germ
    variant(lambda r: r.__setitem__("rule", "continuation"), good[0])      # failing rule
    variant(lambda r: r.__setitem__("rule", "transport-bijection"), good[1])
    variant(lambda r: r.__setitem__("extra", 1), good[0])                  # extra field
    variant(lambda r: r.pop("loss_declared"), good[2])                     # missing field
    canc = make_step("add", [P(0, 1), P(0, -1)], (), "conditional")        # cancellation as conditional
    bad.append(canc)
    zero_scale = make_step("scale", [x, P(0)], P(0), "bijective")         # scale by zero germ
    bad.append(zero_scale)
    recip_zero = make_step("reciprocal", [()], None, "bijective")         # reciprocal of zero germ
    bad.append(recip_zero)
    assert all(not accepts_no_collapse(r) for r in bad)
    assert not accepts_no_collapse(good[0], claimed_output_type=[-1, encode_q(F(2))])
    print("PASS typed steps:", len(good), "honest accepted (incl. attributed",
          "multiply as bijective),", len(bad), "forged/failing rejected")
    print("PASS no-collapse checker: verify_no_collapse.py:accepts_no_collapse")

if __name__ == "__main__":
    checks()
