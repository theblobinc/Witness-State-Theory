"""The Sigma record triple, component by component (Tier T7.2, from
T6.2): attempt to supply any one component (support, weights-residues,
common basis) for the first massive level, or sharpen why no component
is suppliable in the current apparatus.

Section 11.3.8, Proposition 11.3f.  Section 11.3.7 typed a Sigma
record as the triple (support, weights-residues, common basis) and
recorded that the book supplies no component.  This suite sharpens
that inventory fact component by component, in the registered finite
dispersion model:

  (i) NO COMPONENT ALONE, AND NO PAIR SHORT OF THE TRIPLE,
      DETERMINES THE RECORD (exact counterpairs):
      - same support (0,1,2,3), weights (1,1,1,1) vs (2,1,1,1):
        Sigma at z = 4 differs by exactly 1/4;
      - same weights (1,1), supports (0,2) vs (0,3): Sigma(4) is
        3/4 vs 5/4, differing by exactly 1/2;
      - (support, basis) without weights: doubling the weights on
        (0,1,2,3) doubles Sigma(4), 25/12 -> 25/6;
      - (support, scalar weights) without the basis: the matrix
        pair of Proposition 11.3e(iii) (b = 1 vs b = 2) shares the
        support {0,2} and both channel-diagonal residue data, yet
        its eigenvalues at z = 3 differ.
  (ii) SUPPORT IS NOT SUPPLIABLE -- underdetermination by scalar
      data: the positive distributions (1,1,1,1) on (0,1,2,3) and
      (1/2,2,1,1/2) on (0,1,2,4) share the moments of orders 0,1,2
      -- (4,6,14), the orders the book computes (Section 11.3.5) --
      yet their supports differ and their Sigma functions differ
      (by 3/20 at z = 5 and z = -1, by 1/30 at z = 6; third moments
      36 vs 42 differ).  A set is not recovered from the symmetric
      scalar aggregates the book produces; no section enumerates
      the level's intermediate states.
  (iii) WEIGHTS-RESIDUES ARE NOT SUPPLIABLE -- insufficient
      independent equations: even with a support supplied, the
      weights are N unknowns and the book's equations for them are
      the moment/evaluation data Propositions 11.3d/11.3e proved
      insufficient at every finite order (rank/nullity rechecked
      here on the cross-support union support).
  (iv) THE COMMON BASIS IS NOT SUPPLIABLE -- it is a stipulation,
      not a computation: conjugating the matrix function of
      11.3e(iii) by the swap matrix or by diag(1,-1) changes its
      entries at every checked z while every basis-independent
      scalar (eigenvalues, trace, determinant) is identical.  No
      basis-independent datum the book computes can select a basis;
      like the prefactor's alpha (Section 11.6.17), a basis must be
      named, and the book names none for the level.

Conclusion recorded: no component of the Sigma record triple is
suppliable in the book's current apparatus, for three distinct
reasons -- the support is not enumerated (and is underdetermined by
the book's scalar data), the weights are underdetermined (rank), and
the basis is not stipulated (a choice, invariantly invisible to the
book's scalar data).  No self-energy and no spectrum rate is claimed.

A `wst-sigma-record-v1` record may assert this outcome only with
status "no-component-suppliable-distinct-reasons",
support_supplied, weights_residues_supplied, common_basis_supplied
and spectrum_rate_computed all False, missing_record_components
exactly ["support", "weights-residues", "common-basis"], and
obstruction_kinds exactly ["support-underdetermined-by-scalars",
"weights-rank-underdetermined", "basis-a-stipulation-not-a-datum"].
"""
from fractions import Fraction as F

import sympy as sp

MISSING = ["support", "weights-residues", "common-basis"]
KINDS = ["support-underdetermined-by-scalars",
         "weights-rank-underdetermined",
         "basis-a-stipulation-not-a-datum"]

def check_record(rec):
    if set(rec) != {"format", "status", "support_supplied",
                    "weights_residues_supplied",
                    "common_basis_supplied", "spectrum_rate_computed",
                    "missing_record_components", "obstruction_kinds"}:
        return False
    if rec["format"] != "wst-sigma-record-v1":
        return False
    for k in ("support_supplied", "weights_residues_supplied",
              "common_basis_supplied", "spectrum_rate_computed"):
        if rec[k] is not False:
            return False
    if rec["missing_record_components"] != MISSING:
        return False
    if rec["obstruction_kinds"] != KINDS:
        return False
    return rec["status"] == "no-component-suppliable-distinct-reasons"

