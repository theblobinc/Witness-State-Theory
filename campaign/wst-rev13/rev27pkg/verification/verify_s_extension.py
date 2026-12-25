"""Extension of the S decision rule to more regimes (Tier T3.2 / Rev 15).

The Rev 14 rule (verify_s_consequence.py, format wst-s-measurement-v1)
decides S only from the two unit probes (1,0) and (0,1).  This suite
registers the general probe-pair rule and the joint rule:

  * For any (n, w) with n != w, S (u = 1) predicts
    m^2(n, w) = m^2(w, n), since
    m^2(n, w) - m^2(w, n) = (n^2 - w^2)(1/u - u),
    which vanishes for all pairs iff u = 1.
    Given exact rational intervals for the two squared masses, form
    the difference interval [a_lo - b_hi, a_hi - b_lo]; S is EXCLUDED
    for that pair iff that interval does not contain 0.
  * A joint record (format wst-s-extension-v1) carries several probe
    pairs; S is excluded iff ANY pair excludes (union rule).  The
    joint rule decides sectors the unit-probe rule cannot: the worked
    record below has unit probes measured only coarsely (silent)
    while the (2,1)/(1,2) pair, measured more precisely, excludes.
  * Precision threshold for the unit probes: with central ratio r and
    symmetric relative precision p (0 <= p < 1), the ratio interval is
    [r(1-p)/(1+p), r(1+p)/(1-p)], so exclusion holds iff
    r > (1+p)/(1-p) or r < (1-p)/(1+p) -- checked exactly.

The rule remains excludes-or-silent, never confirms: any record
claiming confirmation of S is rejected.  No mechanism for S is
claimed; this is the extension branch of T3.2.
"""
from fractions import Fraction as F
import copy


def mass_sq(n, w, u):
    return F(n * n) / u + F(w * w) * u


def diff_interval(a, b):
    return (a[0] - b[1], a[1] - b[0])


def q(x):
    return F(int(x[0]), int(x[1]))


def qi(pair):
    lo, hi = q(pair[0]), q(pair[1])
    return (lo, hi)


def pair_excluded(a, b):
    lo, hi = diff_interval(a, b)
    return lo > 0 or hi < 0


def check_record(rec):
    if set(rec) != {"format", "pairs", "decision", "s_confirmed", "strength"}:
        return False
    if rec["format"] != "wst-s-extension-v1":
        return False
    if rec["strength"] != "excludes-or-silent":
        return False
    if rec["s_confirmed"] is not False:
        return False
    try:
        if not rec["pairs"]:
            return False
        any_excl = False
        for pr in rec["pairs"]:
            if set(pr) != {"n", "w", "a_interval", "b_interval", "pair_decision"}:
                return False
            n, w = int(pr["n"]), int(pr["w"])
            if n == w or n < 0 or w < 0 or (n == 0 and w == 0):
                return False
            a, b = qi(pr["a_interval"]), qi(pr["b_interval"])
            if not (0 < a[0] <= a[1] and 0 < b[0] <= b[1]):
                return False
            excl = pair_excluded(a, b)
            if pr["pair_decision"] != ("excluded" if excl else "not-excluded"):
                return False
            any_excl = any_excl or excl
        return rec["decision"] == ("excluded" if any_excl else "not-excluded")
    except Exception:
        return False


def pct_interval(c, pct_num, pct_den=100):
    """Exact interval for centre c at +/- pct_num/pct_den relative."""
    p = F(pct_num, pct_den)
    return [[ (c*(1-p)).numerator, (c*(1-p)).denominator ],
            [ (c*(1+p)).numerator, (c*(1+p)).denominator ]]


