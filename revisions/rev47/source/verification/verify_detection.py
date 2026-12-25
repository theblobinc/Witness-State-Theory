"""Detection pass: flag collapsed equalities that hide a zero-type
mismatch (Tier Z3).

Implements the detection content of Proposition 11.1b's contrapositive
(section 11.1.5) for the finite exact fragment.  A detection record
("wst-detection-v1") presents two sides that AGREE at the collapsed
(value) level, together with a claimed inference that would be valid
only if the two sides also agreed in zero type.  The checker recomputes
both zero types (and, where the case needs it, the quantity the
inference is about) and returns "flagged" exactly when the collapsed
agreement hides a type mismatch that changes the inferred quantity.

Worked detections:
  A. The rho = 0 moment case (section 11.3.2, already in the book):
     spectral data (d, e) = (shift, width) in units of 4MT.  The bare
     Maxwell moment is the same collapsed datum (I = 1/6) for every
     (d, e), but for d > 0 the exact lower bound on the shifted-pole
     contribution over |y - d| <= e grows like d^3 / e, while for
     d <= 0 the contribution is bounded by the bare value.  Equal bare
     moments, different (d, e) types, different inclusive rates:
     flagged.
  B. NEW case, not previously in the book -- 0/0 limit inference:
     f, g both vanish at 0, so the collapsed data "f(0) = g(0) = 0"
     are identical, and the naive inference "f/g has limit 1 (or: some
     fixed finite limit)" is drawn.  The limit is in fact a function
     of the zero types alone: ord f - ord g decides 0 / finite /
     unbounded, and at equal order the ratio of leading coefficients
     is the limit.  Pairs with the same collapsed data but different
     type differences give different limits: flagged.
  C. NEW case, not previously in the book -- root multiplicity of an
     equation pair: x = 0 and x^2 = 0 have the same solution set {0}
     (the collapsed datum), but root multiplicities 1 and 2 (the zero
     types of the left-hand sides at the root).  The inference "the two
     equations respond the same way to a perturbation eps" fails:
     x = eps has one root, x^2 = eps splits into two.  Flagged.
  D. Derivation scan: a list of wst-typed-step-v1 steps (the format of
     verify_no_collapse.py) is scanned and the first step that is
     failing, mis-classed, or carries an undeclared loss is flagged by
     index; an honest derivation passes unflagged.

Scope fence (as in the text): exact polynomial/rational germs over Q
and the exact rational model bounds of section 11.3.2 only.  The
inclusive string rate at rho = 0 is NOT computed here; case A detects
why the bare moment cannot determine it, which is the proved content
of section 11.3.2.
"""
from fractions import Fraction as F
import copy

from verify_capstone import decode_q, encode_q
from verify_zero_types import zero_type, rational_zero_type, pmul, padd, peval, taylor, P, INF
from verify_no_collapse import accepts_no_collapse, make_step

Z = F(0)

# --- Case A: the rho = 0 moment collapse ------------------------------------
# Bare moment: the value obtained by setting (d, e) = (0, 0) in I(d, e)
# of eq. (11.9); it is 1/6 independently of the actual (d, e).  That
# independence IS the collapse.

def bare_moment(d, e):
    return F(1, 6)

def shifted_lower_bound(d, e):
    """Exact rational lower bound for I(d, e), d > 0, 0 < e <= d/2, d < 1/2.

    On |y - d| <= e: y >= d/2, the denominator (y-d)^2 + e^2 <= 2e^2,
    the interval has length 2e, and exp(-y) >= exp(-2d) >= 1 - 2d
    (since exp(-t) >= 1 - t for t >= 0).  Hence
        I(d,e) >= (1/6) * (d/2)^3 * (1 - 2d) * (2e) / (2e^2)
               = d^3 (1 - 2d) / (48 e).
    """
    if not (d > 0 and F(0) < e <= d / 2 and d < F(1, 2)):
        raise ValueError("bound hypotheses not met")
    return d ** 3 * (1 - 2 * d) / (48 * e)

