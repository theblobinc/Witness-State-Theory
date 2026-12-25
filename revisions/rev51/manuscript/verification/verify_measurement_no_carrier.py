"""T36.6 (Rev 46): M-MEAS-2 sharpened -- no phase carrier in the
current formalism.  Section 1.8.5.  Hypothesis strength ONLY.

The phrase "r preserves cross-branch phase" (Section 1.8.4, missing
step M-MEAS-2) is checkable only about a record supplying three
components: (C1) a branch decomposition, (C2) a relative phase
varying independently of the branch weights, (C3) a stated action
of the proposed map on that phase.  This suite checks:

(i) DEFECT PHASE-BLINDNESS (the new finite content).  On exact
Gaussian-rational 3x3 matrices with projector P = diag(1, 1, 0),
U_z = P + z (I - P) and Q_z = U_z Q U_z^{-1} for a grid of unit
Gaussian-rational phases z: the cross-branch blocks genuinely
acquire the phase (P Q_z (I-P) = conj(z) P Q (I-P), and
(I-P) Q_z P = z (I-P) Q P, with Q_z != Q for z != 1), while the
reduction defect P Q_z (I-P) Q_z P is EXACTLY the defect of Q for
every z.  The defect therefore witnesses neither preservation nor
loss of cross-branch phase.

(ii) FIELD-LIST AUDIT.  The registered record types' field lists --
scalar {value}, interval {lower, upper}, finite typed vanishing
{order, leading coefficient} -- contain no branch-label field, no
phase field and no action field; the defect record's fields
{projector, operator} contain a decomposition but, by (i), no
phase the record can distinguish.

(iii) TEXT DISCIPLINE.  Section 1.8.5 is present in Ch 1 .md,
carries the hypothesis tag, names M-MEAS-2, the three components,
defect phase-blindness and the new-primitive requirement, marks
the empirical records Absent, and contains no zero digit; the
Section 1.1.3 scope sentence stands verbatim in Ch 1.

(iv) RECORD DISCIPLINE for format "wst-measurement-no-carrier-v1":
the honest record (hypothesis, Absent, scope kept, no carrier in
the current formalism, defect phase-blind, new primitive required,
M-MEAS-1 not supplied) is accepted; forged records are rejected,
including any claiming a carrier, a phase-sensitive defect, a
theorem or derivation, an empirical status other than Absent, a
deleted scope sentence, or a supplied M-MEAS-1.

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


# ------------------------------------------- Gaussian-rational matrices
# entries are (re, im) Fraction pairs; matrices are 3x3 lists of rows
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


def matmul(A, B):
    return [[_dot([A[i][k] for k in range(3)], [B[k][j] for k in range(3)])
             for j in range(3)] for i in range(3)]


def _dot(u, v):
    s = GZ
    for a, b in zip(u, v):
        s = gadd(s, gmul(a, b))
    return s


def mat_eq(A, B):
    return all(A[i][j] == B[i][j] for i in range(3) for j in range(3))


def gscale(c, A):
    return [[gmul(c, A[i][j]) for j in range(3)] for i in range(3)]


P = [[GO if i == j and i < 2 else GZ for j in range(3)] for i in range(3)]
I3 = [[GO if i == j else GZ for j in range(3)] for i in range(3)]
ImP = [[(GO if I3[i][j] == GO and P[i][j] == GZ else GZ) if i == j else GZ
        for j in range(3)] for i in range(3)]
# ImP = diag(0, 0, 1) exactly:
ImP = [[GZ, GZ, GZ], [GZ, GZ, GZ], [GZ, GZ, GO]]

# a Q with nonzero cross-branch blocks in both directions
Q = [[(F(2), F(0)), (F(1), F(0)), (F(1, 2), F(1, 3))],
     [(F(1), F(0)), (F(3), F(0)), (F(2, 5), F(-1, 7))],
     [(F(1, 2), F(-1, 3)), (F(2, 5), F(1, 7)), (F(5), F(0))]]

PQ = matmul(P, Q)
PQP_cross = matmul(PQ, ImP)          # P Q (I-P)
ImPQP = matmul(matmul(ImP, Q), P)    # (I-P) Q P
check(any(PQP_cross[i][j] != GZ for i in range(3) for j in range(3)),
      "cross block P Q (I-P) is nonzero")
check(any(ImPQP[i][j] != GZ for i in range(3) for j in range(3)),
      "cross block (I-P) Q P is nonzero")
DEFECT = matmul(matmul(matmul(matmul(P, Q), ImP), Q), P)  # P Q (I-P) Q P
check(any(DEFECT[i][j] != GZ for i in range(3) for j in range(3)),
      "the defect itself is nonzero (phase-blindness is not vacuity)")

PHASES = [(F(1), F(0)), (F(0), F(1)), (F(-1), F(0)), (F(0), F(-1)),
          (F(3, 5), F(4, 5)), (F(4, 5), F(-3, 5)), (F(5, 13), F(12, 13))]
for z in PHASES:
    check(gabs2(z) == F(1), "grid phases are exact unit Gaussian rationals")
    U = [[P[i][j] if False else (GO if i == j and i < 2 else
           (z if i == j else GZ)) for j in range(3)] for i in range(3)]
    Uinv = [[gconj(U[j][i]) for j in range(3)] for i in range(3)]
    check(mat_eq(matmul(U, Uinv), I3), "U_z is unitary")
    Qz = matmul(matmul(U, Q), Uinv)
    cross1 = matmul(matmul(P, Qz), ImP)
    cross2 = matmul(matmul(ImP, Qz), P)
    check(mat_eq(cross1, gscale(gconj(z), PQP_cross)),
          "P Q_z (I-P) = conj(z) * P Q (I-P): the block acquires the phase")
    check(mat_eq(cross2, gscale(z, ImPQP)),
          "(I-P) Q_z P = z * (I-P) Q P: the block acquires the phase")
    Dz = matmul(matmul(matmul(matmul(P, Qz), ImP), Qz), P)
    check(mat_eq(Dz, DEFECT),
          "defect of Q_z equals defect of Q exactly, for every phase")
    if z != GO:
        check(not mat_eq(Qz, Q), "Q_z genuinely differs from Q for z != 1")
        check(not mat_eq(cross1, PQP_cross),
              "the cross block genuinely changes for z != 1")

# ------------------------------------------------------- (ii) field audit
REGISTERED = {
    "scalar": {"value"},
    "interval": {"lower", "upper"},
    "finite-typed-vanishing": {"order", "leading-coefficient"},
    "reduction-defect": {"projector", "operator"},
}
NEEDED = {"branch-labels", "relative-phase", "stated-action"}
for name, fields in REGISTERED.items():
    check(not (fields & NEEDED),
          f"registered type {name} carries none of the three components "
          "as fields")
check("projector" in REGISTERED["reduction-defect"],
      "the defect record does carry a decomposition (C1 shape) -- its "
      "failure is the proved phase-blindness of (i), not a missing field")

# ------------------------------------------------------------ (iii) text
ch1 = (pathlib.Path(__file__).resolve().parent.parent
       / "Witness_State_Theory_Chapter_1.md").read_text()
i = ch1.find("## 1.8.5")
j = ch1.find("## 1.8.6", i)
check(i >= 0 and j > i, "Section 1.8.5 present in Ch 1 .md")
body = ch1[i:j]
check("0" not in body, "Section 1.8.5 body contains no zero digit")
for phrase in ("hypothesis / proposed_dynamics",
               "M-MEAS-2", "branch decomposition", "relative phase",
               "stated action", "phase-blindness", "new primitive record",
               "Absent", "verify_measurement_no_carrier.py"):
    check(phrase in body, f"Section 1.8.5 names: {phrase}")
check("They are not axioms about wavefunction collapse or additional forces."
      in ch1, "Section 1.1.3 scope sentence stands verbatim (not deleted)")

# ---------------------------------------------------------- (iv) records
HONEST = {
    "format": "wst-measurement-no-carrier-v1",
    "status": "hypothesis",
    "tag": "hypothesis / proposed_dynamics",
    "empirical_status": "Absent",
    "scope_sentence_kept": True,
    "carrier_in_current_formalism": False,
    "defect_phase_blind": True,
    "new_primitive_required": True,
    "m_meas_1_supplied": False,
    "claims_derivation": False,
    "claims_theorem": False,
}


def accept(rec):
    if not isinstance(rec, dict) or set(rec) != set(HONEST):
        return False
    if rec["format"] != HONEST["format"] or rec["status"] != "hypothesis":
        return False
    if rec["tag"] != HONEST["tag"] or rec["empirical_status"] != "Absent":
        return False
    if rec["scope_sentence_kept"] is not True:
        return False
    if rec["carrier_in_current_formalism"] is not False:
        return False
    if rec["defect_phase_blind"] is not True:
        return False
    if rec["new_primitive_required"] is not True:
        return False
    if rec["m_meas_1_supplied"] is not False:
        return False
    return not (rec["claims_derivation"] or rec["claims_theorem"])


check(accept(copy.deepcopy(HONEST)), "honest no-carrier record accepted")
forged = []
r = copy.deepcopy(HONEST); r["carrier_in_current_formalism"] = True; forged.append(r)
r = copy.deepcopy(HONEST); r["defect_phase_blind"] = False; forged.append(r)
r = copy.deepcopy(HONEST); r["new_primitive_required"] = False; forged.append(r)
r = copy.deepcopy(HONEST); r["m_meas_1_supplied"] = True; forged.append(r)
r = copy.deepcopy(HONEST); r["status"] = "theorem"; forged.append(r)
r = copy.deepcopy(HONEST); r["claims_derivation"] = True; forged.append(r)
r = copy.deepcopy(HONEST); r["claims_theorem"] = True; forged.append(r)
r = copy.deepcopy(HONEST); r["empirical_status"] = "Present"; forged.append(r)
r = copy.deepcopy(HONEST); r["scope_sentence_kept"] = False; forged.append(r)
r = copy.deepcopy(HONEST); r["tag"] = "proved"; forged.append(r)
r = copy.deepcopy(HONEST); del r["defect_phase_blind"]; forged.append(r)
r = copy.deepcopy(HONEST); r["extra"] = "born rule derived"; forged.append(r)
for k, r in enumerate(forged):
    check(not accept(r), f"forged record {k} rejected")

print(f"verify_measurement_no_carrier: ALL {CHECKS} CHECKS PASSED")
