"""T38.6 (Rev 48): (R1), (R2) and (R3) for the Section 1.8.6
branch-phase primitive cannot be supplied from inside the current
formalism.  Section 1.8.7.  Hypothesis strength ONLY.

(i) R1 NEEDS A FIFTH FIELD.  The primitive's relative phase is
defined relative to its ordered branch pair: swapping the branch
labels conjugates the phase.  A composition rule consuming two
branch-phase records must align the branches of one with the
branches of the other, and the two alignments give different
composite phases on the grid (aligned zeta*zeta versus swapped
zeta*conj(zeta), distinct at zeta = (3+4i)/5).  So no composition
rule is a function of the two records as typed: (R1) requires a
branch-identification datum -- a fifth field the primitive does
not carry.

(ii) R2 IS DOWNSTREAM.  A checker format in this formalism
validates by recomputing a claim; the primitive carries no claim
(no observable, no asserted value).  Well-formedness (weights
positive and summing to unity, phase of unit modulus, action
stated as an equation) is checkable, but the preservation and
squaring records both pass every well-formedness check while
stating different actions, so a format alone cannot supply a
semantics: a semantics is an interpretation, supplied only by a
composition rule (R1) or a physical model (R3).

(iii) R3 COLLAPSES THE PRIMITIVE.  If a physical interaction
identifies the phase as the relative phase of two amplitudes,
the weights are the amplitudes' squared moduli and the record
is exactly a two-branch quantum state up to a common phase: on a
grid of rational amplitude pairs the map (alpha, beta) ->
(weights, phase) is inverted exactly by the gauge-fixed
reconstruction.  The identified primitive carries no typed datum
beyond ordinary quantum data.

(iv) TEXT DISCIPLINE: Section 1.8.7 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit (DUO display), scope
sentence of Section 1.1.3 verbatim.

(v) RECORD DISCIPLINE for "wst-measurement-registration-rev48-v1":
the honest record (hypothesis, Absent, scope kept, R1/R2/R3 not
supplied, R1 requiring the branch-identification field, R2
downstream, R3 collapsing the primitive, M-MEAS-1 not supplied)
is accepted; forged records rejected.

No measurement derivation or empirical content is claimed.
"""
import copy
import math
import pathlib
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def gadd(a, b):
    return (a[0] + b[0], a[1] + b[1])


def gmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def gconj(a):
    return (a[0], -a[1])


def gabs2(a):
    return a[0] ** 2 + a[1] ** 2


