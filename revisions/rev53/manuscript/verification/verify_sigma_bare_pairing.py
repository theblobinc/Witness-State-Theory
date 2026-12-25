"""The Sigma record, ninth attempt (Tier T15.2, from T14.2):
supply the labeled loop output as the joint per-node,
per-channel matrix WITH its node-pole pairing by a route not
depending on the Section 11.5 M1-M6 fence; or sharpen the
dependence.

Section 11.3.16, Proposition 11.3n.  Section 11.3.15 showed
the joint matrix without its node-pole pairing does not
supply the record, and (honest boundary) that WITH the
pairing the joint matrix determines Sigma as a function.
This suite attempts exactly that route -- joint matrix plus
node-pole pairing -- and shows it still does not supply
the RECORD, because the record is more than the function:
its dressed-support component is a SHIFT VECTOR, the
decomposition of each dressed pole as bare node plus shift,
and the pairing of columns to poles does not pair columns
to bare nodes:

  (i) SAME JOINT MATRIX, SAME NODE-POLE PAIRING, SAME
      DRESSED SUPPORT, DIFFERENT BARE-NODE PAIRING:
      W = [[1,2,0],[0,1,3]], poles p = (1/2, 3/4, 2) paired
      to the columns in order, bare multiset {0, 1, 2}.
      Bare assignment b = (0, 1, 2) gives the shift vector
      d = p - b = (1/2, -1/4, 0); bare assignment
      b' = (2, 1, 0) gives d' = (-3/2, -1/4, 2).  Both
      reconstruct the same dressed support p exactly.
  (ii) THE SHIFT VECTORS DIFFER, WITH THE SAME SHIFT SUM:
      d' - d = (-2, 0, 2) exactly, yet sum d = sum d' = 1/4.
      All 6 permutations of the bare assignment give 6
      distinct shift vectors, every one with shift sum 1/4
      and the same dressed support: the shift component is
      a 6-fold ambiguity at this resolution, not a function
      of (W, pairing, dressed support, shift sum).
  (iii) HONEST BOUNDARY: Sigma as a function IS determined
      here -- both assignments give Sigma(5) = 295/153,
      Sigma(6) = 463/308 and Sigma(4) = 493/182.  The
      insufficiency is exactly at record level: the
      function is fixed, its shift-vector component is not.

Conclusion recorded: the Sigma record requires the joint
per-node, per-channel matrix with its node-pole pairing AND
its column--bare-node pairing -- equivalently columns
labeled in the Convention CB basis, which is exactly what
the Section 11.3.4 one-loop computation's labeled output
carries by construction.  No route supplying the matrix and
the pole pairing without the bare-node labeling supplies
the record.  Neither missing component is supplied here;
no self-energy and no spectrum rate is claimed.

A `wst-sigma-bare-pairing-v1` record may assert this outcome
only with status
"paired-joint-matrix-insufficient-bare-node-pairing-required",
paired_route_attempted True, paired_matrix_supplies_record,
support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, sigma_function_determined
True, resolution_required exactly
"joint-matrix-with-node-pole-and-bare-node-pairings", and
missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F
from itertools import permutations

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = ("paired-joint-matrix-insufficient-bare-node-"
          "pairing-required")
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status", "paired_route_attempted",
                    "paired_matrix_supplies_record",
                    "sigma_function_determined",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-bare-pairing-v1":
        return False
    if rec["paired_route_attempted"] is not True:
        return False
    if rec["sigma_function_determined"] is not True:
        return False
    for k in ("paired_matrix_supplies_record", "support_supplied",
              "weights_residues_supplied",
              "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["resolution_required"] != RESOLUTION:
        return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-sigma-bare-pairing-v1",
            "status": STATUS,
            "paired_route_attempted": True,
            "paired_matrix_supplies_record": False,
            "sigma_function_determined": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def main():
    n = 0
    W = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    p = [F(1, 2), F(3, 4), F(2)]
    b = [F(0), F(1), F(2)]
    bp = [F(2), F(1), F(0)]
    # (i) Same bare multiset, both reconstruct the dressed support.
    assert sorted(bp) == sorted(b); n += 1
    d = [p[i] - b[i] for i in range(3)]
    dp = [p[i] - bp[i] for i in range(3)]
    assert d == [F(1, 2), F(-1, 4), F(0)]; n += 1
    assert dp == [F(-3, 2), F(-1, 4), F(2)]; n += 1
    assert [b[i] + d[i] for i in range(3)] == p; n += 1
    assert [bp[i] + dp[i] for i in range(3)] == p; n += 1
    # (ii) Shift vectors differ exactly; shift sums agree.
    assert [dp[i] - d[i] for i in range(3)] == [F(-2), F(0), F(2)]
    n += 1
    assert sum(d) == F(1, 4) and sum(dp) == F(1, 4); n += 1
    assert d != dp; n += 1
    shifts = set()
    for perm in permutations(b):
        s = tuple(p[i] - perm[i] for i in range(3))
        assert sum(s) == F(1, 4); n += 1
        assert [perm[i] + s[i] for i in range(3)] == p; n += 1
        shifts.add(s)
    assert len(shifts) == 6; n += 1
    # (iii) Honest boundary: Sigma is the same function either way.
    def total(z):
        return sum(W[c][i] / (z - p[i])
                   for c in range(2) for i in range(3))
    assert total(F(5)) == F(295, 153); n += 1
    assert total(F(6)) == F(463, 308); n += 1
    assert total(F(4)) == F(493, 182); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["paired_matrix_supplies_record"] = True; forged.append(r)
    r = honest_records()[0]; r["paired_route_attempted"] = False
    forged.append(r)
    r = honest_records()[0]
    r["sigma_function_determined"] = False; forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]
    r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "joint-matrix-with-node-pole-pairing"
    forged.append(r)
    r = honest_records()[0]; r["resolution_required"] = "marginal"
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["bare-node-pairing"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_bare_pairing: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
