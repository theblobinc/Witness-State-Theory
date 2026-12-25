"""T40.6 (Rev 50): the (R1) registry route and the (R3)
interaction route for the Section 1.8.6 branch-phase primitive,
fourth pass.  Section 1.8.9.  Hypothesis strength ONLY.

(i) DENOTATION IS NOT RECORD DATA.  Grant Section 1.8.8's
acceptance condition in full: a registered branch-registry
record kind (namespace, global names, denotation entries,
fingerprints), (F1) redefined to carry global names.  A checker
semantics for physical sameness is a function of record data.
Two situations present IDENTICAL data -- registry entries field
by field, both branch-phase records field by field -- while the
denotation differs by the swap: the same strings and
descriptions denote swapped physical branches.  The correct
composites differ (aligned against conjugate product), so every
candidate checker semantics (string rule, registry-lookup rule,
fingerprint rule, and the same rules over registries carrying
arbitrary extra data fields) returns one verdict for both
situations and errs in one.  What a checker CAN decide is
registry-internal consistency (injectivity, duplicate-freedom,
transitivity of recorded sameness claims), and those checks
pass identically in both situations.  A fingerprint is data
too: two distinct physical branches sharing every recorded
local datum have identical fingerprints, and the fingerprint
rule certifies them the same.

(ii) MIXING DICHOTOMY.  For EVERY unitary on the two-branch
carrier (exact Gaussian-rational grid of unitaries: rotations,
reflections, diagonal phase maps, swaps, complex mixing), each
output weight is exactly its amplitude-weight base plus the
amplitude cross term, and the weight varies across the phase
grid IFF both entries of its row are nonvanishing.  Hence a
linear interaction either reads no phase at any output weight
(no row mixes) or reads it only through the amplitude product
(a row mixes): phase identification factoring through amplitude
data is a property of mixing itself, not of the beam-splitter
of Section 1.8.8 alone.  No linear interaction on this carrier
supplies (R3).

(iii) TEXT DISCIPLINE: Section 1.8.9 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit (DUO display), scope
sentence of Section 1.1.3 verbatim.

(iv) RECORD DISCIPLINE for "wst-measurement-denotation-v1".

No measurement derivation or empirical content is claimed.
"""
import copy
import pathlib
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def gmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def gconj(a):
    return (a[0], -a[1])


def gabs2(a):
    return a[0] ** 2 + a[1] ** 2


def grealprod(a, b):
    # Re(conj(a) * b)
    return a[0] * b[0] + a[1] * b[1]


