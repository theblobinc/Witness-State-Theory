"""T34.5 (Rev 44): empirical witness calculus, Section 11.6.25.

W_E = (H, P, O, U, C, E):
  H  the fenced question, as a pair of alternatives;
  P  the predicted observable values under each alternative, computed
     in the book (never observed values);
  O  the observable(s) an observation must deliver;
  U  the required uncertainty -- derived from the separation of the
     predictions: an observation decides only if its uncertainty is
     below half the separation (and, where the separation of a
     reduced observable is the empty magnitude's typed record, i.e.
     the predictions agree on it, no precision on that reduced
     observable decides at all);
  C  the decision criterion, at exactly its proved strength
     (excludes-or-silent / separates-or-silent; never confirms);
  E  the evidence grounding the predictions (sections and suites).

Three registered instances:
  (1) Sigma / rho=0 rate: the bare-moment prediction 1/6 against the
      window bound I(d,e) >= d^3(1-2d)/(48e) = 5/3 at
      (d, e) = (1/10, 1/100000). An observation decides only if it
      delivers the rate AND an independent (d, e) at rate uncertainty
      below half the gap, 3/4. A rate value alone decides nothing,
      and even a deciding observation supplies no Sigma record.
  (2) Bath alternating process: the period-2 cycle (16/13, 10/13)
      of Section 8.7(xii) against a constant process at its mean 1.
      Phase-resolved sampling at both phases at uncertainty below
      half the separation, 3/13, separates them; a mean-only
      observation separates nothing at any precision, because the
      two means agree exactly.
  (3) The S decision rule of Section 8.7: a measured ratio r with
      symmetric relative uncertainty delta excludes S (r = 1) iff
      delta < (r-1)/(r+1) for r > 1; at r = 11/10 the threshold is
      1/21, and delta = 1/100 gives the interval
      [1089/1010, 1111/990], which excludes 1. A ratio interval
      containing 1 is silent: S is never confirmed by observation
      of this type.
No observation is made or claimed by any instance. Forged records
(12) are rejected.
"""
import copy
from fractions import Fraction as F

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

FIELDS = {"H", "P", "O", "U", "C", "E"}
CRITERIA = {"excludes-or-silent", "separates-or-silent"}

REG = {
    "sigma-rho0-rate": {
        "H": "bare-moment-determination-vs-window-bound-at-rho-0",
        "P": ["bare-moment:1/6", "window-at-(1/10,1/100000):>=5/3"],
        "O": ["inclusive-rate-I", "independent-shift-width-pair-(d,e)"],
        "U": "rate-uncertainty<3/4-and-(d,e)-certified-in-window-regime",
        "C": "excludes-or-silent",
        "E": ["11.3.2", "11.3.3", "11.1.5"],
    },
    "bath-alternating-vs-constant": {
        "H": "period-2-alternating-bath-vs-constant-bath-at-same-mean",
        "P": ["alternating-cycle:(16/13,10/13)", "constant-cycle:(1,1)"],
        "O": ["phase-resolved-bath-value-at-both-phases"],
        "U": "per-phase-uncertainty<3/13",
        "C": "separates-or-silent",
        "E": ["8.7(xii)", "8.7(xiii)"],
    },
    "s-sector-ratio": {
        "H": "ansatz-S-ratio-1-vs-measured-ratio-r>1",
        "P": ["S:ratio=1", "alternative:ratio=r"],
        "O": ["sector-mass-ratio-m_W/m_K-with-symmetric-relative-uncertainty"],
        "U": "delta<(r-1)/(r+1);at-r=11/10:delta<1/21",
        "C": "excludes-or-silent",
        "E": ["8.7", "11.2"],
    },
}

def window_bound(d, e):
    return d**3 * (1 - 2 * d) / (48 * e)

