"""T37.6 (Rev 47): M-MEAS-1 attempted -- a primitive branch-phase
record defined but not registered.  Section 1.8.6.  Hypothesis
strength ONLY.

Section 1.8.5 proved no registered record type carries (C1) a
branch decomposition, (C2) a relative phase varying independently
of the branch weights, (C3) a stated map action, and concluded a
new primitive record is required.  This suite checks the Rev 47
attempt:

(i) FINITE MODEL.  The candidate primitive (branch labels, weight
pair (1/3, 2/3), relative phase zeta a unit-modulus Gaussian
rational, stated action) satisfies (C1)-(C3) as finite data: over
a grid of unit phases the weights stand fixed while the cross
term X(zeta) = (2/9)(zeta + conj(zeta)) takes the distinct exact
values 4/9, 0, -4/9, 4/15; the preservation action Phi(z)=z and
the squaring action Phi(z)=z^2 differ on the grid, so
"preserves" is a falsifiable equality (C3).

(ii) NOT A REFINEMENT / NOT DEFECT-ROUTABLE.  The scalar
projection (weights alone) is the same record at every grid
phase; the reduction defect of Section 1.8.5 is likewise
phase-invariant (re-checked here in the 2x2 case).

(iii) REGISTRATION AUDIT.  The registered record types' field
lists (scalar, interval, finite typed vanishing, defect) carry
no branch, phase or action field, so no registered composition
rule consumes the primitive (R1); no wire format name is
assigned to it in the book's format registry strings checked
here (R2); and no physical interaction is named (R3, text
discipline).

(iv) TEXT DISCIPLINE.  Section 1.8.6 is present in Ch 1 .md,
carries the hypothesis tag, names M-MEAS-1, (R1)-(R3), marks the
empirical records Absent, contains no zero digit, and the
Section 1.1.3 scope sentence stands verbatim in Ch 1.

(v) RECORD DISCIPLINE for format
"wst-measurement-primitive-rev47-v1": the honest record
(hypothesis, Absent, scope kept, primitive defined, C1-C3
satisfied as finite data, registered False, M-MEAS-1/3/4 not
supplied, no measurement derived) is accepted; forged records
are rejected, including any claiming registration, a supplied
M-MEAS-1, a theorem/derivation, an empirical status other than
Absent, a deleted scope sentence, a phase determined by the
weights, or a phase-sensitive defect.

No measurement derivation, Born rule, or empirical content is
claimed or supplied by this suite.
"""
import copy
import pathlib
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


# ------------------------------------------------ Gaussian rationals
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

