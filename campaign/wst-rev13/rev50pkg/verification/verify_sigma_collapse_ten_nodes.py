"""The Sigma record (Tier T25.2, from T24.2): attempt to
supply the labeled (W, p, b) triple via M1 in any
presentation, or sharpen the supply constraint further --
here, extend the function-level collapse quantification
of Section 11.3.11 from nine bare nodes to ten.

Section 11.3.11, Proposition 11.3i (extended in place).
Section 11.3.11 quantified the collapse at three to nine
nodes (generic factors 12, 24, 120, 720, 5040, 40320,
362880).  This suite attempts the M1 supply route again
-- no triple is supplied; a triple is an external
computation's labeled output, and finite checks validate
form, they do not originate one -- and quantifies the
collapse at ten bare nodes (bares 0, ..., 9; poles 1/2,
3/4, 2, 5/2, 3, 7/2, 4, 9/2, 5, 11/2 unless stated):

  (i) DISTINCT COLUMN SUMS (1, 3, 4, 2, 5, 6, 7, 8, 9,
      10): the 13168189440000 distinct canonical records
      realise 3628800 distinct Sigma functions, exactly
      3628800 records per function.
  (ii) NONUPLE-EQUAL COLUMN SUMS (1, 3, 3, 3, 3, 3, 3,
      3, 3, 3): the 13168189440000 records realise only
      10 functions, exactly 1316818944000 records per
      function -- the extra factor 362880 = 9! of the
      equal-sum columns over the generic fibre.
  (iii) REPEATED POLE at distinct sums: 6584094720000
      records, 1814400 functions, 3628800 per function --
      the fibre is unchanged; pole degeneracy halves
      records and functions together, as at three to
      nine nodes.
  (iv) ZERO COLUMN with a duplicated sum
      (1, 3, 3, 0, 4, 5, 6, 7, 8, 9): 13168189440000
      records, 1814400 functions, 7257600 per function.
  (v) CHANNEL BLINDNESS at ten nodes: Sigma depends on
      W only through its column sums; exactly 39916800
      nonnegative-integer two-channel matrices share the
      distinct sums (1, 3, 4, 2, 5, 6, 7, 8, 9, 10)
      (524288 for the nonuple sums
      (1, 3, 3, 3, 3, 3, 3, 3, 3, 3)), all giving the
      same Sigma at a fixed presentation and distinct
      records.

Enumeration note: at ten nodes direct grouping would
range over 13168189440000 records per anchor.  The
counts here are obtained by orbit counting, as in the
eight- and nine-node suites: a Sigma function's key is
the multiset of its (pole, column-sum) pairs (zero-sum
pairs dropped); the fibre of a key is
10!/(product of the factorials of the pair
multiplicities) times the product over sum values of
(column multiplicity factorial).  Two adaptations keep
the ten-node counts in streamed form without storing
the key set (recorded here, in the pattern of the
Rev 36 two-loop suite's enumeration trims): the
assignments of column sums to the canonical pole list
are generated as DISTINCT permutations by a
counter-backtracking generator (no 10! tuple list is
materialised), the fibres are accumulated as a stream
(total, key count, set of fibre values), and at the
repeated-pole anchor the two identical-pole positions
are canonicalised by keeping only the assignments whose
sums there are in nondecreasing order -- the key depends
only on the unordered pair at those positions, so this
enumerates each key exactly once.  The orbit-counting
formula is itself verified in this suite against the
direct brute-force grouping at three and four nodes
(all anchor shapes).  The key grouping is cross-checked
against values at z = 7, ..., 13 on systematic samples
(every 7919th assignment in the streamed order; the
first 120 pole assignments at the identity column
assignment and the first 120 column assignments at the
identity pole assignment, per anchor): sampled keys
have pairwise distinct value vectors, and for every
sampled record the value vector computed directly from
the record equals the value vector of its key.  The
channel counts in (v) are obtained by direct
enumeration of the split counts and cross-checked
against the product formula prod(s + 1); value equality
over the splits is checked on every 10007th split.

Conclusion recorded: the generic collapse factor grows
again with node count -- 3628800 at ten nodes against
362880 at nine, 40320 at eight, 5040 at seven, 720 at
six, 120 at five, 24 at four and 12 at three -- so no
uniform factor exists across node count, and within a
node count column-sum multiplicity remains the dominant
driver; only a labeled triple (W, p, b) in any
presentation supplies the record.  Neither missing
component is supplied here; no self-energy and no
spectrum rate is claimed.

A `wst-sigma-collapse10-v1` record may assert this
outcome only with status
"function-level-collapse-at-ten-nodes-quantified",
m1_supply_attempted True,
function_collapse_quantified_ten_nodes True,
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
from itertools import permutations, product, islice
from collections import Counter
from math import factorial, prod

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = "function-level-collapse-at-ten-nodes-quantified"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified_ten_nodes",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse10-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified_ten_nodes",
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
    base = {"format": "wst-sigma-collapse10-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified_ten_nodes": True,
            "no_uniform_collapse_factor": True,
            "record_determined_by_triple": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

ZS = tuple(F(z) for z in (7, 8, 9, 10, 11, 12, 13))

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

def unique_perms(items):
    c = Counter(items)
    keys = sorted(c)
    n = len(items)
    cur = []
    def rec():
        if len(cur) == n:
            yield tuple(cur)
            return
        for k in keys:
            if c[k]:
                c[k] -= 1
                cur.append(k)
                yield from rec()
                cur.pop()
                c[k] += 1
    yield from rec()

def orbit_stream(sums, poles, tie=None, sample_stride=0):
    """Streamed orbit counting (see the enumeration note
    in the module docstring).  Returns (total, nkeys,
    sorted fibre values, sampled assignments).  `tie` is
    a pair of positions carrying the same pole value;
    assignments are canonicalised there."""
    n = len(sums)
    ms = Counter(sums)
    colfac = prod(factorial(v) for v in ms.values())
    total = 0
    nkeys = 0
    fibres = set()
    samples = []
    for idx, sp in enumerate(unique_perms(sums)):
        if tie is not None and sp[tie[0]] > sp[tie[1]]:
            continue
        pairs = tuple((poles[j], sp[j]) for j in range(n))
        pc = Counter(pairs)
        total += (factorial(n)
                  // prod(factorial(v) for v in pc.values())
                  ) * colfac
        fibres.add((factorial(n)
                    // prod(factorial(v) for v in pc.values())
                    ) * colfac)
        nkeys += 1
        if sample_stride and idx % sample_stride == 0:
            samples.append(sp)
    return total, nkeys, sorted(fibres), samples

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
             F(4), F(9, 2), F(5), F(11, 2)]
    P_rpole = [F(1, 2), F(1, 2), F(2), F(5, 2), F(3), F(7, 2),
               F(4), F(9, 2), F(5), F(11, 2)]
    # Column sums (1, 3, 4, 2, 5, 6, 7, 8, 9, 10), all
    # distinct, columns pairwise distinct.
    W_dist = [[F(1), F(2), F(1), F(0), F(2), F(3), F(3), F(4),
               F(4), F(5)],
              [F(0), F(1), F(3), F(2), F(3), F(3), F(4), F(4),
               F(5), F(5)]]
    # Column sums (1, 3, 3, 3, 3, 3, 3, 3, 3, 3), nonuple
    # coincidence, all ten columns pairwise distinct.
    W_non = [[F(0), F(0), F(1, 4), F(1, 2), F(3, 4), F(1),
              F(5, 4), F(3, 2), F(7, 4), F(2)],
             [F(1), F(3), F(11, 4), F(5, 2), F(9, 4), F(2),
              F(7, 4), F(3, 2), F(5, 4), F(1)]]
    # Column sums (1, 3, 3, 0, 4, 5, 6, 7, 8, 9), zero
    # column + one duplicated sum, columns pairwise
    # distinct.
    W_zero = [[F(1), F(2), F(1), F(0), F(1), F(2), F(3), F(3),
               F(4), F(4)],
              [F(0), F(1), F(2), F(0), F(3), F(3), F(3), F(4),
               F(4), F(5)]]
    for W, sums in ((W_dist, [1, 3, 4, 2, 5, 6, 7, 8, 9, 10]),
                    (W_non, [1, 3, 3, 3, 3, 3, 3, 3, 3, 3]),
                    (W_zero, [1, 3, 3, 0, 4, 5, 6, 7, 8, 9])):
        assert [sum(W[c][j] for c in range(2)) for j in range(10)] \
            == [F(s) for s in sums]; n += 1
        assert len({tuple(W[c][j] for c in range(2))
                    for j in range(10)}) == 10; n += 1
    anchors = []
    tot, nk, fv, samp = orbit_stream(
        [F(s) for s in (1, 3, 4, 2, 5, 6, 7, 8, 9, 10)], P_gen,
        sample_stride=7919)
    assert (tot, nk, fv) == (13168189440000, 3628800, [3628800])
    n += 1
    anchors.append((W_dist, P_gen, samp))
    tot, nk, fv, samp = orbit_stream(
        [F(s) for s in (1, 3, 3, 3, 3, 3, 3, 3, 3, 3)], P_gen,
        sample_stride=7919)
    assert (tot, nk, fv) == (13168189440000, 10, [1316818944000])
    n += 1
    anchors.append((W_non, P_gen, samp))
    tot, nk, fv, samp = orbit_stream(
        [F(s) for s in (1, 3, 4, 2, 5, 6, 7, 8, 9, 10)], P_rpole,
        tie=(0, 1), sample_stride=7919)
    assert (tot, nk, fv) == (6584094720000, 1814400, [3628800])
    n += 1
    anchors.append((W_dist, P_rpole, samp))
    tot, nk, fv, samp = orbit_stream(
        [F(s) for s in (1, 3, 3, 0, 4, 5, 6, 7, 8, 9)], P_gen,
        sample_stride=7919)
    assert (tot, nk, fv) == (13168189440000, 1814400, [7257600])
    n += 1
    anchors.append((W_zero, P_gen, samp))
    # Systematic-sample cross-checks of the key grouping
    # against values at z = 7, ..., 13 (see docstring).
    for W, poles, samp in anchors:
        sums = [sum(W[c][j] for c in range(2)) for j in range(10)]
        vals = []
        idc = tuple(range(10))
        for sp in samp:
            key = tuple(sorted((poles[j], sp[j])
                               for j in range(10) if sp[j] != 0))
            vals.append(key_vals(key))
        assert len(set(vals)) == len(vals); n += 1
        idp = tuple(poles)
        for pp in islice(permutations(poles), 120):
            assert record_vals(pp, idc, W) \
                == key_vals(key_of(pp, idc, sums)); n += 1
        for cp in islice(permutations(range(10)), 120):
            assert record_vals(idp, cp, W) \
                == key_vals(key_of(idp, cp, sums)); n += 1
    # (v) Channel blindness: splits of the column sums,
    # counted by direct enumeration and cross-checked
    # against prod(s + 1); value equality on every
    # 10007th split.
    for totals, count in (([1, 3, 4, 2, 5, 6, 7, 8, 9, 10],
                           39916800),
                          ([1, 3, 3, 3, 3, 3, 3, 3, 3, 3],
                           524288)):
        assert prod(s + 1 for s in totals) == count; n += 1
        ref = None
        seen = 0
        for idx, tops in enumerate(
                product(*[range(s + 1) for s in totals])):
            seen += 1
            if idx % 10007 == 0:
                top = [F(a) for a in tops]
                bot = [F(totals[j]) - top[j] for j in range(10)]
                vals = record_vals(tuple(P_gen), tuple(range(10)),
                                   [top, bot])
                if ref is None:
                    ref = vals
                assert vals == ref; n += 1
        assert seen == count; n += 1
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["status"] = ("function-level-collapse-factor-"
                   "three-million-six-hundred-twenty-eight-"
                   "thousand-eight-hundred-uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified_ten_nodes"] = False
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
    print(f"verify_sigma_collapse_ten_nodes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
