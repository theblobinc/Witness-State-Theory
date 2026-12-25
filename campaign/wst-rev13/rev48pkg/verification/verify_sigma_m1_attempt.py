"""The Sigma record, sixth attempt (Tier T12.2, from T11.2):
supply the labeled loop output via an M1 carrier-identification
attempt; or sharpen the componentwise dependence further.

Section 11.3.13, Proposition 11.3k.  Section 11.3.12 showed the
record's shifts and residues each depend on the carrier
identification M1.  This suite attempts M1 at the aggregate
level -- identify the closed carrier by its channel count,
total closed-only weight and dressed-pole multiset -- and shows
that aggregate identification does not supply the record:

  (i) RESIDUE DISTRIBUTION: two closed completions of the
      open-carrier data of Section 11.3.12, each adding exactly
      one closed-only channel of total weight 2, differ in
      Sigma by exactly 2/9 at z = 5 and 3/22 at z = 6: the
      channel (0,0,2) against (2,0,0).  Channel count and total
      added weight are shared; the per-node distribution is
      not determined.
  (ii) SHIFT ASSIGNMENT: on bare nodes (0,1,2) with
      node-attached weights (1,2,3), the shift vectors (3,0,0)
      and (1,2,0) share the shift sum 3 and the dressed-pole
      multiset {1,2,3}, yet Sigma(5) = 2 against 9/4, differing
      by exactly 1/4.  The pole multiset does not determine
      the per-node shift assignment.
  (iii) The residue ambiguity between the completions is
      point-dependent (2/9 at z = 5, 3/22 at z = 6), so no
      single calibration constant repairs it.

Conclusion recorded: an M1 identification supplies the record
only at per-node, per-channel resolution; aggregate carrier
data (channel count, total weight, pole multiset, shift sum)
do not.  Neither missing component is supplied here; no
self-energy and no spectrum rate is claimed.

A `wst-sigma-m1-attempt-v1` record may assert this outcome
only with status
"m1-aggregate-identification-insufficient-per-node-resolution-required",
m1_aggregate_attempt_made True,
aggregate_identification_supplies_record False,
support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, resolution_required exactly
"per-node-per-channel", and missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = ("m1-aggregate-identification-insufficient-"
          "per-node-resolution-required")

def check_record(rec):
    if set(rec) != {"format", "status", "m1_aggregate_attempt_made",
                    "aggregate_identification_supplies_record",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-m1-attempt-v1":
        return False
    if rec["m1_aggregate_attempt_made"] is not True:
        return False
    for k in ("aggregate_identification_supplies_record",
              "support_supplied", "weights_residues_supplied",
              "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["resolution_required"] != "per-node-per-channel":
        return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-sigma-m1-attempt-v1",
            "status": STATUS,
            "m1_aggregate_attempt_made": True,
            "aggregate_identification_supplies_record": False,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": "per-node-per-channel",
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def sigma(tot, poles, z):
    return sum(t / (z - p) for t, p in zip(tot, poles))

def main():
    n = 0
    # Open-carrier data of Section 11.3.12.
    x = [F(0), F(1), F(2)]
    s = [F(1, 2), F(-1, 4), F(0)]
    poles = [xi + si for xi, si in zip(x, s)]
    assert poles == [F(1, 2), F(3, 4), F(2)]; n += 1
    Wo = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    tot = [sum(Wo[r][i] for r in range(2)) for i in range(3)]
    assert tot == [F(1), F(3), F(3)]; n += 1
    assert sigma(tot, poles, F(5)) == F(295, 153); n += 1
    # (i) Two one-channel completions, same total added weight.
    addA = [F(0), F(0), F(2)]
    addB = [F(2), F(0), F(0)]
    assert sum(addA) == sum(addB) == F(2); n += 1
    assert len([a for a in addA if a != 0]) == 1; n += 1
    assert len([a for a in addB if a != 0]) == 1; n += 1
    totA = [t + a for t, a in zip(tot, addA)]
    totB = [t + a for t, a in zip(tot, addB)]
    assert sum(totA) == sum(totB) == F(9); n += 1
    diffs = {}
    for z, d in ((F(5), F(2, 9)), (F(6), F(3, 22))):
        diffs[z] = sigma(totA, poles, z) - sigma(totB, poles, z)
        assert diffs[z] == d; n += 1
    # (iii) Point-dependent, not a constant offset.
    assert diffs[F(5)] != diffs[F(6)]; n += 1
    # (ii) Shift assignment: same sum, same pole multiset.
    w = [F(1), F(2), F(3)]
    sX = [F(3), F(0), F(0)]
    sY = [F(1), F(2), F(0)]
    assert sum(sX) == sum(sY) == F(3); n += 1
    pX = [xi + si for xi, si in zip(x, sX)]
    pY = [xi + si for xi, si in zip(x, sY)]
    assert sorted(pX) == sorted(pY) == [F(1), F(2), F(3)]; n += 1
    assert pX != pY; n += 1
    assert sigma(w, pX, F(5)) == F(2); n += 1
    assert sigma(w, pY, F(5)) == F(9, 4); n += 1
    assert sigma(w, pY, F(5)) - sigma(w, pX, F(5)) == F(1, 4)
    n += 1
    assert sigma(w, pY, F(6)) != sigma(w, pX, F(6)); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["aggregate_identification_supplies_record"] = True
    forged.append(r)
    r = honest_records()[0]
    r["m1_aggregate_attempt_made"] = False; forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]
    r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "aggregate"; forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "none"; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["common-basis"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_m1_attempt: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
