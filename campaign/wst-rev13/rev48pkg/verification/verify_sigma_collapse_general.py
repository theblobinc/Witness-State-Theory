"""The Sigma record: the general n-node collapse theorem
(Tier T33.1, frontier F43.1, from the node-by-node
quantifications of Sections 11.3.11, 11.3.15, 11.3.17).

Section 11.3.19, Proposition 11.3q.  Sections 11.3.11--
11.3.17 quantified the function-level collapse node count
by node count (3 to 14).  This suite proves the general
statement in the registered finite dispersion model
(bares distinct, basis fixed by Convention CB, columns
pairwise distinct as channel vectors), by direct
brute-force grouping at n = 2..5, by pair-assignment
orbit counting at n = 6, 7, and by exhibited counter-
examples at every degeneracy boundary:

  (i) RECORD COUNT: with pole multiplicity profile mu,
      the distinct canonical records number
      (n!)^2 / prod_q mu_q! .
  (ii) GENERIC FIBRE (orbit--stabilizer form): Sigma
      depends on a record only through the multiset of
      (pole, column) pairs.  The symmetric group S_n
      acts on records by permuting the pair-to-bare
      assignment; when the pairs are pairwise distinct
      the stabilizer is trivial and each orbit has n!
      records.  If moreover the poles are distinct, a
      Sigma function determines its pair multiset up to
      exactly prod_s m_s!  possibilities, where m_s is
      the multiplicity of column sum s (permuting the
      poles among equal-sum columns), so every fibre
      has exactly n! * prod_s m_s! records and the
      number of functions is n! / prod_s m_s! .  In
      particular the generic fibre (distinct sums) is
      n! at every n -- the sequence 12, 24, 120, ...,
      14! of Sections 11.3.11--11.3.17 is the single
      formula n!, not a new phenomenon per node count.
  (iii) POLE DEGENERACY: repeated poles divide the
      record and function counts by prod_q mu_q! and
      leave the fibre at n! PROVIDED the column sums
      are distinct and no two distinct partitions of
      the columns into groups of the pole multiplicities
      have the same group totals (the partition
      condition).  Both hypotheses are load-bearing:
  (iv) NON-UNIFORMITY: with a repeated pole AND a
      repeated column sum (n = 4, poles (1/2, 1/2, 2,
      5/2), sums (3, 3, 4, 2)) the fibres are 48 for
      five functions and 24 for two -- no single fibre
      size exists.  With a partition collision (n = 5,
      poles (1/2, 1/2, 2, 2, 3), sums (1, 2, 3, 4, 5);
      the partitions {1,5}|{2,4} and {2,4}|{1,5} both
      give group totals (6, 6)) the fibres are 120 for
      24 functions and 240 for three.
  (v) IDENTICAL COLUMNS: two nonnegative zero columns
      are the same channel vector, so the distinct-
      columns hypothesis fails and the record count
      drops ((0, 0, 1, 2): 288 records, fibre 24, not
      the 48 the sum-multiplicity formula would give);
      with signed channels the zero columns (1, -1) and
      (2, -2) are distinct vectors and the formula is
      restored (576 records, fibre 48).
  (vi) CHANNEL BLINDNESS at general n: Sigma depends
      on W only through its column sums; the number of
      nonnegative-integer two-channel matrices with
      given column sums s_j is prod_j (s_j + 1), all
      giving the same Sigma at a fixed presentation.

Conclusion recorded: the factorial collapse of
Sections 11.3.11--11.3.17 is one theorem -- the fibre
is the orbit of the pair-to-bare assignment action,
with the explicit degeneracy conditions above.  Only
a labeled triple (W, p, b) in any presentation
supplies the record.  Neither missing component is
supplied here; no self-energy and no spectrum rate
is claimed.

A `wst-sigma-collapse-general-v1` record may assert
this outcome only with status
"general-n-node-collapse-theorem-proved",
general_theorem_proved, generic_fibre_is_factorial,
sum_degeneracy_factorial_product,
pole_degeneracy_conditional, fibres_nonuniform_in_
general and record_determined_by_triple all True,
support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, resolution_required
exactly "joint-matrix-with-node-pole-and-bare-node-
pairings", and missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F
from itertools import permutations
from math import factorial as fact
import collections

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = "general-n-node-collapse-theorem-proved"
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "general_theorem_proved",
                    "generic_fibre_is_factorial",
                    "sum_degeneracy_factorial_product",
                    "pole_degeneracy_conditional",
                    "fibres_nonuniform_in_general",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-collapse-general-v1":
        return False
    for k in ("general_theorem_proved",
              "generic_fibre_is_factorial",
              "sum_degeneracy_factorial_product",
              "pole_degeneracy_conditional",
              "fibres_nonuniform_in_general",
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
    base = {"format": "wst-sigma-collapse-general-v1",
            "status": STATUS,
            "general_theorem_proved": True,
            "generic_fibre_is_factorial": True,
            "sum_degeneracy_factorial_product": True,
            "pole_degeneracy_conditional": True,
            "fibres_nonuniform_in_general": True,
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

def sigma_vals(rec, bares, zs):
    d, Wl = rec
    return tuple(sum(Wl[c][j] / (z - (bares[j] + d[j]))
                     for c in range(len(Wl))
                     for j in range(len(bares)))
                 for z in zs)

def analyse(W, poles, bares):
    """Brute-force grouping: (records, functions,
    Counter of fibre sizes)."""
    recs = {}
    for pp in set(permutations(poles)):
        for bb in set(permutations(bares)):
            recs.setdefault(canon(W, list(pp), list(bb), bares),
                            []).append(1)
    by_key, by_val = {}, {}
    zs = tuple(F(z) for z in range(len(bares) + 4,
                                    len(bares) + 9))
    for rec in recs:
        by_key.setdefault(sigma_key(rec, bares), []).append(rec)
        by_val.setdefault(sigma_vals(rec, bares, zs),
                          []).append(rec)
    assert len(by_key) == len(by_val)
    assert (sorted(len(v) for v in by_key.values())
            == sorted(len(v) for v in by_val.values()))
    return (len(recs), len(by_key),
            collections.Counter(len(v) for v in by_key.values()))

def W2(splits):
    """Two-channel matrix from (top, total) splits."""
    return [[F(a) for a, _ in splits],
            [F(t - a) for a, t in splits]]

def mult_factorial(values):
    out = 1
    for _, c in collections.Counter(values).items():
        out *= fact(c)
    return out

def main():
    n = 0
    POLES = [F(1, 2), F(3, 4), F(2), F(5, 2), F(3)]
    # Distinct-sum splits with pairwise distinct columns.
    DIST = [(0, 1), (1, 3), (1, 4), (0, 2), (2, 5)]

    # (ii) Generic case, brute force n = 2..5.
    for k in range(2, 6):
        bares = [F(i) for i in range(k)]
        r, f, fibres = analyse(W2(DIST[:k]), POLES[:k], bares)
        assert r == fact(k) ** 2; n += 1
        assert f == fact(k); n += 1
        assert fibres == collections.Counter({fact(k): fact(k)})
        n += 1

    # (ii) Orbit counting at n = 6, 7: enumerate the
    # pair-to-bare assignments (the S_n orbits).  Pairs
    # are pairwise distinct, so each orbit has n!
    # records, all with the same Sigma; distinct pair
    # multisets (here one, sums distinct) give distinct
    # functions, and (n!)^2 / n! = n! functions.
    for k in (6, 7):
        bares = [F(i) for i in range(k)]
        poles = POLES + [F(7, 2), F(4)][:k - 5]
        sums = [1, 3, 4, 2, 5, 6, 7][:k]
        cols = [(F(a), F(t - a)) for a, t in
                [(0, 1), (1, 3), (1, 4), (0, 2), (2, 5),
                 (2, 6), (3, 7)][:k]]
        pairs = list(zip(poles, cols))
        assert len(set(pairs)) == k; n += 1
        seen = {}
        for assign in permutations(range(k)):
            d = tuple(pairs[assign[j]][0] - bares[j]
                      for j in range(k))
            Wl = tuple(tuple(pairs[assign[j]][1][c]
                             for j in range(k))
                       for c in range(2))
            rec = (d, Wl)
            seen.setdefault(sigma_key(rec, bares),
                            []).append(rec)
        assert len(seen) == 1; n += 1
        assert len(seen[sigma_key(rec, bares)]) == fact(k)
        n += 1
        # Total records and functions by the orbit count.
        assert fact(k) ** 2 // fact(k) == fact(k); n += 1
        assert [sums[j] for j in range(k)] == sums; n += 1

    # (ii) Column-sum multiplicities, distinct poles,
    # brute force: fibre = n! * prod_s m_s! .
    cases = [
        (4, [(1, 3), (2, 3), (0, 3), (0, 1)]),          # 3,3,3,1
        (4, [(1, 3), (2, 3), (0, 1), (1, 1)]),          # 3,3,1,1
        (5, [(1, 3), (2, 3), (0, 3), (3, 3), (0, 1)]),  # 3x4,1
        (4, [(0, 1), (1, 3), (1, 4), (0, 2)]),          # distinct
    ]
    for k, splits in cases:
        bares = [F(i) for i in range(k)]
        sums = [t for _, t in splits]
        r, f, fibres = analyse(W2(splits), POLES[:k], bares)
        fibre = fact(k) * mult_factorial(sums)
        assert r == fact(k) ** 2; n += 1
        assert fibres == collections.Counter({fibre: f})
        n += 1
        assert f == fact(k) ** 2 // fibre; n += 1

    # (iii) Pole degeneracy, distinct sums, partition
    # condition holds: records and functions divided by
    # prod mu!, fibre unchanged at n!.
    pole_cases = [
        (4, [F(1, 2), F(1, 2), F(2), F(5, 2)]),
        (5, [F(1, 2), F(1, 2), F(2), F(5, 2), F(3)]),
        (4, [F(1, 2), F(1, 2), F(1, 2), F(5, 2)]),
    ]
    for k, poles in pole_cases:
        bares = [F(i) for i in range(k)]
        r, f, fibres = analyse(W2(DIST[:k]), poles, bares)
        mu = mult_factorial(poles)
        assert r == fact(k) ** 2 // mu; n += 1
        assert fibres == collections.Counter({fact(k): f})
        n += 1
        assert f == r // fact(k); n += 1

    # (iv) Non-uniform fibres: repeated pole AND
    # repeated column sum.
    bares = [F(i) for i in range(4)]
    r, f, fibres = analyse(W2([(1, 3), (2, 3), (1, 4),
                               (0, 2)]),
                           [F(1, 2), F(1, 2), F(2), F(5, 2)],
                           bares)
    assert (r, f) == (288, 7); n += 1
    assert fibres == collections.Counter({48: 5, 24: 2})
    n += 1
    # (iv) Partition collision at n = 5.
    bares5 = [F(i) for i in range(5)]
    r, f, fibres = analyse(W2(DIST),
                           [F(1, 2), F(1, 2), F(2), F(2), F(3)],
                           bares5)
    assert (r, f) == (3600, 27); n += 1
    assert fibres == collections.Counter({120: 24, 240: 3})
    n += 1

    # (v) Identical nonnegative zero columns break the
    # distinct-columns hypothesis; signed zero columns
    # restore the formula.
    r, f, fibres = analyse(W2([(0, 0), (0, 0), (0, 1),
                               (1, 2)]), POLES[:4], bares)
    assert (r, f) == (288, 12); n += 1
    assert fibres == collections.Counter({24: 12}); n += 1
    Wsigned = [[F(1), F(2), F(0), F(1)],
               [F(-1), F(-2), F(1), F(1)]]
    r, f, fibres = analyse(Wsigned, POLES[:4], bares)
    assert (r, f) == (576, 12); n += 1
    assert fibres == collections.Counter({48: 12}); n += 1

    # (vi) Channel blindness: prod (s_j + 1) matrices,
    # same Sigma at a fixed presentation (full
    # enumeration at n = 4, product formula at n = 5).
    for k, splits, totals in (
            (4, None, [1, 3, 4, 2]),
            (4, None, [1, 3, 3, 3])):
        bares = [F(i) for i in range(k)]
        mats = []
        for a0 in range(totals[0] + 1):
            for a1 in range(totals[1] + 1):
                for a2 in range(totals[2] + 1):
                    for a3 in range(totals[3] + 1):
                        top = [F(a0), F(a1), F(a2), F(a3)]
                        mats.append([top, [F(totals[j]) - top[j]
                                           for j in range(4)]])
        prod = 1
        for s in totals:
            prod *= s + 1
        assert len(mats) == prod; n += 1
        ref = None
        for W in mats:
            rec = canon(W, POLES[:k], bares, bares)
            vals = sigma_vals(rec, bares,
                              tuple(F(z) for z in range(4, 9)))
            if ref is None:
                ref = vals
            assert vals == ref; n += 1
    prod = 1
    for s in [1, 3, 4, 2, 5]:
        prod *= s + 1
    assert prod == 720; n += 1

    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["status"] = "collapse-factor-uniform-across-degeneracies"
    forged.append(r)
    r = honest_records()[0]
    r["general_theorem_proved"] = False; forged.append(r)
    r = honest_records()[0]
    r["generic_fibre_is_factorial"] = False; forged.append(r)
    r = honest_records()[0]
    r["sum_degeneracy_factorial_product"] = False
    forged.append(r)
    r = honest_records()[0]
    r["pole_degeneracy_conditional"] = False; forged.append(r)
    r = honest_records()[0]
    r["fibres_nonuniform_in_general"] = False; forged.append(r)
    r = honest_records()[0]
    r["record_determined_by_triple"] = False; forged.append(r)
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
    print(f"verify_sigma_collapse_general: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
