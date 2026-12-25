"""The Sigma record, seventh attempt (Tier T13.2, from T12.2):
supply the labeled loop output at per-node, per-channel
resolution by a route not depending on the Section 11.5 M1-M6
fence; or sharpen the dependence.

Section 11.3.14, Proposition 11.3l.  Section 11.3.13 showed an
aggregate M1 identification (channel count, total weight, pole
multiset, shift sum) does not supply the record.  This suite
attempts the next finer route that does not pass through M1:
identification at MARGINAL resolution -- supply BOTH marginals
of the channel matrix (per-node totals and per-channel totals),
which is strictly more data than any aggregate of Section
11.3.13 -- and shows marginals still do not supply the record:

  (i) JOINT NOT DETERMINED BY MARGINALS: the matrices
      Wa = [[1,2,0],[0,1,3]] and Wb = [[0,2,1],[1,1,2]] over
      the Section 11.3.12 poles (1/2, 3/4, 2) share per-channel
      totals (3,4) and per-node totals (1,3,3), yet Wa != Wb:
      the joint entries are not a function of the two
      marginals, so the record's matrix component is not
      supplied at marginal resolution.
  (ii) CHANNEL-RESOLVED SIGMA DIFFERS: the channel partial
      sums Sigma_c(z) = sum_i W_ci/(z - p_i) differ between
      the two matrices by exactly +1/9 (channel 0) and -1/9
      (channel 1) at z = 5, and by exactly +3/44 and -3/44
      at z = 6 -- point-dependent, so no constant repairs it.
  (iii) HONEST BOUNDARY: the TOTAL Sigma(z) IS determined by
      the per-node marginal (295/153 at z = 5, 463/308 at
      z = 6 for both matrices).  The insufficiency is at
      record / channel resolution, not at total-function
      level: marginals determine the summed function and
      provably do not determine the record.

Conclusion recorded: the Sigma record requires the JOINT
per-node, per-channel matrix; neither marginals nor any
coarser summary supply its weights-residues component, and
the dependence on M1 at full joint resolution stands.
Neither missing component is supplied here; no self-energy
and no spectrum rate is claimed.

A `wst-sigma-marginals-v1` record may assert this outcome
only with status
"marginals-insufficient-joint-per-node-per-channel-required",
marginal_route_attempted True,
marginals_supply_record False, total_sigma_marginal_determined
True, support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, resolution_required exactly
"joint-per-node-per-channel", and missing_record_components
exactly ["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = ("marginals-insufficient-joint-per-node-per-channel-"
          "required")

def check_record(rec):
    if set(rec) != {"format", "status", "marginal_route_attempted",
                    "marginals_supply_record",
                    "total_sigma_marginal_determined",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-marginals-v1":
        return False
    if rec["marginal_route_attempted"] is not True:
        return False
    if rec["total_sigma_marginal_determined"] is not True:
        return False
    for k in ("marginals_supply_record", "support_supplied",
              "weights_residues_supplied",
              "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["resolution_required"] != "joint-per-node-per-channel":
        return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-sigma-marginals-v1",
            "status": STATUS,
            "marginal_route_attempted": True,
            "marginals_supply_record": False,
            "total_sigma_marginal_determined": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": "joint-per-node-per-channel",
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def main():
    n = 0
    # Section 11.3.12 poles and open-carrier matrix Wa.
    p = [F(1, 2), F(3, 4), F(2)]
    Wa = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    Wb = [[F(0), F(2), F(1)], [F(1), F(1), F(2)]]
    # (i) Same marginals, different joint.
    for W in (Wa, Wb):
        assert [sum(r) for r in W] == [F(3), F(4)]; n += 1
        assert [sum(W[c][i] for c in range(2))
                for i in range(3)] == [F(1), F(3), F(3)]; n += 1
    assert Wa != Wb; n += 1
    assert Wa[0][0] != Wb[0][0] and Wa[1][2] != Wb[1][2]; n += 1
    # (ii) Channel partial sums differ, point-dependently.
    def partial(W, c, z):
        return sum(W[c][i] / (z - p[i]) for i in range(3))
    exp = {(F(5), 0): F(1, 9), (F(5), 1): F(-1, 9),
           (F(6), 0): F(3, 44), (F(6), 1): F(-3, 44)}
    for (z, c), d in exp.items():
        assert partial(Wb, c, z) - partial(Wa, c, z) == d
        n += 1
    assert exp[(F(5), 0)] != exp[(F(6), 0)]; n += 1
    # (iii) Total Sigma is marginal-determined (honest boundary).
    def total(W, z):
        return sum(partial(W, c, z) for c in range(2))
    assert total(Wa, F(5)) == total(Wb, F(5)) == F(295, 153)
    n += 1
    assert total(Wa, F(6)) == total(Wb, F(6)) == F(463, 308)
    n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]; r["marginals_supply_record"] = True
    forged.append(r)
    r = honest_records()[0]; r["marginal_route_attempted"] = False
    forged.append(r)
    r = honest_records()[0]
    r["total_sigma_marginal_determined"] = False; forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]
    r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "per-node-per-channel"
    forged.append(r)
    r = honest_records()[0]; r["resolution_required"] = "marginal"
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["common-basis"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_marginals: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
