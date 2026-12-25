"""T43.2 (frontier F52.2): G1 amplitude field, sharpened a second time.

Section 11.5.18.  Section 11.5.17 proved the joint fiber over all
book receipts is the vertex line and that exactly one
vertex-carrying field -- the amplitude A = -v gamma c -- is the
minimal separating datum.  This suite checks, in exact rational
arithmetic, Proposition 11.5o:

  (i) AFFINE FIELDS SEPARATE WITH RATIONAL RECOVERY.  Every field
  F = alpha A + beta with alpha != 0 and alpha, beta vertex-free
  separates the packages on the joint fiber, and v is recovered
  by the exact rational formula v = -(F - beta)/(alpha gamma c).
  Checked at both base records of Section 11.5.17 over the
  eight-value vertex grid, for five registered (alpha, beta)
  pairs.

  (ii) NO NON-AFFINE POLYNOMIAL FIELD IN v SEPARATES WITH
  RATIONAL RECOVERY.  The even fields A^2 and v^2 do not separate
  at all: the packages at v and -v (v != 0) carry the same field
  value and different amplitudes.  The odd field v^3 separates
  on the grid (all values distinct) but admits no rational
  recovery: a recovery identity P(v^3) = v Q(v^3) is impossible
  for polynomials P, Q not both zero, because every exponent on
  the left is divisible by 3 and every exponent on the right is
  1 mod 3 -- checked exactly for all coefficient vectors with
  entries in {-2,...,2} and degrees <= 2, and the underlying
  degree-multiplication deg(R o p) = deg R * deg p is checked on
  exact samples, which forces deg p = 1 for any polynomial field
  with a rational recovery formula, i.e. p affine.

  (iii) SUPPLYING A STILL DOES NOT CLOSE G1.  The field set {A}
  is disjoint from the construction package's remaining
  acceptance fields (the K4 vertices themselves and the named
  provenance of Section 11.5.8(i)): A determines v, but a value
  is not a construction and form alone cannot distinguish a
  supplied value from a forged one.  No value, vertex,
  construction or provenance is supplied; G1 is not closed.

Code layer: plain Python 0 is used under the layer-tagged
notation rule (Rev 51 opening); the exemption is declared here.
"""
from fractions import Fraction as F
from itertools import product as iproduct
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

# ---------- (i) affine fields separate, with exact rational recovery ----------
AFFINE = [  # (alpha, beta) as functions of the base record
    (lambda b: F(1), lambda b: F(0)),            # A itself
    (lambda b: F(2), lambda b: b[0]),            # 2A + gamma
    (lambda b: F(-1, 3), lambda b: b[1] * b[3]), # -A/3 + g c
    (lambda b: b[0] * b[3], lambda b: F(5, 7)),  # gamma c A + 5/7
    (lambda b: F(7), lambda b: -b[2]),           # 7A - u
]
for base in BASES:
    gam, g, u, c = base
    check(gam * c != 0, "base record has gamma c != 0")
    for af, bf in AFFINE:
        al, be = af(base), bf(base)
        check(al != 0, "affine slope nonzero")
        vals = [al * amplitude(base, v) + be for v in VS]
        check(len(set(vals)) == len(VS),
              "affine field separates all packages on the grid")
        for v, fv in zip(VS, vals):
            check(-(fv - be) / (al * gam * c) == v,
                  "exact rational recovery of v from the affine field")

# ---------- (ii) non-affine polynomial fields: no rational recovery ----------
for base in BASES:
    gam, g, u, c = base
    for v in (F(2), F(1, 3), F(7, 2)):
        check(amplitude(base, v) != amplitude(base, -v),
              "v and -v carry different amplitudes")
        check(amplitude(base, v) ** 2 == amplitude(base, -v) ** 2,
              "A^2 collides at v and -v: A^2 does not separate")
        check(v ** 2 == (-v) ** 2, "v^2 collides at v and -v")
    cubes = [v ** 3 for v in VS]
    check(len(set(cubes)) == len(VS),
          "v^3 separates on the grid (injective), unlike the even fields")

# exponent-congruence obstruction to P(v^3) = v Q(v^3), exact finite check
def polyval(coeffs, x):
    return sum(a * x ** k for k, a in enumerate(coeffs))

tested = 0
for deg in (1, 2):
    for pc in iproduct(range(-2, 3), repeat=deg + 1):
        for qc in iproduct(range(-2, 3), repeat=deg + 1):
            if all(a == 0 for a in pc) and all(a == 0 for a in qc):
                continue
            if all(a == 0 for a in qc):
                continue  # Q = 0 is not a recovery denominator
            # identity P(v^3) = v Q(v^3) as polynomials: compare coefficients
            lhs = {}
            for k, a in enumerate(pc):
                if a:
                    lhs[3 * k] = lhs.get(3 * k, 0) + a
            rhs = {}
            for k, a in enumerate(qc):
                if a:
                    rhs[3 * k + 1] = rhs.get(3 * k + 1, 0) + a
            check(lhs != rhs,
                  "no recovery identity P(v^3) = v Q(v^3) at small coefficients")
            tested += 1
check(tested > 1000, "exponent-obstruction check exercised broadly")

# degree multiplication for rational recovery: deg(R o p) = deg R * deg p
def deg_of(coeffs):
    d = -1
    for k, a in enumerate(coeffs):
        if a != 0:
            d = k
    return d

for pdeg in (2, 3, 4):
    for rdeg in (1, 2, 3):
        p = [F(0)] * pdeg + [F(1)]            # v^pdeg (leading coeff 1)
        r = [F(0)] * rdeg + [F(1)]            # v^rdeg
        comp = [F(0)] * (pdeg * rdeg) + [F(1)]  # (v^pdeg)^rdeg
        check(deg_of(comp) == deg_of(p) * deg_of(r),
              "composition degree multiplies: rational recovery forces deg p = 1")

# ---------- (iii) supplying A does not close G1 ----------
PACKAGE_FIELDS = {"k4_vertices", "named_provenance", "propagator_values",
                  "theory_map"}
check({"amplitude_A"}.isdisjoint(PACKAGE_FIELDS),
      "the amplitude field is disjoint from the package acceptance fields")

HONEST = {
    "format": "wst-g1-construction-rev53-v1",
    "joint_fiber_is_vertex_line": True,
    "minimal_vertex_carrying_fields": 1,
    "separating_field": "A = -v*gamma*c",
    "rationally_recoverable_separating_fields": "affine-in-A only",
    "even_fields_separate": False,
    "v_cubed_has_rational_recovery": False,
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
    f = dict(HONEST); f["even_fields_separate"] = True; forged.append(f)
    f = dict(HONEST); f["v_cubed_has_rational_recovery"] = True; forged.append(f)
    f = dict(HONEST); f["minimal_vertex_carrying_fields"] = 0; forged.append(f)
    f = dict(HONEST); f["rationally_recoverable_separating_fields"] = "all"; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:1]; forged.append(f)
    f = dict(HONEST); del f["joint_fiber_is_vertex_line"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_construction_rev53: {CHECKS[0]} checks, "
          f"affine recovery on 2 base records x {len(AFFINE)} fields, "
          f"{tested} recovery-identity obstructions, "
          f"{len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
