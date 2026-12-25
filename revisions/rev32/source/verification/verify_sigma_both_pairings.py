"""The Sigma record, tenth attempt (Tier T16.2, from T15.2):
supply the labeled loop output as the joint per-node,
per-channel matrix WITH both its node-pole pairing AND its
column--bare-node pairing by a route not depending on the
Section 11.5 M1-M6 fence; or sharpen the dependence.

Section 11.3.17, Proposition 11.3o.  Sections 11.3.15 and
11.3.16 each proved one pairing necessary: the joint matrix
without its node-pole pairing does not supply the record,
and with that pairing alone the shift-vector component is
still a six-fold ambiguity, because the columns are not
paired to bare nodes.  This suite attempts the route with
BOTH pairings supplied and proves the converse direction
the previous attempts left open -- sufficiency:

  (i) SUFFICIENCY / EXTRACTION: given the joint matrix W,
      a node-pole pairing p (columns -> dressed poles) and
      a column--bare-node pairing b (columns -> bare nodes,
      Convention CB labels), the record is determined
      exactly: the shift vector indexed by bare node is
      d_beta = p_{b^{-1}(beta)} - beta and the labeled
      weights matrix is W^lab[c][beta] = W[c][b^{-1}(beta)].
      Extraction followed by reconstruction (poles back as
      beta + d_beta, Sigma from the labeled record) is the
      identity on a grid of matrices, pole triples, bare
      triples and all 36 pairing pairs at each grid point.
  (ii) THE PAIRINGS ARE JOINTLY INJECTIVE: at the anchor
      data of Sections 11.3.15-11.3.16 (W columns pairwise
      distinct), the 36 pairing pairs give 36 DISTINCT
      canonical records, and the pairing pair is recovered
      from the record up to column permutation.  No
      coarser data does this (Sections 11.3.15-11.3.16);
      no further datum is needed: the shift sum is a
      function of the two multisets alone, and every
      channel partial sum is a function of the record.
  (iii) PRESENTATION INDEPENDENCE: permuting the columns
      of W and both pairings simultaneously leaves the
      canonical record unchanged (all 6 permutations).
  (iv) CLASS BOUNDARY IS FALSITY, NOT AMBIGUITY: a claimed
      shift vector d = (1/2, -1/4, 1) in bare order gives
      dressed poles (1/2, 3/4, 3), and 3 is not in the
      pole multiset {1/2, 3/4, 2} -- such a record is
      FALSE against the known dressed support, not
      underdetermined; it demands no third pairing.
  (v) HONEST BOUNDARY: Sigma at the anchor data is
      295/153 at z = 5, 463/308 at z = 6, 493/182 at
      z = 4, as in Section 11.3.16.

Conclusion recorded: the joint matrix with both pairings
DETERMINES the Sigma record -- the record's typing closes
at exactly this resolution, the same labeled output the
Section 11.3.4 one-loop computation carries by
construction.  What remains is supply, not typing: no
route internal to the book produces (W, p, b) except that
computation, which depends on M1 at full resolution
(Sections 11.3.11-11.3.12).  Neither missing component is
supplied here; no self-energy and no spectrum rate is
claimed.

A `wst-sigma-both-pairings-v1` record may assert this
outcome only with status
"both-pairings-sufficient-record-determined-supply-external",
both_pairings_route_attempted True,
record_determined_by_both_pairings True,
typing_closed True, supply_external True,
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
STATUS = ("both-pairings-sufficient-record-determined-"
          "supply-external")
RESOLUTION = ("joint-matrix-with-node-pole-and-bare-node-"
              "pairings")

def check_record(rec):
    if set(rec) != {"format", "status",
                    "both_pairings_route_attempted",
                    "record_determined_by_both_pairings",
                    "typing_closed", "supply_external",
                    "support_supplied", "weights_residues_supplied",
                    "spectrum_rate_computed", "resolution_required",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-both-pairings-v1":
        return False
    for k in ("both_pairings_route_attempted",
              "record_determined_by_both_pairings",
              "typing_closed", "supply_external"):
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
    base = {"format": "wst-sigma-both-pairings-v1",
            "status": STATUS,
            "both_pairings_route_attempted": True,
            "record_determined_by_both_pairings": True,
            "typing_closed": True,
            "supply_external": True,
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "resolution_required": RESOLUTION,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def canon(W, p, b, bares):
    """Canonical record: (shift vector in bare order,
    labeled weights matrix) from W and the two pairings
    p, b given per column."""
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

def main():
    n = 0
    # Anchor data of Sections 11.3.15-11.3.16.
    W = [[F(1), F(2), F(0)], [F(0), F(1), F(3)]]
    poles = [F(1, 2), F(3, 4), F(2)]
    bares = [F(0), F(1), F(2)]
    # (v) Honest boundary values.
    assert sigma_presented(W, poles, F(5)) == F(295, 153); n += 1
    assert sigma_presented(W, poles, F(6)) == F(463, 308); n += 1
    assert sigma_presented(W, poles, F(4)) == F(493, 182); n += 1
    # Anchor record: in-order pairings give the Section
    # 11.3.16 shift vector (1/2, -1/4, 0).
    rec0 = canon(W, poles, bares, bares)
    assert rec0[0] == (F(1, 2), F(-1, 4), F(0)); n += 1
    assert rec0[1] == tuple(tuple(r) for r in W); n += 1
    # (ii) 36 pairing pairs -> 36 distinct canonical records.
    recs = {}
    for pp in permutations(poles):
        for bb in permutations(bares):
            recs[(pp, bb)] = canon(W, list(pp), list(bb), bares)
    assert len(set(recs.values())) == 36; n += 1
    # Recovery: from a record, the pole and the presented
    # column content of each bare node are read back, so
    # the pairing pair is fixed up to column permutation.
    for (pp, bb), rec in recs.items():
        d, Wl = rec
        for j, beta in enumerate(bares):
            assert beta + d[j] == pp[bb.index(beta)]; n += 1
            assert Wl[0][j] == W[0][bb.index(beta)]; n += 1
            assert Wl[1][j] == W[1][bb.index(beta)]; n += 1
        # Shift sum is a function of the multisets alone.
        assert sum(d) == sum(poles) - sum(bares); n += 1
        # Sigma from the labeled record equals Sigma from
        # the presentation, at three points.
        for z in (F(4), F(5), F(6)):
            assert sigma_labeled(rec, bares, z) == \
                sigma_presented(W, list(pp), z); n += 1
    # (iii) Presentation independence at the anchor.
    for s in permutations(range(3)):
        Wp = [[W[c][s[i]] for i in range(3)] for c in range(2)]
        pp_ = [poles[s[i]] for i in range(3)]
        bb_ = [bares[s[i]] for i in range(3)]
        assert canon(Wp, pp_, bb_, bares) == rec0; n += 1
    # (iv) Falsity boundary: a shift vector inconsistent
    # with the dressed support is false, not ambiguous.
    dfalse = (F(1, 2), F(-1, 4), F(1))
    recon = [bares[j] + dfalse[j] for j in range(3)]
    assert recon == [F(1, 2), F(3, 4), F(3)]; n += 1
    assert F(3) not in poles; n += 1
    assert sorted(recon) != sorted(poles); n += 1
    # (i) Grid sufficiency: extraction + reconstruction is
    # the identity across matrices, pole/bare triples and
    # all pairing pairs.
    grids_W = [
        [[F(1), F(2), F(0)], [F(0), F(1), F(3)]],
        [[F(2), F(-1), F(1)], [F(1), F(0), F(2)],
         [F(0), F(3), F(-2)]],
        [[F(1, 2), F(0), F(2)], [F(-1), F(3, 2), F(1)]],
    ]
    grids_P = [[F(1, 2), F(3, 4), F(2)],
               [F(-1), F(1, 3), F(3)],
               [F(2), F(5), F(1, 2)]]
    grids_B = [[F(0), F(1), F(2)],
               [F(0), F(2), F(3)],
               [F(-2), F(0), F(1)]]
    for Wg in grids_W:
        for Pg in grids_P:
            for Bg in grids_B:
                if len(set(Pg)) < 3 or len(set(Bg)) < 3:
                    continue
                for pp in permutations(Pg):
                    for bb in permutations(Bg):
                        rec = canon(Wg, list(pp), list(bb), Bg)
                        for z in (F(7), F(8)):
                            assert sigma_labeled(rec, Bg, z) == \
                                sigma_presented(Wg, list(pp), z)
                            n += 1
                        # Poles reconstructed per bare node.
                        d, Wl = rec
                        inv = {bb[i]: i for i in range(3)}
                        for j, beta in enumerate(Bg):
                            assert beta + d[j] == pp[inv[beta]]
                            n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["record_determined_by_both_pairings"] = False
    forged.append(r)
    r = honest_records()[0]
    r["both_pairings_route_attempted"] = False; forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["supply_external"] = False
    forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True
    forged.append(r)
    r = honest_records()[0]
    r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True
    forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "joint-matrix-with-node-pole-pairing"
    forged.append(r)
    r = honest_records()[0]
    r["resolution_required"] = "joint-matrix-with-three-pairings"
    forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["third-pairing"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_both_pairings: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
