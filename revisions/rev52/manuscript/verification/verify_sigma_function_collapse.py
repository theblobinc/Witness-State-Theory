"""The Sigma record, twelfth attempt (Tier T18.2, from
T17.2): attempt to supply the (W, p, b) triple via M1 in
any presentation, or sharpen further -- here, quantify
exactly what unlabeled and function-level M1 outputs
collapse, at generic and degenerate anchors.

Section 11.3.19, Proposition 11.3q.  Section 11.3.18
showed the M1 dependence is determination, not recovery,
and that at ONE anchor (two identical columns) the 18
records realise only 3 Sigma functions, 6 per function.
This suite attempts the M1 supply route a twelfth time --
no triple is supplied; a triple is an external
computation's labeled output -- and quantifies the
function-level collapse at six anchors:

  (i) REPEATED-SUM ANCHOR: the 36 distinct records of
      Section 11.3.18(ii) realise only 3 distinct Sigma
      functions, exactly 12 records per function.  The
      column sums are (1, 3, 3): the repeated sum carries
      the multiplicity correction 2! of Proposition 11.3q,
      so the fibre is 3! x 2! = 12, not the generic 3! = 6
      of the distinct-sum anchor (sums (1, 3, 4)) -- the
      naming follows Sections 11.3i and 11.3q as corrected
      at the fiftieth revision.
  (ii) NO UNIFORM COLLAPSE FACTOR: at the repeated-pole
      anchor the 18 records realise 2 functions with
      fibres 12 and 6; at the both-degeneracies anchor
      the 9 records realise 2 functions with fibres 6
      and 3.  The factor 6 of Section 11.3.18(iii) is
      anchor-specific; no anchor-independent factor
      exists.
  (iii) ZERO COLUMN: at the anchor with column sums
      (1, 3, 0) the 36 records realise 6 distinct
      functions, 6 per function -- the zero column's
      pole carries residue 0 and is invisible, yet the
      six assignments of the remaining poles to the two
      nonzero columns give six distinct functions.
  (iv) CHANNEL BLINDNESS: Sigma depends on W only
      through its column sums.  At the repeated-sum
      anchor exactly 32 nonnegative-integer two-channel
      matrices share the column sums (1, 3, 3); at a
      fixed presentation all 32 give the same Sigma
      and 32 distinct records.  (Rational splits are
      infinite -- stated in the text, not counted.)

Conclusion recorded: a function-level M1 output
collapses the record by an anchor-dependent factor
(12; 6; mixed 12/6; mixed 6/3; 6; 6 at the six anchors
checked); an unlabeled output collapses exactly as in
Section 11.3.18(ii); only a labeled triple (W, p, b)
in any presentation supplies the record.  Neither
missing component is supplied here; no self-energy
and no spectrum rate is claimed.

A `wst-sigma-function-collapse-v1` record may assert
this outcome only with status
"function-level-collapse-quantified-no-uniform-factor",
m1_supply_attempted True, function_collapse_quantified
True, no_uniform_collapse_factor True,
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
STATUS = ("function-level-collapse-quantified-"
          "no-uniform-factor")
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "function_collapse_quantified",
                    "no_uniform_collapse_factor",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-function-collapse-v1":
        return False
    for k in ("m1_supply_attempted",
              "function_collapse_quantified",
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
    base = {"format": "wst-sigma-function-collapse-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "function_collapse_quantified": True,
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
    bares = [F(0), F(1), F(2)]
    W_gen = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    P_gen = [F(1, 2), F(3, 4), F(2)]
    W_dcol = [[F(1), F(1), F(0)], [F(0), F(0), F(3)]]
    P_rpole = [F(1, 2), F(1, 2), F(2)]
    W_zcol = [[F(1), F(2), F(0)], [F(0), F(1), F(0)]]
    # (i) Generic anchor: 36 records, 3 functions, 12 each.
    r, f, s = fibre_sizes(W_gen, P_gen, bares)
    assert (r, f, s) == (36, 3, [12, 12, 12]); n += 1
    # Section 11.3.18(iii) anchor re-checked: 18, 3, 6 each.
    r, f, s = fibre_sizes(W_dcol, P_gen, bares)
    assert (r, f, s) == (18, 3, [6, 6, 6]); n += 1
    # (ii) Repeated pole: 18 records, 2 functions, 12 + 6.
    r, f, s = fibre_sizes(W_gen, P_rpole, bares)
    assert (r, f, s) == (18, 2, [6, 12]); n += 1
    # (ii) Both degeneracies: 9 records, 2 functions, 6 + 3.
    r, f, s = fibre_sizes(W_dcol, P_rpole, bares)
    assert (r, f, s) == (9, 2, [3, 6]); n += 1
    # (iii) Zero column: 36 records, 6 functions, 6 each.
    r, f, s = fibre_sizes(W_zcol, P_gen, bares)
    assert (r, f, s) == (36, 6, [6, 6, 6, 6, 6, 6]); n += 1
    # Zero column + repeated pole: 18, 3 functions, 6 each.
    r, f, s = fibre_sizes(W_zcol, P_rpole, bares)
    assert (r, f, s) == (18, 3, [6, 6, 6]); n += 1
    # (iv) Channel blindness at the repeated-sum anchor: column
    # sums (1, 3, 3); exactly 32 nonnegative-integer
    # two-channel splits; at a fixed presentation all give
    # the same Sigma and distinct records.
    totals = [sum(W_gen[c][j] for c in range(2))
              for j in range(3)]
    assert totals == [F(1), F(3), F(3)]; n += 1
    splits = []
    for a0 in range(2):
        for a1 in range(4):
            for a2 in range(4):
                top = [F(a0), F(a1), F(a2)]
                bot = [totals[j] - top[j] for j in range(3)]
                splits.append([top, bot])
    assert len(splits) == 32; n += 1
    p_fix = list(P_gen)
    b_fix = list(bares)
    ref = None
    seen_recs = set()
    for W in splits:
        rec = canon(W, p_fix, b_fix, bares)
        seen_recs.add(rec)
        vals = sigma_vals(rec, bares)
        if ref is None:
            ref = vals
        assert vals == ref; n += 1
    assert len(seen_recs) == 32; n += 1
    # Zero-column anchor splits: column sums (1, 3, 0) give
    # exactly 8 nonnegative-integer two-channel splits.
    totals_z = [sum(W_zcol[c][j] for c in range(2))
                for j in range(3)]
    assert totals_z == [F(1), F(3), F(0)]; n += 1
    cnt = 0
    for a0 in range(2):
        for a1 in range(4):
            for a2 in range(1):
                cnt += 1
    assert cnt == 8; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["status"] = ("function-level-collapse-factor-six-"
                   "uniform")
    forged.append(r)
    r = honest_records()[0]
    r["function_collapse_quantified"] = False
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
    print(f"verify_sigma_function_collapse: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
