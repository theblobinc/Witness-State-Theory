"""The Sigma record, fourteenth attempt (Tier T20.2, from
T19.2): attempt to supply the (W, p, b) triple via M1 in
any presentation, or sharpen further -- here, extend the
function-level collapse quantification of Sections
11.3.19-11.3.20 from four bare nodes to five.

Section 11.3.21, Proposition 11.3s.  Section 11.3.20
quantified the collapse at four nodes (factors 24, 144,
24, 48 at its anchors).  This suite attempts the M1
supply route a fourteenth time -- no triple is supplied;
a triple is an external computation's labeled output --
and quantifies the collapse at five bare nodes (bares
0, 1, 2, 3, 4; poles 1/2, 3/4, 2, 5/2, 3 unless stated):

  (i) DISTINCT COLUMN SUMS (1, 3, 4, 2, 5): the 14400
      distinct canonical records realise 120 distinct
      Sigma functions, exactly 120 records per function.
  (ii) QUADRUPLE-EQUAL COLUMN SUMS (1, 3, 3, 3, 3): the
      14400 records realise only 5 functions, exactly
      2880 records per function -- the extra factor
      24 = 4! of the equal-sum columns.
  (iii) REPEATED POLE at distinct sums: 7200 records,
      60 functions, 120 per function -- the fibre is
      unchanged; pole degeneracy halves records and
      functions together, as at four nodes.
  (iv) ZERO COLUMN with a duplicated sum (1, 3, 3, 0, 4):
      14400 records, 60 functions, 240 per function.
  (v) CHANNEL BLINDNESS at five nodes: Sigma depends
      on W only through its column sums; exactly 720
      nonnegative-integer two-channel matrices share
      the distinct sums (1, 3, 4, 2, 5) (512 for the
      quadruple sums (1, 3, 3, 3, 3)), all giving the
      same Sigma at a fixed presentation and distinct
      records.

Conclusion recorded: the generic collapse factor
grows again with node count -- 120 at five nodes
against 24 at four and 12 at three -- so no uniform
factor exists across node count, and within a node
count column-sum multiplicity remains the dominant
driver; only a labeled triple (W, p, b) in any
presentation supplies the record.  Neither missing
component is supplied here; no self-energy and no
spectrum rate is claimed.

A `wst-sigma-collapse5-v1` record may assert this
outcome only with status
"function-level-collapse-at-five-nodes-quantified",
m1_supply_attempted True,
function_collapse_quantified_five_nodes True,
no_uniform_collapse_factor True,
record_determined_by_triple True, support_supplied,
weights_residues_supplied and spectrum_rate_computed
all False, resolution_required exactly
"joint-matrix-with-node-pole-and-bare-node-pairings",
and missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F
from itertools import permutations

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = "function-level-collapse-at-five-nodes-quantified"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified_five_nodes",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse5-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified_five_nodes",
              "no_uniform_collapse_factor",
              "record_determined_by_triple"):
        if rec[k] is not True:
            return False
    for k in ("support_supplied", "weights_residues_supplied",
              "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["resolution_required"] != RESOLUTION:
        return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == STATUS

def honest_records():
    base = {"format": "wst-sigma-collapse5-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified_five_nodes": True,
            "no_uniform_collapse_factor": True,
            "record_determined_by_triple": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def canon(W, p, b, bares):
    inv = {b[i]: i for i in range(len(bares))}
    d = tuple(p[inv[bb]] - bb for bb in bares)
    Wl = tuple(tuple(W[c][inv[bb]] for bb in bares)
               for c in range(len(W)))
    return (d, Wl)

def sigma_key(rec, bares):
    d, Wl = rec
    agg = {}
    for j, beta in enumerate(bares):
        pole = beta + d[j]
        tot = sum(Wl[c][j] for c in range(len(Wl)))
        agg[pole] = agg.get(pole, F(0)) + tot
    agg = {k: v for k, v in agg.items() if v != 0}
    return tuple(sorted(agg.items()))

def sigma_vals(rec, bares, zs=(F(4), F(5), F(6), F(7), F(8))):
    d, Wl = rec
    return tuple(sum(Wl[c][j] / (z - (bares[j] + d[j]))
                     for c in range(len(Wl))
                     for j in range(len(bares)))
                 for z in zs)

def distinct_records(W, poles, bares):
    recs = {}
    for pp in set(permutations(poles)):
        for bb in set(permutations(bares)):
            recs.setdefault(canon(W, list(pp), list(bb), bares),
                            []).append((pp, bb))
    return recs

def fibre_sizes(W, poles, bares):
    recs = distinct_records(W, poles, bares)
    by_key, by_val = {}, {}
    for rec in recs:
        by_key.setdefault(sigma_key(rec, bares), []).append(rec)
        by_val.setdefault(sigma_vals(rec, bares), []).append(rec)
    assert len(by_key) == len(by_val)
    assert (sorted(len(v) for v in by_key.values())
            == sorted(len(v) for v in by_val.values()))
    return len(recs), len(by_key), sorted(
        len(v) for v in by_key.values())

def main():
    n = 0
    bares = [F(0), F(1), F(2), F(3), F(4)]
    P_gen = [F(1, 2), F(3, 4), F(2), F(5, 2), F(3)]
    P_rpole = [F(1, 2), F(1, 2), F(2), F(5, 2), F(3)]
    # Column sums (1, 3, 4, 2, 5), all distinct, columns distinct.
    W_dist = [[F(1), F(2), F(1), F(0), F(2)],
              [F(0), F(1), F(3), F(2), F(3)]]
    # Column sums (1, 3, 3, 3, 3), quadruple coincidence,
    # all five columns pairwise distinct.
    W_quad = [[F(1), F(0), F(1), F(2), F(3)],
              [F(0), F(3), F(2), F(1), F(0)]]
    # Column sums (1, 3, 3, 0, 4), zero column + duplicate.
    W_zero = [[F(1), F(2), F(0), F(0), F(1)],
              [F(0), F(1), F(3), F(0), F(3)]]
    for W, sums in ((W_dist, [1, 3, 4, 2, 5]),
                    (W_quad, [1, 3, 3, 3, 3]),
                    (W_zero, [1, 3, 3, 0, 4])):
        assert [sum(W[c][j] for c in range(2)) for j in range(5)] \
            == [F(s) for s in sums]; n += 1
        assert len({tuple(W[c][j] for c in range(2))
                    for j in range(5)}) == 5; n += 1
    # (i) Distinct sums: 14400 records, 120 functions, 120 each.
    r, f, s = fibre_sizes(W_dist, P_gen, bares)
    assert (r, f, s) == (14400, 120, [120] * 120); n += 1
    # (ii) Quadruple sums: 14400 records, 5 functions, 2880 each.
    r, f, s = fibre_sizes(W_quad, P_gen, bares)
    assert (r, f, s) == (14400, 5, [2880] * 5); n += 1
    # (iii) Repeated pole, distinct sums: 7200, 60, 120 each.
    r, f, s = fibre_sizes(W_dist, P_rpole, bares)
    assert (r, f, s) == (7200, 60, [120] * 60); n += 1
    # (iv) Zero column + duplicate sum: 14400, 60, 240 each.
    r, f, s = fibre_sizes(W_zero, P_gen, bares)
    assert (r, f, s) == (14400, 60, [240] * 60); n += 1
    # (v) Channel blindness: splits of the column sums.
    for W, totals, count in ((W_dist, [1, 3, 4, 2, 5], 720),
                             (W_quad, [1, 3, 3, 3, 3], 512)):
        splits = []
        for a0 in range(totals[0] + 1):
            for a1 in range(totals[1] + 1):
                for a2 in range(totals[2] + 1):
                    for a3 in range(totals[3] + 1):
                        for a4 in range(totals[4] + 1):
                            top = [F(a0), F(a1), F(a2),
                                   F(a3), F(a4)]
                            bot = [F(totals[j]) - top[j]
                                   for j in range(5)]
                            splits.append([top, bot])
        assert len(splits) == count; n += 1
        ref = None
        seen = set()
        for Wx in splits:
            rec = canon(Wx, list(P_gen), list(bares), bares)
            seen.add(rec)
            vals = sigma_vals(rec, bares)
            if ref is None:
                ref = vals
            assert vals == ref; n += 1
        assert len(seen) == count; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["status"] = ("function-level-collapse-factor-"
                   "one-hundred-twenty-uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified_five_nodes"] = False
    forged.append(r)
    r = honest_records()[0]
    r["no_uniform_collapse_factor"] = False; forged.append(r)
    r = honest_records()[0]
    r["record_determined_by_triple"] = False; forged.append(r)
    r = honest_records()[0]; r["m1_supply_attempted"] = False
    forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]
    r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "function-level"
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = [
        "uniform-collapse-factor-certificate"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_collapse_five_nodes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
