"""T46.2 (frontier F55.2): G1 amplitude field, sharpened a fifth time.

Section 11.5.21.  Sections 11.5.18-11.5.20 classified the separating
fields with rational recovery on the joint fiber (the vertex line,
A = -v gamma c a bijection of it): polynomial fields give exactly the
affine fields in A; rational fields give exactly the Moebius fields,
total only when affine; totality by atlas needs two distinct-pole
Moebius charts.  This suite checks Proposition 11.5r, which enlarges
the field class once more, to the elementary transcendental fields in
A (exp, log, sin and their affine/Moebius images):

  (i) exp SEPARATES ON THE WHOLE FIBER, WITH NO RATIONAL RECOVERY.
  exp(A), and its registered affine images, are total and pairwise
  distinct on the grid at both base records (50-digit mpmath), and
  the recovery is the logarithm -- transcendental, not rational: a
  rational recovery S with S(exp(x)) = x would differentiate to
  y S'(y) = 1, i.e. y (P'Q - P Q') = Q^2 for S = P/Q, an identity no
  rational function satisfies (the derivative of a rational function
  has residue zero at every pole, 1/y has residue 1 at 0).  Checked
  exactly for every polynomial pair P, Q of degree at most 2 with
  coefficients in {-2..2}, Q nonzero: the identity fails for all.

  (ii) sin DOES NOT SEPARATE AT ALL.  sin(pi/6) = sin(5 pi/6) is the
  standard exact identity; the two fiber points differ.  Checked at
  50-digit precision.  A transcendental field can fail separation
  outright, not merely recovery.

  (iii) log IS PARTIAL ON A HALF-LINE.  log(A) is defined exactly
  where A > 0 -- on the grid, exactly the vertices with A > 0, a
  half-line of the fiber, strictly worse partiality than a Moebius
  field's single pole; where defined it separates, with recovery
  exp -- again transcendental.  A Moebius image of exp with a
  positive pole value, exp(A)/(exp(A) - 1), is undefined exactly at
  A = 0 on the grid.

  (iv) THE CLASSIFICATION IS CLOSED UNDER THIS ENLARGEMENT, AND
  NOTHING IS SUPPLIED.  Among the registered elementary classes --
  polynomial, rational, atlas, and now exp/log/sin transcendental --
  the total separating fields with RATIONAL recovery remain exactly
  the affine fields in A (singly) and the distinct-pole two-chart
  atlas (collectively).  No amplitude value, no chart value, no
  vertex and no construction is supplied; gate G1 is not closed.

Transcendental values are checked numerically at 50-digit precision
(mpmath); the recovery obstruction and all record logic are exact.

Code layer: plain Python 0 is used under the layer-tagged
notation rule (Rev 51 opening); the exemption is declared here.
"""
from fractions import Fraction as F
import sys
from mpmath import mp, mpf, exp as mexp, log as mlog, sin as msin, pi as mpi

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
    return mpf(amplitude(base, v).numerator) / mpf(amplitude(base, v).denominator)

TOL = mpf(10) ** -40

exp_points = 0
for base in BASES:
    gam, g, u, c = base
    check(gam * c != 0, "base record has gamma c != 0")
    Aval = [A_mp(base, v) for v in VS]
    # (i) exp total + separates; affine images too; log recovery
    for alpha, beta in [(mpf(1), mpf(0)), (mpf(2), mpf(1)), (mpf(1) / 2, mpf(-3))]:
        vals = [alpha * mexp(a) + beta for a in Aval]
        check(all(vals[i] != vals[j] for i in range(len(vals)) for j in range(i)),
              "affine image of exp separates the grid (pairwise distinct)")
        check(min(abs(vals[i] - vals[j]) for i in range(len(vals)) for j in range(i)) > TOL,
              "exp separation gaps are far above the 50-digit tolerance")
        for v, fv in zip(VS, vals):
            rec = mlog((fv - beta) / alpha)
            check(abs(rec - A_mp(base, v)) < TOL,
                  "log recovery returns A (transcendental recovery)")
            exp_points += 1
    # (iii) log partial exactly on the A > 0 half-line; separates there
    pos = [a for a in Aval if a > 0]
    neg = [a for a in Aval if a <= 0]
    check(len(pos) > 0 and len(neg) > 0, "grid meets both half-lines")
    lvals = [mlog(a) for a in pos]
    check(all(lvals[i] != lvals[j] for i in range(len(lvals)) for j in range(i)),
          "log separates where it is defined")
    for a, fv in zip(pos, lvals):
        check(abs(mexp(fv) - a) < TOL, "exp recovery returns A from log(A)")
    # (iii) Moebius image of exp with pole at A = 0
    for a in Aval:
        den = mexp(a) - 1
        is_undef = abs(den) < mpf(10) ** -45
        check(is_undef == (a == 0),
              "exp(A)/(exp(A)-1) is undefined exactly at A = 0 on the grid")