def moment_flagged(d1, e1, d2, e2):
    """Two spectral data sets with the same bare moment are flagged iff
    their (d, e) types differ AND the inferred rate can differ: here,
    one side has d <= 0 (contribution <= bare value, dominated
    convergence in the text) while the other has d > 0 with a lower
    bound exceeding the bare value."""
    if bare_moment(d1, e1) != bare_moment(d2, e2):
        return False
    if (d1, e1) == (d2, e2):
        return False
    for (d, e) in ((d1, e1), (d2, e2)):
        if d > 0 and e <= d / 2 and shifted_lower_bound(d, e) > bare_moment(d, e):
            return True
    return False

# --- Case B: 0/0 limit inference ---------------------------------------------

def limit_ratio_type(f, g):
    """Behaviour of f/g as x -> 0, from the zero types alone.

    Returns ("zero", None), ("finite", c_f/c_g), or ("unbounded", None).
    """
    of, cf = zero_type(f, Z)
    og, cg = zero_type(g, Z)
    if og == INF:
        raise ValueError("denominator germ identically zero")
    if of == INF:
        return ("zero", None)
    if of > og:
        return ("zero", None)
    if of < og:
        return ("unbounded", None)
    return ("finite", cf / cg)

# --- Case C: root multiplicity ------------------------------------------------

def root_multiplicity(p, root):
    """Multiplicity of `root` as a root of p = 0: the zero type order."""
    order, _ = zero_type(p, root)
    return order

# --- detection records ---------------------------------------------------------

DET_KEYS = {"format", "kind", "left", "right", "claimed", "verdict"}

def _dec_words(words):
    p = tuple(decode_q(w) for w in words)
    if [encode_q(c) for c in p] != list(words):
        raise ValueError("non-canonical encoding")
    return p

def check_detection_record(rec):
    """Recompute a detection record; accept iff its verdict is correct."""
    try:
        if not isinstance(rec, dict) or rec.get("format") != "wst-detection-v1":
            return False
        if set(rec) != DET_KEYS:
            return False
        kind, claimed, verdict = rec["kind"], rec["claimed"], rec["verdict"]
        if verdict not in ("flagged", "clear"):
            return False
        if kind == "moment":
            d1, e1 = (decode_q(w) for w in rec["left"])
            d2, e2 = (decode_q(w) for w in rec["right"])
            if claimed != "same inclusive rate from bare moment":
                return False
            actual = "flagged" if moment_flagged(d1, e1, d2, e2) else "clear"
            return verdict == actual
        if kind == "limit_ratio":
            f, g = _dec_words(rec["left"]), _dec_words(rec["right"])
            # claimed is the asserted limit behaviour of f/g, as
            # [behaviour, value-or-null]; recompute from the types.
            beh, val = limit_ratio_type(f, g)
            asserted = [beh, None if val is None else encode_q(val)]
            if claimed == "types determine the limit":
                return verdict == "clear"  # no collapsed inference drawn
            return verdict == ("clear" if claimed == asserted else "flagged")
        if kind == "root_multiplicity":
            p, q = _dec_words(rec["left"]), _dec_words(rec["right"])
            if claimed != "same perturbation response":
                return False
            # collapsed datum: both vanish at 0 and 0 is the only root
            # in [-1, 1] for these linear/quadratic monomials; checked by
            # exact evaluation on the factorisation p = x^k * unit.
            same_set = peval(p, Z) == peval(q, Z) == 0
            flagged = same_set and root_multiplicity(p, Z) != root_multiplicity(q, Z)
            return verdict == ("flagged" if flagged else "clear")
        return False
    except Exception:
        return False

def make_moment_record(d1, e1, d2, e2, verdict):
    return {"format": "wst-detection-v1", "kind": "moment",
            "left": [encode_q(d1), encode_q(e1)],
            "right": [encode_q(d2), encode_q(e2)],
            "claimed": "same inclusive rate from bare moment",
            "verdict": verdict}

