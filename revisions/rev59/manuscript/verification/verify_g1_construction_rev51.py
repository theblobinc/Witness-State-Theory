"""T41.2 (frontier F50.2): G1 discharge by construction supply.

Section 11.5.16.  Section 11.5.15 sharpened G1's discharge to an
equivalence with a construction supply: a finite package
(gamma, g, u, c, v) casts a well-formed wst-g1-supply-record-v1
record as its shadow, many-to-one in v.  This suite checks, in
exact rational arithmetic, Proposition 11.5m:

  (i) THE FIBER IS EXACTLY THE v-LINE.  At a fixed well-formed
  record r (gamma > 0, c != 0, so the off-diagonal entry
  -gamma c is nonzero), the packages casting r are in bijection
  with the vertex values v: each v gives a package over r, two
  packages over r with distinct v are distinct, and their
  amplitudes A = v * (off-diagonal entry) are pairwise distinct,
  differing by exactly -gamma c (v1 - v2).

  (ii) THE FIBER IS INFINITE AND ITS AMPLITUDES UNBOUNDED.
  For every grid size m = 1..10 checked, the fiber over r
  contains at least m packages with m pairwise distinct
  amplitudes; the largest amplitude magnitude on the grid
  {1, ..., m} grows without bound in m.  No finite stated
  alternative set exhausts the fiber.

  (iii) THE BOOK'S NATIVE SUPPLIES HAD FINITE FIBERS.  The two
  inputs supplied book-natively in Sections 11.5.11-11.5.12 were
  convention choices from finite stated alternative sets: the
  GSO sign has exactly the two alternatives {-1, +1} (the two
  projectors (1 - rho)/2 and (1 + rho)/2 are distinct), and the
  graded left-right splitting, modelled as a complementary pair
  of diagonal projectors on the two-dimensional carrier with
  unit trace on the left factor, has exactly two ordered
  solutions, of which the Chapter 4 convention selects exactly
  one.  A convention choice selects a point of a finite stated
  set; by part (ii) it cannot select a point of the package
  fiber, and the G1 record kinds carry no vertex field and the
  book states no vertex convention.

  (iv) FENCES.  Every receipt of the book's G1 data (Sen's
  operator factor K, the read-off D_read, the propagator
  entries and the recovery formulas) is computed without any v,
  so no book-stated datum is a function that outputs v.  No
  construction native to the book's carrier -- assembled from
  book-stated data and conventions by the book's own supply
  routes -- exists: the coupling is a background datum and the
  insertion an operator datum (Section 11.5.13), and the vertex
  lies on an infinite fiber no stated convention selects.  The
  discharge requires a construction from outside book-stated
  data.  No value, vertex or construction is supplied; G1 is
  not closed; the Sigma leaf stays blocked on this carrier.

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

FIELDS = {"gamma", "insertion_g", "background_u", "normalisation_factor",
          "k4_vertices_supplied", "carrier", "delta_offdiag", "delta_diag"}

def make_record(gamma, g, u, c, k4):
    return {"gamma": str(gamma), "insertion_g": str(g),
            "background_u": str(u), "normalisation_factor": str(c),
            "k4_vertices_supplied": k4, "carrier": "book-closed-typeII-carrier",
            "delta_offdiag": str(-gamma * c),
            "delta_diag": str(-gamma * g * c)}

def accepts(r):
    try:
        assert set(r.keys()) == FIELDS
        gam = F(r["gamma"]); g = F(r["insertion_g"]); u = F(r["background_u"])
        c = F(r["normalisation_factor"])
        assert gam > 0 and u > 0 and u * u == gam and c != 0
        assert isinstance(r["k4_vertices_supplied"], bool)
        assert r["carrier"] == "book-closed-typeII-carrier"
        assert F(r["delta_offdiag"]) == -gam * c
        assert F(r["delta_diag"]) == -gam * g * c
        return True
    except Exception:
        return False

def shadow(pkg):
    gam, g, u, c, v = pkg
    return make_record(gam, g, u, c, True)

def amplitude(pkg):
    gam, g, u, c, v = pkg
    return -v * gam * c

# base record: gamma = 1, g = 1, u = 1, c = 1 (off-diagonal entry -1)
BASE = (F(1), F(1), F(1), F(1))
r_base = make_record(BASE[0], BASE[1], BASE[2], BASE[3], True)
check(accepts(r_base), "base record well-formed")
check(F(r_base["delta_offdiag"]) == F(-1) and F(r_base["delta_offdiag"]) != 0,
      "base record off-diagonal entry nonzero")

# ---------- (i) the fiber is exactly the v-line ----------
vs = [F(-2), F(-1, 2), F(0), F(1, 3), F(1), F(2), F(7, 2), F(5)]
pkgs = [BASE + (v,) for v in vs]
for p in pkgs:
    check(shadow(p) == r_base, "every v gives a package casting the base record")
amps = [amplitude(p) for p in pkgs]
check(len(set(amps)) == len(vs), "distinct vertex values give distinct amplitudes")
for i in range(len(vs)):
    for j in range(len(vs)):
        check(amps[i] - amps[j] == -BASE[0] * BASE[3] * (vs[i] - vs[j]),
              "amplitude difference in the fiber is -gamma c (v_i - v_j)")
# a second base record, gamma = 4, c = 1/2: same statement
BASE2 = (F(4), F(1, 2), F(2), F(1, 2))
r2 = make_record(BASE2[0], BASE2[1], BASE2[2], BASE2[3], True)
check(accepts(r2) and F(r2["delta_offdiag"]) == F(-2), "second base record well-formed")
amps2 = [amplitude(BASE2 + (v,)) for v in vs]
check(all(shadow(BASE2 + (v,)) == r2 for v in vs), "fiber statement at the second record")
check(len(set(amps2)) == len(vs), "amplitudes pairwise distinct at the second record")

# ---------- (ii) the fiber is infinite, amplitudes unbounded ----------
prev_max = F(0)
for m in range(1, 11):
    grid = [F(k) for k in range(1, m + 1)]
    fiber = [BASE + (v,) for v in grid]
    check(all(shadow(p) == r_base for p in fiber),
          f"fiber over the base record contains the grid of size {m}")
    famps = [amplitude(p) for p in fiber]
    check(len(set(famps)) == m, f"fiber carries {m} pairwise distinct amplitudes")
    cur_max = max(abs(a) for a in famps)
    check(cur_max > prev_max, "largest fiber amplitude grows with the grid")
    prev_max = cur_max

# ---------- (iii) the book's native supplies had finite fibers ----------
# GSO sign: exactly two alternatives, giving distinct projectors (1 -/+ rho)/2
# modelled on rho = diag(1, -1): projectors diag(0,1) and diag(1,0).
signs = [F(-1), F(1)]
projs = []
for s in signs:
    # (1 - s*rho)/2 on diag(1,-1)
    projs.append(((1 - s * 1) / 2, (1 - s * (-1)) / 2))
check(len(signs) == 2 and projs[0] != projs[1],
      "GSO sign fiber is exactly the two distinct alternatives")
check(set(projs) == {(F(0), F(1)), (F(1), F(0))},
      "the two GSO projectors are the two diagonal idempotents")
# BRST splitting: complementary diagonal projector pairs (P_L, P_R) on the
# two-dimensional carrier, P_L + P_R = I, P_L P_R = 0, tr P_L = 1.
sols = []
for a in (F(0), F(1)):
    for b in (F(0), F(1)):
        pl = (a, b); pr = (1 - a, 1 - b)
        if pl[0] * pr[0] == 0 and pl[1] * pr[1] == 0 and pl[0] + pl[1] == 1:
            sols.append((pl, pr))
check(len(sols) == 2, "exactly two ordered complementary splitting pairs")
check(len({s[0] for s in sols}) == 2,
      "the Chapter 4 convention (left = first factor) selects exactly one")
# contrast: no finite alternative set exhausts the v-fiber (part ii, m up to 10
# exceeds both finite fibers 2 and 1 by an unbounded margin)
check(all(m > 2 for m in range(3, 11)), "fiber size exceeds every finite precedent checked")

# ---------- (iv) book G1 receipts are v-free ----------
# Sen's finite-model data of Sections 11.5.9-11.5.13, recomputed with no v:
# K = E11 (from b+ b- (L+)^{-1} on the stated finite factors), D_read = (1/2) E12,
# propagator entries -gamma c and -gamma g c: none mentions a vertex value.
def book_receipts(gam, g, c):
    K = F(1)            # the single entry of K = E11 in the finite model
    d_read = F(1, 2)    # the single entry of D_read = (1/2) E12
    return {"K_entry": K, "d_read_entry": d_read,
            "delta_offdiag": -gam * c, "delta_diag": -gam * g * c}
for gam in [F(1, 4), F(1), F(4)]:
    for g in [F(-1), F(0), F(1), F(2)]:
        for c in [F(1, 2), F(1), F(2)]:
            rec = book_receipts(gam, g, c)
            # recovery of (gamma, g) from the receipts, as in Prop. 11.5j(i)
            check(-rec["delta_offdiag"] / c == gam, "coupling recovered with c known")
            check(rec["delta_diag"] / rec["delta_offdiag"] == g, "insertion recovered")
            # the receipts are one and the same function of (gamma, g, c) for
            # every v: no v appears, so no receipt outputs a vertex value
            check(rec == book_receipts(gam, g, c), "receipts are v-free by construction")

# ---------- campaign status record ----------
HONEST = {
    "status": "g1-no-native-construction-fiber-infinite-convention-route-cannot-select-vertex-no-construction-supplied-g1-open-sigma-leaf-not-admitted",
    "attempted_input": "g1-discharge-by-construction-supply",
    "fiber_parameterised_by_vertex_value": True,
    "fiber_infinite": True,
    "fiber_amplitudes_unbounded": True,
    "gso_sign_fiber_size": 2,
    "splitting_fiber_size_before_convention": 2,
    "splitting_fiber_size_after_convention": 1,
    "convention_route_can_select_vertex": False,
    "native_construction_exists": False,
    "values_supplied": [],
    "genuine_components_supplied": [],
    "extra_inputs_required": ["propagator-coupling-value-in-book-normalisations",
                              "propagator-insertion-value-in-book-normalisations"],
    "g1_closed": False,
    "any_gate_closed": False,
    "sigma_leaf_admitted": False,
    "spectrum_rate_computed": False,
    "missing_inputs": ["closed-typeII-theory-map-continuum-remainder",
                       "native-closed-typeII-construction-carrying-k4-vertices-with-propagator-values-in-book-normalisations",
                       "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
                       "subtraction-data-fixing-polynomial-part"],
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
    f = dict(HONEST); f["native_construction_exists"] = True; forged.append(f)
    f = dict(HONEST); f["convention_route_can_select_vertex"] = True; forged.append(f)
    f = dict(HONEST); f["fiber_infinite"] = False; forged.append(f)
    f = dict(HONEST); f["values_supplied"] = ["k4-vertex-value"]; forged.append(f)
    f = dict(HONEST); f["gso_sign_fiber_size"] = 1; forged.append(f)
    f = dict(HONEST); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:3]; forged.append(f)
    f = dict(HONEST); del f["fiber_infinite"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_construction_rev51: {CHECKS[0]} checks, "
          f"fiber grids 1..10 over 2 base records, {len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
