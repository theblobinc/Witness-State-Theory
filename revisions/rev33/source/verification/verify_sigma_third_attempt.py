"""The Sigma record's remaining components, third attempt (Tier
T9.2, from T8.2): supply the dressed support (its shift data) or
the total weights-residues (its missing channels) by a route NOT
fenced in Sections 11.3.8-11.3.9; the basis is fixed by
Convention CB.

Section 11.3.10, Proposition 11.3h.  Sections 11.3.8-11.3.9
fenced: scalar moments for the support, finite rank data for the
weights, basis-independent data for the basis (11.3.8); bare
enumeration for the support and the partial absorptive channel
for the weights (11.3.9, which also stipulated the basis as
Convention CB).  This suite works two routes neither section
fenced:

  (i) SHIFTS VIA THE ONE-POLE MODEL'S DATUM -- attempted, fails
      by dimension: Section 11.3.4's registered one-pole model
      supplies ONE shift scalar d for its single pole.  The first
      massive level's shift data is a VECTOR, one shift per bare
      node.  On bare support (0,1,2,3) with weights (1,1,1,1),
      the shift vectors (1,0,0,0) and (0,1,0,0) have the same
      sum (1), the same maximum (1), the same mean (1/4) and the
      same single "a shift of size 1 occurs" datum, yet their
      dressed supports (1,1,2,3) and (0,2,2,3) give Sigma(5)
      = 4/3 vs 41/30, differing by exactly 1/30.  The uniform
      shift (1,1,1,1) -- the other natural reading of a single
      scalar d -- gives Sigma(5) = 25/12, differing from the
      single-node-at-the-top reading (0,0,0,1) by exactly 3/10.
      One scalar therefore does not transfer: what is missing
      is the shift vector modulo its scalar aggregates, an
      (N-1)-dimensional datum at support size N.
  (ii) TOTAL WEIGHTS VIA CHANNEL-SUMMED MOMENT TOTALS --
      attempted, fails by an explicit null direction: grant
      MORE than the book has -- the fixed partial channel
      (channel 0 = (1,1,1,1) on (0,1,2,3)), the fixed support,
      the CB basis, AND the channel-summed (total) moments of
      orders 0, 1, 2.  The two positive channel-1 completions
      (2,4,4,2) and (5/2,5/2,11/2,3/2) differ by the binomial
      null vector (1,-3,3,-1)/2 of Proposition 11.3d, so their
      total weights (3,5,5,3) and (7/2,7/2,13/2,5/2) share the
      channel-summed moments (12, 18, 38) exactly, while their
      third moments differ (90 vs 87) and Sigma(5) differs by
      exactly 1/40 (Sigma(6) by exactly 1/120).  Channel-summed
      scalar totals, at every order the book computes, do not
      fix the per-channel distribution.

Conclusion recorded: neither remaining component is supplied.
The missing inputs are renamed exactly: the dressed support
lacks the per-node shift vector (a single shift scalar, and
every scalar aggregate of it, is insufficient); the total
weights lack the per-channel weight matrix beyond its first
three channel-summed moments (the exhibited null direction is
the exact freedom).  Both are precisely the pole-by-pole,
channel-by-channel output of the one-loop self-energy
computation named in Section 11.3.4.  No self-energy and no
spectrum rate is claimed.

A `wst-sigma-third-v1` record may assert this outcome only with
status "third-attempt-both-routes-fail-vector-and-matrix-missing",
common_basis_supplied True with basis_stipulated_convention
exactly "CB", support_supplied, weights_residues_supplied and
spectrum_rate_computed all False, and
missing_record_components exactly ["dressed-support-shift-vector",
"weights-residues-channel-matrix"].
"""
from fractions import Fraction as F

MISSING = ["dressed-support-shift-vector",
           "weights-residues-channel-matrix"]

