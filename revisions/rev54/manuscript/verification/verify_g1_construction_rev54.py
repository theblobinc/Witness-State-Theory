"""T44.2 (frontier F53.2): G1 amplitude field, sharpened a third time.

Section 11.5.19.  Section 11.5.18 classified the single fields that
separate the joint fiber with an exact rational recovery among
POLYNOMIAL fields in the vertex: exactly the affine fields in
A = -v gamma c.  This suite checks, in exact rational arithmetic,
Proposition 11.5p, which extends the classification to RATIONAL
fields in v (equivalently in A):

  (i) MOEBIUS FIELDS SEPARATE WHERE DEFINED, WITH RATIONAL
  RECOVERY.  Every field F = (a A + b)/(g A + d) with a d - b g != 0
  and a, b, g, d vertex-free separates the packages on the fiber at
  every point where its denominator is nonzero, and A -- hence v --
  is recovered by the exact rational formula
  A = (b - d F)/(g F - a), v = -A/(gamma c).  Checked at both base
  records of Section 11.5.17 over the eight-value vertex grid, for
  five registered parameter tuples, two of them with g != 0.

  (ii) TOTALITY FORCES AFFINE.  If g != 0 the denominator vanishes
  at exactly one point of the vertex line, A* = -d/g, i.e.
  v* = d/(g gamma c) -- a genuine pole (the numerator there is
  (b g - a d)/g != 0 by the determinant condition) -- so the field
  is only PARTIAL on the fiber: it separates no package at v*, and
  the package at v* is exactly the one a construction must still
  deliver.  A rational field in A that is total on the whole fiber
  and separates with rational recovery therefore has g = 0: it is
  affine in A.  The Rev 53 affine classification is thus not an
  artefact of the polynomial restriction: enlarging the field class
  to rational fields adds only partial (pole) fields, no new total
  one.  Poles and totality are checked exactly at the registered
  tuples; the pole v* is rational because all parameters are.

  (iii) NON-MOEBIUS RATIONAL FIELDS: THE SAME TWO FAILURE MODES.
  The even rational field A^2/(1 + A^2) does not separate at all
  (it collides at v and -v).  The rational field R(v) = v^3/(1+v^2)
  separates on the grid, but admits no rational recovery: its
  degree (max of numerator and denominator degrees, the two
  coprime) is 3, and composition degree multiplies for rational
  functions, deg(S o R) = deg S * deg R, checked on exact samples;
  a recovery S o R = v would force 3 * deg S = 1, impossible.

  (iv) SUPPLY FENCE UNCHANGED.  No field of any of these classes is
  supplied: no A value, no vertex, no construction, no provenance.
  A pole field would not even separate the whole fiber if supplied.
  Gate G1 is not closed.

Code layer: plain Python 0 is used under the layer-tagged
notation rule (Rev 51 opening); the exemption is declared here.
"""
from fractions import Fraction as F
import sys

CHECKS = [0]

def check(cond, msg):
    CHECKS[0] += 1
    if not cond:
        raise AssertionError(msg)

BASES = [(F(1), F(1), F(1), F(1)), (F(4), F(1, 2), F(2), F(1, 2))]
VS = [F(-2), F(-1, 2), F(0), F(1, 3), F(1), F(2), F(7, 2), F(5)]

def amplitude(base, v):
    gam, g, u, c = base
    return -v * gam * c

# ---------- (i)+(ii) Moebius fields in A: recovery, poles, totality ----------
# (ma, mb, mg, md) as functions of the base record; F = (ma*A+mb)/(mg*A+md)
MOBIUS = [
    (lambda b: F(1), lambda b: F(0), lambda b: F(0), lambda b: F(1)),      # A
    (lambda b: F(2), lambda b: b[0], lambda b: F(0), lambda b: F(1)),      # 2A+gamma
    (lambda b: F(0), lambda b: F(1), lambda b: F(1), lambda b: F(0)),      # 1/A, pole at A=0
    (lambda b: F(1), lambda b: F(1), lambda b: F(1), lambda b: F(-1)),     # (A+1)/(A-1), pole at A=1
    (lambda b: b[0], lambda b: b[1], lambda b: b[3], lambda b: F(2)),      # (gamma*A+g)/(c*A+2)
]
pole_count = 0
for base in BASES:
    gam, g, u, c = base
    check(gam * c != 0, "base record has gamma c != 0")
    for af, bf, gf, df in MOBIUS:
        ma, mb, mg, md = af(base), bf(base), gf(base), df(base)
        check(ma * md - mb * mg != 0, "Moebius determinant nonzero")
        def field(v):
            A = amplitude(base, v)
            den = mg * A + md
            if den == 0:
                return None
            return (ma * A + mb) / den
        defined = [v for v in VS if field(v) is not None]
        vals = [field(v) for v in defined]
        check(len(set(vals)) == len(defined),
              "Moebius field separates every package where it is defined")
        for v, fv in zip(defined, vals):
            Arec = (mb - md * fv) / (mg * fv - ma)
            check(-Arec / (gam * c) == v,
                  "exact rational recovery of v from the Moebius field")
        if mg != 0:
            pole_count += 1
            vstar = md / (mg * gam * c) * -1 * -1  # v* with A* = -md/mg
            Astar = amplitude(base, vstar)
            check(Astar == -md / mg, "pole location A* = -d/g on the vertex line")
            check(mg * Astar + md == 0, "denominator vanishes exactly at v*")
            check(ma * Astar + mb != 0,
                  "numerator nonzero at v*: a genuine pole, not a removable point")
            check(field(vstar) is None, "the field is undefined at v*: partial")
        else:
            check(md != 0, "affine field has constant nonzero denominator")
            wide = VS + [F(100), F(-37, 3), F(1, 1000)]
            check(all(field(v) is not None for v in wide),
                  "affine (g = 0) field is total on the fiber")

