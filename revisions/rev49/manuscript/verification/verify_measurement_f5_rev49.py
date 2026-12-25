"""T39.6 (Rev 49): the (F5) route and the named-interaction route
to (R1)/(R3) for the Section 1.8.6 branch-phase primitive, third
pass.  Section 1.8.8.  Hypothesis strength ONLY.

(i) NO PER-RECORD (F5) FIELD SUPPLIES (R1).  A branch
identification is a relation between two records, not a property
of one.  For ANY field that is a function of a single record
(any value set), two composition situations can present exactly
the same pair of extended records -- every field equal, (F5)
included -- while the physically correct matching differs
(identity versus swap), and the two matchings give different
composite phases on the grid.  Hence the composite is not a
function of the extended records either: (F5) as a fifth field
of the primitive does not supply (R1).

(ii) THE GLOBAL-NAME ROUTE RELOCATES THE GAP.  (F5) determines
the matching only if it is a reference into a shared branch
namespace (global branch names matched by string equality).
That route (a) redefines (F1) -- branches become globally named,
not locally labelled -- and (b) needs a branch registry, an
infrastructure external to both records that no registered
record type carries; and (c) string equality cannot check
physical sameness: two situations with identical name strings
and opposite physical matchings (a name collision across
namespaces) are indistinguishable to the string rule, which
returns the aligned composite for both while the correct
composite in the swapped situation is the conjugate product.

(iii) A NAMED MIXING INTERACTION PRESUPPOSES THE AMPLITUDE
CARRIER.  Take the canonical candidate, a two-branch mixing
(beam-splitter) interaction with real orthogonal matrix
[[t, r], [-r, t]], t^2 + r^2 = 1.  Its output weights are
computed exactly on the grid: the phase enters the first port
weight ONLY through the interference term
2 Re(conj(t alpha) (r beta)) -- the amplitude product.  The
interaction's entries are themselves amplitudes, its inputs
and outputs are amplitude/weight data, and no typed datum
beyond amplitude data appears anywhere in it.  Naming it is
Section 1.8.7's (R3) collapse with an explicit unitary
attached: it presupposes the amplitude carrier the
identification was to supply.

(iv) TEXT DISCIPLINE: Section 1.8.8 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit (DUO display), scope
sentence of Section 1.1.3 verbatim.

(v) RECORD DISCIPLINE for "wst-measurement-f5-rev49-v1".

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


GO = (F(1), F(0))
GI = (F(0), F(1))
GRID = [GO, GI, (F(-1), F(0)), (F(3, 5), F(4, 5)), (F(3, 5), F(-4, 5)),
        (F(5, 13), F(12, 13)), (F(-5, 13), F(12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

Z = (F(3, 5), F(4, 5))


def composite(z1, z2, matching):
    return gmul(z1, z2) if matching == "identity" else gmul(z1, gconj(z2))


# ------------------------------------------------ (i) per-record F5 cannot supply R1
# An extended record: the four primitive fields plus an F5 value.
# F5 ranges over an arbitrary value set; in both situations below
# the extended record PAIR is identical, F5 included.
F5_VALUES = ["north", "south", 1, 2, (F(1, 2), F(1, 3)), None]
for f5 in F5_VALUES:
    rec_a = {"branches": ("b1", "b2"), "weights": (F(1, 3), F(2, 3)),
             "phase": Z, "action": "identity", "f5": f5}
    rec_b = {"branches": ("b1", "b2"), "weights": (F(1, 3), F(2, 3)),
             "phase": Z, "action": "identity", "f5": f5}
    sit_id = (rec_a, rec_b, "identity")
    sit_sw = (rec_a, rec_b, "swap")
    check(sit_id[0] == sit_sw[0] and sit_id[1] == sit_sw[1],
          "extended record pair identical across situations")
    c_id = composite(sit_id[0]["phase"], sit_id[1]["phase"], sit_id[2])
    c_sw = composite(sit_sw[0]["phase"], sit_sw[1]["phase"], sit_sw[2])
    check(c_id == (F(-7, 25), F(24, 25)), "identity-matching composite exact")
    check(c_sw == GO, "swap-matching composite exact")
    check(c_id != c_sw,
          "same extended records, different correct composites: "
          "composition is not a function of the extended records")
ndiff = 0
for a in GRID:
    for b in GRID:
        if composite(a, b, "identity") != composite(a, b, "swap"):
            ndiff += 1
check(ndiff >= 25, "matching ambiguity generic on the grid")

# ------------------------------------------------ (ii) global-name route: string rule and its collision
def string_rule(names_r, names_s, zr, zs):
    if names_r == names_s:
        return gmul(zr, zs)
    if names_r == (names_s[1], names_s[0]):
        return gmul(zr, gconj(zs))
    return None


NAMES = ("branch-x", "branch-y")
check(string_rule(NAMES, NAMES, Z, Z) == (F(-7, 25), F(24, 25)),
      "string rule: aligned names give the aligned composite")
check(string_rule(NAMES, (NAMES[1], NAMES[0]), Z, Z) == GO,
      "string rule: reversed names give the conjugate composite")
# collision: same strings, opposite PHYSICAL matching (the strings
# denote different physical branches in the second situation --
# a collision across namespaces).  The string rule cannot tell
# the situations apart and returns the aligned value for both.
rule_out = string_rule(NAMES, NAMES, Z, Z)
correct_swapped_physical = composite(Z, Z, "swap")
check(rule_out != correct_swapped_physical,
      "name collision: string rule errs on the swapped physical matching")
check(rule_out == composite(Z, Z, "identity"),
      "string rule returns the aligned composite in both situations")

# ------------------------------------------------ (iii) named mixing interaction presupposes amplitudes
T, R = F(3, 5), F(4, 5)   # beam-splitter entries: amplitudes, t^2 + r^2 = 1
check(T * T + R * R == 1, "mixing matrix entries satisfy unitarity (real case)")
ALPHA = (F(3, 5), F(0))   # first input amplitude, |alpha|^2 = 9/25
seen = {}
for zeta in GRID:
    beta = gmul((F(4, 5), F(0)), zeta)              # |beta|^2 = 16/25
    check(gabs2(ALPHA) + gabs2(beta) == 1, "input amplitudes normalised")
    # outputs of [[t, r], [-r, t]] acting on (alpha, beta)
    out1 = (T * ALPHA[0] - 0 + R * beta[0], R * beta[1])
    out1 = gmul((T, F(0)), ALPHA)
    out1 = (out1[0] + R * beta[0], out1[1] + R * beta[1])
    out2 = (-R * ALPHA[0] + T * beta[0], T * beta[1])
    w1, w2 = gabs2(out1), gabs2(out2)
    check(w1 + w2 == 1, "output weights sum to unity (unitarity)")
    # the phase enters w1 ONLY through the interference term:
    cross = 2 * (T * ALPHA[0] * R * beta[0] + T * ALPHA[1] * R * beta[1])
    base = T * T * gabs2(ALPHA) + R * R * gabs2(beta)
    check(w1 == base + cross,
          "first port weight = amplitude weights + interference term only")
    seen[zeta] = w1
check(seen[GO] != seen[GI] and seen[GO] != seen[(F(-1), F(0))],
      "the interaction reads the phase, but only via the amplitude product")
check(seen[Z] == F(9, 25) * F(9, 25) + F(16, 25) * F(16, 25)
      + 2 * T * F(3, 5) * R * F(12, 25),
      "interference term at the grid phase is the Section 1.8.6 cross term, scaled")

# ------------------------------------------------ (iv) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
sec = ch1[ch1.index("## 1.8.8"):ch1.index("# 1.9 How")]
check("hypothesis / proposed_dynamics" in sec, "hypothesis tag")
check("(F5)" in sec and "per-record" in sec, "F5 per-record sharpening named")
check("registry" in sec, "global-name route needs a registry")
check("beam-splitter" in sec, "named interaction examined")
check("presupposes" in sec, "interaction presupposition stated")
check("Absent" in sec, "empirical Absent")
check("not supplied" in sec, "outcome stated")
check("0" not in sec, "no zero digit in section 1.8.8 (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (v) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "f5_per_record_field_sufficient",
          "global_name_route_requires_registry",
          "global_name_route_redefines_f1",
          "string_equality_checks_physical_sameness",
          "r3_supplied", "named_interaction_presupposes_amplitudes",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-f5-rev49-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "f5_per_record_field_sufficient": False,
          "global_name_route_requires_registry": True,
          "global_name_route_redefines_f1": True,
          "string_equality_checks_physical_sameness": False,
          "r3_supplied": False,
          "named_interaction_presupposes_amplitudes": True,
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
                 ("f5_per_record_field_sufficient", True),
                 ("global_name_route_requires_registry", False),
                 ("global_name_route_redefines_f1", False),
                 ("string_equality_checks_physical_sameness", True),
                 ("named_interaction_presupposes_amplitudes", False),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-f5-rev48-v1")]:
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

print("verify_measurement_f5_rev49: %d checks, all rc 0" % CHECKS)
print("PASS")
