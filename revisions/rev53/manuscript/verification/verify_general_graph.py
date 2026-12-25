"""General validator for the section 11.1.1 evidence-graph format (T1.1).

Unlike verify_composed_witness.py, which replays one fixed graph for the
section 11.2 rate, this checker accepts ANY finite graph in the registered
format below and recomputes every node from its antecedents.  Soundness is
relative to the declared leaf semantics, exactly as in Proposition 11.1:
a "leaf" node is a trusted scoped claim whose basis string names the theorem
or checker that admits it; the validator checks structure, scope, side
conditions and exact rational recomputation, not the leaf theorem itself.

Registered record format "wst-general-graph-v1" (no extra or missing fields
at any level):

  record = {
    "format": "wst-general-graph-v1",
    "nodes":  [node, ...],            # topologically ordered, finite
    "root":   "<node id>",
    "claim":  {"observable": str, "context": {...}, "interval": [wire, wire]},
  }
  node = {
    "id": str, "rule": str, "deps": [node ids, all strictly earlier],
    "observable": str, "context": {...},
    "interval": [wire, wire],        # WST1 rational pair, canonical encoding
    "payload": {...},                 # exactly the keys its rule requires
  }

One context per graph: every node's context must equal the claim context
(a scoped judgment has one Gamma).  Observables are per-node; only the
rules that semantically require it constrain them (see below).

Semantic binding (added at Rev 50, external review): an observable name
denotes ONE quantity in the graph's single context.  Every node carrying
a name asserts a bound on that quantity, so all intervals bound to one
name must be jointly consistent -- their common intersection must be
nonempty.  A graph that binds one name to two disjoint intervals (for
instance by renaming a derived root onto an existing leaf's observable,
where the leaf sits in [17/16, 4/3] and the renamed root below 1) is
rejected as a conflicting definition, however correct its arithmetic is.
This is an interval-compatibility check, the minimum semantic binding
discipline: overlapping intervals alone do not establish identity of
expressions, and acceptance is labelled arithmetic-plus-binding
validity, not identity of the named quantities.

Registered rules (interval recomputed with exact Fraction arithmetic):
  leaf            deps []   payload {"basis": nonempty str}
                            interval as declared (trusted leaf semantics)
  exact-rational  deps []   payload {"value": wire}
                            interval must be the singleton [value, value]
  add             deps [a,b] payload {}   interval = a + b
  multiply        deps [a,b] payload {}   interval = a * b (corner extrema;
                            repeated deps are the SAME node, no independence
                            premise is introduced)
  square          deps [a]  payload {}    sign-cased square of a
  reciprocal      deps [a]  payload {}    requires 0 not in a
  intersect       deps [a,b] payload {}   a and b must name the SAME
                            observable; result is the intersection, which
                            must be nonempty
  transport-scale deps [a]  payload {"factor": wire, "relation": nonempty str}
                            factor must be a positive exact rational;
                            interval = factor * a.  A record-type bijection
                            alone is not a transport: the declared verified
                            relation is named in the payload.

Anything else -- unknown rule, forward reference or cycle, duplicate id,
non-canonical wire encoding, reversed bounds, forged endpoint, extra or
missing field, root/claim mismatch -- is rejected.  Rejection of a valid
but unsupported argument is not falsification (section 11.1.1).
"""
from fractions import Fraction as F
from itertools import product
import copy, json
from verify_capstone import decode_q, encode_q

FORMAT = "wst-general-graph-v1"
CHECKER = "verify_general_graph.py:check_general_graph"
NODE_FIELDS = {"id", "rule", "deps", "observable", "context", "interval", "payload"}
RECORD_FIELDS = {"format", "nodes", "root", "claim"}
CLAIM_FIELDS = {"observable", "context", "interval"}
RULE_PAYLOAD = {
    "leaf": {"basis"},
    "exact-rational": {"value"},
    "add": set(),
    "multiply": set(),
    "square": set(),
    "reciprocal": set(),
    "intersect": set(),
    "transport-scale": {"factor", "relation"},
}
RULE_ARITY = {
    "leaf": 0, "exact-rational": 0, "add": 2, "multiply": 2,
    "square": 1, "reciprocal": 1, "intersect": 2, "transport-scale": 1,
}