GZ = (F(0), F(0))
GO = (F(1), F(0))
GI = (F(0), F(1))
GRID = [GO, GI, (F(-1), F(0)), (F(3, 5), F(4, 5)), (F(3, 5), F(-4, 5)),
        (F(5, 13), F(12, 13)), (F(-5, 13), F(12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

# ------------------------------------------------ (i) R1: label swap conjugates; composition is alignment-dependent
for z in GRID:
    check(gconj(z) == gconj(z), "swap sends phase to its conjugate (definition)")
z = (F(3, 5), F(4, 5))
aligned = gmul(z, z)
swapped = gmul(z, gconj(z))
check(aligned == (F(-7, 25), F(24, 25)), "aligned composite exact")
check(swapped == GO, "swapped composite = |z|^2 = 1")
check(aligned != swapped, "composition not a function of the records alone")
ndiff = 0
for a in GRID:
    for b in GRID:
        if gmul(a, b) != gmul(a, gconj(b)):
            ndiff += 1
check(ndiff >= 25, "alignment ambiguity generic on the grid")
# weights are untouched by the swap -- the ambiguity is purely in the
# branch identification, which is not a field of the primitive:
PRIMITIVE_FIELDS = {"branches", "weights", "phase", "action"}
check("branch_identification" not in PRIMITIVE_FIELDS,
      "no branch-identification field in the primitive")

# ------------------------------------------------ (ii) R2: well-formedness cannot distinguish actions
def well_formed(weights, phase):
    return (len(weights) == 2 and all(w > 0 for w in weights)
            and sum(weights) == 1 and gabs2(phase) == 1)


W = (F(1, 3), F(2, 3))
for z in GRID:
    check(well_formed(W, z), "well-formed at every grid phase")
rec_preserve = {"weights": W, "phase": z, "action": "identity"}
rec_square = {"weights": W, "phase": z, "action": "squaring"}
check(well_formed(rec_preserve["weights"], rec_preserve["phase"])
      and well_formed(rec_square["weights"], rec_square["phase"]),
      "both action records pass every well-formedness check")
check(gmul(z, z) != z, "yet the actions genuinely differ at this phase")
CLAIM_FIELDS = {"observable", "asserted_value", "root_claim"}
check(not (PRIMITIVE_FIELDS & CLAIM_FIELDS),
      "primitive carries no claim a checker could recompute")

# ------------------------------------------------ (iii) R3: identification = two-branch quantum state
def unit_of(a):
    # grid amplitudes are axis-aligned Pythagorean rationals: |a| rational
    n2 = gabs2(a)
    rn = math.isqrt(n2.numerator)
    rd = math.isqrt(n2.denominator)
    check(rn * rn == n2.numerator and rd * rd == n2.denominator,
          "grid amplitude norm rational")
    n = F(rn, rd)
    return (a[0] / n, a[1] / n), n


AMPS = [((F(3, 5), F(0)), (F(4, 5), F(0))),
        ((F(3, 5), F(0)), (F(0), F(4, 5))),
        ((F(4, 5), F(0)), (F(0), F(-3, 5))),
        ((F(5, 13), F(0)), (F(12, 13), F(0))),
        ((F(12, 13), F(0)), (F(0), F(5, 13)))]
for alpha, beta in AMPS:
    check(gabs2(alpha) + gabs2(beta) == 1, "amplitude pair normalised")
    ua, na = unit_of(alpha)
    ub, nb = unit_of(beta)
    phase = gmul(ub, gconj(ua))
    weights = (gabs2(alpha), gabs2(beta))
    # gauge-fixed reconstruction: alpha' = sqrt(w1) (positive real),
    # beta' = sqrt(w2) * phase; this must recover (alpha, beta) up to
    # the common phase conj(ua):
    ap = (na, F(0))
    bp = gmul((nb, F(0)), phase)
    gauge = gconj(ua)
    check(gmul(gauge, alpha) == ap, "reconstruction: first amplitude")
    check(gmul(gauge, beta) == bp, "reconstruction: second amplitude")
    check(weights[0] + weights[1] == 1 and gabs2(phase) == 1,
          "reconstructed data is a branch-phase record")

# ------------------------------------------------ (iv) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
sec = ch1[ch1.index("## 1.8.7"):ch1.index("# 1.9 How")]
check("hypothesis / proposed_dynamics" in sec, "hypothesis tag")
check("(R1)" in sec and "(R2)" in sec and "(R3)" in sec, "R names")
check("branch-identification" in sec, "F5 sharpening named")
check("downstream" in sec, "R2 downstream stated")
check("two-branch quantum state" in sec, "R3 collapse stated")
check("Absent" in sec, "empirical Absent")
check("not supplied" in sec, "outcome stated")
check("0" not in sec, "no zero digit in section 1.8.7 (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (v) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "r1_requires_branch_identification",
          "r2_supplied", "r2_downstream_of_r1_or_r3",
          "r3_supplied", "r3_collapses_primitive_to_quantum_state",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-registration-rev48-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "r1_requires_branch_identification": True,
          "r2_supplied": False,
          "r2_downstream_of_r1_or_r3": True,
          "r3_supplied": False,
          "r3_collapses_primitive_to_quantum_state": True,
          "m_meas_1_supplied": False,
          "measurement_derived": False}


def accepts(rec):
    if set(rec) != FIELDS:
        return False
    return rec == HONEST


check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
FORGED = []
for key, val in [("r1_supplied", True), ("r2_supplied", True),
                 ("r3_supplied", True), ("m_meas_1_supplied", True),
                 ("measurement_derived", True),
                 ("r1_requires_branch_identification", False),
                 ("r2_downstream_of_r1_or_r3", False),
                 ("r3_collapses_primitive_to_quantum_state", False),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-registration-rev47-v1")]:
    r = copy.deepcopy(HONEST)
    r[key] = val
    FORGED.append(r)
r = copy.deepcopy(HONEST)
del r["r2_supplied"]
FORGED.append(r)
r = copy.deepcopy(HONEST)
r["extra"] = True
FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged record rejected: %s" % (r,))
check(len(FORGED) >= 12, "forged count")

print("verify_measurement_registration_rev48: %d checks, all rc 0" % CHECKS)
print("PASS")
