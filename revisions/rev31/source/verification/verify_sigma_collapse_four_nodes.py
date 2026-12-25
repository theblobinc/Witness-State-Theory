"""The Sigma record, thirteenth attempt (Tier T19.2, from
T18.2): attempt to supply the (W, p, b) triple via M1 in
any presentation, or sharpen further -- here, extend the
function-level collapse quantification of Section
11.3.19 from three bare nodes to four.

Section 11.3.20, Proposition 11.3r.  Section 11.3.19
quantified the collapse at three nodes (factors 12, 6,
mixed 12/6 and 6/3, 6, 6 at six anchors).  This suite
attempts the M1 supply route a thirteenth time -- no
triple is supplied; a triple is an external
computation's labeled output -- and quantifies the
collapse at four bare nodes (bares 0, 1, 2, 3; poles
1/2, 3/4, 2, 5/2 unless stated):

  (i) DISTINCT COLUMN SUMS (1, 3, 4, 2): the 576
      distinct canonical records realise 24 distinct
      Sigma functions, exactly 24 records per function.
  (ii) TRIPLE-EQUAL COLUMN SUMS (1, 3, 3, 3): the 576
      records realise only 4 functions, exactly 144
      records per function -- the collapse worsens
      with column-sum multiplicity, by the extra
      factor 6 = 3! of the equal-sum columns.
  (iii) REPEATED POLE at distinct sums: 288 records,
      12 functions, 24 per function -- the fibre is
      unchanged; the pole degeneracy halves records
      and functions together.
  (iv) ZERO COLUMN with a duplicated sum (1, 3, 3, 0):
      576 records, 12 functions, 48 per function.
  (v) CHANNEL BLINDNESS at four nodes: Sigma depends
      on W only through its column sums; exactly 120
      nonnegative-integer two-channel matrices share
      the distinct sums (1, 3, 4, 2) (128 for the
      triple sums (1, 3, 3, 3)), all giving the same
      Sigma at a fixed presentation and distinct
      records.

Conclusion recorded: the function-level collapse
factor is not uniform across node count either --
24 at four nodes with distinct sums against 12 at
the three-node generic anchor, and 144 under a
triple column-sum coincidence; only a labeled triple
(W, p, b) in any presentation supplies the record.
Neither missing component is supplied here; no
self-energy and no spectrum rate is claimed.

A `wst-sigma-collapse4-v1` record may assert this
outcome only with status
"function-level-collapse-at-four-nodes-quantified",
m1_supply_attempted True,
function_collapse_quantified_four_nodes True,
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
STATUS = "function-level-collapse-at-four-nodes-quantified"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified_four_nodes",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse4-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified_four_nodes",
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
    base = {"format": "wst-sigma-collapse4-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified_four_nodes": True,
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
    bares = [F(0), F(1), F(2), F(3)]
    P_gen = [F(1, 2), F(3, 4), F(2), F(5, 2)]
    P_rpole = [F(1, 2), F(1, 2), F(2), F(5, 2)]
    # Column sums (1, 3, 4, 2), all distinct.
    W_dist = [[F(1), F(2), F(1), F(0)], [F(0), F(1), F(3), F(2)]]
    # Column sums (1, 3, 3, 3), triple coincidence.
    W_trip = [[F(1), F(2), F(0), F(1)], [F(0), F(1), F(3), F(2)]]
    # Column sums (1, 3, 3, 0), zero column + duplicate.
    W_zero = [[F(1), F(2), F(0), F(0)], [F(0), F(1), F(3), F(0)]]
    for W, sums in ((W_dist, [1, 3, 4, 2]),
                    (W_trip, [1, 3, 3, 3]),
                    (W_zero, [1, 3, 3, 0])):
        assert [sum(W[c][j] for c in range(2)) for j in range(4)] \
            == [F(s) for s in sums]; n += 1
    # (i) Distinct sums: 576 records, 24 functions, 24 each.
    r, f, s = fibre_sizes(W_dist, P_gen, bares)
    assert (r, f, s) == (576, 24, [24] * 24); n += 1
    # (ii) Triple sums: 576 records, 4 functions, 144 each.
    r, f, s = fibre_sizes(W_trip, P_gen, bares)
    assert (r, f, s) == (576, 4, [144] * 4); n += 1
    # (iii) Repeated pole, distinct sums: 288, 12, 24 each.
    r, f, s = fibre_sizes(W_dist, P_rpole, bares)
    assert (r, f, s) == (288, 12, [24] * 12); n += 1
    # (iv) Zero column + duplicate sum: 576, 12, 48 each.
    r, f, s = fibre_sizes(W_zero, P_gen, bares)
    assert (r, f, s) == (576, 12, [48] * 12); n += 1
    # (v) Channel blindness: splits of the column sums.
    for W, totals, count in ((W_dist, [1, 3, 4, 2], 120),
                             (W_trip, [1, 3, 3, 3], 128)):
        splits = []
        for a0 in range(totals[0] + 1):
            for a1 in range(totals[1] + 1):
                for a2 in range(totals[2] + 1):
                    for a3 in range(totals[3] + 1):
                        top = [F(a0), F(a1), F(a2), F(a3)]
                        bot = [F(totals[j]) - top[j]
                               for j in range(4)]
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
                   "twenty-four-uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified_four_nodes"] = False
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
    print(f"verify_sigma_collapse_four_nodes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
