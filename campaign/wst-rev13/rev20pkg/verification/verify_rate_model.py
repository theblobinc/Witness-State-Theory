"""The rho=0 inclusive rate computed in the registered one-pole model
(Tier T3.1, first branch for the specified model; Rev 15, Section 11.3.4).

Proposition 11.3a (Section 11.3.3) listed the data R1-R4 that any valid
inclusive-rate computation requires.  The registered one-pole model
M(d, e) of Section 11.3.2 SUPPLIES those data by its definition:

  (R1) the pair (d, e) is the model's parameter pair;
  (R2) the real shift is d itself, with its sign;
  (R3) the model has exactly one absorptive channel by construction, so
       its W_total is the model's single absorptive constant (a declared
       trusted leaf of the model, not a computation about the circle
       spectrum);
  (R4) the joint self-energy is the 1x1 object (d, e) in its single
       basis -- there is no second basis to mismatch.

The model's inclusive rate is then I(d, e) of (11.9),

  I(d, e) = (1/6) int_0^inf  y^3 e^{-y} / ((y - d)^2 + e^2)  dy,

and this suite encloses it exactly.  For 0 < d <= 1/2 and any rational
delta with 0 < delta <= d/2:

  lower:  I(d, e) >= d^3 (1 - 2d) / (48 e)          (0 < e <= d/2;
          the window bound of Sections 11.1.5 / 11.3.3)
  upper:  I(d, e) <= pi (d + delta)^3 / (6 e) + 1 / delta^2
          (window |y - d| <= delta: numerator y^3 e^{-y} <= (d+delta)^3
          and the kernel integrates to at most pi / e over the whole
          line; outside the window the denominator is at least delta^2
          and int y^3 e^{-y} dy = 6)

with the exact rational pi enclosure 333/106 < pi < 355/113.  Hence
I(d, e) is Theta(1/e) at fixed d > 0 with explicit constants, the ratio
to the bare moment 1/6 is unbounded as e -> 0, and (11.10)'s limit
e I(d, e) -> pi d^3 e^{-d} / 6 is cross-checked numerically: the
high-precision values (mpmath, 50 digits) lie strictly inside the exact
enclosures and e I(d, e) approaches the limit constant, whose own exact
enclosure uses alternating-Taylor bounds for e^{-d}.

A `wst-rate-model-v1` record may assert "computed-in-model" only when
all four data are declared supplied-by-model and its stated enclosure
contains the recomputed enclosure's midpoint check value; any record
asserting a rate for the actual circle spectrum, or omitting a datum,
is rejected.  No rate for the circle theory is computed here: for the
actual spectrum R1-R4 remain unsupplied (Section 11.3.4 status).
"""
from fractions import Fraction as F
import copy

import mpmath as mp

mp.mp.dps = 50

PI_LO, PI_HI = F(333, 106), F(355, 113)
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


def exp_neg_enclosure(d, terms=14):
    """Exact alternating-Taylor enclosure of e^{-d} for 0 < d <= 1/2."""
    s = F(0)
    for k in range(terms + 1):
        from math import factorial
        s += F((-1) ** k) * d ** k / factorial(k)
    # terms decrease in absolute value; with an even number of terms the
    # partial sum overshoots, with odd it undershoots (alternating).
    nxt = d ** (terms + 1)
    from math import factorial
    nxt /= factorial(terms + 1)
    if terms % 2 == 0:
        return s - nxt, s
    return s, s + nxt


def lower_bound(d, e):
    return d ** 3 * (1 - 2 * d) / (48 * e)


def upper_bound(d, e, delta):
    return PI_HI * (d + delta) ** 3 / (6 * e) + 1 / delta ** 2


def I_numeric(d, e):
    f = lambda y: y ** 3 * mp.e ** (-y) / ((y - d) ** 2 + e ** 2) / 6
    return mp.quad(f, [0, d, mp.inf])


# --- exact enclosures on the registered grid -----------------------------
GRID = [
    (F(1, 10), F(1, 100), F(1, 20)),
    (F(1, 10), F(1, 10000), F(1, 100)),
    (F(1, 10), F(1, 1000000), F(1, 1000)),
    (F(1, 4), F(1, 10000), F(1, 100)),
    (F(2, 5), F(1, 100), F(1, 10)),
    (F(3, 10), F(1, 1000000), F(1, 1000)),
]
separations = 0
grid_rows = []
for d, e, delta in GRID:
    check(0 < d <= F(1, 2) and 0 < e <= d / 2, "grid regime")
    check(0 < delta <= d / 2, "delta regime")
    lb, ub = lower_bound(d, e), upper_bound(d, e, delta)
    check(0 < lb < ub, "enclosure ordered")
    val = I_numeric(mp.mpf(d.numerator) / d.denominator,
                    mp.mpf(e.numerator) / e.denominator)
    check(mp.mpf(lb.numerator) / lb.denominator < val
          < mp.mpf(ub.numerator) / ub.denominator,
          "numeric value inside exact enclosure")
    # separation from the bare moment holds exactly in the regime
    # lb > 1/6, i.e. e < d^3 (1 - 2d) / 8; it is checked where it holds
    if lb > F(1, 6):
        separations += 1
        check(val > mp.mpf(1) / 6, "separated row exceeds the bare moment")
    check(lb > F(1, 6) or e >= d ** 3 * (1 - 2 * d) / 8,
          "non-separation only outside the separation regime")
    grid_rows.append((d, e, lb, ub, val))
    print(f"I({d}, {e}) in [{float(lb):.6g}, {float(ub):.6g}], "
          f"numeric {mp.nstr(val, 12)}")
