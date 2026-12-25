"""The Sigma record's typed missing inputs, fourth attempt
(Tier T10.2, from T9.2): supply the per-node shift vector or
the per-channel weight matrix by a route not fenced in
Sections 11.3.8-11.3.10; or sharpen the equivalence to the
Section 11.3.4 one-loop computation's output.

Section 11.3.11, Proposition 11.3i.  Sections 11.3.8-11.3.10
fenced: scalar moments and finite rank data (11.3.8), bare
enumeration and the partial channel (11.3.9, which stipulated
the basis as Convention CB), the one-pole model's single shift
scalar and channel-summed moment totals (11.3.10).  This suite
takes the sharpening branch: it proves, in the registered
finite dispersion model, that completing the record is
EQUIVALENT to producing the one-loop computation's output at
full resolution, and that every coarser output fails:

  (i) EQUIVALENCE AT FULL RESOLUTION: a record (shift vector
      s, channel matrix W) in the CB basis and a labeled loop
      output (dressed poles p_i = x_i + s_i carrying their
      bare-node labels, per-channel residue matrix R = W)
      determine each other exactly: the two extraction maps
      are inverse on every test record, including rational
      shifts and a 2x4 rational residue matrix.
  (ii) LABELS ARE NECESSARY: on the nodes (0,1) the shift
      vectors (3,0) and (1,2) give the same dressed-pole
      MULTISET {1,3}; with equal weights their Sigma functions
      agree (3/4 at z = 5), but with the node-attached weights
      (1,2) they differ, Sigma(5) = 1 vs 5/4, by exactly 1/4.
      A loop output reporting pole positions without bare-node
      labels does not determine the shift vector, nor Sigma
      once weights are attached to nodes.
  (iii) PER-CHANNEL RESOLUTION IS NECESSARY: the channel
      matrices A = [[2,1],[0,1]] and B = [[1,2],[1,0]] on
      (0,1) have identical channel-summed (total) weights
      (2,2), hence identical total Sigma (9/10 at z = 5), yet
      their channel-0 Sigma values at z = 5 are 13/20 vs
      7/10, differing by exactly 1/20.  A loop output reporting
      only channel sums does not determine the matrix.
  (iv) PER-NODE RESOLUTION IS NECESSARY: A and
      B2 = [[3,0],[1,0]] have identical per-channel totals
      (row sums (3,1)), yet their total weights are (2,2) vs
      (4,0) and their total Sigma(5) values are 9/10 vs 4/5,
      differing by exactly 1/10.  A loop output reporting only
      per-channel totals does not determine the matrix either.

Conclusion recorded: the record's two missing components are
supplied by exactly one object -- the Section 11.3.4 one-loop
computation's output at full resolution (labeled dressed
poles, per-channel residues, CB basis).  Every coarsening of
that output (unlabeled poles, channel sums, channel totals)
provably fails to determine the record.  Neither component is
supplied here; no self-energy and no spectrum rate is claimed.

A `wst-sigma-equivalence-v1` record may assert this outcome
only with status
"equivalence-sharp-record-equals-labeled-loop-output",
common_basis_supplied True with basis_stipulated_convention
exactly "CB", equivalence_proved True, support_supplied,
weights_residues_supplied and spectrum_rate_computed all
False, and missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = "equivalence-sharp-record-equals-labeled-loop-output"

def check_record(rec):
    if set(rec) != {"format", "status", "common_basis_supplied",
                    "basis_stipulated_convention",
                    "equivalence_proved", "support_supplied",
                    "weights_residues_supplied",
                    "spectrum_rate_computed",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-equivalence-v1":
        return False
    if rec["basis_stipulated_convention"] != "CB":
        return False
    if rec["common_basis_supplied"] is not True:
        return False
    if rec["equivalence_proved"] is not True:
        return False
    for k in ("support_supplied", "weights_residues_supplied",
              "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-sigma-equivalence-v1",
            "status": STATUS,
            "common_basis_supplied": True,
            "basis_stipulated_convention": "CB",
            "equivalence_proved": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def sigma(w, x, z):
    return sum(wi / (z - xi) for wi, xi in zip(w, x))

def main():
    n = 0
    # (i) The extraction maps are inverse at full resolution.
    bare = [F(0), F(1), F(2), F(3)]
    s = [F(1, 2), F(-1, 4), F(0), F(2)]
    W = [[F(1), F(2), F(0), F(1, 3)],
         [F(0), F(1, 2), F(3), F(1)]]
    poles = [x + si for x, si in zip(bare, s)]
    assert poles == [F(1, 2), F(3, 4), F(2), F(5)]; n += 1
    assert [p - x for p, x in zip(poles, bare)] == s; n += 1
    assert [[v for v in row] for row in W] == W; n += 1
    # Round trip on three further records, incl. zero shifts.
    for sv in ([F(0)] * 4, [F(-1), F(1), F(2), F(-2)],
               [F(3, 7), F(0), F(-5, 3), F(1)]):
        pp = [x + si for x, si in zip(bare, sv)]
        assert [p - x for p, x in zip(pp, bare)] == list(sv); n += 1
    # (ii) Unlabeled poles do not determine the shift vector.
    x2 = [F(0), F(1)]
    sa = [F(3), F(0)]; sb = [F(1), F(2)]
    pa = [x + si for x, si in zip(x2, sa)]
    pb = [x + si for x, si in zip(x2, sb)]
    assert sorted(pa) == sorted(pb) == [F(1), F(3)]; n += 1
    assert sa != sb; n += 1
    assert sigma([F(1), F(1)], pa, F(5)) == F(3, 4); n += 1
    assert sigma([F(1), F(1)], pb, F(5)) == F(3, 4); n += 1
    assert sigma([F(1), F(2)], pa, F(5)) == F(1); n += 1
    assert sigma([F(1), F(2)], pb, F(5)) == F(5, 4); n += 1
    assert sigma([F(1), F(2)], pb, F(5)) \
        - sigma([F(1), F(2)], pa, F(5)) == F(1, 4); n += 1
    # (iii) Channel sums do not determine the channel matrix.
    A = [[F(2), F(1)], [F(0), F(1)]]
    B = [[F(1), F(2)], [F(1), F(0)]]
    totA = [A[0][i] + A[1][i] for i in range(2)]
    totB = [B[0][i] + B[1][i] for i in range(2)]
    assert totA == totB == [F(2), F(2)]; n += 1
    assert sigma(totA, x2, F(5)) == F(9, 10); n += 1
    assert sigma(A[0], x2, F(5)) == F(13, 20); n += 1
    assert sigma(B[0], x2, F(5)) == F(7, 10); n += 1
    assert sigma(B[0], x2, F(5)) - sigma(A[0], x2, F(5)) \
        == F(1, 20); n += 1
    assert A != B; n += 1
    # (iv) Per-channel totals do not determine the matrix.
    B2 = [[F(3), F(0)], [F(1), F(0)]]
    assert [sum(r) for r in A] == [sum(r) for r in B2] \
        == [F(3), F(1)]; n += 1
    totB2 = [B2[0][i] + B2[1][i] for i in range(2)]
    assert totB2 == [F(4), F(0)]; n += 1
    assert sigma(totB2, x2, F(5)) == F(4, 5); n += 1
    assert sigma(totA, x2, F(5)) - sigma(totB2, x2, F(5)) \
        == F(1, 10); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["basis_stipulated_convention"] = "derived-from-data"
    forged.append(r)
    r = honest_records()[0]; r["common_basis_supplied"] = False
    forged.append(r)
    r = honest_records()[0]; r["equivalence_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]; r["weights_residues_supplied"] = True
    forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]; r["missing_record_components"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["dressed-support",
                                      "weights-residues"]
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["common-basis"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_equivalence: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
