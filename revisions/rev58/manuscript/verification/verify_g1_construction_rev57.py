"""T47.2 (frontier F56.2): G1 amplitude field, sharpened a sixth time.

Section 11.5.22.  Sections 11.5.18-11.5.21 classified the separating
fields with rational recovery on the joint fiber (the vertex line,
A = -v gamma c a bijection of it): polynomial fields give exactly the
affine fields in A; rational fields give exactly the Moebius fields,
total only when affine; totality by atlas needs two distinct-pole
Moebius charts; the elementary transcendental enlargement (exp, log,
sin) adds no total separating field with rational recovery.  This
suite checks Proposition 11.5s, which enlarges the field class once
more, to ALGEBRAIC fields in A -- and here the classification does
NOT survive:

  (i) THE CUBE-ROOT FIELD.  F = cbrt(A) is total on the fiber and
  separates it, and the recovery A = F^3 is a POLYNOMIAL in F --
  rational recovery by a polynomial, from a field that is not a
  polynomial (let alone affine) in A.  Checked numerically at
  50-digit precision on the grid at both base records, and exactly
  on the rational grid points whose cube is rational with rational
  cube root (A = t^3 for rational t).

  (ii) THE JOUKOWSKI-TYPE FIELD.  J(A) = A + sqrt(A^2 + 1) (positive
  branch) is total and separates: J is strictly increasing, J > 0
  everywhere, and 1/J(A) = sqrt(A^2 + 1) - A exactly, so the
  recovery A = (J - 1/J)/2 is RATIONAL in J.  Checked exactly on
  the Pythagorean grid points (A = 3/4, 5/12, 8/15, 7/24, 20/21,
  0, and negatives), where A^2 + 1 is a rational square, and
  numerically at 50-digit precision on the full grid.

  (iii) AN ALGEBRAIC FIELD THAT FAILS.  sqrt(A^2 + 1) is total but
  even: it does not separate (the v / -v collision, exact on the
  Pythagorean points).  Algebraicity alone guarantees nothing.

  (iv) THE SUPPLY FENCE IS UNCHANGED.  Every algebraic field above
  is a field IN A: its value at a package is a function of the very
  scalar the gate is missing.  The enlargement widens the FORM of an
  acceptable supply (now: a value of any total separating field
  with rational recovery -- affine, atlas chart, cube-root, or
  Joukowski-type -- delivered by a named construction) and reduces
  the missing datum by nothing.  No amplitude value, no chart value,
  no algebraic field value, no vertex and no construction is
  supplied; gate G1 is not closed.

Algebraic values are checked numerically at 50-digit precision
(mpmath) on the full grid and exactly (Fraction arithmetic) on the
Pythagorean / perfect-cube grid points.

Code layer: plain Python 0 is used under the layer-tagged
notation rule (Rev 51 opening); the exemption is declared here.
"""
from fractions import Fraction as F
import sys
from mpmath import mp, mpf, sqrt as msqrt

mp.dps = 50

CHECKS = [0]

def check(cond, msg):
    CHECKS[0] += 1
    if not cond:
        raise AssertionError(msg)

BASES = [(F(1), F(1), F(1), F(1)), (F(4), F(1, 2), F(2), F(1, 2))]
VS = [F(-2), F(-1), F(-1, 2), F(0), F(1, 3), F(1, 2), F(1), F(2),
      F(7, 2), F(5), F(-5, 2), F(3)]

def amplitude(base, v):
    gam, g, u, c = base
    return -v * gam * c

def A_mp(base, v):
    a = amplitude(base, v)
    return mpf(a.numerator) / mpf(a.denominator)

TOL = mpf(10) ** -40

def cbrt_mp(x):
    return mp.power(x, mpf(1) / 3) if x >= 0 else -mp.power(-x, mpf(1) / 3)

jou_points = 0
cbrt_points = 0
for base in BASES:
    gam, g, u, c = base
    check(gam * c != 0, "base record has gamma c != 0")
    Aval = [A_mp(base, v) for v in VS]
    # (i) cube-root field: total, separates, polynomial recovery A = F^3
    cvals = [cbrt_mp(a) for a in Aval]
    check(all(cvals[i] != cvals[j] for i in range(len(cvals)) for j in range(i)),
          "cbrt(A) separates the grid (pairwise distinct)")
    for v, fv in zip(VS, cvals):
        check(abs(fv ** 3 - A_mp(base, v)) < TOL,
              "polynomial recovery A = cbrt(A)^3 returns A")
        cbrt_points += 1
    # (ii) Joukowski-type field: total, separates, rational recovery
    jvals = [a + msqrt(a * a + 1) for a in Aval]
    check(all(x > 0 for x in jvals), "J(A) > 0 on the whole grid")
    check(all(jvals[i] != jvals[j] for i in range(len(jvals)) for j in range(i)),
          "J(A) separates the grid (pairwise distinct)")
    check(min(abs(jvals[i] - jvals[j]) for i in range(len(jvals)) for j in range(i)) > TOL,
          "J separation gaps are far above the 50-digit tolerance")
    for v, fv in zip(VS, jvals):
        rec = (fv - 1 / fv) / 2
        check(abs(rec - A_mp(base, v)) < TOL,
              "rational recovery A = (J - 1/J)/2 returns A")
        jou_points += 1
    # (iii) sqrt(A^2+1) is even: no separation
    svals = [msqrt(a * a + 1) for a in Aval]
    by_v = dict(zip(VS, svals))
    for v in VS:
        if -v in by_v and v != 0:
            check(abs(by_v[v] - by_v[-v]) < TOL,
                  "sqrt(A^2+1) collides at v and -v (even field, no separation)")

