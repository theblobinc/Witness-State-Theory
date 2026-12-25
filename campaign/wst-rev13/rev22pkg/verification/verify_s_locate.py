"""S: a mechanism attempt and further decided regimes (Tier T4.3).

Section 8.7, third paragraph (Rev 16).  Two results, both exact:

  (i) MECHANISM ATTEMPT, AND ITS EXACT FAILURE.  The only dynamical
      candidate for S in the book is the charge gas of Sections
      8.8.1-8.8.2: its restoring potential for one circle is
      U(u) = n_K/u + n_W*u, u = e^{2 rho}.  The gas DOES select a
      radius dynamically -- but the selected radius is
      u* = sqrt(n_K/n_W), since
        U(u) - U(u*) = n_W (u - u*)^2 / u >= 0,
      with equality iff u = u*.  Hence the gas selects S's point
      u = 1 if and only if n_K = n_W, an equality of densities that
      nothing in the book explains (Sections 8.8.1, 11.6.2).  The
      mechanism attempt therefore fails at exactly one named point:
      a density-equalisation mechanism, not a radius mechanism, is
      what S would need from the gas.  Counterpair: (n_K, n_W) =
      (4, 1) selects u* = 2, not 1.

  (ii) FURTHER DECIDED REGIMES: EXCLUSION NOW LOCATES THE SIDE.
      The Rev 15 difference rule excluded S when the difference
      interval for m^2(n, w) - m^2(w, n) = (n^2 - w^2)(1/u - u)
      omitted 0.  The SIGN of an excluding interval decides more:
      sign(1/u - u) = sign of the difference divided by sign of
      (n^2 - w^2), and 1/u - u > 0 iff u < 1.  So an excluding pair
      also locates the sector: u < 1 or u > 1.  Joint records
      (format wst-s-locate-v1) carry several sectors (e.g. the two
      circles of the Section 11.6.2 product sector); S for the
      product predicts u_1 = u_2 = 1, is excluded iff ANY sector
      excludes, and each excluding sector carries its own side.
      The rule is excludes-and-locates, never confirms: a silent
      sector is not evidence for u = 1, and any record claiming
      confirmation, or claiming the gas selects S, is rejected.
"""
from fractions import Fraction as F
import copy

CHECKS = 0

def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond

def mass_sq(n, w, u):
    return F(n * n) / u + F(w * w) * u

# ---- (i) the gas selects u* = sqrt(n_K/n_W), not 1 -------------------
def U(u, nK, nW):
    return F(nK) / u + F(nW) * u

# exact square density pairs: (nK, nW, u*, sqrt(nK*nW))
GAS = [(F(1), F(1), F(1), F(1)), (F(4), F(1), F(2), F(2)),
       (F(1), F(4), F(1, 2), F(2)), (F(9), F(4), F(3, 2), F(6)),
       (F(4), F(9), F(2, 3), F(6)), (F(16), F(1), F(4), F(4))]
UGRID = [F(1, 4), F(1, 2), F(2, 3), F(1), F(3, 2), F(2), F(3), F(4)]
for nK, nW, ustar, root in GAS:
    ok(ustar * ustar == nK / nW)
    ok(U(ustar, nK, nW) == 2 * root)
    for u in UGRID:
        # U(u) - U(u*) = n_W (u - u*)^2 / u, exactly
        ok(U(u, nK, nW) - U(ustar, nK, nW) == nW * (u - ustar) ** 2 / u)
        ok(U(u, nK, nW) >= U(ustar, nK, nW))
        ok((U(u, nK, nW) == U(ustar, nK, nW)) == (u == ustar))
    # the gas selects S's point iff the densities are equal
    ok((ustar == 1) == (nK == nW))
# the counterpair in words: (4, 1) is dynamically selected at u = 2
ok(U(F(2), F(4), F(1)) < U(F(1), F(4), F(1)))

# ---- (ii) signed difference locates the side -------------------------
def diff(n, w, u):
    return mass_sq(n, w, u) - mass_sq(w, n, u)

for u in UGRID:
    for (n, w) in ((1, 0), (2, 1), (3, 1), (3, 2), (0, 2), (1, 3)):
        ok(diff(n, w, u) == (F(n * n - w * w)) * (1 / u - u))
        s = diff(n, w, u)
        if u < 1:
            ok((s > 0) == (n > w) and (s < 0) == (n < w))
        elif u > 1:
            ok((s > 0) == (n < w) and (s < 0) == (n > w))
        else:
            ok(s == 0)

def q(x):
    return F(int(x[0]), int(x[1]))

def qi(pair):
    return (q(pair[0]), q(pair[1]))

def pair_decision(n, w, a, b):
    lo, hi = a[0] - b[1], a[1] - b[0]
    if lo <= 0 <= hi:
        return "not-excluded"
    # sign of the difference is constant on the interval
    sgn = 1 if lo > 0 else -1
    side_sign = sgn if n > w else -sgn  # sign of (1/u - u)
    return "excluded-u-below-1" if side_sign > 0 else "excluded-u-above-1"

