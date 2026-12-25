"""The Sigma record (Tier T30.6, from T28.2): attempt to
supply the labeled (W, p, b) triple via M1 in any
presentation, or sharpen the supply constraint further --
here, extend the function-level collapse quantification
of Section 11.3.11 from twelve bare nodes to thirteen.

Section 11.3.15, Proposition 11.3m. This suite attempts
the M1 supply route again -- no triple is supplied; a
triple is an external computation's labeled output, and
finite checks validate form, they do not originate one
-- and quantifies the collapse at thirteen bare nodes
(bares 0, ..., 12; poles 1/2, 3/4, 2, 5/2, 3, 7/2, 4,
9/2, 5, 11/2, 6, 13/2, 7 unless stated):

  (i) DISTINCT COLUMN SUMS (1, 3, 4, 2, 5, 6, 7, 8, 9,
      10, 11, 12, 13): the 38775788043632640000 distinct
      canonical records realise 6227020800 distinct
      Sigma functions, exactly 6227020800 records per
      function.
  (ii) DODECUPLE-EQUAL COLUMN SUMS (1, 3, 3, 3, 3, 3,
      3, 3, 3, 3, 3, 3, 3): the 38775788043632640000
      records realise only 13 functions, exactly
      2982752926433280000 records per function -- the
      extra factor 479001600 = 12! of the equal-sum
      columns over the generic fibre.
  (iii) REPEATED POLE at distinct sums:
      19387894021816320000 records, 3113510400
      functions, 6227020800 per function -- the fibre
      is unchanged; pole degeneracy halves records and
      functions together, as at three to twelve nodes.
  (iv) ZERO COLUMN with a duplicated sum
      (1, 3, 3, 0, 4, 5, 6, 7, 8, 9, 10, 11, 12):
      38775788043632640000 records, 3113510400
      functions, 12454041600 per function.
  (v) CHANNEL BLINDNESS at thirteen nodes: Sigma
      depends on W only through its column sums; exactly
      87178291200 nonnegative-integer two-channel
      matrices share the distinct sums (1, 3, 4, 2, 5,
      6, 7, 8, 9, 10, 11, 12, 13) (33554432 for the
      dodecuple sums (1, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3,
      3, 3)), all giving the same Sigma at a fixed
      presentation and distinct records.

Enumeration note: at thirteen nodes the counts are
obtained by the ANALYTIC orbit count of the twelve-node
suite: for an anchor whose keys all carry one fibre
value, total = (number of distinct canonical sum
assignments) x (fibre of one assignment), where the
assignment count is n! / prod(factorials of the
column-sum multiplicities), halved under the
repeated-pole canonicalisation (the tied pole positions
carry distinct sums at this anchor, so canonicalisation
pairs assignments exactly), and the single-assignment
fibre is n! / prod(factorials of the (pole, sum) pair
multiplicities) x prod(factorials of the column-sum
multiplicities), evaluated at the identity assignment.
The analytic count is itself verified in this suite
against the direct brute-force grouping at three and
four nodes and against streamed orbit counting at five,
six and seven nodes, for every anchor shape (distinct /
maximally equal / repeated pole / zero column with a
duplicated sum). The key grouping at thirteen nodes is
cross-checked against values at z = 8, ..., 14 on
systematic samples (the first 300 distinct sum
assignments per anchor have pairwise distinct value
vectors; the first 120 pole assignments at the identity
column assignment and the first 120 column assignments
at the identity pole assignment, per anchor, satisfy
record value = key value). The channel counts in (v)
are obtained by an independent dynamic-programming
count of the split tuples (a convolution over columns,
not the product formula), cross-checked against
prod(s + 1); direct enumeration of all splits is
performed only for the dodecuple anchor (33554432
splits, value equality checked on every 10007th split),
and value equality for the distinct anchor is checked
on a deterministic sample of 2000 splits (the first
1000 lexicographic splits, the last split, and 999
seeded pseudo-random splits).

Conclusion recorded: the generic collapse factor grows
again with node count -- 6227020800 at thirteen nodes
against 479001600 at twelve, 39916800 at eleven,
3628800 at ten, 362880 at nine, 40320 at eight, 5040
at seven, 720 at six, 120 at five, 24 at four and 12 at
three -- so no uniform factor exists across node count,
and within a node count column-sum multiplicity remains
the dominant driver; only a labeled triple (W, p, b) in
any presentation supplies the record. Neither missing
component is supplied here; no self-energy and no
spectrum rate is claimed.

A `wst-sigma-collapse13-v1` record may assert this
outcome only with status
"function-level-collapse-at-thirteen-nodes-quantified",
m1_supply_attempted True,
function_collapse_quantified_thirteen_nodes True,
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
import random

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = "function-level-collapse-at-thirteen-nodes-quantified"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified_thirteen_nodes",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse12-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified_thirteen_nodes",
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
    base = {"format": "wst-sigma-collapse12-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified_thirteen_nodes": True,
            "no_uniform_collapse_factor": True,
            "record_determined_by_triple": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

ZS = tuple(F(z) for z in (8, 9, 10, 11, 12, 13, 14))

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

def orbit_stream(sums, poles, tie=None):
    """Streamed orbit counting (the ten-node method).
    Returns (total, nkeys, sorted fibre values)."""
    n = len(sums)
    ms = Counter(sums)
    colfac = prod(factorial(v) for v in ms.values())
    total = 0
    nkeys = 0
    fibres = set()
    for sp in unique_perms(sums):
        if tie is not None and sp[tie[0]] > sp[tie[1]]:
            continue
        pairs = tuple((poles[j], sp[j]) for j in range(n))
        pc = Counter(pairs)
        f = (factorial(n)
             // prod(factorial(v) for v in pc.values())) * colfac
        total += f
        fibres.add(f)
        nkeys += 1
    return total, nkeys, sorted(fibres)

def analytic_count(sums, poles, tie=None):
    """Analytic orbit count (see the enumeration note).
    Valid for the anchor shapes used here, whose keys all
    carry a single fibre value; the tie canonicalisation
    requires distinct sums (asserted by the caller)."""
    n = len(sums)
    ms = Counter(sums)
    colfac = prod(factorial(v) for v in ms.values())
    nassign = factorial(n) // prod(factorial(v) for v in ms.values())
    if tie is not None:
        assert len(set(sums)) == n
        nassign //= 2
    pairs = tuple((poles[j], sums[j]) for j in range(n))
    pc = Counter(pairs)
    fibre = (factorial(n)
             // prod(factorial(v) for v in pc.values())) * colfac
    return nassign * fibre, nassign, [fibre]

def dp_split_count(totals):
    """Independent count of the nonnegative split tuples:
    convolve the per-column choices (0..s) column by
    column and read off the total number of tuples."""
    dp = [1]
    for s in totals:
        ndp = [0] * (len(dp) + s)
        for i, v in enumerate(dp):
            for a in range(s + 1):
                ndp[i + a] += v
        dp = ndp
    return sum(dp)

def main():
    n = 0
    # --- the orbit formula against brute force (3, 4) ---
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
    # --- analytic count vs streamed orbit count at ---
    # --- five, six and seven nodes, every anchor shape ---
    base_poles = [F(1, 2), F(3, 4), F(2), F(5, 2), F(3),
                  F(7, 2), F(4)]
    for m in (5, 6, 7):
        poles_m = base_poles[:m]
        rpole_m = [poles_m[0]] + poles_m[:m - 1][0:1] \
            + poles_m[2:m]
        rpole_m = [F(1, 2), F(1, 2)] + poles_m[2:m]
        distinct_m = [F(s) for s in
                      ([1, 3, 4, 2, 5, 6, 7][:m])]
        equal_m = [F(1)] + [F(3)] * (m - 1)
        zero_m = [F(s) for s in
                  ([1, 3, 3, 0, 4, 5, 6][:m])]
        for sums_m, poles_a, tie in (
                (distinct_m, poles_m, None),
                (equal_m, poles_m, None),
                (distinct_m, rpole_m, (0, 1)),
                (zero_m, poles_m, None)):
            assert orbit_stream(sums_m, poles_a, tie) \
                == analytic_count(sums_m, poles_a, tie); n += 1
    # --- thirteen-node anchors, analytic counts ---
    P_gen = [F(1, 2), F(3, 4), F(2), F(5, 2), F(3), F(7, 2),
             F(4), F(9, 2), F(5), F(11, 2), F(6), F(13, 2),
             F(7)]
    P_rpole = [F(1, 2), F(1, 2), F(2), F(5, 2), F(3), F(7, 2),
               F(4), F(9, 2), F(5), F(11, 2), F(6), F(13, 2),
             F(7)]
    W_dist = [[F(1), F(2), F(1), F(0), F(2), F(3), F(3), F(4),
               F(4), F(5), F(6), F(6), F(7)],
              [F(0), F(1), F(3), F(2), F(3), F(3), F(4), F(4),
               F(5), F(5), F(5), F(6), F(6)]]
    W_dec = [[F(0), F(0), F(1, 4), F(1, 2), F(3, 4), F(1),
              F(5, 4), F(3, 2), F(7, 4), F(2), F(9, 4), F(5, 2),
              F(11, 4)],
             [F(1), F(3), F(11, 4), F(5, 2), F(9, 4), F(2),
              F(7, 4), F(3, 2), F(5, 4), F(1), F(3, 4), F(1, 2),
              F(1, 4)]]
    W_zero = [[F(1), F(2), F(1), F(0), F(1), F(2), F(3), F(3),
               F(4), F(4), F(5), F(5), F(6)],
              [F(0), F(1), F(2), F(0), F(3), F(3), F(3), F(4),
               F(4), F(5), F(5), F(6), F(6)]]
    S_dist = [1, 3, 4, 2, 5, 6, 7, 8, 9, 10, 11, 12, 13]
    S_dec = [1] + [3] * 12
    S_zero = [1, 3, 3, 0, 4, 5, 6, 7, 8, 9, 10, 11, 12]
    for W, sums in ((W_dist, S_dist), (W_dec, S_dec),
                    (W_zero, S_zero)):
        assert [sum(W[c][j] for c in range(2)) for j in range(13)] \
            == [F(s) for s in sums]; n += 1
        assert len({tuple(W[c][j] for c in range(2))
                    for j in range(13)}) == 13; n += 1
    anchors = []
    tot, nk, fv = analytic_count([F(s) for s in S_dist], P_gen)
    assert (tot, nk, fv) == (38775788043632640000, 6227020800,
                             [6227020800]); n += 1
    anchors.append((W_dist, P_gen, None))
    tot, nk, fv = analytic_count([F(s) for s in S_dec], P_gen)
    assert (tot, nk, fv) == (38775788043632640000, 13,
                             [2982752926433280000]); n += 1
    anchors.append((W_dec, P_gen, None))
    tot, nk, fv = analytic_count([F(s) for s in S_dist], P_rpole,
                                 tie=(0, 1))
    assert (tot, nk, fv) == (19387894021816320000, 3113510400,
                             [6227020800]); n += 1
    anchors.append((W_dist, P_rpole, (0, 1)))
    tot, nk, fv = analytic_count([F(s) for s in S_zero], P_gen)
    assert (tot, nk, fv) == (38775788043632640000, 3113510400,
                             [12454041600]); n += 1
    anchors.append((W_zero, P_gen, None))
    # --- systematic-sample cross-checks of the key ---
    # --- grouping against values at z = 8, ..., 14 ---
    for W, poles, tie in anchors:
        sums = [sum(W[c][j] for c in range(2)) for j in range(13)]
        vals = []
        for sp in islice(unique_perms(sums), 300):
            if tie is not None and sp[tie[0]] > sp[tie[1]]:
                continue
            key = tuple(sorted((poles[j], sp[j])
                               for j in range(13) if sp[j] != 0))
            vals.append(key_vals(key))
        assert len(set(vals)) == len(vals); n += 1
        idc = tuple(range(13))
        idp = tuple(poles)
        for pp in islice(permutations(poles), 120):
            assert record_vals(pp, idc, W) \
                == key_vals(key_of(pp, idc, sums)); n += 1
        for cp in islice(permutations(range(13)), 120):
            assert record_vals(idp, cp, W) \
                == key_vals(key_of(idp, cp, sums)); n += 1
    # --- (v) channel blindness ---
    for totals, count in ((S_dist, 87178291200),
                          (S_dec, 33554432)):
        assert prod(s + 1 for s in totals) == count; n += 1
        assert dp_split_count(totals) == count; n += 1
    # dodecuple anchor: full enumeration, value equality on
    # every 10007th split.
    ref = None
    seen = 0
    for idx, tops in enumerate(
            product(*[range(s + 1) for s in S_dec])):
        seen += 1
        if idx % 10007 == 0:
            top = [F(a) for a in tops]
            bot = [F(S_dec[j]) - top[j] for j in range(13)]
            vals = record_vals(tuple(P_gen), tuple(range(13)),
                               [top, bot])
            if ref is None:
                ref = vals
            assert vals == ref; n += 1
    assert seen == 33554432; n += 1
    # distinct anchor: deterministic sample of splits.
    rng = random.Random(20261212)
    sample = []
    for tops in islice(product(*[range(s + 1) for s in S_dist]),
                       1000):
        sample.append(tops)
    sample.append(tuple(S_dist))
    for _ in range(999):
        sample.append(tuple(rng.randint(0, s) for s in S_dist))
    ref = None
    for tops in sample:
        top = [F(a) for a in tops]
        bot = [F(S_dist[j]) - top[j] for j in range(13)]
        vals = record_vals(tuple(P_gen), tuple(range(13)),
                           [top, bot])
        if ref is None:
            ref = vals
        assert vals == ref; n += 1
    # --- record form ---
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["status"] = ("function-level-collapse-factor-"
                   "six-billion-two-hundred-twenty-seven-"
                   "million-uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified_thirteen_nodes"] = False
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
    print(f"verify_sigma_collapse_thirteen_nodes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