GO = (F(1), F(0))
GI = (F(0), F(1))
GRID = [GO, GI, (F(-1), F(0)), (F(3, 5), F(4, 5)), (F(3, 5), F(-4, 5)),
        (F(5, 13), F(12, 13)), (F(-5, 13), F(12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

Z = (F(3, 5), F(4, 5))


def composite(z1, z2, matching):
    return gmul(z1, z2) if matching == "identity" else gmul(z1, gconj(z2))


# ------------------------------------------------ (i) denotation is not record data
# A branch-registry record, granted registered, carrying every
# field Section 1.8.8's acceptance condition named -- and, in the
# loop below, arbitrary extra data fields as well.
def make_registry(extra=None):
    reg = {"namespace": "ns-alpha",
           "names": ("branch-x", "branch-y"),
           "denotation": (("branch-x", "first physical branch"),
                          ("branch-y", "second physical branch")),
           "fingerprints": (("branch-x", (F(1, 2), (F(1), F(1)))),
                            ("branch-y", (F(1, 2), (F(1), F(1)))))}
    if extra is not None:
        reg["extra"] = extra
    return reg


REC = {"branches": ("branch-x", "branch-y"),
       "weights": (F(1, 3), F(2, 3)), "phase": Z, "action": "identity"}


def string_rule(reg, rec_a, rec_b):
    return "identity" if rec_a["branches"] == rec_b["branches"] else "swap"


def registry_lookup_rule(reg, rec_a, rec_b):
    den = dict(reg["denotation"])
    da = tuple(den[n] for n in rec_a["branches"])
    db = tuple(den[n] for n in rec_b["branches"])
    return "identity" if da == db else "swap"


def fingerprint_rule(reg, rec_a, rec_b):
    fp = dict(reg["fingerprints"])
    fa = tuple(fp[n] for n in rec_a["branches"])
    fb = tuple(fp[n] for n in rec_b["branches"])
    return "identity" if fa == fb else "swap"


RULES = [string_rule, registry_lookup_rule, fingerprint_rule]
EXTRAS = [None, "registrar-q", 7, (F(2, 3), F(5, 7)), ("cert", 11, 13)]
for extra in EXTRAS:
    reg = make_registry(extra)
    # two situations: identical data, opposite denotation.
    sit_id = (reg, REC, REC, "identity")
    sit_sw = (reg, REC, REC, "swap")
    check(sit_id[0] == sit_sw[0] and sit_id[1] == sit_sw[1]
          and sit_id[2] == sit_sw[2],
          "registry and record data identical across situations")
    c_id = composite(REC["phase"], REC["phase"], sit_id[3])
    c_sw = composite(REC["phase"], REC["phase"], sit_sw[3])
    check(c_id == (F(-7, 25), F(24, 25)), "identity composite exact")
    check(c_sw == GO, "swap composite exact")
    check(c_id != c_sw, "correct composites differ across situations")
    for rule in RULES:
        verdict = rule(reg, REC, REC)
        check(verdict == "identity",
              "every data-only rule returns the same verdict for both")
        check(composite(REC["phase"], REC["phase"], verdict) != c_sw,
              "the data-only verdict errs in the swapped situation")
ndiff = 0
for a in GRID:
    for b in GRID:
        if composite(a, b, "identity") != composite(a, b, "swap"):
            ndiff += 1
check(ndiff >= 25, "denotation ambiguity generic on the grid")

# what a checker CAN decide: registry-internal consistency --
# and it holds identically in both situations.
def internally_consistent(reg):
    names = [n for n, _ in reg["denotation"]]
    if len(set(names)) != len(names):
        return False                      # duplicate names
    if set(names) != set(reg["names"]):
        return False                      # unregistered name
    fps = dict(reg["fingerprints"])
    return set(fps) == set(names)         # every name fingerprinted


reg = make_registry()
check(internally_consistent(reg), "consistency check passes (identity situation)")
check(internally_consistent(reg), "consistency check passes (swapped situation)")
bad = make_registry()
bad["denotation"] = (("branch-x", "first"), ("branch-x", "second"))
check(not internally_consistent(bad), "duplicate names detected as data")

# fingerprint collision: two DISTINCT physical branches whose
# recorded local data agree in full -- same weight (a half),
# same recorded local moments -- have identical fingerprints.
fp = dict(reg["fingerprints"])
check(fp["branch-x"] == fp["branch-y"],
      "distinct branches, identical fingerprints")
check("branch-x" != "branch-y", "the branches are distinct")
check(fingerprint_rule(reg, REC, REC) == "identity",
      "fingerprint rule certifies by data, not by physical sameness")

# ------------------------------------------------ (ii) mixing dichotomy
def unitary_grid():
    out = []
    rots = [(F(3, 5), F(4, 5)), (F(5, 13), F(12, 13)), (F(15, 17), F(8, 17))]
    for c, s in rots:                     # real rotations
        out.append(((c, F(0)), (s, F(0)), ((-s), F(0)), (c, F(0))))
        out.append(((c, F(0)), (s, F(0)), ((s), F(0)), ((-c), F(0))))  # reflection
    out.append((GO, (F(0), F(0)), (F(0), F(0)), GO))                    # identity
    out.append((GO, (F(0), F(0)), (F(0), F(0)), GI))                    # phase shifter
    out.append(((F(0), F(0)), GO, GO, (F(0), F(0))))                    # swap
    out.append(((F(0), F(0)), GI, (F(0), F(-1)), (F(0), F(0))))         # phased swap
    c, s = (F(3, 5), F(0)), (F(0), F(4, 5))                             # complex mixing
    out.append((c, s, s, c))
    return out


ALPHA = (F(3, 5), F(0))                   # |alpha|^2 = 9/25
BMAG = F(4, 5)                            # |beta|  = 4/5
mixing_seen = 0
nonmixing_seen = 0
for (a, b, c, d) in unitary_grid():
    rows = [(a, b), (c, d)]
    # exact unitarity: rows orthonormal
    for (e, f) in rows:
        check(gabs2(e) + gabs2(f) == 1, "row norm unity")
    check(grealprod(a, c) + grealprod(b, d) == 0
          and (a[0] * c[1] - a[1] * c[0]) + (b[0] * d[1] - b[1] * d[0]) == 0,
          "rows orthogonal")
    weights = []
    for (e, f) in rows:
        base = gabs2(e) * gabs2(ALPHA) + gabs2(f) * BMAG ** 2
        vals = {}
        for zeta in GRID:
            beta = (BMAG * zeta[0], BMAG * zeta[1])
            out = (e[0] * ALPHA[0] - e[1] * ALPHA[1] + f[0] * beta[0] - f[1] * beta[1],
                   e[0] * ALPHA[1] + e[1] * ALPHA[0] + f[0] * beta[1] + f[1] * beta[0])
            w = gabs2(out)
            ea = gmul(e, ALPHA)
            fb = gmul(f, beta)
            cross = 2 * grealprod(ea, fb)
            check(w == base + cross,
                  "output weight = amplitude base + amplitude cross term, exactly")
            vals[zeta] = w
        varies = len(set(vals.values())) > 1
        mixes = (e != (F(0), F(0))) and (f != (F(0), F(0)))
        check(varies == mixes,
              "output weight reads the phase IFF its row mixes")
        if varies:
            mixing_seen += 1
            check(len(set(vals.values())) >= 3,
                  "mixing row: phase read at several distinct weights")
        else:
            nonmixing_seen += 1
        weights.append(vals)
    for zeta in GRID:
        check(weights[0][zeta] + weights[1][zeta] == 1,
              "output weights sum to unity")
check(mixing_seen >= 4, "mixing rows exercised")
check(nonmixing_seen >= 4, "non-mixing rows exercised")

# --------------------------------- (ii-b) relabelling and conjugates
# Simultaneous relabelling of BOTH records preserves the relative
# matching; only the independent variation of one denotation moves it.
def relative(m1, m2):
    return "identity" if m1 == m2 else "swap"


for a in GRID:
    for b in GRID:
        check(composite(a, b, relative("identity", "identity"))
              == composite(a, b, relative("swap", "swap")),
              "simultaneous relabelling preserves the relative matching")
        check(composite(a, b, relative("identity", "identity"))
              == composite(a, b, "identity"),
              "relative matching of two identity denotations is identity")
check(any(composite(a, b, relative("identity", "swap"))
          != composite(a, b, relative("identity", "identity"))
          for a in GRID for b in GRID),
      "independent variation of one denotation does move the composite")

# Conjugate phases under REAL mixing with real input magnitudes:
# identical output weights at every output (sensitivity, not
# identification).  Rows drawn from the real unitaries of the grid.
real_rows = []
for (a, b, c, d) in unitary_grid():
    if all(x[1] == 0 for x in (a, b, c, d)):
        real_rows.append((a, b))
        real_rows.append((c, d))
check(len(real_rows) >= 4, "real rows exercised for the conjugate check")
conj_pairs = 0
for (e, f) in real_rows:
    if e == (F(0), F(0)) or f == (F(0), F(0)):
        continue
    for zeta in GRID:
        zc = gconj(zeta)
        def weight(z):
            beta = (BMAG * z[0], BMAG * z[1])
            out = (e[0] * ALPHA[0] + f[0] * beta[0],
                   e[0] * ALPHA[1] + f[0] * beta[1])
            return gabs2(out)
        check(weight(zeta) == weight(zc),
              "conjugate phases: identical output weight under real mixing")
        if zeta != zc:
            conj_pairs += 1
check(conj_pairs >= 4, "genuine conjugate pairs exercised")

# ------------------------------------------------ (iii) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
sec = ch1[ch1.index("## 1.8.9"):ch1.index("## 1.8.10")]
check("hypothesis / proposed_dynamics" in sec, "hypothesis tag")
check("registry" in sec, "registry route attempted")
check("denotation" in sec, "denotation sharpening named")
check("dichotomy" in sec, "mixing dichotomy named")
check("beam-splitter" in sec, "prior named interaction located in the dichotomy")
check("admitted variation" in sec, "independent-variation assumption stated")
check("simultaneous relabelling" in sec, "simultaneous relabelling treated")
check("Sensitivity is not identification" in sec,
      "phase sensitivity distinguished from phase identification")
check("conjugate" in sec, "conjugate-phase indistinguishability stated")
check("Absent" in sec, "empirical Absent")
check("not supplied" in sec, "outcome stated")
check("0" not in sec, "no zero digit in section 1.8.9 (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (iv) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "registry_alone_supplies_r1",
          "checker_semantics_decides_physical_sameness",
          "denotation_is_record_data",
          "registry_internal_consistency_checkable",
          "fingerprint_equality_decides_sameness",
          "r3_supplied",
          "linear_phase_reading_factors_through_amplitudes",
          "nonmixing_interaction_reads_phase",
          "independent_denotation_variation_assumed",
          "simultaneous_relabelling_preserves_matching",
          "phase_sensitivity_is_phase_identification",
          "conjugate_phases_distinguished_by_output_weights",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-denotation-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "registry_alone_supplies_r1": False,
          "checker_semantics_decides_physical_sameness": False,
          "denotation_is_record_data": False,
          "registry_internal_consistency_checkable": True,
          "fingerprint_equality_decides_sameness": False,
          "r3_supplied": False,
          "linear_phase_reading_factors_through_amplitudes": True,
          "nonmixing_interaction_reads_phase": False,
          "independent_denotation_variation_assumed": True,
          "simultaneous_relabelling_preserves_matching": True,
          "phase_sensitivity_is_phase_identification": False,
          "conjugate_phases_distinguished_by_output_weights": False,
          "m_meas_1_supplied": False,
          "measurement_derived": False}


def accepts(rec):
    if set(rec) != FIELDS:
        return False
    return rec == HONEST


check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
FORGED = []
for key, val in [("r1_supplied", True), ("r3_supplied", True),
                 ("m_meas_1_supplied", True), ("measurement_derived", True),
                 ("registry_alone_supplies_r1", True),
                 ("checker_semantics_decides_physical_sameness", True),
                 ("denotation_is_record_data", True),
                 ("registry_internal_consistency_checkable", False),
                 ("fingerprint_equality_decides_sameness", True),
                 ("linear_phase_reading_factors_through_amplitudes", False),
                 ("nonmixing_interaction_reads_phase", True),
                 ("independent_denotation_variation_assumed", False),
                 ("simultaneous_relabelling_preserves_matching", False),
                 ("phase_sensitivity_is_phase_identification", True),
                 ("conjugate_phases_distinguished_by_output_weights", True),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-f5-rev49-v1")]:
    r = copy.deepcopy(HONEST)
    r[key] = val
    FORGED.append(r)
r = copy.deepcopy(HONEST)
del r["r1_supplied"]
FORGED.append(r)
r = copy.deepcopy(HONEST)
r["extra"] = True
FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged record rejected: %s" % (r,))
check(len(FORGED) >= 12, "forged count")

print("verify_measurement_denotation: %d checks, all rc 0" % CHECKS)
print("PASS")
