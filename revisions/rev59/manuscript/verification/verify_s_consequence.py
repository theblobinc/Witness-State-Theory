"""Falsifiable consequence of the ansatz S (Tier T2.3 / B1).

Section 8.7 defines S by the cost b(rho)^2 with
b = m_W^2/M_s^2 - m_K^2/M_s^2 = u - 1/u, u = e^{2 rho} > 0, and
Proposition 8.2 locates its unique minimum at u = 1 (rho = 0).
Section 8.10 states the falsifiable form in prose: a measured
KK/winding mass ratio inconsistent with unity excludes S for that
sector.  This suite makes that consequence a mechanically checked
decision rule and fences its strength exactly:

  * S predicts u = 1 exactly, i.e. m_W / m_K = 1 for the two unit
    probes (and, at u = 1, the full (n, w) tower is invariant under
    the exchange n <-> w).
  * A measurement record ("wst-s-measurement-v1") carries exact
    rational intervals for m_K and m_W.  The checker recomputes the
    ratio interval [w_lo/k_hi, w_hi/k_lo]; S is EXCLUDED for the
    sector iff that interval does not contain 1.
  * The rule is excludes-or-silent, never confirms: a ratio interval
    containing 1 does not distinguish S from conventional
    compactification at that radius (section 8.10), so any record
    claiming confirmation of S is forged and rejected.

No mechanism for S is claimed.  Chapter 11's source analysis stands:
neither admissible evidence nor the admitted controlled microscopic
sources enforce S.  T2.3 is discharged by the falsifiable-consequence
branch of its roadmap wording, with the suite as the evidence.
"""
# WST-BINDING: Proposition 8.2
from fractions import Fraction as F
import copy

def b_sq(u):
    """b(u)^2 = (u - 1/u)^2 = (u^2 - 1)^2 / u^2 for u > 0."""
    return (u * u - 1) ** 2 / (u * u)

def mass_sq(n, w, u):
    """Unit-normalized m^2(n, w) = n^2 / u + w^2 * u (section 8.10 table:
    u = 4 gives m_K = 1/2, m_W = 2; u = 1 gives both 1)."""
    return F(n * n) / u + F(w * w) * u

def ratio_interval(k, w):
    """Exact interval for m_W / m_K from independent intervals."""
    klo, khi = k
    wlo, whi = w
    return (wlo / khi, whi / klo)

def q(x):
    return F(int(x[0]), int(x[1]))

def qi(pair):
    lo, hi = q(pair[0]), q(pair[1])
    return (lo, hi)

def check_s_record(rec):
    if set(rec) != {"format", "mK_interval", "mW_interval", "decision",
                    "s_confirmed", "strength"}:
        return False
    if rec["format"] != "wst-s-measurement-v1":
        return False
    if rec["strength"] != "excludes-or-silent":
        return False
    if rec["s_confirmed"] is not False:
        return False
    try:
        k, w = qi(rec["mK_interval"]), qi(rec["mW_interval"])
        if not (0 < k[0] <= k[1] and 0 < w[0] <= w[1]):
            return False
        rlo, rhi = ratio_interval(k, w)
        excluded = rlo > 1 or rhi < 1
        return rec["decision"] == ("excluded" if excluded else "not-excluded")
    except Exception:
        return False