def _add(a, b):
    return a[0] + b[0], a[1] + b[1]


def _mul(a, b):
    t = [x * y for x, y in product(a, b)]
    return min(t), max(t)


def _inv(a):
    if a[0] <= 0 <= a[1]:
        raise ValueError("zero in denominator interval")
    return 1 / a[1], 1 / a[0]


def _sq(a):
    return ((F(0) if a[0] <= 0 <= a[1] else min(a[0] ** 2, a[1] ** 2)),
            max(a[0] ** 2, a[1] ** 2))


def _wire_interval(a):
    """Parse a wire interval, requiring canonical encodings and l <= u."""
    if type(a) is not list or len(a) != 2:
        raise ValueError("interval required")
    out = []
    for s in a:
        v = decode_q(s)
        if encode_q(v) != s:
            raise ValueError("non-canonical wire encoding")
        out.append(v)
    if out[0] > out[1]:
        raise ValueError("reversed bounds")
    return out[0], out[1]


def _wire_value(s):
    v = decode_q(s)
    if encode_q(v) != s:
        raise ValueError("non-canonical wire encoding")
    return v


def _recompute(node, values):
    """Recompute a node's interval from its (already validated) antecedents."""
    rule, deps, payload = node["rule"], node["deps"], node["payload"]
    if rule == "leaf":
        if type(payload["basis"]) is not str or not payload["basis"]:
            raise ValueError("leaf basis required")
        return _wire_interval(node["interval"])
    if rule == "exact-rational":
        v = _wire_value(payload["value"])
        return v, v
    if rule == "add":
        return _add(values[deps[0]], values[deps[1]])
    if rule == "multiply":
        return _mul(values[deps[0]], values[deps[1]])
    if rule == "square":
        return _sq(values[deps[0]])
    if rule == "reciprocal":
        return _inv(values[deps[0]])
    if rule == "intersect":
        a, b = values[deps[0]], values[deps[1]]
        lo, hi = max(a[0], b[0]), min(a[1], b[1])
        if lo > hi:
            raise ValueError("empty intersection")
        return lo, hi
    if rule == "transport-scale":
        c = _wire_value(payload["factor"])
        if c <= 0:
            raise ValueError("transport factor must be positive")
        if type(payload["relation"]) is not str or not payload["relation"]:
            raise ValueError("transport relation required")
        a = values[deps[0]]
        return c * a[0], c * a[1]
    raise ValueError("unregistered rule")


