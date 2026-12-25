"""Bridge claim at proved strength (Tier Z5).

Implements section 11.1.7: the bridge between the witness/type layer
and physics/math problems, stated only at the strength actually
proved and mechanically checked in this package.  A bridge record
("wst-bridge-v1") names one registered claim class, its strength, and
a worked example; the checker recomputes the example exactly (rational
arithmetic) and accepts the record only if the recomputation supports
exactly that claim at exactly that strength.

Registered claim classes (each decides or flags, nothing more):
  proof-checking      -- for steps of the registered composition
                         fragment, the audit class (B/D/C/F) is
                         decidable from the step record; a derivation
                         containing an F step, an undeclared D loss,
                         or an unverified C condition is flagged at
                         the exact step index.
  transport-validity  -- transport of a type conclusion by a nonzero
                         exact scale is valid (type map bijective);
                         transport by a bare record bijection is
                         invalid (witness: x and x^2, types (1,1)
                         and (2,1), one collapsed value 0).
  collapse-detection  -- for the worked equation-pair forms, collapsed
                         equality with different zero types is flagged
                         when it changes the inferred quantity (0/0
                         limit: the limit is a function of the types).
  obstruction-fencing -- type data DECIDES NEGATIVELY that the bare
                         rho = 0 moment cannot determine the inclusive
                         rate (exact bound exceeds the bare value in
                         the narrow shifted regime).  It does not
                         compute the inclusive rate.
  composed-exclusion  -- the composed value-level evidence of section
                         11.2 decides the exclusion Y/Y_FT <= 9/8 at
                         x = 1/2 (289/256 > 9/8).  This is a value
                         claim, not a zero-type claim; the bridge
                         includes it to mark the boundary between the
                         two layers.

Registered NON-claims (a record asserting any of these as decided is
forged and rejected): the inclusive rho = 0 rate; general theorem
proving or proof search outside the registered fragment; any
asymptotic speedup; flat-germ, statistical-leaf or operator zero
types as mechanically decided.
"""
from fractions import Fraction as F
import copy

# --- exact zero-type helpers (finite types: (order, leading coeff)) --------
def tmul(a, b): return (a[0] + b[0], a[1] * b[1])
def tscale(c, a):
    if c == 0: raise ValueError("scale by zero")
    return (a[0], c * a[1])
def trecip(a): return (-a[0], 1 / a[1])

AUDIT = {  # rule -> audit class of section 11.1.4
    "leaf": "B", "reciprocal": "B", "transport-scale": "B",
    "conjunction": "B", "multiply": "D", "square": "D",
    "addition": "C", "transport-bare-bijection": "F",
    "analytic-continuation": "F", "scale-by-zero": "F",
}

def step_ok(step):
    rule, declared, loss_declared, side_verified = step
    if AUDIT.get(rule) != declared: return False
    if declared == "F": return False
    if declared == "D" and not loss_declared: return False
    if declared == "C" and not side_verified: return False
    return True

def first_bad_step(steps):
    for i, s in enumerate(steps):
        if not step_ok(s): return i
    return None

def moment_bound(d, e):
    return d**3 * (1 - 2 * d) / (48 * e)

def limit_from_types(tf, tg):
    """Limit of f/g at the point from zero types alone."""
    d = tf[0] - tg[0]
    if d > 0: return ("finite", F(0))
    if d < 0: return ("unbounded", None)
    return ("finite", tf[1] / tg[1])

CLAIMS = {
    "proof-checking": "flags",
    "transport-validity": "decides",
    "collapse-detection": "flags",
    "obstruction-fencing": "decides-negatively",
    "composed-exclusion": "decides",
}
NON_CLAIMS = {"inclusive-rho0-rate", "general-theorem-proving",
              "asymptotic-speedup", "flat-operator-mechanical"}

def q(x):  # decode an exact rational given as [num, den]
    return F(int(x[0]), int(x[1]))

def check_bridge_record(rec):
    if set(rec) != {"format", "claim", "strength", "example", "verdict"}:
        return False
    if rec["format"] != "wst-bridge-v1" or rec["verdict"] != "supported":
        return False
    claim, ex = rec["claim"], rec["example"]
    if claim in NON_CLAIMS: return False
    if CLAIMS.get(claim) != rec["strength"]: return False
    kind = ex.get("kind")
    try:
        if claim == "proof-checking" and kind == "derivation-scan":
            steps = [tuple(s) for s in ex["steps"]]
            steps = [(r, c, bool(l), bool(v)) for r, c, l, v in steps]
            return first_bad_step(steps) == ex["first_bad"]
        if claim == "transport-validity" and kind == "transport":
            src = (int(ex["source_type"][0]), q(ex["source_type"][1]))
            if ex["method"] == "scale":
                got = tscale(q(ex["factor"]), src)
                tgt = (int(ex["target_type"][0]), q(ex["target_type"][1]))
                return got == tgt and ex["valid"] is True
            if ex["method"] == "bare-bijection":
                tgt = (int(ex["target_type"][0]), q(ex["target_type"][1]))
                return src != tgt and ex["valid"] is False
            return False
        if claim == "collapse-detection" and kind == "zero-zero-limit":
            tf = (int(ex["f_type"][0]), q(ex["f_type"][1]))
            tg = (int(ex["g_type"][0]), q(ex["g_type"][1]))
            kind_lim, val = limit_from_types(tf, tg)
            claimed = ex["naive_limit"]
            actual = None if val is None else [val.numerator, val.denominator]
            return (kind_lim == ex["limit_kind"] and actual == ex["actual_limit"]
                    and ex["flagged"] == (actual != claimed or kind_lim != "finite"))
        if claim == "obstruction-fencing" and kind == "moment-bound":
            d, e = q(ex["d"]), q(ex["e"])
            if not (0 < e <= d / 2 and 0 < d < F(1, 2)): return False
            return moment_bound(d, e) == q(ex["bound"]) and q(ex["bound"]) > F(1, 6) \
                and ex["inclusive_rate_decided"] is False
        if claim == "composed-exclusion" and kind == "rate-exclusion":
            lo = F(17, 16) ** 2
            return lo == q(ex["lower"]) and lo > F(9, 8) and ex["excluded"] is True
    except Exception:
        return False
    return False

