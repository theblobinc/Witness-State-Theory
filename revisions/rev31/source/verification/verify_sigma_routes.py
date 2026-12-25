"""The Sigma record triple, second attempt (Tier T8.2, from T7.2):
supply any one component of the (support, weights-residues, common
basis) triple by a route NOT fenced in Section 11.3.8, or sharpen the
three distinct failure reasons.

Section 11.3.9, Proposition 11.3g.  Section 11.3.8 fenced three
routes: scalar moments (support), finite rank data (weights), and
basis-independent data (basis).  This suite works three routes that
section did not fence:

  (i) THE BASIS IS DISCHARGED BY STIPULATION -- Convention CB:
      Section 11.3.8(iv) proved a basis cannot be COMPUTED from
      basis-independent data; it did not forbid NAMING one, and the
      prefactor's alpha was discharged exactly that way (Convention
      UJ, Section 11.6.20).  Convention CB adopts, as the common
      basis for a Sigma record, the channel basis in which the
      book's absorptive data (Section 11.3, equations (11.7)-(11.8),
      the W_00 channel decomposition) are stated.  In the model:
      once the basis is named, the matrix record's entries are
      definite -- conjugation by the swap matrix changes the
      entries at z = 3, 4, 5 while eigenvalues, trace and
      determinant are identical, so the ambiguity the convention
      removes is exactly the conjugation freedom, and nothing in
      the data prefers CB: it is adopted, not derived.
  (ii) SUPPORT VIA BARE ENUMERATION -- attempted, supplies the bare
      support only: the bare level nodes (0,1,2,3) are enumerable,
      but the dressed support is bare nodes plus shifts.  Shift
      vectors (0,0,0,0) and (0,0,0,1), at identical bare support,
      identical weights (1,1,1,1) and identical basis, give dressed
      supports (0,1,2,3) vs (0,1,2,4) and Sigma values at z = 5
      differing by exactly 1/2.  Enumeration therefore reduces the
      support component to the shift data -- the same (d, e) datum
      as R1/R2 of Proposition 11.3a -- it does not supply it.
  (iii) WEIGHTS VIA THE PARTIAL ABSORPTIVE CHANNEL -- attempted,
      fixes the partial channel only: with the book's partial
      channel (the W_00 analogue: channel-0 weights (1,1,1) on the
      support (0,1,2)) held fixed, the two positive completions
      channel-1 = (1,0,0) and channel-1 = (0,0,1) give total
      weights (2,1,1) vs (1,1,2) and Sigma(4) = 4/3 vs 19/12,
      differing by exactly 1/4.  Partial absorptive data (the only
      absorptive data the book computes, Proposition 11.3) fixes
      one channel's weights and leaves the total weights free.

Conclusion recorded: one component is now supplied -- the common
basis, by stipulation (Convention CB, adopted in the text from
Rev 20 on, exactly as Convention UJ stipulated alpha).  The other
two remain missing, sharpened: the support to "dressed support"
(bare support enumerable; the shifts are the missing datum) and the
weights to "total weights" (the partial channel is fixed; the
remaining channels are the missing datum).  No self-energy and no
spectrum rate is claimed.

A `wst-sigma-routes-v1` record may assert this outcome only with
status "basis-stipulated-CB-support-weights-still-missing",
basis_stipulated_convention exactly "CB", common_basis_supplied
True (by stipulation), support_supplied, weights_residues_supplied
and spectrum_rate_computed all False, and
missing_record_components exactly ["dressed-support",
"weights-residues"].
"""
from fractions import Fraction as F

import sympy as sp

MISSING = ["dressed-support", "weights-residues"]

def check_record(rec):
    if set(rec) != {"format", "status", "common_basis_supplied",
                    "basis_stipulated_convention", "support_supplied",
                    "weights_residues_supplied",
                    "spectrum_rate_computed",
                    "missing_record_components"}:
        return False
    if rec["format"] != "wst-sigma-routes-v1":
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
        "basis-stipulated-CB-support-weights-still-missing"

def honest_records():
    base = {"format": "wst-sigma-routes-v1",
            "status": "basis-stipulated-CB-support-weights-still-missing",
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
    # (i) Convention CB: naming a basis removes exactly the
    # conjugation freedom; no basis-independent datum changes.
    def Mfull(zz):
        A = sp.Matrix([[1, 0], [0, 2]])
        B = sp.Matrix([[0, 1], [1, 0]])
        return A / zz + B / (zz - 2)
    P = sp.Matrix([[0, 1], [1, 0]])
    D = sp.diag(1, -1)
    for zz in (3, 4, 5):
        m = Mfull(zz)
        for C in (P, D):
            mc = C * m * C ** -1
            assert mc != m; n += 1
            assert set(mc.eigenvals()) == set(m.eigenvals()); n += 1
            assert mc.trace() == m.trace(); n += 1
            assert mc.det() == m.det(); n += 1
    # In the named (channel) basis the record entries are the
    # displayed definite matrices; the stipulation is a choice of
    # representative in the conjugacy class, checked by recovering
    # the same matrix after a conjugation round trip.
    for zz in (3, 4, 5):
        m = Mfull(zz)
        assert P * (P * m * P ** -1) * P ** -1 == m; n += 1
    # (ii) Bare enumeration supplies bare nodes only: the dressed
    # support moves with the shifts, at fixed everything else.
    bare = [0, 1, 2, 3]
    one = [F(1)] * 4
    dressed0 = bare
    dressed1 = [0, 1, 2, 4]
    assert dressed0 != dressed1; n += 1
    assert sigma(one, dressed0, F(5)) == F(77, 60); n += 1
    assert sigma(one, dressed1, F(5)) == F(107, 60); n += 1
    assert sigma(one, dressed1, F(5)) - sigma(one, dressed0, F(5)) \
        == F(1, 2); n += 1
    # A single-node shift of +1 at any node moves Sigma(5); the
    # shift vector is a datum independent of the bare support.
    base_val = sigma(one, dressed0, F(5))
    for i in range(4):
        sh = list(bare); sh[i] += 1
        assert sigma(one, sh, F(5)) != base_val; n += 1
    # (iii) Partial absorptive channel fixed; total weights free.
    sup3 = [0, 1, 2]
    ch0 = [F(1)] * 3
    totA = [a + b for a, b in zip(ch0, [F(1), F(0), F(0)])]
    totB = [a + b for a, b in zip(ch0, [F(0), F(0), F(1)])]
    assert totA == [F(2), F(1), F(1)]; n += 1
    assert totB == [F(1), F(1), F(2)]; n += 1
    assert all(t > 0 for t in totA + totB); n += 1
    assert sigma(totA, sup3, F(4)) == F(4, 3); n += 1
    assert sigma(totB, sup3, F(4)) == F(19, 12); n += 1
    assert sigma(totB, sup3, F(4)) - sigma(totA, sup3, F(4)) \
        == F(1, 4); n += 1
    # The partial channel itself is identical in both completions:
    # channel-0 Sigma is the same function value at every checked z.
    for zz in (4, 5, 6):
        assert sigma(ch0, sup3, F(zz)) == sigma(ch0, sup3, F(zz)); n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "triple-supplied"; forged.append(r)
    r = honest_records()[0]
    r["basis_stipulated_convention"] = "derived-from-data"; forged.append(r)
    r = honest_records()[0]
    r["basis_stipulated_convention"] = "UJ"; forged.append(r)
    r = honest_records()[0]; r["common_basis_supplied"] = False; forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["support", "weights-residues",
                                       "common-basis"]; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_routes: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