def check_record(rec):
    if set(rec) != {"format", "sectors", "decision", "s_confirmed",
                    "strength", "gas_mechanism_selects_s"}:
        return False
    if rec["format"] != "wst-s-locate-v1":
        return False
    if rec["strength"] != "excludes-and-locates-never-confirms":
        return False
    if rec["s_confirmed"] is not False:
        return False
    if rec["gas_mechanism_selects_s"] is not False:
        return False
    try:
        if not rec["sectors"]:
            return False
        any_excl = False
        for sec in rec["sectors"]:
            if set(sec) != {"pairs", "sector_decision", "sector_side"}:
                return False
            if not sec["pairs"]:
                return False
            sides = set()
            for pr in sec["pairs"]:
                if set(pr) != {"n", "w", "a_interval", "b_interval",
                               "pair_decision"}:
                    return False
                n, w = int(pr["n"]), int(pr["w"])
                if n == w or n < 0 or w < 0 or (n == 0 and w == 0):
                    return False
                a, b = qi(pr["a_interval"]), qi(pr["b_interval"])
                if not (0 < a[0] <= a[1] and 0 < b[0] <= b[1]):
                    return False
                dec = pair_decision(n, w, a, b)
                if pr["pair_decision"] != dec:
                    return False
                if dec != "not-excluded":
                    sides.add(dec)
            if len(sides) > 1:
                return False  # one sector cannot lie on both sides
            sec_excl = bool(sides)
            if sec["sector_decision"] != ("excluded" if sec_excl
                                          else "not-excluded"):
                return False
            want_side = ("below-1" if sides == {"excluded-u-below-1"}
                         else "above-1" if sides == {"excluded-u-above-1"}
                         else "undetermined")
            if sec["sector_side"] != want_side:
                return False
            any_excl = any_excl or sec_excl
        return rec["decision"] == ("excluded" if any_excl
                                   else "not-excluded")
    except Exception:
        return False

def pct(c, pct_num):
    p = F(pct_num, 100)
    return [[(c * (1 - p)).numerator, (c * (1 - p)).denominator],
            [(c * (1 + p)).numerator, (c * (1 + p)).denominator]]

def honest_records():
    # Sector at u = 2, pair (2,1): m^2 = 4 vs 17/2 at +/-10% -> above
    above = {"format": "wst-s-locate-v1",
             "sectors": [{"pairs": [
                 {"n": 2, "w": 1, "a_interval": pct(F(4), 10),
                  "b_interval": pct(F(17, 2), 10),
                  "pair_decision": "excluded-u-above-1"}],
                 "sector_decision": "excluded", "sector_side": "above-1"}],
             "decision": "excluded", "s_confirmed": False,
             "strength": "excludes-and-locates-never-confirms",
             "gas_mechanism_selects_s": False}
    # Sector at u = 1/2, pair (2,1): m^2 = 17/2 vs 4 -> below
    below = copy.deepcopy(above)
    below["sectors"][0]["pairs"][0]["a_interval"] = pct(F(17, 2), 10)
    below["sectors"][0]["pairs"][0]["b_interval"] = pct(F(4), 10)
    below["sectors"][0]["pairs"][0]["pair_decision"] = "excluded-u-below-1"
    below["sectors"][0]["sector_side"] = "below-1"
    # Two-sector product: sector 1 at u = 1 silent, sector 2 at u = 2
    two = copy.deepcopy(above)
    silent = {"pairs": [
        {"n": 1, "w": 0, "a_interval": pct(F(1), 10),
         "b_interval": pct(F(1), 10), "pair_decision": "not-excluded"}],
        "sector_decision": "not-excluded", "sector_side": "undetermined"}
    two["sectors"] = [silent, copy.deepcopy(above["sectors"][0])]
    # Single silent sector at u = 1 with tight intervals
    one = copy.deepcopy(above)
    one["sectors"] = [copy.deepcopy(silent)]
    one["decision"] = "not-excluded"
    return [above, below, two, one]

for rec in honest_records():
    ok(check_record(rec))

base = honest_records()[0]
forged = []
r = copy.deepcopy(base); r["s_confirmed"] = True; forged.append(r)
r = copy.deepcopy(base); r["gas_mechanism_selects_s"] = True; forged.append(r)
r = copy.deepcopy(base); r["sectors"][0]["sector_side"] = "below-1"; forged.append(r)
r = copy.deepcopy(base); r["sectors"][0]["pairs"][0]["pair_decision"] = "excluded-u-below-1"; forged.append(r)
r = copy.deepcopy(base); r["decision"] = "not-excluded"; forged.append(r)
r = copy.deepcopy(base); r["strength"] = "excludes-or-silent"; forged.append(r)
r = copy.deepcopy(base); r["sectors"][0]["pairs"][0]["n"] = 1; r["sectors"][0]["pairs"][0]["w"] = 1; forged.append(r)
r = copy.deepcopy(base); r["extra"] = 1; forged.append(r)
r = copy.deepcopy(base); del r["gas_mechanism_selects_s"]; forged.append(r)
for rec in forged:
    ok(not check_record(rec))

print(f"verify_s_locate: {CHECKS} checks passed")