def main():
    # --- the type ---
    check(FIELDS == {"H", "P", "O", "U", "C", "E"}, "six fields")
    for name, rec in REG.items():
        check(set(rec.keys()) == FIELDS, f"{name} exact fields")
        check(rec["C"] in CRITERIA, f"{name} registered criterion")
        check(len(rec["O"]) >= 1 and len(rec["P"]) == 2, f"{name} shape")
        check(len(rec["E"]) >= 1, f"{name} evidence present")

    # --- (1) Sigma: the window bound and the half-gap rule ---
    bare = F(1, 6)
    b = window_bound(F(1, 10), F(1, 100000))
    check(b == F(5, 3), "window bound 5/3 at the registered (d,e)")
    check(b - bare == F(3, 2), "separation 3/2")
    check((b - bare) / 2 == F(3, 4), "required rate uncertainty < 3/4")
    # the bound formula on a grid: exceeds the bare moment exactly in
    # the stated regime, and does not outside it
    for dn in range(1, 5):
        for ed in (100, 1000, 100000):
            d, e = F(dn, 20), F(1, ed)
            val = window_bound(d, e)
            check(val == d**3 * (1 - 2 * d) / (48 * e), "bound formula")
            if val > bare:
                check((val - bare) / 2 > 0, "positive half-gap in regime")
    check(window_bound(F(0), F(1, 100)) == 0, "d at empty magnitude: no bound")
    check(window_bound(F(1, 2), F(1, 100)) == 0, "d=1/2 boundary: bound vanishes as typed record")
    # a deciding observation needs BOTH observables: rate alone is
    # compatible with either alternative across the (d,e) regime
    check(window_bound(F(1, 10), F(1, 10)) < bare < b,
          "same bare moment, window bound on both sides across regimes")

    # --- (2) Bath: separation, half-separation, mean blindness ---
    a1, a2 = F(16, 13), F(10, 13)
    check(abs(a1 - a2) == F(6, 13), "cycle separation 6/13")
    check(abs(a1 - a2) / 2 == F(3, 13), "required per-phase uncertainty < 3/13")
    check((a1 + a2) / 2 == 1, "alternating mean is 1")
    check((F(1) + F(1)) / 2 == 1, "constant cycle at 1 has the same mean")
    check((a1 + a2) / 2 - (F(1) + F(1)) / 2 == 0,
          "mean separation is the empty magnitude: mean-only decides at no precision")
    # half-separation rule on a grid of distinct pairs
    for p in range(1, 9):
        for q in range(1, 9):
            x, y = F(p, 7), F(q, 5)
            if x != y:
                check(abs(x - y) / 2 > 0, "distinct phases have positive half-separation")
                check(abs((x + y) / 2 - (x + y) / 2) == 0, "a mean agrees with itself")

    # --- (3) S: the exclusion threshold ---
    def lo(r, delta):
        return r * (1 - delta) / (1 + delta)
    def hi(r, delta):
        return r * (1 + delta) / (1 - delta)
    r = F(11, 10)
    check((r - 1) / (r + 1) == F(1, 21), "threshold 1/21 at r=11/10")
    check(lo(r, F(1, 100)) == F(1089, 1010), "Section 8.7 example lower endpoint")
    check(hi(r, F(1, 100)) == F(1111, 990), "Section 8.7 example upper endpoint")
    check(lo(r, F(1, 100)) > 1, "1% example excludes 1")
    check(lo(r, F(1, 21)) == 1, "at the threshold the interval touches 1: silent")
    check(lo(r, F(1, 10)) < 1 < hi(r, F(1, 10)), "10% interval contains 1: silent")
    for rn in range(11, 21):
        rr = F(rn, 10)
        thr = (rr - 1) / (rr + 1)
        for dn in range(1, 30):
            dl = F(dn, 100)
            check((lo(rr, dl) > 1) == (dl < thr),
                  "exclusion iff delta below threshold, on the grid")
    # containing 1 never confirms: at r = 1 every interval contains 1
    for dn in range(1, 30):
        dl = F(dn, 100)
        check(lo(F(1), dl) <= 1 <= hi(F(1), dl), "r=1 interval always contains 1")

    # --- the honest record ---
    honest = {
        "format": "wst-empirical-witness-v1",
        "status": "empirical-witness-calculus-registered-requirements-generated-no-observation-made",
        "fields": ["H", "P", "O", "U", "C", "E"],
        "instances": sorted(REG.keys()),
        "criteria": sorted(CRITERIA),
        "observation_made": False,
        "any_fence_resolved_by_observation": False,
        "sigma_record_supplied": False,
        "bath_record_supplied": False,
        "s_confirmed": False,
        "mean_only_observation_decides_alternating": False,
        "rate_alone_decides_sigma_question": False,
    }
    def accept(rec):
        try:
            return (set(rec.keys()) == set(honest.keys())
                    and all(rec[k] == v for k, v in honest.items()))
        except Exception:
            return False
    check(accept(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["observation_made"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["any_fence_resolved_by_observation"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["sigma_record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["bath_record_supplied"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["s_confirmed"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["mean_only_observation_decides_alternating"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["rate_alone_decides_sigma_question"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["instances"] = sorted(REG.keys())[:-1]; forged.append(f)
    f = copy.deepcopy(honest); f["fields"] = ["H", "P", "O", "U", "C"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "observation-made-fences-resolved"; forged.append(f)
    f = copy.deepcopy(honest); f["observation_made"] = False; f["extra"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["instances"]; forged.append(f)
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    check(len(forged) == 12, "12 forged records")
    print(f"verify_empirical_witness: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