# ---------- (iii) non-Moebius rational fields ----------
for base in BASES:
    gam, g, u, c = base
    for v in (F(2), F(1, 3), F(7, 2)):
        A, Am = amplitude(base, v), amplitude(base, -v)
        check(A != Am, "v and -v carry different amplitudes")
        check(A * A / (1 + A * A) == Am * Am / (1 + Am * Am),
              "even rational field A^2/(1+A^2) collides at v and -v")
    rvals = [v ** 3 / (1 + v * v) for v in VS]
    check(len(set(rvals)) == len(VS),
          "R(v) = v^3/(1+v^2) separates on the grid")

# polynomial arithmetic over Q (coefficient lists, lowest degree first)
def pmul(p, q):
    r = [F(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] += a * b
    return r

def ppow(p, n):
    r = [F(1)]
    for _ in range(n):
        r = pmul(r, p)
    return r

def pdeg(p):
    d = -1
    for k, a in enumerate(p):
        if a != 0:
            d = k
    return d

def padd(p, q):
    n = max(len(p), len(q))
    return [(p[i] if i < len(p) else F(0)) + (q[i] if i < len(q) else F(0))
            for i in range(n)]

# R(v) = v^3/(1+v^2): numerator and denominator degrees 3 and 2, coprime
RN = [F(0), F(0), F(0), F(1)]
RD = [F(1), F(0), F(1)]
check(pdeg(RN) == 3 and pdeg(RD) == 2, "R has degree max(3, 2) = 3")
check(RD[0] != 0 and all(RN[i] == 0 for i in range(3)),
      "any common factor of v^3 and 1+v^2 divides both v and 1: coprime")

def rat_compose_deg(sn, sd, rn, rd):
    """Degree of S o R for S = sn/sd, R = rn/rd, via homogenisation."""
    m = max(pdeg(sn), pdeg(sd))
    def hom(p):
        out = [F(0)]
        for i in range(m + 1):
            term = ppow(rn, i) if i else [F(1)]
            term = pmul(term, ppow(rd, m - i)) if m - i else term
            coef = p[i] if i < len(p) else F(0)
            out = padd(out, [coef * a for a in term])
        return out
    return max(pdeg(hom(sn)), pdeg(hom(sd)))

samples = [([F(0), F(1)], [F(1)]),                 # S = v,        deg 1
           ([F(0), F(0), F(1)], [F(1)]),           # S = v^2,      deg 2
           ([F(0), F(0), F(0), F(1)], [F(1)]),     # S = v^3,      deg 3
           ([F(0), F(1)], [F(1), F(1)])]           # S = v/(1+v),  deg 1
for sn, sd in samples:
    ds = max(pdeg(sn), pdeg(sd))
    check(rat_compose_deg(sn, sd, RN, RD) == 3 * ds,
          "rational composition degree multiplies: deg(S o R) = deg S * 3")
check(all(3 * ds != 1 for ds in (1, 2, 3)),
      "no rational recovery: 3 * deg S = 1 has no solution")

# ---------- (iv) supplying any such field still does not close G1 ----------
PACKAGE_FIELDS = {"k4_vertices", "named_provenance", "propagator_values",
                  "theory_map"}
check({"amplitude_A"}.isdisjoint(PACKAGE_FIELDS),
      "the amplitude field is disjoint from the package acceptance fields")

HONEST = {
    "format": "wst-g1-construction-rev54-v1",
    "joint_fiber_is_vertex_line": True,
    "minimal_vertex_carrying_fields": 1,
    "separating_field": "A = -v*gamma*c",
    "rationally_recoverable_separating_fields": "Moebius-in-A where defined",
    "total_rationally_recoverable_separating_fields": "affine-in-A only",
    "pole_fields_total_on_fiber": False,
    "even_rational_fields_separate": False,
    "v_cubed_over_1_plus_v_squared_has_rational_recovery": False,
    "amplitude_value_supplied": False,
    "vertex_supplied": False,
    "native_construction_supplied": False,
    "provenance_supplied": False,
    "g1_closed": False,
    "sigma_leaf_admitted": False,
    "missing_inputs": ["amplitude-A-value-in-book-normalisations-or-native-construction",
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
    f = dict(HONEST); f["native_construction_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["provenance_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["pole_fields_total_on_fiber"] = True; forged.append(f)
    f = dict(HONEST); f["total_rationally_recoverable_separating_fields"] = "Moebius-in-A"; forged.append(f)
    f = dict(HONEST); f["even_rational_fields_separate"] = True; forged.append(f)
    f = dict(HONEST); f["v_cubed_over_1_plus_v_squared_has_rational_recovery"] = True; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:1]; forged.append(f)
    f = dict(HONEST); del f["joint_fiber_is_vertex_line"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_construction_rev54: {CHECKS[0]} checks, "
          f"Moebius recovery on 2 base records x {len(MOBIUS)} fields "
          f"({pole_count} pole instances), "
          f"{len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