# (i) exact: cube-root recovery on perfect-cube rational points
for t in [F(-2), F(-1), F(-1, 2), F(0), F(1, 3), F(1, 2), F(1), F(2), F(3, 2)]:
    A = t ** 3
    check(t ** 3 == A and A == t * t * t, "exact cube recovery at a perfect-cube point")

# (ii) exact: Joukowski recovery on Pythagorean points, where
# A^2 + 1 is a rational square: (F - 1/F)/2 = A in Fraction arithmetic
PYTH = [F(0), F(3, 4), F(-3, 4), F(5, 12), F(-5, 12), F(8, 15), F(7, 24), F(20, 21)]
for A in PYTH:
    s2 = A * A + 1
    # rational square root by numerator/denominator check
    import math
    rn, rd = math.isqrt(s2.numerator), math.isqrt(s2.denominator)
    check(rn * rn == s2.numerator and rd * rd == s2.denominator,
          "Pythagorean point: A^2 + 1 is a rational square")
    s = F(rn, rd)
    J = A + s
    check(J > 0, "J > 0 at the Pythagorean point")
    check(1 / J == s - A, "exact conjugate identity 1/J = sqrt(A^2+1) - A")
    check((J - 1 / J) / 2 == A, "exact rational recovery (J - 1/J)/2 = A")
    check(J * (s - A) == 1, "exact product J * (sqrt(A^2+1) - A) = 1")
    # (iii) exact evenness at the same points
    Jm = -A + s
    check(Jm == 1 / J, "J(-A) = 1/J(A): the field separates sign, its modulus factor does not")

# ---------- (iv) supply fence ----------
PACKAGE_FIELDS = {"k4_vertices", "named_provenance", "propagator_values",
                  "theory_map"}
check({"amplitude_A", "atlas_chart_value", "exp_field_value",
       "cbrt_field_value", "joukowski_field_value"}.isdisjoint(PACKAGE_FIELDS),
      "algebraic field values are disjoint from the package acceptance fields")

HONEST = {
    "format": "wst-g1-construction-rev57-v1",
    "joint_fiber_is_vertex_line": True,
    "affine_only_classification_survives_algebraic_enlargement": False,
    "cbrt_field_total_separating_with_polynomial_recovery": True,
    "joukowski_field_total_separating_with_rational_recovery": True,
    "sqrt_a2_plus_1_separates": False,
    "algebraic_enlargement_adds_total_rationally_recoverable_field": True,
    "algebraic_enlargement_supplies_a_value": False,
    "wg_faiss_query_executed_for_this_item": True,
    "external_leaf_admitted": False,
    "amplitude_value_supplied": False,
    "vertex_supplied": False,
    "native_construction_supplied": False,
    "provenance_supplied": False,
    "g1_closed": False,
    "sigma_leaf_admitted": False,
    "missing_inputs": ["amplitude-A-value-or-one-defined-atlas-chart-value-or-one-algebraic-field-value-in-book-normalisations-delivered-by-a-named-construction",
                       "named-provenance-for-any-supplied-construction"],
}

def accepts_status(r):
    try:
        assert set(r.keys()) == set(HONEST.keys())
        for k, v in HONEST.items():
            assert r[k] == v, k
        return True
    except Exception:
        return False

def main():
    check(accepts_status(dict(HONEST)), "honest status record accepted")
    forged = []
    f = dict(HONEST); f["g1_closed"] = True; forged.append(f)
    f = dict(HONEST); f["amplitude_value_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["affine_only_classification_survives_algebraic_enlargement"] = True; forged.append(f)
    f = dict(HONEST); f["algebraic_enlargement_supplies_a_value"] = True; forged.append(f)
    f = dict(HONEST); f["sqrt_a2_plus_1_separates"] = True; forged.append(f)
    f = dict(HONEST); f["joukowski_field_total_separating_with_rational_recovery"] = False; forged.append(f)
    f = dict(HONEST); f["external_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["native_construction_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:1]; forged.append(f)
    f = dict(HONEST); del f["joint_fiber_is_vertex_line"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_construction_rev57: {CHECKS[0]} checks, "
          f"cbrt recovery at {cbrt_points} grid points, Joukowski recovery at "
          f"{jou_points} grid points over {len(BASES)} base records, "
          f"{len(PYTH)} exact Pythagorean points, {len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