def check_general_graph(record):
    """True iff the record is an accepted graph in the registered format."""
    try:
        if type(record) is not dict or set(record) != RECORD_FIELDS:
            return False
        if record["format"] != FORMAT:
            return False
        claim = record["claim"]
        if type(claim) is not dict or set(claim) != CLAIM_FIELDS:
            return False
        if type(claim["observable"]) is not str or not claim["observable"]:
            return False
        if type(claim["context"]) is not dict:
            return False
        claim_interval = _wire_interval(claim["interval"])
        nodes = record["nodes"]
        if type(nodes) is not list or not nodes:
            return False
        values, observables, bindings = {}, {}, {}
        for node in nodes:
            if type(node) is not dict or set(node) != NODE_FIELDS:
                return False
            if type(node["id"]) is not str or not node["id"] or node["id"] in values:
                return False
            if node["rule"] not in RULE_ARITY:
                return False
            if type(node["observable"]) is not str or not node["observable"]:
                return False
            if node["context"] != claim["context"]:
                return False
            deps = node["deps"]
            if type(deps) is not list or len(deps) != RULE_ARITY[node["rule"]]:
                return False
            if not all(type(d) is str and d in values for d in deps):
                return False
            if type(node["payload"]) is not dict or set(node["payload"]) != RULE_PAYLOAD[node["rule"]]:
                return False
            declared = _wire_interval(node["interval"])
            if node["rule"] == "intersect":
                if observables[deps[0]] != observables[deps[1]]:
                    return False
                if node["observable"] != observables[deps[0]]:
                    return False
            recomputed = _recompute(node, values)
            if recomputed != declared:
                return False
            # Semantic binding: one observable name denotes one
            # quantity in this context, so every bound on a name
            # must be jointly consistent with the bounds already
            # recorded for it (nonempty common intersection).  A
            # disjoint re-binding of an existing name is a
            # conflicting definition and is rejected, however
            # correct the arithmetic is.
            name = node["observable"]
            if name in bindings:
                blo, bhi = bindings[name]
                lo, hi = max(blo, declared[0]), min(bhi, declared[1])
                if lo > hi:
                    return False
                bindings[name] = (lo, hi)
            else:
                bindings[name] = declared
            values[node["id"]] = declared
            observables[node["id"]] = node["observable"]
        root = record["root"]
        if type(root) is not str or root not in values:
            return False
        if observables[root] != claim["observable"]:
            return False
        if values[root] != claim_interval:
            return False
        # Canonical-JSON serializability of the whole record (rejects NaN,
        # non-string keys, and values outside the JSON data model).
        json.dumps(record, sort_keys=True, separators=(",", ":"), allow_nan=False)
        return True
    except (KeyError, TypeError, ValueError, OverflowError, UnicodeError, AssertionError):
        return False


# --------------------------------------------------------------------------
# Test fixtures and tamper suite
# --------------------------------------------------------------------------

CTX = {"background": "periodic-Type-II-circle-B", "order": "tree",
       "units": "dimensionless"}


def _node(i, rule, deps, observable, interval, payload):
    return {"id": i, "rule": rule, "deps": deps, "observable": observable,
            "context": copy.deepcopy(CTX),
            "interval": [encode_q(interval[0]), encode_q(interval[1])],
            "payload": payload}


def make_rate_like_graph():
    """The section 11.2 composition shape, with generic trusted leaves:
    F in [17/16, 4/3] (gamma leaf), beta in [3, 22/7] standing in for the
    pi leaf, Y = (81/24576) * F^2 / beta^3 built from the registered rules."""
    nodes = []
    F_iv = (F(17, 16), F(4, 3))
    B_iv = (F(3), F(22, 7))
    nodes.append(_node("F", "leaf", [], "F", F_iv, {"basis": "gamma-log-leaf-11.5"}))
    nodes.append(_node("beta", "leaf", [], "beta", B_iv, {"basis": "beta-geometric-leaf-10.7"}))
    nodes.append(_node("F2", "square", ["F"], "F2", _sq(F_iv), {}))
    nodes.append(_node("beta2", "square", ["beta"], "beta2", _sq(B_iv), {}))
    nodes.append(_node("beta3", "multiply", ["beta2", "beta"], "beta3",
                       _mul(_sq(B_iv), B_iv), {}))
    nodes.append(_node("invbeta3", "reciprocal", ["beta3"], "invbeta3",
                       _inv(_mul(_sq(B_iv), B_iv)), {}))
    c = F(81, 24576)
    nodes.append(_node("norm", "exact-rational", [], "norm", (c, c),
                       {"value": encode_q(c)}))
    yft_iv = _mul((c, c), _inv(_mul(_sq(B_iv), B_iv)))
    nodes.append(_node("Yft", "multiply", ["norm", "invbeta3"], "Yft", yft_iv, {}))
    y_iv = _mul(yft_iv, _sq(F_iv))
    nodes.append(_node("Y", "multiply", ["Yft", "F2"], "Y", y_iv, {}))
    return {"format": FORMAT, "nodes": nodes, "root": "Y",
            "claim": {"observable": "Y", "context": copy.deepcopy(CTX),
                      "interval": [encode_q(y_iv[0]), encode_q(y_iv[1])]}}