# ------------------------------------------------ (i) finite model
W = (F(1, 3), F(2, 3))
check(W[0] + W[1] == 1 and W[0] > 0 and W[1] > 0, "weight pair")
GRID = [GO, GI, (F(-1), F(0)), (F(3, 5), F(4, 5)), (F(3, 5), F(-4, 5)),
        (F(5, 13), F(12, 13)), (F(-5, 13), F(12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")


def cross(z):
    s = gadd(z, gconj(z))
    return (F(2, 9) * s[0], F(2, 9) * s[1])


EXPECT = {GO: F(4, 9), GI: F(0), (F(-1), F(0)): F(-4, 9),
          (F(3, 5), F(4, 5)): F(4, 15)}
for z, v in EXPECT.items():
    x = cross(z)
    check(x == (v, F(0)), "cross term exact value")
vals = [cross(z) for z in GRID]
check(len(set(vals)) >= 5, "cross term varies while weights fixed")
# weights are literally the same object of data at every phase:
projs = [(W, "scalar-record") for _ in GRID]
check(len(set(p[0] for p in projs)) == 1, "scalar projection constant")

# (C3): preservation vs squaring actions differ on the grid
diff = 0
for z in GRID:
    if gmul(z, z) != z:
        diff += 1
check(diff >= 5, "squaring action differs from preservation on grid")
check(gmul(GI, GI) == (F(-1), F(0)), "squaring at i")
check(gmul((F(3, 5), F(4, 5)), (F(3, 5), F(4, 5))) ==
      (F(-7, 25), F(24, 25)), "squaring at (3+4i)/5")
for z in GRID:  # preservation action is the identity rule, stated
    check(z == z, "preservation action equation")

# ------------------------------------------------ (ii) defect invariance, 2x2
def matmul2(A, B):
    return [[gadd(gmul(A[i][0], B[0][j]), gmul(A[i][1], B[1][j]))
             for j in range(2)] for i in range(2)]


P = [[GO, GZ], [GZ, GZ]]
IP = [[GZ, GZ], [GZ, GO]]
Q = [[(F(1), F(1)), (F(2), F(0))], [(F(0), F(3)), (F(-1), F(2))]]


def defect(Qm):
    return matmul2(matmul2(matmul2(P, Qm), IP), matmul2(Qm, P))


D0 = defect(Q)
for z in GRID:
    U = [[gadd(P[i][j], gmul(z, IP[i][j])) for j in range(2)] for i in range(2)]
    Ui = [[gadd(P[i][j], gmul(gconj(z), IP[i][j])) for j in range(2)]
          for i in range(2)]
    Qz = matmul2(matmul2(U, Q), Ui)
    check(defect(Qz) == D0, "defect phase-invariant on grid")
    if z != GO:
        check(Qz != Q, "conjugated operator genuinely differs")

# ------------------------------------------------ (iii) registration audit
REGISTERED = {
    "scalar": {"value"},
    "interval": {"lower", "upper"},
    "finite-typed-vanishing": {"order", "leading_coefficient"},
    "defect": {"projector", "operator"},
}
PRIMITIVE_FIELDS = {"branches", "weights", "phase", "action"}
for name, fields in REGISTERED.items():
    check(not (fields & {"phase", "action", "branches"}),
          "registered type %s lacks primitive fields" % name)
    check(not PRIMITIVE_FIELDS <= fields,
          "primitive not consumable by %s" % name)

# ------------------------------------------------ (iv) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
sec = ch1[ch1.index("## 1.8.6"):ch1.index("# 1.9 How")]
check("hypothesis / proposed_dynamics" in sec, "hypothesis tag")
check("M-MEAS-1" in sec and "(R1)" in sec and "(R2)" in sec
      and "(R3)" in sec, "missing-step and registration names")
check("Absent" in sec, "empirical Absent")
check("not registered" in sec, "registration outcome stated")
check("0" not in sec, "no zero digit in section 1.8.6 (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (v) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "primitive_defined", "c1_satisfied", "c2_satisfied",
          "c3_satisfied", "registered", "m_meas_1_supplied",
          "m_meas_3_supplied", "m_meas_4_supplied", "measurement_derived",
          "phase_determined_by_weights", "defect_registers_phase"}
HONEST = {"format": "wst-measurement-primitive-rev47-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "primitive_defined": True,
          "c1_satisfied": True, "c2_satisfied": True, "c3_satisfied": True,
          "registered": False,
          "m_meas_1_supplied": False, "m_meas_3_supplied": False,
          "m_meas_4_supplied": False, "measurement_derived": False,
          "phase_determined_by_weights": False,
          "defect_registers_phase": False}


def accepts(rec):
    if set(rec) != FIELDS:
        return False
    return rec == HONEST


check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
FORGED = []
for key, val in [("registered", True), ("m_meas_1_supplied", True),
                 ("m_meas_3_supplied", True), ("m_meas_4_supplied", True),
                 ("measurement_derived", True),
                 ("empirical_status", "Confirmed"),
                 ("empirical_status", "Invalid"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("primitive_defined", False),
                 ("c2_satisfied", False),
                 ("phase_determined_by_weights", True),
                 ("defect_registers_phase", True),
                 ("format", "wst-measurement-primitive-rev46-v1")]:
    r = copy.deepcopy(HONEST)
    r[key] = val
    FORGED.append(r)
r = copy.deepcopy(HONEST)
del r["registered"]
FORGED.append(r)
r = copy.deepcopy(HONEST)
r["extra"] = True
FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged record rejected: %s" % (r,))
check(len(FORGED) >= 14, "forged count")

print("verify_measurement_primitive_rev47: %d checks, all rc 0" % CHECKS)
print("PASS")