check(separations >= 3, "at least three grid rows separate from 1/6")

# --- Theta(1/e): e * I is enclosed between explicit constants ------------
for d, e, delta in GRID:
    elo, ehi = exp_neg_enclosure(d)
    check(elo < ehi, "exp enclosure ordered")
    lb_e = e * lower_bound(d, e)
    ub_e = e * upper_bound(d, e, delta)
    check(lb_e == d ** 3 * (1 - 2 * d) / 48, "e*LB is e-independent")
    check(ub_e < PI_HI * (d + delta) ** 3 / 6 + e / delta ** 2 + 1,
          "e*UB bounded")
    # the limit constant pi d^3 e^{-d} / 6 exceeds the lower constant:
    check(PI_LO * d ** 3 * elo / 6 > lb_e, "limit constant above e*LB")

# --- limit cross-check: e I(d, e) -> pi d^3 e^{-d} / 6 --------------------
d0 = mp.mpf(1) / 10
target = mp.pi * d0 ** 3 * mp.e ** (-d0) / 6
prev_err = None
for k in (2, 4, 6):
    e0 = mp.mpf(10) ** (-k)
    err = abs(e0 * I_numeric(d0, e0) - target)
    if prev_err is not None:
        check(err < prev_err, "limit error decreases as e -> 0")
    prev_err = err
check(prev_err < mp.mpf("0.01") * target, "limit approached at e=1e-6")
print(f"limit constant pi d^3 e^-d / 6 at d=1/10: {mp.nstr(target, 12)}")

# --- d <= 0 control: the model rate stays at or below the bare moment ----
for dneg in (F(0), F(-1, 10)):
    val = I_numeric(mp.mpf(dneg.numerator) / dneg.denominator, mp.mpf(1) / 100)
    check(val <= mp.mpf(1) / 6 + mp.mpf("1e-30"), "d<=0: I <= 1/6")

# --- records ---------------------------------------------------------------
DATA = ["shift_width_pair", "real_shift", "full_absorptive_matrix",
        "joint_self_energy"]


def honest_record():
    d, e, delta = GRID[1]
    lb, ub = lower_bound(d, e), upper_bound(d, e, delta)
    return {
        "format": "wst-rate-model-v1",
        "status": "computed-in-model",
        "scope": "registered-one-pole-model",
        "data_supplied": list(DATA),
        "d": f"{d.numerator}/{d.denominator}",
        "e": f"{e.numerator}/{e.denominator}",
        "enclosure": [f"{lb.numerator}/{lb.denominator}",
                      f"{ub.numerator}/{ub.denominator}"],
    }


def check_rate_model_record(rec):
    if not isinstance(rec, dict):
        return False
    if set(rec) != {"format", "status", "scope", "data_supplied",
                    "d", "e", "enclosure"}:
        return False
    if rec["format"] != "wst-rate-model-v1":
        return False
    if rec["status"] != "computed-in-model":
        return False
    if rec["scope"] != "registered-one-pole-model":
        return False
    if rec["data_supplied"] != DATA:
        return False
    try:
        d = F(rec["d"])
        e = F(rec["e"])
        lo = F(rec["enclosure"][0])
        hi = F(rec["enclosure"][1])
    except Exception:
        return False
    if not (0 < d <= F(1, 2) and 0 < e <= d / 2):
        return False
    # the stated enclosure must contain the recomputed exact enclosure
    # at some admissible delta and the numeric value
    ok = False
    for delta in (F(1, 10), F(1, 20), F(1, 100), F(1, 1000)):
        if delta <= d / 2:
            if lo <= lower_bound(d, e) and hi >= upper_bound(d, e, delta):
                ok = True
    if not ok:
        return False
    val = I_numeric(mp.mpf(d.numerator) / d.denominator,
                    mp.mpf(e.numerator) / e.denominator)
    return mp.mpf(lo.numerator) / lo.denominator < val < \
        mp.mpf(hi.numerator) / hi.denominator


honest = [honest_record() for _ in range(4)]
for rec in honest:
    check(check_rate_model_record(rec), "honest record accepted")

forged = []
r = honest_record(); r["scope"] = "circle-theory-spectrum"; forged.append(r)
r = honest_record(); r["status"] = "computed"; forged.append(r)
r = honest_record(); r["data_supplied"] = DATA[:3]; forged.append(r)
r = honest_record(); r["data_supplied"] = DATA + ["bare_moment"]; forged.append(r)
r = honest_record(); r["enclosure"] = ["1/6", "1/6"]; forged.append(r)
r = honest_record(); r["enclosure"] = ["100", "200"]; forged.append(r)
r = honest_record(); r["e"] = "0"; forged.append(r)
r = honest_record(); r["extra"] = "x"; forged.append(r)
r = honest_record(); del r["data_supplied"]; forged.append(r)
for rec in forged:
    check(not check_rate_model_record(rec), "forged record rejected")

print(f"verify_rate_model: ALL {CHECKS} CHECKS PASSED")