def honest_records():
    return [
        {"format": "wst-bridge-v1", "claim": "proof-checking", "strength": "flags",
         "example": {"kind": "derivation-scan",
                     "steps": [["multiply", "D", True, False],
                               ["reciprocal", "B", False, False],
                               ["addition", "C", False, False]],
                     "first_bad": 2}, "verdict": "supported"},
        {"format": "wst-bridge-v1", "claim": "transport-validity", "strength": "decides",
         "example": {"kind": "transport", "method": "scale", "factor": [2, 1],
                     "source_type": [1, [3, 1]], "target_type": [1, [6, 1]],
                     "valid": True}, "verdict": "supported"},
        {"format": "wst-bridge-v1", "claim": "transport-validity", "strength": "decides",
         "example": {"kind": "transport", "method": "bare-bijection",
                     "source_type": [1, [1, 1]], "target_type": [2, [1, 1]],
                     "valid": False}, "verdict": "supported"},
        {"format": "wst-bridge-v1", "claim": "collapse-detection", "strength": "flags",
         "example": {"kind": "zero-zero-limit", "f_type": [1, [2, 1]],
                     "g_type": [1, [1, 1]], "naive_limit": [1, 1],
                     "limit_kind": "finite", "actual_limit": [2, 1],
                     "flagged": True}, "verdict": "supported"},
        {"format": "wst-bridge-v1", "claim": "obstruction-fencing",
         "strength": "decides-negatively",
         "example": {"kind": "moment-bound", "d": [1, 10], "e": [1, 100000],
                     "bound": [5, 3], "inclusive_rate_decided": False},
         "verdict": "supported"},
        {"format": "wst-bridge-v1", "claim": "composed-exclusion", "strength": "decides",
         "example": {"kind": "rate-exclusion", "lower": [289, 256],
                     "excluded": True}, "verdict": "supported"},
    ]

def main():
    n = 0
    # Worked examples recomputed directly.
    assert first_bad_step([("multiply", "D", True, False),
                           ("reciprocal", "B", False, False)]) is None; n += 1
    assert tscale(F(2), (1, F(3))) == (1, F(6)); n += 1
    assert tmul((1, F(2)), (2, F(3))) == (3, F(6)); n += 1
    assert trecip(trecip((2, F(3)))) == (2, F(3)); n += 1
    assert limit_from_types((1, F(2)), (1, F(1))) == ("finite", F(2)); n += 1
    assert limit_from_types((1, F(1)), (2, F(1)))[0] == "unbounded"; n += 1
    assert moment_bound(F(1, 10), F(1, 100000)) == F(5, 3) > F(1, 6); n += 1
    assert F(17, 16) ** 2 == F(289, 256) > F(9, 8); n += 1
    recs = honest_records()
    for r in recs:
        assert check_bridge_record(r), r["claim"]; n += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["example"]["first_bad"] = None; forged.append(r)
    r = copy.deepcopy(recs[1]); r["example"]["valid"] = False; forged.append(r)
    r = copy.deepcopy(recs[3]); r["example"]["actual_limit"] = [1, 1]; forged.append(r)
    r = copy.deepcopy(recs[4]); r["example"]["inclusive_rate_decided"] = True; forged.append(r)
    r = copy.deepcopy(recs[4]); r["claim"] = "inclusive-rho0-rate"; r["strength"] = "decides"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["strength"] = "decides"; forged.append(r)
    r = copy.deepcopy(recs[5]); r["example"]["lower"] = [9, 8]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[2]); r["claim"] = "asymptotic-speedup"; forged.append(r)
    for r in forged:
        assert not check_bridge_record(r); n += 1
    print(f"BRIDGE_OK checks={n} claims={len(CLAIMS)} nonclaims={len(NON_CLAIMS)} "
          f"records={len(recs)} forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh: fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_bridge: {n} exact checks passed; {len(recs)} honest bridge "
                 f"records accepted, {len(forged)} forged/overclaim records rejected.\n")

if __name__ == "__main__":
    main()
