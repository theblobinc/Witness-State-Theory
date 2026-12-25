"""The Sigma record (Tier T23.2, from T22.2): attempt to
supply the labeled (W, p, b) triple via M1 in any
presentation, or sharpen the supply constraint further --
here, extend the function-level collapse quantification
of Section 11.3.11 from seven bare nodes to eight.

Section 11.3.11, Proposition 11.3i (extended in place).
Section 11.3.11 quantified the collapse at three to seven
nodes (generic factors 12, 24, 120, 720, 5040).  This
suite attempts the M1 supply route again -- no triple is
supplied; a triple is an external computation's labeled
output, and finite checks validate form, they do not
originate one -- and quantifies the collapse at eight
bare nodes (bares 0, 1, 2, 3, 4, 5, 6, 7; poles 1/2, 3/4,
2, 5/2, 3, 7/2, 4, 9/2 unless stated):

  (i) DISTINCT COLUMN SUMS (1, 3, 4, 2, 5, 6, 7, 8): the
      1625702400 distinct canonical records realise
      40320 distinct Sigma functions, exactly 40320
      records per function.
  (ii) SEPTUPLE-EQUAL COLUMN SUMS (1, 3, 3, 3, 3, 3, 3,
      3): the 1625702400 records realise only 8
      functions, exactly 203212800 records per function
      -- the extra factor 5040 = 7! of the equal-sum
      columns over the generic fibre.
  (iii) REPEATED POLE at distinct sums: 812851200
      records, 20160 functions, 40320 per function --
      the fibre is unchanged; pole degeneracy halves
      records and functions together, as at three to
      seven nodes.
  (iv) ZERO COLUMN with a duplicated sum
      (1, 3, 3, 0, 4, 5, 6, 7): 1625702400 records, 20160
      functions, 80640 per function.
  (v) CHANNEL BLINDNESS at eight nodes: Sigma depends
      on W only through its column sums; exactly 362880
      nonnegative-integer two-channel matrices share
      the distinct sums (1, 3, 4, 2, 5, 6, 7, 8) (32768
      for the septuple sums (1, 3, 3, 3, 3, 3, 3, 3)),
      all giving the same Sigma at a fixed presentation
      and distinct records.

Enumeration note: at eight nodes direct grouping would
range over 1625702400 records per anchor.  The counts
here are obtained by orbit counting, as in the seven-node
suite: a Sigma function's key is the multiset of its
(pole, column-sum) pairs (zero-sum pairs dropped); the
keys are enumerated directly by assigning the column
sums to the canonical pole list (40320 assignments at
most, deduplicated), and the fibre of a key is
8!/(product of the factorials of the pair multiplicities)
times the product over sum values of (column multiplicity
factorial).  The orbit-counting formula is itself
verified in this suite against the direct brute-force
grouping at three and four nodes (all anchor shapes).
The key grouping is cross-checked against values at
z = 5, ..., 11: the distinct keys at each anchor have
pairwise distinct value vectors, and for the systematic
sample of records (every pole assignment at the identity
column assignment and every column assignment at the
identity pole assignment) the value vector computed
directly from the record equals the value vector of its
key.

Conclusion recorded: the generic collapse factor grows
again with node count -- 40320 at eight nodes against
5040 at seven, 720 at six, 120 at five, 24 at four and
12 at three -- so no uniform factor exists across node
count, and within a node count column-sum multiplicity
remains the dominant driver; only a labeled triple
(W, p, b) in any presentation supplies the record.
Neither missing component is supplied here; no
self-energy and no spectrum rate is claimed.

A `wst-sigma-collapse8-v1` record may assert this
outcome only with status
"function-level-collapse-at-eight-nodes-quantified",
m1_supply_attempted True,
function_collapse_quantified_eight_nodes True,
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
from math import factorial, prod

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = "function-level-collapse-at-eight-nodes-quantified"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified_eight_nodes",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse8-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified_eight_nodes",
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
    base = {"format": "wst-sigma-collapse8-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified_eight_nodes": True,
            "no_uniform_collapse_factor": True,
            "record_determined_by_triple": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

ZS = tuple(F(z) for z in (5, 6, 7, 8, 9, 10, 11))

def key_of(pp, cp, sums):
    return tuple(sorted((pp[j], sums[cp[j]]) for j in range(len(sums))
                        if sums[cp[j]] != 0))

def key_vals(key):
    return tuple(sum(s / (z - p) for p, s in key) for z in ZS)

def record_vals(pp, cp, W):
    return tuple(sum(sum(W[c][cp[j]] for c in range(len(W)))
                     / (z - pp[j]) for j in range(len(pp)))
                 for z in ZS)

def orbit_fibres(sums, poles):
    n = len(sums)
    ms = Counter(sums)
    colfac = prod(factorial(v) for v in ms.values())
    fibres = {}
    for sp in set(permutations(sums)):
        pairs = tuple((poles[j], sp[j]) for j in range(n))
        key = tuple(sorted(p for p in pairs if p[1] != 0))
        pc = Counter(pairs)
        fibres[key] = (factorial(n)
                       // prod(factorial(v) for v in pc.values())
                       ) * colfac
    return fibres

def brute_fibres(sums, poles):
    cnt = Counter()
    nrec = 0
    for pp in set(permutations(poles)):
        for cp in set(permutations(range(len(sums)))):
            cnt[tuple(sorted((pp[j], sums[cp[j]])
                             for j in range(len(sums))
                             if sums[cp[j]] != 0))] += 1
            nrec += 1
    return nrec, cnt

def main():
    n = 0
    small = [
        ([F(1), F(3), F(4)],
         [F(1, 2), F(3, 4), F(2)]),
        ([F(1), F(3), F(3)],
         [F(1, 2), F(3, 4), F(2)]),
        ([F(1), F(3), F(0)],
         [F(1, 2), F(1, 2), F(2)]),
        ([F(1), F(3), F(4), F(2)],
         [F(1, 2), F(3, 4), F(2), F(5, 2)]),
        ([F(1), F(3), F(3), F(3)],
         [F(1, 2), F(3, 4), F(2), F(5, 2)]),
        ([F(1), F(3), F(3), F(0)],
         [F(1, 2), F(3, 4), F(2), F(5, 2)]),
        ([F(1), F(3), F(4), F(2)],
         [F(1, 2), F(1, 2), F(2), F(5, 2)]),
    ]
    for sums_s, poles_s in small:
        orb = orbit_fibres(sums_s, poles_s)
        nrec_s, cnt_s = brute_fibres(sums_s, poles_s)
        assert dict(cnt_s) == orb; n += 1
        assert sum(orb.values()) == nrec_s; n += 1
    P_gen = [F(1, 2), F(3, 4), F(2), F(5, 2), F(3), F(7, 2),
             F(4), F(9, 2)]
    P_rpole = [F(1, 2), F(1, 2), F(2), F(5, 2), F(3), F(7, 2),
               F(4), F(9, 2)]
    # Column sums (1, 3, 4, 2, 5, 6, 7, 8), all distinct,
    # columns pairwise distinct.
    W_dist = [[F(1), F(2), F(1), F(0), F(2), F(3), F(3), F(4)],
              [F(0), F(1), F(3), F(2), F(3), F(3), F(4), F(4)]]
    # Column sums (1, 3, 3, 3, 3, 3, 3, 3), septuple
    # coincidence, all eight columns pairwise distinct.
    W_sept = [[F(1), F(0), F(1), F(2), F(3), F(1, 2), F(3, 2),
               F(5, 2)],
              [F(0), F(3), F(2), F(1), F(0), F(5, 2), F(3, 2),
               F(1, 2)]]
    # Column sums (1, 3, 3, 0, 4, 5, 6, 7), zero column +
    # one duplicated sum, columns pairwise distinct.
    W_zero = [[F(1), F(2), F(1), F(0), F(1), F(2), F(3), F(3)],
              [F(0), F(1), F(2), F(0), F(3), F(3), F(3), F(4)]]
    for W, sums in ((W_dist, [1, 3, 4, 2, 5, 6, 7, 8]),
                    (W_sept, [1, 3, 3, 3, 3, 3, 3, 3]),
                    (W_zero, [1, 3, 3, 0, 4, 5, 6, 7])):
        assert [sum(W[c][j] for c in range(2)) for j in range(8)] \
            == [F(s) for s in sums]; n += 1
        assert len({tuple(W[c][j] for c in range(2))
                    for j in range(8)}) == 8; n += 1
    anchors = []
    sums_d = [sum(W_dist[c][j] for c in range(2)) for j in range(8)]
    fib = orbit_fibres(sums_d, P_gen)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (1625702400, 40320, [40320]); n += 1
    anchors.append((W_dist, P_gen, fib))
    sums_s = [sum(W_sept[c][j] for c in range(2)) for j in range(8)]
    fib = orbit_fibres(sums_s, P_gen)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (1625702400, 8, [203212800]); n += 1
    anchors.append((W_sept, P_gen, fib))
    fib = orbit_fibres(sums_d, P_rpole)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (812851200, 20160, [40320]); n += 1
    anchors.append((W_dist, P_rpole, fib))
    sums_z = [sum(W_zero[c][j] for c in range(2)) for j in range(8)]
    fib = orbit_fibres(sums_z, P_gen)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (1625702400, 20160, [80640]); n += 1
    anchors.append((W_zero, P_gen, fib))
    for W, poles, fib in anchors:
        assert sum(fib.values()) == len(set(permutations(poles))) \
            * factorial(8); n += 1
    for W, poles, fib in anchors:
        sums = [sum(W[c][j] for c in range(2)) for j in range(8)]
        vals = [key_vals(k) for k in fib]
        assert len(set(vals)) == len(vals); n += 1
        idp = tuple(poles)
        idc = tuple(range(8))
        for pp in set(permutations(poles)):
            assert record_vals(pp, idc, W) \
                == key_vals(key_of(pp, idc, sums)); n += 1
        for cp in set(permutations(range(8))):
            assert record_vals(idp, cp, W) \
                == key_vals(key_of(idp, cp, sums)); n += 1
    # (v) Channel blindness: splits of the column sums.
    for totals, count in (([1, 3, 4, 2, 5, 6, 7, 8], 362880),
                          ([1, 3, 3, 3, 3, 3, 3, 3], 32768)):
        splits = []
        for a0 in range(totals[0] + 1):
            for a1 in range(totals[1] + 1):
                for a2 in range(totals[2] + 1):
                    for a3 in range(totals[3] + 1):
                        for a4 in range(totals[4] + 1):
                            for a5 in range(totals[5] + 1):
                                for a6 in range(totals[6] + 1):
                                    for a7 in range(totals[7] + 1):
                                        top = [F(a0), F(a1), F(a2),
                                               F(a3), F(a4), F(a5),
                                               F(a6), F(a7)]
                                        bot = [F(totals[j]) - top[j]
                                               for j in range(8)]
                                        splits.append([top, bot])
        assert len(splits) == count; n += 1
        ref = None
        seen = set()
        for Wx in splits:
            seen.add(tuple(tuple(row) for row in Wx))
            vals = record_vals(tuple(P_gen), tuple(range(8)), Wx)
            if ref is None:
                ref = vals
            assert vals == ref; n += 1
        assert len(seen) == count; n += 1
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["status"] = ("function-level-collapse-factor-"
                   "forty-thousand-three-hundred-twenty-uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified_eight_nodes"] = False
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
    print(f"verify_sigma_collapse_eight_nodes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