def make_intersect_transport_graph():
    """Diamond reuse (x used twice, no independence premise), intersection
    of two bounds on one observable, and a positive transport scaling."""
    nodes = []
    x = (F(-2), F(3))
    nodes.append(_node("x", "leaf", [], "x", x, {"basis": "declared-leaf"}))
    nodes.append(_node("xx", "multiply", ["x", "x"], "x2", _mul(x, x), {}))
    a = (F(0), F(5))
    nodes.append(_node("b1", "leaf", [], "o", a, {"basis": "bound-one"}))
    b = (F(2), F(9))
    nodes.append(_node("b2", "leaf", [], "o", b, {"basis": "bound-two"}))
    inter = (max(a[0], b[0]), min(a[1], b[1]))
    nodes.append(_node("o", "intersect", ["b1", "b2"], "o", inter, {}))
    c = F(2, 3)
    nodes.append(_node("o-scaled", "transport-scale", ["o"], "o-scaled",
                       (c * inter[0], c * inter[1]),
                       {"factor": encode_q(c), "relation": "declared-unit-conversion"}))
    root_iv = (c * inter[0], c * inter[1])
    return {"format": FORMAT, "nodes": nodes, "root": "o-scaled",
            "claim": {"observable": "o-scaled", "context": copy.deepcopy(CTX),
                      "interval": [encode_q(root_iv[0]), encode_q(root_iv[1])]}}