# (i) exact rational-recovery obstruction: y(P'Q - PQ') = Q^2 has no
# polynomial solution of degree <= 2 with coefficients in {-2..2}
def pmul(p, q):
    r = [F(0)] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            r[i + j] += a * b
    return r

def pder(p):
    return [F(i) * p[i] for i in range(1, len(p))] or [F(0)]

def padd(p, q, s=F(1)):
    n = max(len(p), len(q))
    return [(p[i] if i < len(p) else F(0)) + s * (q[i] if i < len(q) else F(0))
            for i in range(n)]

def pzero(p):
    return all(x == 0 for x in p)

COEFFS = [F(-2), F(-1), F(0), F(1), F(2)]
polys = []
for a0 in COEFFS:
    for a1 in COEFFS:
        for a2 in COEFFS:
            polys.append([a0, a1, a2])
pairs = 0
for P in polys:
    Pp = pder(P)
    for Q in polys:
        if pzero(Q):
            continue
        lhs = pmul([F(0), F(1)], padd(pmul(Pp, Q), pmul(P, pder(Q)), F(-1)))
        rhs = pmul(Q, Q)
        check(not (len(lhs) == len(rhs) and all(x == y for x, y in zip(lhs, rhs))),
              "no rational S of degree <= 2 in the grid has y S'(y) = 1")
        pairs += 1

# (ii) sin collision at 50-digit precision, fiber points distinct
s1, s2 = msin(mpi / 6), msin(5 * mpi / 6)
check(abs(s1 - s2) < mpf(10) ** -45, "sin(pi/6) = sin(5 pi/6) at 50-digit precision")
check(abs(s1 - mpf(1) / 2) < mpf(10) ** -45, "the common value is 1/2")
check(mpi / 6 != 5 * mpi / 6, "the two fiber points are distinct")

# ---------- (iv) supply fence ----------
PACKAGE_FIELDS = {"k4_vertices", "named_provenance", "propagator_values",
                  "theory_map"}
check({"amplitude_A", "atlas_chart_value", "exp_field_value",
       "log_field_value"}.isdisjoint(PACKAGE_FIELDS),
      "transcendental field values are disjoint from the package acceptance fields")

HONEST = {
    "format": "wst-g1-construction-rev56-v1",
    "joint_fiber_is_vertex_line": True,
    "total_separating_fields_with_rational_recovery": "affine-in-A only (singly); distinct-pole two-chart Moebius atlas (collectively)",
    "exp_separates_on_whole_fiber": True,
    "exp_rational_recovery_exists": False,
    "sin_separates": False,
    "log_defined_on": "the A > 0 half-line only",
    "transcendental_enlargement_adds_total_rationally_recoverable_field": False,
    "wg_faiss_query_executed_for_this_item": True,
    "external_leaf_admitted": False,
    "amplitude_value_supplied": False,
    "vertex_supplied": False,
    "native_construction_supplied": False,
    "provenance_supplied": False,
    "g1_closed": False,
    "sigma_leaf_admitted": False,
    "missing_inputs": ["amplitude-A-value-or-one-defined-atlas-chart-value-in-book-normalisations-delivered-by-a-named-construction",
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
    f = dict(HONEST); f["exp_rational_recovery_exists"] = True; forged.append(f)
    f = dict(HONEST); f["sin_separates"] = True; forged.append(f)
    f = dict(HONEST); f["log_defined_on"] = "the whole fiber"; forged.append(f)
    f = dict(HONEST); f["transcendental_enlargement_adds_total_rationally_recoverable_field"] = True; forged.append(f)
    f = dict(HONEST); f["external_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["native_construction_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:1]; forged.append(f)
    f = dict(HONEST); del f["joint_fiber_is_vertex_line"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_construction_rev56: {CHECKS[0]} checks, "
          f"exp recovery at {exp_points} grid points over {len(BASES)} base records, "
          f"derivative-obstruction grid {pairs} polynomial pairs, "
          f"{len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
