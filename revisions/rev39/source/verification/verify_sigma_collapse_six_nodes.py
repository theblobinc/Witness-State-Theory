"""The Sigma record, fifteenth attempt (Tier T21.2, from
T20.2): attempt to supply the (W, p, b) triple via M1 in
any presentation, or sharpen further -- here, extend the
function-level collapse quantification of Sections
11.3.19-11.3.21 from five bare nodes to six.

Section 11.3.22, Proposition 11.3t.  Section 11.3.21
quantified the collapse at five nodes (factors 120, 2880,
120, 240 at its anchors).  This suite attempts the M1
supply route a fifteenth time -- no triple is supplied;
a triple is an external computation's labeled output --
and quantifies the collapse at six bare nodes (bares
0, 1, 2, 3, 4, 5; poles 1/2, 3/4, 2, 5/2, 3, 7/2 unless
stated):

  (i) DISTINCT COLUMN SUMS (1, 3, 4, 2, 5, 6): the
      518400 distinct canonical records realise 720
      distinct Sigma functions, exactly 720 records per
      function.
  (ii) QUINTUPLE-EQUAL COLUMN SUMS (1, 3, 3, 3, 3, 3):
      the 518400 records realise only 6 functions,
      exactly 86400 records per function -- the extra
      factor 120 = 5! of the equal-sum columns.
  (iii) REPEATED POLE at distinct sums: 259200 records,
      360 functions, 720 per function -- the fibre is
      unchanged; pole degeneracy halves records and
      functions together, as at four and five nodes.
  (iv) ZERO COLUMN with a duplicated sum
      (1, 3, 3, 0, 4, 5): 518400 records, 360 functions,
      1440 per function.
  (v) CHANNEL BLINDNESS at six nodes: Sigma depends
      on W only through its column sums; exactly 5040
      nonnegative-integer two-channel matrices share
      the distinct sums (1, 3, 4, 2, 5, 6) (2048 for
      the quintuple sums (1, 3, 3, 3, 3, 3)), all giving
      the same Sigma at a fixed presentation and
      distinct records.

Enumeration note: a canonical record is enumerated as
its (pole assignment, column assignment) pair of
permutations of the six bare positions; records are
grouped by the partial-fraction key of the Sigma
function they determine.  The key grouping is
cross-checked against values at z = 5, ..., 10 in two
steps: the 720 (resp. 6, 360, 360) distinct keys at
each anchor have pairwise distinct value vectors, and
for the systematic sample of records (every pole
assignment at the identity column assignment and every
column assignment at the identity pole assignment)
the value vector computed directly from the record
equals the value vector of its key.

Conclusion recorded: the generic collapse factor grows
again with node count -- 720 at six nodes against 120
at five, 24 at four and 12 at three -- so no uniform
factor exists across node
count, and within a node count column-sum multiplicity
remains the dominant driver; only a labeled triple
(W, p, b) in any presentation supplies the record.
Neither missing component is supplied here; no
self-energy and no spectrum rate is claimed.

A `wst-sigma-collapse6-v1` record may assert this
outcome only with status
"function-level-collapse-at-six-nodes-quantified",
m1_supply_attempted True,
function_collapse_quantified_six_nodes True,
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
from collections import Counter

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = "function-level-collapse-at-six-nodes-quantified"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified_six_nodes",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse6-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified_six_nodes",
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
    base = {"format": "wst-sigma-collapse6-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified_six_nodes": True,
            "no_uniform_collapse_factor": True,
            "record_determined_by_triple": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

BARES = [F(j) for j in range(6)]
ZS = tuple(F(z) for z in (5, 6, 7, 8, 9, 10))

def key_of(pp, cp, sums):
    return tuple(sorted((pp[j], sums[cp[j]]) for j in range(6)
                        if sums[cp[j]] != 0))

def key_vals(key):
    return tuple(sum(s / (z - p) for p, s in key) for z in ZS)

def record_vals(pp, cp, W):
    # Direct from the canonical record: pole at position j
    # is pp[j]; the column at position j is W's column cp[j].
    return tuple(sum(sum(W[c][cp[j]] for c in range(len(W)))
                     / (z - pp[j]) for j in range(6))
                 for z in ZS)

def fibre_sizes(W, poles):
    sums = [sum(W[c][j] for c in range(len(W))) for j in range(6)]
    cnt = Counter()
    nrec = 0
    for pp in set(permutations(poles)):
        for cp in set(permutations(range(6))):
            cnt[key_of(pp, cp, sums)] += 1
            nrec += 1
    return nrec, cnt

def main():
    n = 0
    P_gen = [F(1, 2), F(3, 4), F(2), F(5, 2), F(3), F(7, 2)]
    P_rpole = [F(1, 2), F(1, 2), F(2), F(5, 2), F(3), F(7, 2)]
    # Column sums (1, 3, 4, 2, 5, 6), all distinct,
    # columns pairwise distinct.
    W_dist = [[F(1), F(2), F(1), F(0), F(2), F(3)],
              [F(0), F(1), F(3), F(2), F(3), F(3)]]
    # Column sums (1, 3, 3, 3, 3, 3), quintuple
    # coincidence, all six columns pairwise distinct
    # (the fifth sum-3 column is (1/2, 5/2)).
    W_quint = [[F(1), F(0), F(1), F(2), F(3), F(1, 2)],
               [F(0), F(3), F(2), F(1), F(0), F(5, 2)]]
    # Column sums (1, 3, 3, 0, 4, 5), zero column +
    # one duplicated sum, columns pairwise distinct.
    W_zero = [[F(1), F(2), F(0), F(0), F(1), F(2)],
              [F(0), F(1), F(3), F(0), F(3), F(3)]]
    for W, sums in ((W_dist, [1, 3, 4, 2, 5, 6]),
                    (W_quint, [1, 3, 3, 3, 3, 3]),
                    (W_zero, [1, 3, 3, 0, 4, 5])):
        assert [sum(W[c][j] for c in range(2)) for j in range(6)] \
            == [F(s) for s in sums]; n += 1
        assert len({tuple(W[c][j] for c in range(2))
                    for j in range(6)}) == 6; n += 1
    anchors = []
    # (i) Distinct sums: 518400 records, 720 functions, 720 each.
    r, cnt = fibre_sizes(W_dist, P_gen)
    assert (r, len(cnt), sorted(set(cnt.values()))) \
        == (518400, 720, [720]); n += 1
    anchors.append((W_dist, P_gen, cnt))
    # (ii) Quintuple sums: 518400 records, 6 functions, 86400 each.
    r, cnt = fibre_sizes(W_quint, P_gen)
    assert (r, len(cnt), sorted(set(cnt.values()))) \
        == (518400, 6, [86400]); n += 1
    anchors.append((W_quint, P_gen, cnt))
    # (iii) Repeated pole, distinct sums: 259200, 360, 720 each.
    r, cnt = fibre_sizes(W_dist, P_rpole)
    assert (r, len(cnt), sorted(set(cnt.values()))) \
        == (259200, 360, [720]); n += 1
    anchors.append((W_dist, P_rpole, cnt))
    # (iv) Zero column + duplicate sum: 518400, 360, 1440 each.
    r, cnt = fibre_sizes(W_zero, P_gen)
    assert (r, len(cnt), sorted(set(cnt.values()))) \
        == (518400, 360, [1440]); n += 1
    anchors.append((W_zero, P_gen, cnt))
    # Cross-check key grouping against values: distinct keys
    # have distinct value vectors; systematic sample of
    # records has record values equal to key values.
    for W, poles, cnt in anchors:
        sums = [sum(W[c][j] for c in range(2)) for j in range(6)]
        vals = [key_vals(k) for k in cnt]
        assert len(set(vals)) == len(vals); n += 1
        idp = tuple(poles)
        idc = tuple(range(6))
        for pp in set(permutations(poles)):
            assert record_vals(pp, idc, W) \
                == key_vals(key_of(pp, idc, sums)); n += 1
        for cp in set(permutations(range(6))):
            assert record_vals(idp, cp, W) \
                == key_vals(key_of(idp, cp, sums)); n += 1
    # (v) Channel blindness: splits of the column sums.
    for totals, count in (([1, 3, 4, 2, 5, 6], 5040),
                          ([1, 3, 3, 3, 3, 3], 2048)):
        splits = []
        for a0 in range(totals[0] + 1):
            for a1 in range(totals[1] + 1):
                for a2 in range(totals[2] + 1):
                    for a3 in range(totals[3] + 1):
                        for a4 in range(totals[4] + 1):
                            for a5 in range(totals[5] + 1):
                                top = [F(a0), F(a1), F(a2),
                                       F(a3), F(a4), F(a5)]
                                bot = [F(totals[j]) - top[j]
                                       for j in range(6)]
                                splits.append([top, bot])
        assert len(splits) == count; n += 1
        ref = None
        seen = set()
        for Wx in splits:
            seen.add(tuple(tuple(row) for row in Wx))
            vals = record_vals(tuple(P_gen), tuple(range(6)), Wx)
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
                   "seven-hundred-twenty-uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified_six_nodes"] = False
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
    print(f"verify_sigma_collapse_six_nodes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