def checks():
    rec = make_rate_like_graph()
    assert check_general_graph(rec)
    # The 11.2 exclusion shape survives in the generic format: F^2 lower
    # bound is exactly 289/256 > 9/8.
    f2 = next(n for n in rec["nodes"] if n["id"] == "F2")
    assert decode_q(f2["interval"][0]) == F(289, 256) > F(9, 8)
    print("PASS general graph accepted: 9-node rate-shaped composition, F^2 lower bound 289/256 > 9/8")

    rec2 = make_intersect_transport_graph()
    assert check_general_graph(rec2)
    print("PASS general graph accepted: diamond reuse, intersection, transport-scale")

    # Brute-force soundness of the recomputation rules on rational grids:
    # every point of every antecedent interval lands inside the result.
    intervals = [(F(a), F(b)) for a in range(-3, 4) for b in range(a, 4)]
    cases = 0
    for a, b in product(intervals, repeat=2):
        for p, q in product(a, b):
            assert _add(a, b)[0] <= p + q <= _add(a, b)[1]
            assert _mul(a, b)[0] <= p * q <= _mul(a, b)[1]
            assert _sq(a)[0] <= p * p <= _sq(a)[1]
            if not b[0] <= 0 <= b[1]:
                assert _inv(b)[0] <= 1 / q <= _inv(b)[1]
            lo, hi = max(a[0], b[0]), min(a[1], b[1])
            if lo <= hi and a[0] <= q <= a[1]:
                assert lo <= q <= hi  # a point of both lies in the intersection
            cases += 1
    print("PASS interval endpoint cases:", cases)

    # Tamper variants: every one must be rejected.
    bad = []

    def variant(fn, base=None):
        r = copy.deepcopy(base if base is not None else rec)
        fn(r)
        bad.append(r)

    variant(lambda r: r["nodes"][2]["interval"].__setitem__(0, encode_q(F(0))))       # forged endpoint
    variant(lambda r: r["nodes"][2].__setitem__("rule", "unregistered"))             # unknown rule
    variant(lambda r: r["nodes"][2].__setitem__("deps", ["Y"]))                       # forward reference
    variant(lambda r: r["nodes"][0].__setitem__("deps", ["F2"]))                      # leaf with deps / cycle shape
    variant(lambda r: r["nodes"][1].__setitem__("id", "F"))                            # duplicate id
    variant(lambda r: r["nodes"][0].__setitem__("extra", 1))                          # extra field
    variant(lambda r: r["nodes"][0].pop("payload"))                                   # missing field
    variant(lambda r: r["nodes"][0]["payload"].__setitem__("basis", ""))              # empty leaf basis
    variant(lambda r: r["nodes"][0]["interval"].__setitem__(0, "WST1|D|Q|DEC|-0/1"))  # non-canonical wire
    variant(lambda r: r["nodes"][0]["interval"].reverse())                            # reversed bounds
    variant(lambda r: r["nodes"][3]["context"].__setitem__("order", "one-loop"))      # scope mismatch
    variant(lambda r: r.__setitem__("root", "F2"))                                    # root != claim
    variant(lambda r: r["claim"]["interval"].__setitem__(1, encode_q(F(999))))         # forged claim bound
    variant(lambda r: r["claim"].__setitem__("observable", "Z"))                      # claim observable mismatch
    variant(lambda r: r.__setitem__("format", "wst-general-graph-v0"))                # wrong format tag
    variant(lambda r: r["nodes"][6]["payload"].__setitem__("value", encode_q(F(1))))  # exact-rational lie
    variant(lambda r: r["nodes"][5].__setitem__("rule", "square"))                    # wrong rule for value
    variant(lambda r: r["nodes"].reverse())                                           # order destroyed
    # Reciprocal through zero: x = [-2, 3] straddles 0, so the rule is
    # inapplicable and any node claiming its reciprocal is rejected.
    r = make_intersect_transport_graph()
    r["nodes"].append(_node("badinv", "reciprocal", ["x"], "badinv", (F(0), F(1)), {}))
    bad.append(r)
    # Empty intersection.
    r = make_intersect_transport_graph()
    r["nodes"][2]["interval"] = [encode_q(F(6)), encode_q(F(7))]
    bad.append(r)
    # Intersect across different observables.
    r = make_intersect_transport_graph()
    r["nodes"][3]["observable"] = "other"
    bad.append(r)
    # Non-positive transport factor / missing relation.
    r = make_intersect_transport_graph()
    r["nodes"][5]["payload"]["factor"] = encode_q(F(-2, 3))
    bad.append(r)
    r = make_intersect_transport_graph()
    r["nodes"][5]["payload"]["relation"] = ""
    bad.append(r)
    # Transport with a forged (unscaled) interval.
    r = make_intersect_transport_graph()
    r["nodes"][5]["interval"] = copy.deepcopy(r["nodes"][4]["interval"])
    r["claim"]["interval"] = copy.deepcopy(r["nodes"][4]["interval"])
    bad.append(r)
    # Conflicting observable binding (external review, Rev 50): rename
    # the rate graph's root and claim from Y to F.  The arithmetic is
    # unchanged, but F is already bound to the leaf in [17/16, 4/3]
    # while the renamed root lies below 1: one name, two disjoint
    # bounds, rejected as a conflicting definition.
    r = make_rate_like_graph()
    r["nodes"][-1]["observable"] = "F"
    r["claim"]["observable"] = "F"
    assert _wire_interval(r["claim"]["interval"])[1] < F(17, 16)
    bad.append(r)
    # Two leaves binding one name to disjoint intervals (the root
    # and claim are consistent with the first leaf, so only the
    # binding discipline can reject this).
    r = {"format": FORMAT,
         "nodes": [_node("a", "leaf", [], "o", (F(0), F(1)),
                         {"basis": "bound-one"}),
                   _node("b", "leaf", [], "o", (F(2), F(3)),
                         {"basis": "bound-two"})],
         "root": "a",
         "claim": {"observable": "o", "context": copy.deepcopy(CTX),
                   "interval": [encode_q(F(0)), encode_q(F(1))]}}
    bad.append(r)

    assert all(not check_general_graph(r) for r in bad)
    print("PASS altered general-graph records rejected:", len(bad))
    print("PASS general checker:", CHECKER)


if __name__ == "__main__":
    checks()