def honest_records():
    # Worked joint record: u = 2 sector.
    # Unit probes: m^2(1,0)=1/2, m^2(0,1)=2, measured coarsely at
    # +/-60%: a in [1/5, 4/5], b in [4/5, 16/5]; difference interval
    # [1/5-16/5, 4/5-4/5] = [-3, 0] contains 0 -> silent.
    # Pair (2,1)/(1,2): m^2(2,1)=4, m^2(1,2)=17/2, measured at
    # +/-10%: difference interval excludes 0 -> excluded.
    joint = {
        "format": "wst-s-extension-v1",
        "pairs": [
            {"n": 1, "w": 0,
             "a_interval": [[1, 5], [4, 5]], "b_interval": [[4, 5], [16, 5]],
             "pair_decision": "not-excluded"},
            {"n": 2, "w": 1,
             "a_interval": pct_interval(F(4), 10),
             "b_interval": pct_interval(F(17, 2), 10),
             "pair_decision": "excluded"},
        ],
        "decision": "excluded", "s_confirmed": False,
        "strength": "excludes-or-silent"}
    # Single pair at u = 1 with tight intervals: silent, not confirmed.
    at_one = {
        "format": "wst-s-extension-v1",
        "pairs": [
            {"n": 3, "w": 1,
             "a_interval": pct_interval(F(10), 1),
             "b_interval": pct_interval(F(10), 1),
             "pair_decision": "not-excluded"},
        ],
        "decision": "not-excluded", "s_confirmed": False,
        "strength": "excludes-or-silent"}
    # Pair with n < w (sign flips): u = 1/2, m^2(1,3)=2+9/2=13/2,
    # m^2(3,1)=18+1/2=37/2, at +/-5%: difference hi < 0 -> excluded.
    flipped = {
        "format": "wst-s-extension-v1",
        "pairs": [
            {"n": 1, "w": 3,
             "a_interval": pct_interval(F(13, 2), 5),
             "b_interval": pct_interval(F(37, 2), 5),
             "pair_decision": "excluded"},
        ],
        "decision": "excluded", "s_confirmed": False,
        "strength": "excludes-or-silent"}
    return [joint, at_one, flipped]


def main():
    n = 0
    # Difference identity, exact, on a grid.
    us = [F(p, q) for p in range(1, 13) for q in range(1, 7)]
    for u in us:
        for nn in range(0, 7):
            for ww in range(0, 7):
                if nn == ww:
                    continue
                d = mass_sq(nn, ww, u) - mass_sq(ww, nn, u)
                assert d == (F(nn * nn - ww * ww)) * (1 / u - u); n += 1
                assert (d == 0) == (u == 1); n += 1
    # Precision threshold for unit probes, exact.
    for r in [F(p, 10) for p in range(5, 21)]:
        for p in [F(1, 100), F(1, 10), F(1, 5), F(2, 5)]:
            lo = r * (1 - p) / (1 + p)
            hi = r * (1 + p) / (1 - p)
            excl = lo > 1 or hi < 1
            thresh = (r > (1 + p) / (1 - p)) or (r < (1 - p) / (1 + p))
            assert excl == thresh; n += 1
    # Worked joint record's unit pair really is silent on its own:
    lo, hi = diff_interval((F(1, 5), F(4, 5)), (F(4, 5), F(16, 5)))
    assert lo <= 0 <= hi; n += 1
    recs = honest_records()
    for r in recs:
        assert check_record(r), r["decision"]; n += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["decision"] = "not-excluded"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["pairs"][0]["pair_decision"] = "excluded"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["pairs"][1]["pair_decision"] = "not-excluded"; forged.append(r)
    r = copy.deepcopy(recs[1]); r["s_confirmed"] = True; forged.append(r)
    r = copy.deepcopy(recs[1]); r["decision"] = "excluded"; forged.append(r)
    r = copy.deepcopy(recs[2]); r["decision"] = "not-excluded"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["strength"] = "confirms"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["pairs"][0]["n"] = 0; r["pairs"][0]["w"] = 0; forged.append(r)
    r = copy.deepcopy(recs[0]); r["pairs"][0]["n"] = 1; r["pairs"][0]["w"] = 1; forged.append(r)
    for r in forged:
        assert not check_record(r); n += 1
    print(f"S_EXTENSION_OK checks={n} records={len(recs)} forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_s_extension: {n} exact checks passed; {len(recs)} honest "
                 f"joint S records accepted, {len(forged)} forged records rejected. "
                 f"General probe-pair + union rule; excludes-or-silent only.\n")


if __name__ == "__main__":
    main()
