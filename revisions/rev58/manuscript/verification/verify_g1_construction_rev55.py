"""T45.2 (frontier F54.2): G1 amplitude field, sharpened a fourth time.

Section 11.5.20.  Section 11.5.19 showed that a SINGLE rational field
in A = -v gamma c that is total on the whole fiber and separates with
rational recovery is affine in A: every genuine Moebius field has
exactly one pole on the fiber.  This suite checks, in exact rational
arithmetic, Proposition 11.5q, which asks whether totality can
instead be achieved by an ATLAS of partial fields:

  (i) TWO-CHART ATLAS SEPARATES AND RECOVERS ON THE WHOLE FIBER.
  Two Moebius fields whose poles are DISTINCT points of the vertex
  line are never both undefined: at every vertex at least one chart
  is defined, that chart's values at distinct vertices differ, and
  the chart's rational recovery formula returns v exactly.  Where
  both charts are defined their recoveries agree.  Checked for
  three registered chart pairs at both base records of
  Section 11.5.17, on a grid containing both poles of each pair.

  (ii) THE ATLAS SIZE IS EXACT FOR POLE FIELDS.  One pole field
  alone recovers nothing at its pole (Section 11.5.19), and a pair
  of pole fields sharing the SAME pole recovers nothing there
  either: at the common pole both charts are undefined.  Two is
  therefore the minimal atlas size for non-affine Moebius fields,
  and distinctness of the poles is necessary, not a convenience.

  (iii) THE ATLAS DOES NOT SUPPLY A, AND DOES NOT CLOSE G1.  An
  atlas is a pair of fields IN A: a construction delivering an
  atlas value at the actual package would recover A from it, so
  the atlas widens the FORM an acceptable supply may take (a
  single total affine field's value, or one defined chart value of
  a two-chart distinct-pole atlas, in each case delivered by a
  named construction) -- it does not reduce the missing datum.
  No chart value, no A value, no vertex and no construction is
  supplied here; gate G1 is not closed.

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
VS = [F(-2), F(-1), F(-1, 2), F(0), F(1, 3), F(1, 2), F(1), F(2),
      F(7, 2), F(5), F(-5, 2), F(3)]

def amplitude(base, v):
    gam, g, u, c = base
    return -v * gam * c

def mobius(ma, mb, mg, md):
    assert ma * md - mb * mg != 0
    def field(base, v):
        A = amplitude(base, v)
        den = mg * A + md
        if den == 0:
            return None
        return (ma * A + mb) / den
    def pole_A():
        return None if mg == 0 else -md / mg
    def recover(base, fv):
        gam, g, u, c = base
        Arec = (mb - md * fv) / (mg * fv - ma)
        return -Arec / (gam * c)
    return field, pole_A, recover

# Registered charts (constant tuples; pole in A as noted)
CHART_A1 = mobius(F(1), F(0), F(1), F(1))    # A/(A+1),   pole A = -1
CHART_A2 = mobius(F(1), F(0), F(1), F(-1))   # A/(A-1),   pole A = +1
CHART_B1 = mobius(F(0), F(1), F(1), F(0))    # 1/A,       pole A = 0
CHART_C1 = mobius(F(2), F(1), F(1), F(1))    # (2A+1)/(A+1), pole A = -1 (same as A1)
PAIRS = [(CHART_A1, CHART_A2), (CHART_B1, CHART_A2), (CHART_B1, CHART_A1)]
SAME_POLE_PAIR = (CHART_A1, CHART_C1)

atlas_recoveries = 0
for base in BASES:
    gam, g, u, c = base
    check(gam * c != 0, "base record has gamma c != 0")
    for (f1, p1, r1), (f2, p2, r2) in PAIRS:
        check(p1() is not None and p2() is not None, "both charts are pole fields")
        check(p1() != p2(), "registered pair has distinct poles")
        # both poles occur on the grid for this base
        for p in (p1(), p2()):
            check(any(amplitude(base, v) == p for v in VS),
                  "grid contains the pole vertex of each chart")
        for v in VS:
            v1, v2 = f1(base, v), f2(base, v)
            check(v1 is not None or v2 is not None,
                  "atlas: at least one chart is defined at every vertex")
            if v1 is not None:
                check(r1(base, v1) == v, "chart 1 recovers v exactly")
                atlas_recoveries += 1
            if v2 is not None:
                check(r2(base, v2) == v, "chart 2 recovers v exactly")
                atlas_recoveries += 1
            if v1 is not None and v2 is not None:
                check(r1(base, v1) == r2(base, v2),
                      "charts agree where both are defined")
        # joint separation: distinct vertices give distinct joint records
        recs = [(f1(base, v), f2(base, v)) for v in VS]
        check(len(set(recs)) == len(VS), "joint atlas record separates the grid")
    # (ii) same-pole pair fails at the common pole
    (f1, p1, r1), (f2, p2, r2) = SAME_POLE_PAIR
    check(p1() == p2(), "same-pole pair shares its pole")
    vpole = None
    for v in VS:
        if amplitude(base, v) == p1():
            vpole = v
    check(vpole is not None, "common pole vertex is on the grid")
    check(f1(base, vpole) is None and f2(base, vpole) is None,
          "at the common pole neither chart is defined: no recovery there")

# ---------- (iii) supply fence ----------
PACKAGE_FIELDS = {"k4_vertices", "named_provenance", "propagator_values",
                  "theory_map"}
check({"amplitude_A", "atlas_chart_value"}.isdisjoint(PACKAGE_FIELDS),
      "atlas fields are disjoint from the package acceptance fields")

HONEST = {
    "format": "wst-g1-construction-rev55-v1",
    "joint_fiber_is_vertex_line": True,
    "single_total_rationally_recoverable_separating_fields": "affine-in-A only",
    "minimal_atlas_size_for_pole_fields": 2,
    "atlas_poles_must_be_distinct": True,
    "atlas_recovers_on_whole_fiber": True,
    "atlas_supplies_amplitude_value": False,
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
    f = dict(HONEST); f["atlas_supplies_amplitude_value"] = True; forged.append(f)
    f = dict(HONEST); f["native_construction_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["provenance_supplied"] = True; forged.append(f)
    f = dict(HONEST); f["minimal_atlas_size_for_pole_fields"] = 1; forged.append(f)
    f = dict(HONEST); f["atlas_poles_must_be_distinct"] = False; forged.append(f)
    f = dict(HONEST); f["single_total_rationally_recoverable_separating_fields"] = "Moebius-in-A"; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:1]; forged.append(f)
    f = dict(HONEST); del f["joint_fiber_is_vertex_line"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_construction_rev55: {CHECKS[0]} checks, "
          f"atlas recovery at {atlas_recoveries} chart-grid points over "
          f"{len(PAIRS)} distinct-pole pairs x {len(BASES)} base records, "
          f"{len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
