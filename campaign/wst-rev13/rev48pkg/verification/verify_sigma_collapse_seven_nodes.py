"""The Sigma record, sixteenth attempt (Tier T22.2, from
T21.2): attempt to supply the (W, p, b) triple via M1 in
any presentation, or sharpen further -- here, extend the
function-level collapse quantification of Sections
11.3.19-11.3.22 from six bare nodes to seven.

Section 11.3.23, Proposition 11.3u.  Section 11.3.22
quantified the collapse at six nodes (factors 720, 86400,
720, 1440 at its anchors).  This suite attempts the M1
supply route a sixteenth time -- no triple is supplied;
a triple is an external computation's labeled output --
and quantifies the collapse at seven bare nodes (bares
0, 1, 2, 3, 4, 5, 6; poles 1/2, 3/4, 2, 5/2, 3, 7/2, 4
unless stated):

  (i) DISTINCT COLUMN SUMS (1, 3, 4, 2, 5, 6, 7): the
      25401600 distinct canonical records realise 5040
      distinct Sigma functions, exactly 5040 records per
      function.
  (ii) SEXTUPLE-EQUAL COLUMN SUMS (1, 3, 3, 3, 3, 3, 3):
      the 25401600 records realise only 7 functions,
      exactly 3628800 records per function -- the extra
      factor 720 = 6! of the equal-sum columns.
  (iii) REPEATED POLE at distinct sums: 12700800 records,
      2520 functions, 5040 per function -- the fibre is
      unchanged; pole degeneracy halves records and
      functions together, as at four, five and six nodes.
  (iv) ZERO COLUMN with a duplicated sum
      (1, 3, 3, 0, 4, 5, 6): 25401600 records, 2520
      functions, 10080 per function.
  (v) CHANNEL BLINDNESS at seven nodes: Sigma depends
      on W only through its column sums; exactly 40320
      nonnegative-integer two-channel matrices share
      the distinct sums (1, 3, 4, 2, 5, 6, 7) (8192 for
      the sextuple sums (1, 3, 3, 3, 3, 3, 3)), all giving
      the same Sigma at a fixed presentation and
      distinct records.

Enumeration note: at seven nodes the direct grouping of
Section 11.3.22 would range over 25401600 records per
anchor.  The counts here are obtained by orbit counting
instead: a Sigma function's key is the multiset of its
(pole, column-sum) pairs (zero-sum pairs dropped); the
keys are enumerated directly by assigning the column
sums to the canonical pole list (5040 assignments at
most, deduplicated), and the fibre of a key is
7!/(product of the factorials of the pair multiplicities)
times the product over sum values of (column multiplicity
factorial) -- the number of assignments of the pairs to
positions times the number of assignments of the distinct
columns of each sum to the positions demanding that sum.
The orbit-counting formula is itself verified in this
suite against the direct brute-force grouping of
Sections 11.3.20-11.3.22 at three and four nodes (all
anchor shapes).  The key grouping is cross-checked
against values at z = 5, ..., 11: the distinct keys at
each anchor have pairwise distinct value vectors, and
for the systematic sample of records (every pole
assignment at the identity column assignment and every
column assignment at the identity pole assignment) the
value vector computed directly from the record equals
the value vector of its key.

Conclusion recorded: the generic collapse factor grows
again with node count -- 5040 at seven nodes against 720
at six, 120 at five, 24 at four and 12 at three -- so no
uniform factor exists across node count, and within a
node count column-sum multiplicity remains the dominant
driver; only a labeled triple (W, p, b) in any
presentation supplies the record.  Neither missing
component is supplied here; no self-energy and no
spectrum rate is claimed.

A `wst-sigma-collapse7-v1` record may assert this
outcome only with status
"function-level-collapse-at-seven-nodes-quantified",
m1_supply_attempted True,
function_collapse_quantified_seven_nodes True,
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
STATUS = "function-level-collapse-at-seven-nodes-quantified"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified_seven_nodes",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse7-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified_seven_nodes",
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
    base = {"format": "wst-sigma-collapse7-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified_seven_nodes": True,
            "no_uniform_collapse_factor": True,
            "record_determined_by_triple": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

BARES = [F(j) for j in range(7)]
ZS = tuple(F(z) for z in (5, 6, 7, 8, 9, 10, 11))

def key_of(pp, cp, sums):
    return tuple(sorted((pp[j], sums[cp[j]]) for j in range(7)
                        if sums[cp[j]] != 0))

def key_vals(key):
    return tuple(sum(s / (z - p) for p, s in key) for z in ZS)

def record_vals(pp, cp, W):
    # Direct from the canonical record: pole at position j
    # is pp[j]; the column at position j is W's column cp[j].
    return tuple(sum(sum(W[c][cp[j]] for c in range(len(W)))
                     / (z - pp[j]) for j in range(7))
                 for z in ZS)

def orbit_fibres(sums, poles):
    """Keys and fibre sizes by orbit counting (see the
    enumeration note in the module docstring)."""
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
    """Direct grouping over all records (small n only):
    the method of Sections 11.3.20-11.3.22."""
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
    # Validate orbit counting against direct brute-force
    # grouping at three and four nodes, all anchor shapes.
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
             F(4)]
    P_rpole = [F(1, 2), F(1, 2), F(2), F(5, 2), F(3), F(7, 2),
               F(4)]
    # Column sums (1, 3, 4, 2, 5, 6, 7), all distinct,
    # columns pairwise distinct.
    W_dist = [[F(1), F(2), F(1), F(0), F(2), F(3), F(3)],
              [F(0), F(1), F(3), F(2), F(3), F(3), F(4)]]
    # Column sums (1, 3, 3, 3, 3, 3, 3), sextuple
    # coincidence, all seven columns pairwise distinct
    # (the last two sum-3 columns are (1/2, 5/2) and
    # (3/2, 3/2)).
    W_sext = [[F(1), F(0), F(1), F(2), F(3), F(1, 2), F(3, 2)],
              [F(0), F(3), F(2), F(1), F(0), F(5, 2), F(3, 2)]]
    # Column sums (1, 3, 3, 0, 4, 5, 6), zero column +
    # one duplicated sum, columns pairwise distinct.
    W_zero = [[F(1), F(2), F(0), F(0), F(1), F(2), F(3)],
              [F(0), F(1), F(3), F(0), F(3), F(3), F(3)]]
    for W, sums in ((W_dist, [1, 3, 4, 2, 5, 6, 7]),
                    (W_sext, [1, 3, 3, 3, 3, 3, 3]),
                    (W_zero, [1, 3, 3, 0, 4, 5, 6])):
        assert [sum(W[c][j] for c in range(2)) for j in range(7)] \
            == [F(s) for s in sums]; n += 1
        assert len({tuple(W[c][j] for c in range(2))
                    for j in range(7)}) == 7; n += 1
    anchors = []
    # (i) Distinct sums: 25401600 records, 5040 functions,
    # 5040 each.
    sums_d = [sum(W_dist[c][j] for c in range(2)) for j in range(7)]
    fib = orbit_fibres(sums_d, P_gen)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (25401600, 5040, [5040]); n += 1
    anchors.append((W_dist, P_gen, fib))
    # (ii) Sextuple sums: 25401600 records, 7 functions,
    # 3628800 each.
    sums_s = [sum(W_sext[c][j] for c in range(2)) for j in range(7)]
    fib = orbit_fibres(sums_s, P_gen)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (25401600, 7, [3628800]); n += 1
    anchors.append((W_sext, P_gen, fib))
    # (iii) Repeated pole, distinct sums: 12700800, 2520,
    # 5040 each.
    fib = orbit_fibres(sums_d, P_rpole)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (12700800, 2520, [5040]); n += 1
    anchors.append((W_dist, P_rpole, fib))
    # (iv) Zero column + duplicate sum: 25401600, 2520,
    # 10080 each.
    sums_z = [sum(W_zero[c][j] for c in range(2)) for j in range(7)]
    fib = orbit_fibres(sums_z, P_gen)
    assert (sum(fib.values()), len(fib),
            sorted(set(fib.values()))) \
        == (25401600, 2520, [10080]); n += 1
    anchors.append((W_zero, P_gen, fib))
    # Record totals agree with the direct presentation
    # count: distinct pole sequences times 7! column
    # assignments.
    for W, poles, fib in anchors:
        assert sum(fib.values()) == len(set(permutations(poles))) \
            * factorial(7); n += 1
    # Cross-check key grouping against values: distinct keys
    # have distinct value vectors; systematic sample of
    # records has record values equal to key values.
    for W, poles, fib in anchors:
        sums = [sum(W[c][j] for c in range(2)) for j in range(7)]
        vals = [key_vals(k) for k in fib]
        assert len(set(vals)) == len(vals); n += 1
        idp = tuple(poles)
        idc = tuple(range(7))
        for pp in set(permutations(poles)):
            assert record_vals(pp, idc, W) \
                == key_vals(key_of(pp, idc, sums)); n += 1
        for cp in set(permutations(range(7))):
            assert record_vals(idp, cp, W) \
                == key_vals(key_of(idp, cp, sums)); n += 1
    # (v) Channel blindness: splits of the column sums.
    for totals, count in (([1, 3, 4, 2, 5, 6, 7], 40320),
                          ([1, 3, 3, 3, 3, 3, 3], 8192)):
        splits = []
        for a0 in range(totals[0] + 1):
            for a1 in range(totals[1] + 1):
                for a2 in range(totals[2] + 1):
                    for a3 in range(totals[3] + 1):
                        for a4 in range(totals[4] + 1):
                            for a5 in range(totals[5] + 1):
                                for a6 in range(totals[6] + 1):
                                    top = [F(a0), F(a1), F(a2),
                                           F(a3), F(a4), F(a5),
                                           F(a6)]
                                    bot = [F(totals[j]) - top[j]
                                           for j in range(7)]
                                    splits.append([top, bot])
        assert len(splits) == count; n += 1
        ref = None
        seen = set()
        for Wx in splits:
            seen.add(tuple(tuple(row) for row in Wx))
            vals = record_vals(tuple(P_gen), tuple(range(7)), Wx)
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
                   "five-thousand-forty-uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified_seven_nodes"] = False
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
    print(f"verify_sigma_collapse_seven_nodes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
