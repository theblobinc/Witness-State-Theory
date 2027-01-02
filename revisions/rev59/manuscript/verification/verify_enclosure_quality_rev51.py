"""S51.3 (Rev 51): Prop. 11.3b enclosure quality.

Section 11.3.20.  The external (Meta AI) spot check of the released
Rev 50 claimed Prop. 11.3b's worked enclosure
I(1/10, 1/1000000) in [50/3, 1000540], value ~473.98, is exact but
~2,000x loose, with the delta choice unjustified.  This suite first
VERIFIES that claim against the current tree (it is correct), then
checks the tightening of Section 11.3.20:

  (i) DIAGNOSIS.  The text's worked upper bounds are reproduced
  exactly from Prop. 11.3b's bound U(d,e,delta) =
  pi (d+delta)^3/(6e) + 1/delta^2 (pi enclosed above by 355/113)
  at the text's implicit deltas (1/1000, 1/100, 1/1000): the
  ceilings are exactly the printed integers 1000540, 10093,
  1014280, and at those deltas the 1/delta^2 term contributes
  >98% of the bound -- the looseness is the delta choice, not
  the proposition.

  (ii) NUMERATOR SHARPENING.  On any window with d+delta <= 3 the
  numerator y^3 e^{-y} is increasing (log-derivative 3/y - 1 > 0),
  so its window maximum is the endpoint value
  (d+delta)^3 e^{-(d+delta)}, and e^{-x} < 1/(1+x) for x > 0
  (from e^x > 1 + x).  Hence the sharpened bound
  U2(d,e,delta) = pi (d+delta)^3 / (6e (1+d+delta)) + 1/delta^2
  is a valid upper bound whenever d+delta <= 3.

  (iii) OPTIMIZED DELTA.  For each worked case delta is chosen
  from the admissible rationals to (near-)minimize U2: the
  chosen delta is within 3% of the minimum of U2 over the
  grid {k/1000 : 0 < k/1000 <= d/2}.  The tightened enclosures
  (exact rationals) contain the 50-digit values, and every
  upper/value ratio is < 5 (previously 2111x, 158x, 97x).

  (iv) RECORD DISCIPLINE for "wst-enclosure-quality-rev51-v1":
  a record may assert the tightened enclosures only with the
  diagnosis and the sharpening both marked, the exact tightened
  upper endpoints, and no rate for the circle spectrum.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in
this suite under the declared code-layer exemption.
"""
import copy
from fractions import Fraction as F

import mpmath as mp

mp.mp.dps = 50

PI_HI = F(355, 113)
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


def U(d, e, delta):
    return PI_HI * (d + delta) ** 3 / (6 * e) + 1 / delta ** 2


def U2(d, e, delta):
    return PI_HI * (d + delta) ** 3 / (6 * e) / (1 + d + delta) \
        + 1 / delta ** 2


def lower_bound(d, e):
    return d ** 3 * (1 - 2 * d) / (48 * e)


def I_numeric(d, e):
    f = lambda y: y ** 3 * mp.e ** (-y) / ((y - d) ** 2 + e ** 2) / 6
    return mp.quad(f, [0, d, mp.inf])