def honest_records():
    one_pct = lambda c: [[c.numerator * 99, c.denominator * 100],
                         [c.numerator * 101, c.denominator * 100]]
    return [
        # Section 8.10's example: ratio 1.10, two independent 1%
        # determinations -> ratio interval [1089/1010, 1111/990], excludes 1.
        {"format": "wst-s-measurement-v1",
         "mK_interval": one_pct(F(1)), "mW_interval": one_pct(F(11, 10)),
         "decision": "excluded", "s_confirmed": False,
         "strength": "excludes-or-silent"},
        # Ratio 1.00 at 1%: interval contains 1 -> silent, NOT confirmed.
        {"format": "wst-s-measurement-v1",
         "mK_interval": one_pct(F(1)), "mW_interval": one_pct(F(1)),
         "decision": "not-excluded", "s_confirmed": False,
         "strength": "excludes-or-silent"},
        # Ratio below 1 (dual sector): winding lighter, still excludes S.
        {"format": "wst-s-measurement-v1",
         "mK_interval": one_pct(F(11, 10)), "mW_interval": one_pct(F(1)),
         "decision": "excluded", "s_confirmed": False,
         "strength": "excludes-or-silent"},
        # Coarse intervals (10%) at ratio 1.10: interval contains 1 -> silent.
        {"format": "wst-s-measurement-v1",
         "mK_interval": [[9, 10], [11, 10]],
         "mW_interval": [[99, 100], [121, 100]],
         "decision": "not-excluded", "s_confirmed": False,
         "strength": "excludes-or-silent"},
    ]

def main():
    n = 0
    # WST-BINDING-CHECK: Proposition 8.2 :: prop82-bsq-grid
    # Proposition 8.2 in the u coordinate: b^2 >= 0, zero iff u = 1,
    # on an exact rational grid, plus the closed form.
    grid = [F(p, q) for p in range(1, 31) for q in range(1, 31)]
    for u in grid:
        assert b_sq(u) == (u - 1 / u) ** 2 >= 0; n += 1
        assert (b_sq(u) == 0) == (u == 1); n += 1
    # WST-BINDING-CHECK: Proposition 8.2 :: prop82-tower-symmetry
    # S's tower consequence at u = 1: exchange symmetry n <-> w;
    # away from u = 1 the symmetry is the duality u <-> 1/u instead.
    for nn in range(0, 6):
        for ww in range(0, 6):
            if nn == ww == 0:
                continue
            assert mass_sq(nn, ww, F(1)) == mass_sq(ww, nn, F(1)); n += 1
            for u in (F(2), F(3, 2), F(4)):
                assert mass_sq(nn, ww, u) == mass_sq(ww, nn, 1 / u); n += 1
    # WST-BINDING-CHECK: Proposition 8.2 :: prop82-table-values
    # Section 8.10 table values.
    assert mass_sq(1, 0, F(4)) == F(1, 4) and mass_sq(0, 1, F(4)) == 4; n += 1
    assert mass_sq(1, 0, F(1)) == mass_sq(0, 1, F(1)) == 1; n += 1
    # WST-BINDING-CHECK: Proposition 8.2 :: prop82-exclusion-example
    # The 1.10-at-1% exclusion, recomputed exactly.
    rlo, rhi = ratio_interval((F(99, 100), F(101, 100)),
                              (F(1089, 1000), F(1111, 1000)))
    assert (rlo, rhi) == (F(1089, 1010), F(1111, 990)) and rlo > 1; n += 1
    recs = honest_records()
    for r in recs:
        assert check_s_record(r), r["decision"]; n += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["decision"] = "not-excluded"; forged.append(r)
    r = copy.deepcopy(recs[1]); r["decision"] = "excluded"; forged.append(r)
    r = copy.deepcopy(recs[1]); r["s_confirmed"] = True; forged.append(r)
    r = copy.deepcopy(recs[0]); r["strength"] = "confirms"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["mW_interval"][0] = [1, 1]; forged.append(r)
    r = copy.deepcopy(recs[2]); r["decision"] = "not-excluded"; forged.append(r)
    r = copy.deepcopy(recs[3]); r["decision"] = "excluded"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["mK_interval"] = [[0, 1], [1, 1]]; forged.append(r)
    for r in forged:
        assert not check_s_record(r); n += 1
    print(f"S_CONSEQUENCE_OK checks={n} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh: fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_s_consequence: {n} exact checks passed; {len(recs)} honest "
                 f"S-measurement records accepted, {len(forged)} forged records rejected. "
                 f"Decision rule excludes-or-silent; S is never confirmed.\n")

if __name__ == "__main__":
    main()