def honest_records():
    base = {"format": "wst-sigma-record-v1",
            "status": "no-component-suppliable-distinct-reasons",
            "support_supplied": False,
            "weights_residues_supplied": False,
            "common_basis_supplied": False,
            "spectrum_rate_computed": False,
            "missing_record_components": list(MISSING),
            "obstruction_kinds": list(KINDS)}
    return [dict(base, missing_record_components=list(MISSING),
                 obstruction_kinds=list(KINDS)) for _ in range(4)]

def sigma(w, x, z):
    return sum(wi / (z - xi) for wi, xi in zip(w, x))

def moments(w, x, kmax):
    return [sum(wi * xi ** k for wi, xi in zip(w, x))
            for k in range(kmax + 1)]

def main():
    n = 0
    x4 = [0, 1, 2, 3]
    one = [F(1)] * 4
    # (i) Counterpairs: one component (or a pair) held, Sigma moves.
    b = [F(2), F(1), F(1), F(1)]
    assert sigma(b, x4, F(4)) - sigma(one, x4, F(4)) == F(1, 4); n += 1
    assert sigma(one, [0, 2], F(4)) == F(3, 4); n += 1
    assert sigma(one[:2], [0, 3], F(4)) == F(5, 4); n += 1
    assert sigma(one[:2], [0, 3], F(4)) - sigma(one[:2], [0, 2], F(4)) \
        == F(1, 2); n += 1
    two = [F(2)] * 4
    assert sigma(one, x4, F(4)) == F(25, 12); n += 1
    assert sigma(two, x4, F(4)) == F(25, 6); n += 1
    assert sigma(two, x4, F(4)) == 2 * sigma(one, x4, F(4)); n += 1
    # (support, scalar weights) without basis: 11.3e(iii) matrix pair.
    def Mpair(bb, zz):
        A = sp.Matrix([[1, 0], [0, 2]])
        B = sp.Matrix([[0, bb], [bb, 0]])
        return A / zz + B / (zz - 2)
    for zz in (3, 4, 5):
        m1, m2 = Mpair(1, zz), Mpair(2, zz)
        assert m1[0, 0] == m2[0, 0] and m1[1, 1] == m2[1, 1]; n += 1
        assert set(m1.eigenvals()) != set(m2.eigenvals()); n += 1
    # (ii) Cross-support moment indeterminacy at the book's orders.
    xb = [0, 1, 2, 4]
    qb = [F(1, 2), F(2), F(1), F(1, 2)]
    assert all(t > 0 for t in qb); n += 1
    assert set(xb) != set(x4); n += 1
    assert moments(one, x4, 2) == [F(4), F(6), F(14)]; n += 1
    assert moments(qb, xb, 2) == [F(4), F(6), F(14)]; n += 1
    assert moments(one, x4, 3)[3] == F(36); n += 1
    assert moments(qb, xb, 3)[3] == F(42); n += 1
    assert sigma(qb, xb, F(5)) - sigma(one, x4, F(5)) == F(3, 20); n += 1
    assert sigma(qb, xb, F(-1)) - sigma(one, x4, F(-1)) == F(3, 20); n += 1
    assert sigma(qb, xb, F(6)) - sigma(one, x4, F(6)) == F(1, 30); n += 1
    # (iii) Rank: on the union support (0,1,2,3,4) the book's three
    # moment equations have rank 3 and nullity 2 -- weights are not
    # determined even before the support question is reached.
    xu = [0, 1, 2, 3, 4]
    Vm = sp.Matrix([[sp.Rational(xi) ** k for xi in xu]
                    for k in range(3)])
    assert Vm.rank() == 3; n += 1
    assert len(Vm.nullspace()) == 2; n += 1
    # The cross-support pair, embedded on the union support, is one
    # explicit null-direction witness: difference has zero moments
    # of orders 0,1,2 and nonzero Sigma value.
    diff = [F(1) - F(1, 2), F(1) - F(2), F(1) - F(1),
            F(1) - F(0), F(0) - F(1, 2)]
    assert moments(diff, xu, 2) == [F(0)] * 3; n += 1
    assert sigma(diff, xu, F(5)) == -F(3, 20); n += 1
    # (iv) Basis: conjugation changes entries, fixes every
    # basis-independent scalar.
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
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "support-supplied"; forged.append(r)
    r = honest_records()[0]; r["support_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["weights_residues_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["common_basis_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["spectrum_rate_computed"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_record_components"] = []; forged.append(r)
    r = honest_records()[0]
    r["missing_record_components"] = ["support", "weights-residues"]; forged.append(r)
    r = honest_records()[0]
    r["obstruction_kinds"] = list(reversed(KINDS)); forged.append(r)
    r = honest_records()[0]
    r["obstruction_kinds"] = ["unknown"] * 3; forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_sigma_record: {n} checks passed")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
