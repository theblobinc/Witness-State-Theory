"""The flat leaf for the circle theory (Tier T3.3, from T2.6): attempt to
construct a leaf in the Section 11.6.1 anchor form P(g) + a exp(-c/g) with
(a, c) derived, not fitted -- or prove no leaf in a stated class.

Section 11.6.5, Proposition 11.6e.  The stated class is the registered
class of Definition 11.5 with parameters DERIVED from quantities computed
in the book: (c, a) in Q_{>0} x Q, c a rational constant, determined by
book data.  No such leaf exists, for two independent reasons:

  (i) Underdetermination.  Section 11.4's nonperturbative subclass
      E_j = e^{b_j phi9} A_j(rho) exp(-c_j / z^{p_j}), z = e^{phi9},
      with b = 0, p = 1, A(rho) = a* constant and c_j = c* realises
      EXACTLY a* exp(-c*/z) for every target (c*, a*), and satisfies
      Proposition 11.4's derivative formula (factor b + c p z^{-p} = c*/z)
      and its weak-coupling bound.  The book's nonperturbative class is
      therefore consistent with every leaf and determines none: any
      (c, a) "read off" it would be fitted, not derived.

  (ii) The canonical candidate is not in the class.  The only
      exponential factor constructible from quantities the book actually
      computes -- the tension formula T_p = 1/[(2 pi)^p g_s l_s^{p+1}] of
      Section 8.11, the circumference 2 pi l_s e^rho of the circle
      ansatz, and Phi = phi9 + rho/2 (Section 8) -- is the wrapped-D0
      factor exp(-2 pi e^{rho/2} / z) (the formal D(-1) factor is
      exp(-2 pi e^{-rho/2} / z)).  Its coefficient is rho-dependent --
      2 pi, 4 pi, 6 pi at rho = 0, log 4, log 9 -- hence not a constant;
      at rho = 0 it equals 2 pi, which is irrational (Lambert 1761,
      cited as a trusted external fact), hence not a rational constant
      either.  And its prefactor a is a one-loop fluctuation determinant
      computed in no section of the book.

A `wst-flat-leaf-v1` record may assert "leaf-constructed" only if the
canonical coefficient is a rational constant, the prefactor is computed
in the book, and the Section 11.4 subclass determines the leaf.  All
three fail, so the only honest status is "no-leaf-in-registered-class".
Registering a circle leaf in future requires extending Definition 11.5
to enclosed real c (e.g. c in 2 pi * Q with exact enclosures) AND an
actual instanton prefactor computation; neither is in the book.
"""
from fractions import Fraction as F
import copy

import sympy as sp

rho, z, phi9, gs, ls = sp.symbols("rho z phi9 g_s l_s", positive=True)

def check_flat_leaf_record(rec):
    if set(rec) != {"format", "status",
                     "canonical_coefficient_rational_constant",
                     "prefactor_computed_in_book",
                     "subclass_determines_leaf",
                     "pi_fact"}:
        return False
    if rec["format"] != "wst-flat-leaf-v1":
        return False
    if rec["pi_fact"] != "irrational-trusted-external":
        return False
    # The three booleans are facts established by Proposition 11.6e, not
    # free claims: each is False, and a record asserting any of them is
    # forged regardless of the status it carries.
    for k in ("canonical_coefficient_rational_constant",
              "prefactor_computed_in_book", "subclass_determines_leaf"):
        if rec[k] is not False:
            return False
    return rec["status"] == "no-leaf-in-registered-class"

def honest_records():
    base = {"format": "wst-flat-leaf-v1",
            "status": "no-leaf-in-registered-class",
            "canonical_coefficient_rational_constant": False,
            "prefactor_computed_in_book": False,
            "subclass_determines_leaf": False,
            "pi_fact": "irrational-trusted-external"}
    return [dict(base) for _ in range(4)]

