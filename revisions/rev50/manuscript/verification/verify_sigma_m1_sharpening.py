"""The Sigma record, eleventh attempt (Tier T17.2, from T16.2):
attempt to supply the (W, p, b) triple via M1, or sharpen
the M1 dependence.

Section 11.3.18, Proposition 11.3p.  Section 11.3.17 closed
the record's typing: the joint matrix W with both pairings
p (node-pole) and b (column--bare-node) determines the
record.  Its joint-injectivity statement (ii), however, was
proved at anchor data with pairwise distinct columns and
distinct poles.  This suite attempts the M1 supply route
once more -- no triple is supplied; a triple is an external
computation's labeled output -- and sharpens the M1
dependence to an exact statement about DETERMINATION
versus RECOVERY:

  (i) SUFFICIENCY IS GENERICITY-FREE: the extraction /
      reconstruction identity of Section 11.3.17 holds on
      grids that include repeated poles, repeated columns
      and a zero column.  Determination of the record by
      the triple needs no distinctness hypothesis at all.
  (ii) RECOVERY FAILS EXACTLY UNDER DEGENERACY: at the
      generic anchor the 36 pairing pairs give 36 distinct
      records; with two identical columns they give 18;
      with a repeated pole they give 18; with both
      degeneracies they give 9.  The pairing pair is
      recoverable from the record only in the generic
      case -- but recovery is not what M1 must deliver.
  (iii) THE FUNCTION COLLAPSES FURTHER: at the degenerate-
      column anchor, the 18 distinct records realise only
      3 distinct Sigma functions, 6 records per function.
      Even at degenerate data the record is strictly
      finer than the function it determines.
  (iv) PRESENTATION INDEPENDENCE HOLDS UNDER DEGENERACY:
      simultaneous column permutation of (W, p, b) leaves
      the canonical record unchanged, degenerate or not.

Conclusion recorded: the dependence on M1 is exactly
determination, not recovery -- M1 at full resolution
supplies the record iff it delivers a labeled triple
(W, p, b) in ANY presentation, however degenerate; no
genericity side condition on M1's output is required, and
no unlabeled or function-level output of M1 suffices,
since the record is finer than the function by the exact
factor in (iii).  Neither missing component is supplied
here; no self-energy and no spectrum rate is claimed.

A `wst-sigma-m1-sharpening-v1` record may assert this
outcome only with status
"sufficiency-generically-free-m1-dependence-exact-determination",
m1_supply_attempted True,
sufficiency_generically_free True,
m1_dependence_exact True,
record_determined_by_triple True,
support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, resolution_required
exactly "joint-matrix-with-node-pole-and-bare-node-pairings",
and missing_record_components exactly
["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F
from itertools import permutations

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]
STATUS = ("sufficiency-generically-free-m1-dependence-"
          "exact-determination")
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "m1_supply_attempted",
                    "sufficiency_generically_free",
                    "m1_dependence_exact",
                    "record_determined_by_triple",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-m1-sharpening-v1":
        return False
    for k in ("m1_supply_attempted",
              "sufficiency_generically_free",
              "m1_dependence_exact",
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
    base = {"format": "wst-sigma-m1-sharpening-v1",
            "status": STATUS,
            "m1_supply_attempted": True,
            "sufficiency_generically_free": True,
            "m1_dependence_exact": True,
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

def sigma_labeled(rec, bares, z):
    d, Wl = rec
    return sum(Wl[c][j] / (z - (bares[j] + d[j]))
               for c in range(len(Wl)) for j in range(len(bares)))

def sigma_presented(W, p, z):
    return sum(W[c][i] / (z - p[i])
               for c in range(len(W)) for i in range(len(p)))

def distinct_records(W, poles, bares):
    recs = {}
    for pp in set(permutations(poles)):
        for bb in set(permutations(bares)):
            recs.setdefault(canon(W, list(pp), list(bb), bares),
                            []).append((pp, bb))
    return recs

def main():
    n = 0
    bares = [F(0), F(1), F(2)]
    W_gen = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    P_gen = [F(1, 2), F(3, 4), F(2)]
    # Degenerate anchors.
    W_dcol = [[F(1), F(1), F(0)], [F(0), F(0), F(3)]]
    P_dcol = [F(1, 2), F(3, 4), F(2)]
    W_rpole = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    P_rpole = [F(1, 2), F(1, 2), F(2)]
    # (ii) Recovery counts: generic 36, one degeneracy 18,
    # the other degeneracy 18, both degeneracies 9.
    assert len(distinct_records(W_gen, P_gen, bares)) == 36
    n += 1
    assert len(distinct_records(W_dcol, P_dcol, bares)) == 18
    n += 1
    assert len(distinct_records(W_rpole, P_rpole, bares)) == 18
    n += 1
    assert len(distinct_records(W_dcol, P_rpole, bares)) == 9
    n += 1
    # (iii) At the degenerate-column anchor the 18 records
    # realise only 3 Sigma functions, 6 records each.
    recs = distinct_records(W_dcol, P_dcol, bares)
    fibres = {}
    for rec in recs:
        sig = tuple(sigma_labeled(rec, bares, z)
                    for z in (F(4), F(5), F(6), F(7)))
        fibres.setdefault(sig, []).append(rec)
    assert len(fibres) == 3; n += 1
    for sig, rs in fibres.items():
        assert len(rs) == 6; n += 1
    # (i) Genericity-free sufficiency grid: matrices with
    # repeated and zero columns, pole triples with a
    # repeated pole, all distinct pairing presentations.
    grids_W = [
        [[F(1), F(2), F(0)], [F(0), F(1), F(3)]],
        [[F(1), F(1), F(0)], [F(0), F(0), F(3)]],
        [[F(2), F(2), F(2)], [F(-1), F(-1), F(0)]],
        [[F(0), F(3), F(3)], [F(1), F(0), F(0)],
         [F(2), F(1), F(1)]],
    ]
    grids_P = [[F(1, 2), F(3, 4), F(2)],
               [F(1, 2), F(1, 2), F(2)],
               [F(-1), F(3), F(3)],
               [F(2), F(2), F(2)]]
    grids_B = [[F(0), F(1), F(2)],
               [F(0), F(2), F(3)],
               [F(-2), F(0), F(1)]]
    for Wg in grids_W:
        for Pg in grids_P:
            for Bg in grids_B:
                for pp in set(permutations(Pg)):
                    for bb in set(permutations(Bg)):
                        rec = canon(Wg, list(pp), list(bb), Bg)
                        d, Wl = rec
                        inv = {bb[i]: i for i in range(3)}
                        for j, beta in enumerate(Bg):
                            assert beta + d[j] == pp[inv[beta]]
                            n += 1
                        for z in (F(7), F(8)):
                            assert sigma_labeled(rec, Bg, z) == \
                                sigma_presented(Wg, list(pp), z)
                            n += 1
                        # (iv) Presentation independence:
                        # every simultaneous column
                        # permutation leaves the record fixed.
                        for s in permutations(range(3)):
                            Wp = [[Wg[c][s[i]] for i in range(3)]
                                  for c in range(len(Wg))]
                            pp_ = [pp[s[i]] for i in range(3)]
                            bb_ = [bb[s[i]] for i in range(3)]
                            assert canon(Wp, pp_, bb_, Bg) == rec
                            n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["sufficiency_generically_free"] = False
    forged.append(r)
    r = honest_records()[0]; r["m1_dependence_exact"] = False
    forged.append(r)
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
    r["resolution_required"] = "joint-matrix-with-three-pairings"
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["genericity-certificate"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_m1_sharpening: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
