"""T40.2 (frontier F49.2): G1 discharge by supply, record-kind form.

Section 11.5.15.  Section 11.5.14 registered the kind
wst-g1-supply-record-v1 and stated G1's acceptance exactly: a
well-formed record with k4_vertices_supplied true, arriving with
the carrier it names.  This suite checks, in exact rational
arithmetic, the sharpening of Proposition 11.5l:

  (i) WELL-FORMEDNESS IS SATISFIABLE AT ARBITRARY VALUES.  For
  every u > 0, g, c != 0 on the grid, the record with
  gamma = u^2, background_u = u, normalisation_factor = c and
  the recomputed entries is accepted, with the K4 flag true or
  false alike.  Distinct grid values give distinct accepted
  records with the flag true: checker acceptance therefore
  selects no value for the book -- a well-formed record is a
  type, not a supply.

  (ii) THE FLAG IS NOT THE VERTICES.  The v1 field set contains
  no source, construction or vertex field.  At fixed record
  fields, the finite-model amplitude A = -v gamma c takes
  pairwise distinct values at v = 1, 2, 3: one and the same
  accepted record (flag true) is compatible with every vertex
  value, so the record determines no K4 vertex and no amplitude.

  (iii) DISCHARGE IS EXACTLY A CONSTRUCTION SUPPLY.  A finite
  construction package (gamma, g, u, c, v) -- the values in the
  book's normalisations together with a vertex value carried
  by a construction on the named carrier -- determines both a
  well-formed v1 record with flag true (its entries recomputed)
  and the amplitude -v gamma c; and every discharge package's
  record component arises this way.  Conversely no record alone
  does (part (ii)).  So the item's supply branch holds iff a
  native construction carrying K4's vertices and the two values
  is supplied; the record is its shadow, not its substitute.
  That construction is the named missing input.

  (iv) FENCES.  No value is supplied for the book, no
  construction is supplied, G1 is not closed, and the Sigma leaf
  stays blocked exactly on this carrier (fields D2/D3 of
  Section 11.3.18).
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
CONSTRUCTION_FIELDS = {"named_source", "construction", "vertex_value",
                       "k4_vertex_data", "theory_map", "vertex_operator"}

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

us = [F(1, 2), F(1), F(3, 2), F(2)]
gs = [F(-1), F(0), F(1, 2), F(1), F(2)]
cs = [F(1, 2), F(1), F(2), F(3)]
vs = [F(1), F(2), F(3)]

# ---------- (i) well-formedness at arbitrary values ----------
accepted_true = []
for u in us:
    for g in gs:
        for c in cs:
            r = make_record(u * u, g, u, c, True)
            check(accepts(r), "grid record with flag true accepted")
            accepted_true.append(r)
            check(accepts(make_record(u * u, g, u, c, False)),
                  "same values with flag false also well-formed as a type")
check(len({tuple(sorted(r.items())) for r in accepted_true}) == len(accepted_true),
      "distinct grid values give distinct accepted flag-true records")
check(len(accepted_true) >= 60, "acceptance holds across the full grid")
# two flag-true records with different gamma are both accepted:
r1 = make_record(F(1, 4), F(1), F(1, 2), F(1), True)
r2 = make_record(F(4), F(1), F(2), F(1), True)
check(accepts(r1) and accepts(r2) and r1["gamma"] != r2["gamma"],
      "checker acceptance selects no coupling value")

# ---------- (ii) the flag is not the vertices ----------
check(FIELDS.isdisjoint(CONSTRUCTION_FIELDS),
      "v1 field set contains no source/construction/vertex field")
for u in us:
    for g in gs:
        for c in cs:
            gam = u * u
            r = make_record(gam, g, u, c, True)
            amps = [v * F(r["delta_offdiag"]) for v in vs]  # A = -v gamma c
            check(len(set(amps)) == 3,
                  "one accepted record is compatible with every vertex value")
            for i in range(3):
                for j in range(3):
                    check(amps[i] - amps[j] == -gam * c * (vs[i] - vs[j]),
                          "amplitude difference at fixed record is -gamma c (v_i - v_j)")

# ---------- (iii) discharge = construction supply (finite form) ----------
def package_record(pkg):
    gam, g, u, c, v = pkg
    return make_record(gam, g, u, c, True), v * (-gam * c)

npkg = 0
for u in us:
    for g in gs:
        for c in cs:
            for v in vs:
                pkg = (u * u, g, u, c, v)
                rec, amp = package_record(pkg)
                check(accepts(rec) and rec["k4_vertices_supplied"] is True,
                      "construction package yields a well-formed flag-true record")
                check(amp == -v * u * u * c, "package determines its amplitude")
                check(F(rec["gamma"]) == u * u and F(rec["insertion_g"]) == g,
                      "record component is the package's value shadow")
                npkg += 1
check(npkg == len(us) * len(gs) * len(cs) * len(vs), "all packages checked")
# the shadow map is many-to-one in v: same record, different packages/amplitudes
rec_a, amp_a = package_record((F(1), F(1), F(1), F(1), F(1)))
rec_b, amp_b = package_record((F(1), F(1), F(1), F(1), F(2)))
check(rec_a == rec_b and amp_a != amp_b,
      "distinct construction packages share one record shadow")

# ---------- campaign status record ----------
NEW_MISSING = "native-closed-typeII-construction-carrying-k4-vertices-with-propagator-values-in-book-normalisations"
HONEST = {
    "status": "g1-discharge-sharpened-to-construction-supply-wellformedness-not-supply-flag-not-vertices-no-values-g1-open-sigma-leaf-not-admitted",
    "attempted_input": "g1-discharge-by-supply-in-record-kind-form",
    "record_kind": "wst-g1-supply-record-v1",
    "wellformedness_satisfiable_at_arbitrary_values": True,
    "flag_is_vertex_data": False,
    "discharge_equivalent_to_construction_supply": True,
    "values_supplied": [],
    "genuine_components_supplied": [],
    "extra_inputs_required": ["propagator-coupling-value-in-book-normalisations",
                              "propagator-insertion-value-in-book-normalisations"],
    "g1_closed": False,
    "any_gate_closed": False,
    "sigma_leaf_admitted": False,
    "spectrum_rate_computed": False,
    "missing_inputs": ["closed-typeII-theory-map-continuum-remainder",
                       NEW_MISSING,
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
    f = dict(HONEST); f["values_supplied"] = ["propagator-coupling-value-in-book-normalisations"]; forged.append(f)
    f = dict(HONEST); f["flag_is_vertex_data"] = True; forged.append(f)
    f = dict(HONEST); f["discharge_equivalent_to_construction_supply"] = False; forged.append(f)
    f = dict(HONEST); f["wellformedness_satisfiable_at_arbitrary_values"] = False; forged.append(f)
    f = dict(HONEST); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["spectrum_rate_computed"] = True; forged.append(f)
    f = dict(HONEST); f["record_kind"] = "wst-g1-propagator-v1"; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:3]; forged.append(f)
    f = dict(HONEST); del f["extra_inputs_required"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_discharge_rev50: {CHECKS[0]} checks, "
          f"{len(accepted_true)} flag-true grid records accepted, "
          f"{len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