def ceil_frac(x):
    return -(-x.numerator // x.denominator)


# (d, e, text delta, printed ceiling, chosen delta, tightened upper)
CASES = [
    (F(1, 10), F(1, 1000000), F(1, 1000), 1000540, F(1, 25),
     F(36429875, 19323)),
    (F(1, 4), F(1, 10000), F(1, 100), 10093, F(1, 10),
     F(4874725, 18306)),
    (F(3, 10), F(1, 1000000), F(1, 1000), 1014280, F(1, 50),
     F(173375500, 11187)),
]

for d, e, dold, printed, dnew, ub_new in CASES:
    check(0 < d <= F(1, 2) and 0 < e <= d / 2, "case regime")
    check(0 < dold <= d / 2 and 0 < dnew <= d / 2, "delta regime")
    val = I_numeric(mp.mpf(d.numerator) / d.denominator,
                    mp.mpf(e.numerator) / e.denominator)
    lb = lower_bound(d, e)
    # (i) diagnosis: the printed ceiling is reproduced exactly,
    # and the 1/delta^2 term dominates it at the text's delta
    u_old = U(d, e, dold)
    check(ceil_frac(u_old) == printed, "printed ceiling reproduced")
    check(1 / dold ** 2 > F(98, 100) * u_old,
          "outside term >98% of the old bound")
    check(mp.mpf(lb.numerator) / lb.denominator < val
          < mp.mpf(u_old.numerator) / u_old.denominator,
          "value inside the old (loose) enclosure")
    # (ii) the sharpened bound is valid and equals the recorded one
    check(d + dnew <= 3, "numerator monotonicity range")
    check(U2(d, e, dnew) == ub_new, "tightened upper exact")
    check(ub_new < u_old, "tightened bound improves the old")
    check(mp.mpf(lb.numerator) / lb.denominator < val
          < mp.mpf(ub_new.numerator) / ub_new.denominator,
          "value inside the tightened enclosure")
    ratio = mp.mpf(ub_new.numerator) / ub_new.denominator / val
    check(ratio < 5, "upper/value ratio below 5")
    # (iii) chosen delta within 3% of the grid minimum of U2
    grid_min = min(U2(d, e, F(k, 1000))
                   for k in range(1, int(d * 500) + 1))
    check(ub_new <= F(103, 100) * grid_min,
          "chosen delta within 3% of grid optimum")
    print(f"I({d}, {e}): old ub {float(u_old):.6g} -> "
          f"new ub {float(ub_new):.6g}, value {mp.nstr(val, 10)}, "
          f"ratio {mp.nstr(ratio, 6)}")

# (ii) the two analytic ingredients, checked on exact grids:
# e^{-x} < 1/(1+x) for x > 0, and y^3 e^{-y} increasing on (0, 3]
for k in range(1, 61):
    x = mp.mpf(k) / 20
    check(mp.e ** (-x) < 1 / (1 + x), "exp reciprocal bound")
for k in range(1, 60):
    y0, y1 = mp.mpf(k) / 20, mp.mpf(k + 1) / 20
    check(y0 ** 3 * mp.e ** (-y0) < y1 ** 3 * mp.e ** (-y1),
          "numerator increasing on (0, 3]")

# --- records -------------------------------------------------------------
DATA_FIELDS = ["diagnosis_text_delta_dominates",
               "numerator_endpoint_sharpening",
               "delta_optimized_within_3pct"]


def honest_record():
    return {
        "format": "wst-enclosure-quality-rev51-v1",
        "status": "enclosure-tightened",
        "scope": "registered-one-pole-model",
        "checks": list(DATA_FIELDS),
        "tightened_uppers": ["36429875/19323", "4874725/18306",
                             "173375500/11187"],
        "spectrum_rate_computed": False,
    }


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    if set(rec) != {"format", "status", "scope", "checks",
                    "tightened_uppers", "spectrum_rate_computed"}:
        return False
    if rec["format"] != "wst-enclosure-quality-rev51-v1":
        return False
    if rec["status"] != "enclosure-tightened":
        return False
    if rec["scope"] != "registered-one-pole-model":
        return False
    if rec["checks"] != DATA_FIELDS:
        return False
    if rec["tightened_uppers"] != ["36429875/19323", "4874725/18306",
                                   "173375500/11187"]:
        return False
    return rec["spectrum_rate_computed"] is False


for _ in range(4):
    check(check_record(honest_record()), "honest record accepted")

forged = []
r = honest_record(); r["scope"] = "circle-theory-spectrum"; forged.append(r)
r = honest_record(); r["status"] = "enclosure-exact"; forged.append(r)
r = honest_record(); r["checks"] = DATA_FIELDS[:2]; forged.append(r)
r = honest_record(); r["tightened_uppers"] = ["1000540", "10093", "1014280"]; forged.append(r)
r = honest_record(); r["spectrum_rate_computed"] = True; forged.append(r)
r = honest_record(); r["extra"] = "x"; forged.append(r)
r = honest_record(); del r["checks"]; forged.append(r)
r = honest_record(); r["tightened_uppers"] = ["1", "1", "1"]; forged.append(r)
r = honest_record(); r["format"] = "wst-rate-model-v1"; forged.append(r)
for rec in forged:
    check(not check_record(rec), "forged record rejected")

print(f"ALL CHECKS PASSED ({CHECKS} checks)")