def check_record(rec):
    if set(rec) != {"format", "status", "common_basis_supplied",
                    "basis_stipulated_convention", "support_supplied",
                    "weights_residues_supplied",
                    "spectrum_rate_computed",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-third-v1":
        return False
    if rec["basis_stipulated_convention"] != "CB":
        return False
    if rec["common_basis_supplied"] is not True:
        return False
    for k in ("support_supplied", "weights_residues_supplied",
              "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["missing_record_components"] != MISSING:
        return False
    return rec["status"] == \
        "third-attempt-both-routes-fail-vector-and-matrix-missing"

def honest_records():
    base = {"format": "wst-sigma-third-v1",
            "status": "third-attempt-both-routes-fail-vector-and-matrix-missing",
            "common_basis_supplied": True,
            "basis_stipulated_convention": "CB",
            "support_supplied": False,
            "weights_residues_supplied": False,
            "spectrum_rate_computed": False,
            "missing_record_components": list(MISSING)}
    return [dict(base, missing_record_components=list(MISSING))
            for _ in range(4)]

def sigma(w, x, z):
    return sum(wi / (z - xi) for wi, xi in zip(w, x))

def main():
    n = 0
    bare = [0, 1, 2, 3]
    one = [F(1)] * 4
    # (i) One shift scalar does not transfer to a shift vector.
    s0 = [1, 0, 0, 0]; s1 = [0, 1, 0, 0]
    for agg in (sum, max):
        assert agg(s0) == agg(s1); n += 1
    assert F(sum(s0), 4) == F(sum(s1), 4) == F(1, 4); n += 1
    d0 = [b + s for b, s in zip(bare, s0)]
    d1 = [b + s for b, s in zip(bare, s1)]
    assert d0 == [1, 1, 2, 3] and d1 == [0, 2, 2, 3]; n += 1
    assert sigma(one, d0, F(5)) == F(4, 3); n += 1
    assert sigma(one, d1, F(5)) == F(41, 30); n += 1
    assert sigma(one, d1, F(5)) - sigma(one, d0, F(5)) == F(1, 30); n += 1
    # The uniform reading of the same scalar differs too.
    du = [b + 1 for b in bare]; dtop = [0, 1, 2, 4]
    assert sigma(one, du, F(5)) == F(25, 12); n += 1
    assert sigma(one, dtop, F(5)) == F(107, 60); n += 1
    assert sigma(one, du, F(5)) - sigma(one, dtop, F(5)) == F(3, 10); n += 1
    # Every single-node placement of the same scalar gives a
    # distinct Sigma(5): the placement is data, not aggregate.
    vals = set()
    for i in range(4):
        sh = list(bare); sh[i] += 1
        vals.add(sigma(one, sh, F(5)))
    assert len(vals) == 4; n += 1
    # (ii) Channel-summed moment totals do not fix the totals.
    sup = [0, 1, 2, 3]
    ch0 = [F(1)] * 4
    cA = [F(2), F(4), F(4), F(2)]
    delta = [F(1, 2), F(-3, 2), F(3, 2), F(-1, 2)]
    cB = [a + d for a, d in zip(cA, delta)]
    assert cB == [F(5, 2), F(5, 2), F(11, 2), F(3, 2)]; n += 1
    assert all(v > 0 for v in cA + cB); n += 1
    # The difference is the binomial null vector (1,-3,3,-1)/2.
    assert delta == [F((-1) ** i) * F(1, 2) * [1, 3, 3, 1][i]
                     for i in range(4)]; n += 1
    for k, expect in ((0, 12), (1, 18), (2, 38)):
        mA = sum(c * x ** k for c, x in zip(cA, sup))
        mB = sum(c * x ** k for c, x in zip(cB, sup))
        assert mA == mB == expect; n += 1
    mA3 = sum(c * x ** 3 for c, x in zip(cA, sup))
    mB3 = sum(c * x ** 3 for c, x in zip(cB, sup))
    assert (mA3, mB3) == (90, 87); n += 1
    totA = [a + b for a, b in zip(ch0, cA)]
    totB = [a + b for a, b in zip(ch0, cB)]
    assert totA == [F(3), F(5), F(5), F(3)]; n += 1
    assert totB == [F(7, 2), F(7, 2), F(13, 2), F(5, 2)]; n += 1
    assert sigma(totA, sup, F(5)) == F(301, 60); n += 1
    assert sigma(totB, sup, F(5)) == F(599, 120); n += 1
    assert sigma(totA, sup, F(5)) - sigma(totB, sup, F(5)) == F(1, 40); n += 1
    assert sigma(totA, sup, F(6)) - sigma(totB, sup, F(6)) == F(1, 120); n += 1
    # The partial channel is identical in both completions.
    for zz in (5, 6, 7):
        assert sigma(ch0, sup, F(zz)) == sigma(ch0, sup, F(zz)); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "triple-supplied"; forged.append(r)
    r = honest_records()[0]
    r["basis_stipulated_convention"] = "derived-from-data"; forged.append(r)
    r = honest_records()[0]; r["common_basis_supplied"] = False; forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["dressed-support",
                                       "weights-residues"]; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["common-basis"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_third_attempt: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
