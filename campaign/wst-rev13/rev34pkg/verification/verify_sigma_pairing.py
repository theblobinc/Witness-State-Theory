"""The Sigma record, eighth attempt (Tier T14.2, from T13.2):
supply the labeled loop output as the joint per-node,
per-channel matrix by a route not depending on the Section
11.5 M1-M6 fence; or sharpen the dependence.

Section 11.3.15, Proposition 11.3m.  Section 11.3.14 showed
both marginals do not supply the record and concluded the
JOINT matrix is required.  This suite attempts that route:
supply the joint matrix W itself, as an unpaired array (its
entries, with the pole multiset known but the assignment of
poles to matrix columns -- the node-pole pairing -- not
fixed), and shows even the joint matrix does not supply the
record without its pairing:

  (i) SAME JOINT MATRIX, SAME POLE MULTISET, DIFFERENT
      PAIRING: W = [[1,2,0],[0,1,3]] with poles
      p = (1/2, 3/4, 2) assigned to columns in order, against
      the same W with the pairing p' = (2, 3/4, 1/2) (columns
      0 and 2 swapped).  The pole multisets agree; W is
      literally the same array.
  (ii) TOTAL SIGMA DIFFERS, POINT-DEPENDENTLY: Sigma(z)
      differs by exactly -2/9 at z = 5, -3/22 at z = 6 and
      -3/7 at z = 4; the channel partial sums differ by
      +1/9 (channel 0) and -1/3 (channel 1) at z = 5, and by
      +3/44 and -9/44 at z = 6.  No constant repairs it.
  (iii) HONEST BOUNDARY: with the pairing fixed, the joint
      matrix DOES determine Sigma (295/153 at z = 5,
      463/308 at z = 6 for the in-order pairing).  The
      insufficiency is exactly the pairing datum: the
      record's weights-residues component is a matrix
      PAIRED with the dressed support, not a bare array.

Conclusion recorded: the Sigma record requires the joint
per-node, per-channel matrix WITH its node-pole pairing to
the dressed support; an unpaired joint matrix, like the
marginals before it, does not supply the record, and the
dependence on the Section 11.3.4 one-loop computation's
labeled output (which carries the pairing by construction)
stands.  Neither missing component is supplied here; no
self-energy and no spectrum rate is claimed.

A `wst-sigma-pairing-v1` record may assert this outcome
only with status
"joint-matrix-insufficient-node-pole-pairing-required",
joint_route_attempted True, joint_matrix_supplies_record,
support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, resolution_required
exactly "joint-matrix-with-node-pole-pairing", and
missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = ("joint-matrix-insufficient-node-pole-pairing-"
          "required")

def check_record(rec):
    if set(rec) != {"format", "status", "joint_route_attempted",
                    "joint_matrix_supplies_record",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-pairing-v1":
        return False
    if rec["joint_route_attempted"] is not True:
        return False
    for k in ("joint_matrix_supplies_record", "support_supplied",
              "weights_residues_supplied",
              "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["resolution_required"] != ("joint-matrix-with-"
                                      "node-pole-pairing"):
        return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-sigma-pairing-v1",
            "status": STATUS,
            "joint_route_attempted": True,
            "joint_matrix_supplies_record": False,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": ("joint-matrix-with-"
                                    "node-pole-pairing"),
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def main():
    n = 0
    W = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    p = [F(1, 2), F(3, 4), F(2)]
    pp = [F(2), F(3, 4), F(1, 2)]
    # (i) Same array, same pole multiset, different pairing.
    assert sorted(pp) == sorted(p); n += 1
    assert pp != p and pp[0] == p[2] and pp[2] == p[0]; n += 1
    assert pp[1] == p[1]; n += 1
    # (ii) Totals and channel partials differ, point-dependently.
    def partial(poles, c, z):
        return sum(W[c][i] / (z - poles[i]) for i in range(3))
    def total(poles, z):
        return sum(partial(poles, c, z) for c in range(2))
    texp = {F(5): F(-2, 9), F(6): F(-3, 22), F(4): F(-3, 7)}
    for z, d in texp.items():
        assert total(pp, z) - total(p, z) == d; n += 1
    assert len(set(texp.values())) == 3; n += 1
    cexp = {(F(5), 0): F(1, 9), (F(5), 1): F(-1, 3),
            (F(6), 0): F(3, 44), (F(6), 1): F(-9, 44)}
    for (z, c), d in cexp.items():
        assert partial(pp, c, z) - partial(p, c, z) == d; n += 1
    # (iii) Honest boundary: paired joint matrix determines Sigma.
    assert total(p, F(5)) == F(295, 153); n += 1
    assert total(p, F(6)) == F(463, 308); n += 1
    assert total(pp, F(5)) == F(29, 17); n += 1
    assert total(pp, F(6)) == F(421, 308); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["joint_matrix_supplies_record"] = True; forged.append(r)
    r = honest_records()[0]; r["joint_route_attempted"] = False
    forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]
    r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "joint-per-node-per-channel"
    forged.append(r)
    r = honest_records()[0]; r["resolution_required"] = "marginal"
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["node-pole-pairing"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_pairing: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