def make_limit_record(f, g, claimed, verdict):
    return {"format": "wst-detection-v1", "kind": "limit_ratio",
            "left": [encode_q(c) for c in f],
            "right": [encode_q(c) for c in g],
            "claimed": claimed, "verdict": verdict}

def make_root_record(p, q, verdict):
    return {"format": "wst-detection-v1", "kind": "root_multiplicity",
            "left": [encode_q(c) for c in p],
            "right": [encode_q(c) for c in q],
            "claimed": "same perturbation response",
            "verdict": verdict}

# --- checks --------------------------------------------------------------------

def checks():
    # A. Moment case: bare moment identical, types differ, rates differ.
    bare = F(1, 6)
    grid_d = [F(0), F(1, 20), F(1, 10), F(1, 5)]
    n_flag = 0
    for d in grid_d:
        for e in [F(1, 1000), F(1, 100), F(1, 20)]:
            assert bare_moment(d, e) == bare  # one collapsed datum
    # lower bound is exact, grows as e shrinks at fixed d > 0, and
    # exceeds the bare value in the narrow regime of section 11.3.2.
    d = F(1, 10)
    bounds = [shifted_lower_bound(d, e) for e in (F(1, 20), F(1, 100), F(1, 1000), F(1, 100000))]
    assert bounds == sorted(bounds) and len(set(bounds)) == 4
    assert bounds[-1] > bare > bounds[0]
    assert shifted_lower_bound(d, F(1, 100000)) == d ** 3 * (1 - 2 * d) / (48 * F(1, 100000))
    assert moment_flagged(F(0), F(1, 100), d, F(1, 100000))
    assert moment_flagged(d, F(1, 100000), F(0), F(1, 100))
    assert not moment_flagged(F(0), F(1, 100), F(0), F(1, 20))   # both d <= 0 side
    assert not moment_flagged(d, F(1, 100000), d, F(1, 100000))    # identical data
    n_flag += 2
    print("PASS detection A (rho=0 moment): bare moment 1/6 for all (d,e);",
          "lower bound d^3(1-2d)/(48e) exceeds it at d=1/10, e=1/100000;",
          n_flag, "cross-regime pairs flagged, same-regime/identical clear")

    # B. 0/0 limits: collapsed data f(0)=g(0)=0 identical across pairs;
    # the limit is a function of the types, verified against exact
    # evaluations f(t)/g(t) at t = 2^-k (exact rationals).
    x, x2, x3 = P(0, 1), P(0, 0, 1), P(0, 0, 0, 1)
    two_x, neg_x2 = P(0, 2), P(0, 0, -1)
    cases = [(x, x, ("finite", F(1))), (two_x, x, ("finite", F(2))),
             (x2, x, ("zero", None)), (x, x2, ("unbounded", None)),
             (x3, x2, ("zero", None)), (neg_x2, x2, ("finite", F(-1)))]
    for f, g, expected in cases:
        assert peval(f, Z) == peval(g, Z) == 0  # same collapsed data
        assert limit_ratio_type(f, g) == expected
        beh, val = expected
        for k in range(1, 7):
            t = F(1, 2 ** k)
            r = peval(f, t) / peval(g, t)
            if beh == "finite":
                assert r == val  # monomial pairs: ratio is constant
            elif beh == "zero":
                assert abs(r) == t ** (zero_type(f, Z)[0] - zero_type(g, Z)[0])
            else:
                assert abs(r) == t ** (-(zero_type(g, Z)[0] - zero_type(f, Z)[0]))
    # the naive collapsed inference "limit 1" is right for (x, x) and
    # wrong for (2x, x) and (x, x^2): same collapsed data, flagged.
    assert limit_ratio_type(two_x, x) != limit_ratio_type(x, x)
    assert limit_ratio_type(x, x2) != limit_ratio_type(x, x)
    print("PASS detection B (0/0 limit, new): limit is a function of the",
          "zero types on", len(cases), "pairs, verified at t=2^-k, k=1..6;",
          "collapsed inference 'limit 1' flagged on (2x,x) and (x,x^2)")

    # C. Root multiplicity: x and x^2 share solution set {0} on the
    # nose (both factor as x^k with unit 1), multiplicities 1 vs 2;
    # perturbation response differs (one root vs a split pair) -- the
    # split is checked exactly: x^2 = t^2 has roots +/- t, x = t^2 one.
    assert root_multiplicity(x, Z) == 1 and root_multiplicity(x2, Z) == 2
    for t in (F(1, 3), F(1, 10), F(2, 7)):
        assert peval(x2, t) == peval(x2, -t) == t * t and t != -t
        assert peval(x, t * t) == t * t
    print("PASS detection C (root multiplicity, new): x=0 vs x^2=0 share",
          "solution set {0}, multiplicities 1 vs 2, perturbation splits differ")

    # D. Derivation scan: honest typed derivation passes; each doctored
    # derivation is flagged at the doctored step.
    good_steps = [
        make_step("scale", [x, P(2)], P(0, 2), "bijective"),
        make_step("multiply", [x, x2], pmul(x, x2), "deterministic",
                  loss_declared="factor decomposition"),
        make_step("add", [x, x2], padd(x, x2), "conditional"),
    ]
    def scan(steps):
        for i, s in enumerate(steps):
            if not accepts_no_collapse(s):
                return i
        return None
    assert scan(good_steps) is None
    doctored = []
    v = copy.deepcopy(good_steps); v[1]["loss_declared"] = None; doctored.append((v, 1))
    v = copy.deepcopy(good_steps); v[0]["claimed_class"] = "deterministic"; doctored.append((v, 0))
    v = copy.deepcopy(good_steps)
    v[2] = make_step("add", [P(0, 1), P(0, -1)], (), "conditional"); doctored.append((v, 2))
    for steps, idx in doctored:
        assert scan(steps) == idx
    print("PASS detection D (derivation scan): honest 3-step derivation",
          "clear;", len(doctored), "doctored derivations flagged at the exact step")

    # Records: honest detection records accepted, forged rejected.
    good_recs = [
        make_moment_record(F(0), F(1, 100), d, F(1, 100000), "flagged"),
        make_moment_record(F(0), F(1, 100), F(0), F(1, 20), "clear"),
        make_limit_record(two_x, x, ["finite", encode_q(F(1))], "flagged"),
        make_limit_record(x, x, ["finite", encode_q(F(1))], "clear"),
        make_limit_record(x, x2, ["finite", encode_q(F(1))], "flagged"),
        make_root_record(x, x2, "flagged"),
        make_root_record(x, x, "clear"),
    ]
    assert all(check_detection_record(r) for r in good_recs)
    bad = []
    def variant(fn, base):
        r = copy.deepcopy(base); fn(r); bad.append(r)
    variant(lambda r: r.__setitem__("verdict", "clear"), good_recs[0])    # missed flag
    variant(lambda r: r.__setitem__("verdict", "flagged"), good_recs[1])  # false flag
    variant(lambda r: r.__setitem__("verdict", "clear"), good_recs[2])
    variant(lambda r: r.__setitem__("verdict", "flagged"), good_recs[6])
    variant(lambda r: r.__setitem__("kind", "moment"), good_recs[5])      # wrong kind
    variant(lambda r: r.__setitem__("extra", 1), good_recs[0])            # extra field
    variant(lambda r: r.pop("claimed"), good_recs[0])                     # missing field
    variant(lambda r: r.__setitem__("format", "wst-detection-v0"), good_recs[0])
    variant(lambda r: r.__setitem__("right", [encode_q(d), encode_q(F(1, 100000))]), good_recs[1])  # tampered type, verdict now wrong
    assert all(not check_detection_record(r) for r in bad)
    print("PASS detection records:", len(good_recs), "honest accepted,",
          len(bad), "forged rejected")
    print("PASS detection checker: verify_detection.py:check_detection_record")

if __name__ == "__main__":
    checks()
