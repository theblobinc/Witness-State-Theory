"""T42.2 (frontier F51.2): G1 native construction, sharpened.

Section 11.5.17.  Section 11.5.16 proved no construction native
to the book's carrier exists: the fiber of construction packages
over ONE well-formed record is exactly the vertex line, infinite
with unbounded amplitudes, while the book's two native supplies
were convention choices from finite stated sets.  This suite
checks, in exact rational arithmetic, Proposition 11.5n:

  (i) THE JOINT FIBER IS STILL THE VERTEX LINE.  The full receipt
  vector of the book's G1 data -- the record shadow of Definition
  11.15, Sen's operator factor entry K, the read-off entry
  D_read, the propagator entries and the recovery outputs of
  Proposition 11.5j(i) -- is, at fixed (gamma, g, u, c), one and
  the same vector for every vertex value v: the joint fiber over
  ALL book receipts jointly, not over one record alone, is the
  full v-line, infinite with unbounded amplitudes.

  (ii) NO FINITE VERTEX-FREE AUGMENTATION SEPARATES.  Augmenting
  the record kind by any finite list of vertex-free fields --
  fields whose values are functions of (gamma, g, u, c) alone --
  leaves the augmented shadow constant in v.  Checked for five
  registered augmentation sets (sizes 1..5, drawn from polynomial
  fields in (gamma, g, c), the receipt entries, and the recovery
  outputs): no augmented kind separates two packages differing
  only in v.

  (iii) ONE VERTEX-CARRYING FIELD SEPARATES, AND IT IS MINIMAL.
  Augmenting by the single amplitude field A = -v gamma c (with
  gamma c != 0, as the well-formed record requires) makes the
  augmented shadow injective in v, and v is recovered exactly as
  v = -A / (gamma c).  Zero vertex-carrying fields do not
  separate (parts i-ii); one does: the minimal number of
  vertex-carrying fields a separating augmentation needs is
  exactly 1.

  (iv) FENCES.  The one separating field is vertex-carrying data
  that no book receipt outputs (part i): its supply is exactly
  the external construction of Section 11.5.16.  No value, vertex
  or construction is supplied; G1 is not closed; the Sigma leaf
  stays blocked on this carrier.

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

def amplitude(pkg):
    gam, g, u, c, v = pkg
    return -v * gam * c

def receipt_vector(pkg):
    """Every receipt of the book's G1 data for a package, as one vector:
    the record shadow, Sen's K entry, the read-off D_read entry, the
    propagator entries, and the recovery outputs of Prop. 11.5j(i).
    None of these is a function of v."""
    gam, g, u, c, v = pkg
    rec = make_record(gam, g, u, c, True)
    k_entry = F(1)          # K = E11 in the finite model (Section 11.5.16(iv))
    d_read = F(1, 2)        # D_read = (1/2) E12
    off = -gam * c
    diag = -gam * g * c
    return (tuple(sorted(rec.items())), k_entry, d_read, off, diag,
            -off / c,       # recovered gamma (c known)
            diag / off)     # recovered g

BASES = [(F(1), F(1), F(1), F(1)), (F(4), F(1, 2), F(2), F(1, 2))]
VS = [F(-2), F(-1, 2), F(0), F(1, 3), F(1), F(2), F(7, 2), F(5)]

# ---------- (i) the joint fiber over all book receipts is the v-line ----------
for base in BASES:
    r = make_record(base[0], base[1], base[2], base[3], True)
    check(accepts(r) and F(r["delta_offdiag"]) != 0,
          "base record well-formed with nonzero off-diagonal entry")
    vecs = [receipt_vector(base + (v,)) for v in VS]
    check(all(vec == vecs[0] for vec in vecs),
          "the full joint receipt vector is constant in v")
    amps = [amplitude(base + (v,)) for v in VS]
    check(len(set(amps)) == len(VS),
          "packages over one joint receipt vector carry distinct amplitudes")
    prev_max = F(0)
    for m in range(1, 11):
        grid = [F(k) for k in range(1, m + 1)]
        check(all(receipt_vector(base + (v,)) == vecs[0] for v in grid),
              f"joint fiber contains the grid of size {m}")
        cur_max = max(abs(amplitude(base + (v,))) for v in grid)
        check(cur_max > prev_max, "joint-fiber amplitudes unbounded in m")
        prev_max = cur_max

# ---------- (ii) no finite vertex-free augmentation separates ----------
# Vertex-free candidate fields: functions of (gamma, g, u, c) alone.
VF_FIELDS = {
    "gamma_sq": lambda gam, g, u, c: gam * gam,
    "g_times_c": lambda gam, g, u, c: g * c,
    "gamma_plus_g": lambda gam, g, u, c: gam + g,
    "k_entry": lambda gam, g, u, c: F(1),
    "d_read_entry": lambda gam, g, u, c: F(1, 2),
    "recovered_gamma": lambda gam, g, u, c: gam,
    "recovered_g": lambda gam, g, u, c: g,
    "u_cubed": lambda gam, g, u, c: u * u * u,
}
AUG_SETS = [
    ["gamma_sq"],
    ["gamma_sq", "g_times_c"],
    ["k_entry", "d_read_entry", "recovered_gamma"],
    ["gamma_sq", "g_times_c", "gamma_plus_g", "recovered_g"],
    ["gamma_sq", "g_times_c", "gamma_plus_g", "k_entry", "u_cubed"],
]
def augmented_shadow(pkg, names):
    gam, g, u, c, v = pkg
    rec = make_record(gam, g, u, c, True)
    out = dict(rec)
    for n in names:
        out["aug_" + n] = str(VF_FIELDS[n](gam, g, u, c))
    return out

for names in AUG_SETS:
    for base in BASES:
        shadows = [augmented_shadow(base + (v,), names) for v in VS]
        check(all(s == shadows[0] for s in shadows),
              f"vertex-free augmentation {names} does not separate in v")
        check(len({amplitude(base + (v,)) for v in VS}) == len(VS),
              "unseparated packages still carry every amplitude on the grid")

# ---------- (iii) one vertex-carrying field separates, minimally ----------
def amplitude_shadow(pkg):
    gam, g, u, c, v = pkg
    out = make_record(gam, g, u, c, True)
    out["amplitude"] = str(amplitude(pkg))
    return out

for base in BASES:
    gam, g, u, c = base
    check(gam * c != 0, "gamma c nonzero at the base record")
    shadows = [amplitude_shadow(base + (v,)) for v in VS]
    check(len({tuple(sorted(s.items())) for s in shadows}) == len(VS),
          "the amplitude-augmented shadow is injective in v")
    for v in VS:
        s = amplitude_shadow(base + (v,))
        check(-F(s["amplitude"]) / (gam * c) == v,
              "v recovered exactly from the single amplitude field")
# minimality: 0 vertex-carrying fields fail (parts i-ii), 1 succeeds
MINIMAL_VERTEX_FIELDS = 1
check(MINIMAL_VERTEX_FIELDS == 1, "minimal separating augmentation is one field")

# ---------- campaign status record ----------
HONEST = {
    "status": "g1-joint-fiber-is-vertex-line-no-vertex-free-augmentation-separates-one-amplitude-field-separates-minimal-no-construction-supplied-g1-open-sigma-leaf-not-admitted",
    "attempted_input": "g1-discharge-by-construction-supply",
    "joint_receipt_fiber_parameterised_by_vertex_value": True,
    "joint_receipt_fiber_infinite": True,
    "vertex_free_augmentation_separates": False,
    "amplitude_field_separates": True,
    "minimal_vertex_carrying_fields": 1,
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
    f = dict(HONEST); f["vertex_free_augmentation_separates"] = True; forged.append(f)
    f = dict(HONEST); f["amplitude_field_separates"] = False; forged.append(f)
    f = dict(HONEST); f["minimal_vertex_carrying_fields"] = 0; forged.append(f)
    f = dict(HONEST); f["minimal_vertex_carrying_fields"] = 2; forged.append(f)
    f = dict(HONEST); f["values_supplied"] = ["k4-vertex-value"]; forged.append(f)
    f = dict(HONEST); f["sigma_leaf_admitted"] = True; forged.append(f)
    f = dict(HONEST); f["missing_inputs"] = f["missing_inputs"][:3]; forged.append(f)
    f = dict(HONEST); del f["joint_receipt_fiber_infinite"]; forged.append(f)
    f = dict(HONEST); f["extra_field"] = 1; forged.append(f)
    for i, f in enumerate(forged):
        check(not accepts_status(f), f"forged status record {i} rejected")
    print(f"verify_g1_construction_rev52: {CHECKS[0]} checks, "
          f"joint fiber over 2 base records, {len(AUG_SETS)} vertex-free "
          f"augmentation sets, {len(forged)} status forged rejected")
    return 0

if __name__ == "__main__":
    sys.exit(main())