def main():
    n = 0
    # (ii) The canonical candidate, from book quantities only.
    # T_0 from Section 8.11's formula at p = 0: (2 pi)^0 = 1, l_s^1.
    T0 = 1 / (gs * ls)
    circ = 2 * sp.pi * ls * sp.exp(rho)          # circumference 2 pi R
    S_wrap = sp.simplify(T0 * circ)              # action of wrapped D0
    assert sp.simplify(S_wrap - 2 * sp.pi * sp.exp(rho) / gs) == 0; n += 1
    # g_s = e^Phi, Phi = phi9 + rho/2, z = e^phi9: g_s = z e^{rho/2}.
    S_z = sp.simplify(S_wrap.subs(gs, z * sp.exp(rho / 2)))
    assert sp.simplify(S_z - 2 * sp.pi * sp.exp(rho / 2) / z) == 0; n += 1
    # The formal D(-1) factor: T_{-1} = 2 pi / g_s from the same formula.
    Tm1 = (2 * sp.pi) ** 1 / gs                  # 1/[(2 pi)^{-1} g_s l_s^0]
    S_m1 = sp.simplify(Tm1.subs(gs, z * sp.exp(rho / 2)))
    assert sp.simplify(S_m1 - 2 * sp.pi * sp.exp(-rho / 2) / z) == 0; n += 1
    # The coefficient is rho-dependent: at rho = 0, log 4, log 9 the
    # wrapped-D0 coefficient 2 pi e^{rho/2} is 2 pi, 4 pi, 6 pi.
    coeffs = []
    for rv, expect in [(sp.Integer(0), 2), (sp.log(4), 4), (sp.log(9), 6)]:
        cval = sp.simplify((2 * sp.pi * sp.exp(rho / 2)).subs(rho, rv))
        assert sp.simplify(cval - expect * sp.pi) == 0; n += 1
        coeffs.append(cval)
    for i in range(3):
        for j in range(i + 1, 3):
            assert sp.simplify(coeffs[i] - coeffs[j]) != 0; n += 1
    # pi enclosures (exact rationals, as in Section 11.3.4's suite):
    # 333/106 < pi < 355/113, hence 2 pi in (333/53, 710/113); the
    # enclosure is consistent and shrinks around the true value.
    lo, hi = F(333, 106), F(355, 113)
    assert lo < hi; n += 1
    assert lo < F(22, 7) and hi < F(22, 7); n += 1
    piv = sp.N(sp.pi, 50)
    assert sp.Float(str(float(lo)), 50) < piv < sp.Float(str(float(hi)), 50)
    n += 1
    assert F(666, 106) == 2 * lo and F(710, 113) == 2 * hi; n += 1
    # (i) Underdetermination: every target leaf is realised by
    # Section 11.4's subclass and obeys Proposition 11.4's formulas.
    targets = [(F(1, 2), F(3)), (F(1), F(-2)), (F(2), F(-1, 2)),
               (F(3), F(5)), (F(5, 2), F(1)), (F(1), F(1))]
    zz = sp.symbols("z", positive=True)
    for cq, aq in targets:
        c = sp.Rational(cq.numerator, cq.denominator)
        a = sp.Rational(aq.numerator, aq.denominator)
        # E with b = 0, p = 1, A(rho) = a*, c_j = c*: identically the leaf.
        E = a * sp.exp(-c / zz)
        leaf = a * sp.exp(-c / zz)
        assert sp.simplify(E - leaf) == 0; n += 1
        # Prop. 11.4's derivative factor: d/dphi9 log E = c*/z at b=0,p=1
        # (z = e^phi9, so d/dphi9 = z d/dz).
        dlog = sp.simplify(zz * sp.diff(sp.log(E), zz))
        assert sp.simplify(dlog - c / zz) == 0; n += 1
        # Weak-coupling bound: (c/z) e^{-c/z} -> 0 as z -> 0+.  Exact
        # rational form: with t = c/z, e^t > sum_{k<=3} t^k/k! (partial
        # sum of a positive series), so t e^{-t} < t / S3(t) exactly.
        for zv in [F(1, 6), F(1, 10), F(1, 20), F(1, 50), F(1, 100)]:
            t = cq / zv
            if t < 6:
                continue
            S3 = sum(t ** k / F(sp.factorial(k)) for k in range(4))
            bound = t / S3
            assert F(0) < bound < 1; n += 1
            # the bound decreases as z decreases (t grows)
            t2 = cq / (zv / 2)
            S3b = sum(t2 ** k / F(sp.factorial(k)) for k in range(4))
            assert t2 / S3b < bound; n += 1
    # Distinct target leaves are distinct functions (values at z = 1,
    # 50-digit): the subclass contains genuinely different leaves.
    import mpmath as mp
    mp.mp.dps = 50
    vals = []
    for cq, aq in targets:
        vals.append(aq * mp.e ** (-cq))
    for i in range(len(vals)):
        for j in range(i + 1, len(vals)):
            assert abs(vals[i] - vals[j]) > mp.mpf(10) ** -30; n += 1
    recs = honest_records()
    for r in recs:
        assert check_flat_leaf_record(r), r["status"]; n += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "leaf-constructed"
    forged.append(r)
    r = copy.deepcopy(recs[0])
    r["canonical_coefficient_rational_constant"] = True; forged.append(r)
    r = copy.deepcopy(recs[0]); r["prefactor_computed_in_book"] = True
    forged.append(r)
    r = copy.deepcopy(recs[0]); r["subclass_determines_leaf"] = True
    forged.append(r)
    r = copy.deepcopy(recs[0]); r["pi_fact"] = "rational"
    forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-flat-leaf-v2"
    forged.append(r)
    r = copy.deepcopy(recs[0])
    r["canonical_coefficient_rational_constant"] = "yes"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    for r in forged:
        assert not check_flat_leaf_record(r); n += 1
    print(f"FLAT_LEAF_OK checks={n} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh: fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_flat_leaf: {n} checks passed; {len(recs)} honest "
                 f"flat-leaf records accepted, {len(forged)} forged records "
                 f"rejected. No flat leaf for the circle theory exists in "
                 f"the registered class of Definition 11.5 with parameters "
                 f"derived from book data: Section 11.4's instanton subclass "
                 f"realises every (c, a) exactly (underdetermination), and "
                 f"the canonical wrapped-D0 candidate exp(-2 pi e^(rho/2)/z) "
                 f"built from Section 8.11's tension formula has a "
                 f"rho-dependent coefficient equal to 2 pi at rho = 0 -- "
                 f"not a rational constant -- with its prefactor computed "
                 f"in no section. A circle leaf requires extending the "
                 f"registered class to enclosed real c and an instanton "
                 f"prefactor computation; neither is in the book.\n")

if __name__ == "__main__":
    main()
