"""T(dyn).2 (Rev 45): measurement hypothesis H-MEAS, Section 1.8.4.

Hypothesis strength ONLY.  The suite checks the finite content the
subsection itself names as checkable, and nothing stronger:

(i) The reduction-defect identity of Section 1.3.1, eq. (1.7), on its
    four-vector toy complex: with basis (u, v, w, z), Qu = v + w,
    Qv = z, Qw = -z, Qz = 0, the full square Q^2 is zero, while the
    projected square on the retained carrier (u, v, z) (projector P
    omitting w) satisfies Q_P^2 u = z, and the matrix identity
    Q_P^2 = P Q^2 P - P Q (I - P) Q P holds exactly: the defect is
    exactly the transitions through the discarded part.
(ii) A scalar record formed from branch weights alone does not
    determine the interference term a relative phase controls: exact
    Gaussian-rational branch pairs with equal weights (hence equal
    scalar records) but different relative phases give different
    interference terms 2 Re(a * conj(b)).  This is the finite shape of
    the analogy -- a projected record underdetermines what the
    projection discarded -- NOT a derivation of measurement.
(iii) Text discipline: Section 1.8.4 is present in Ch 1 .md, carries
    the hypothesis tag, names missing steps M-MEAS-1..4 including
    "r preserves cross-branch phase" as a named missing step, marks
    the empirical witness records Absent, and contains no zero digit;
    the Section 1.1.3 scope sentence stands verbatim.
(iv) Record discipline for format "wst-measurement-hypothesis-v1":
    the honest record (status hypothesis, empirical_status Absent,
    scope_sentence_kept True, all four missing steps named, no
    derivation/theorem/dynamics claim) is accepted; forged records
    are rejected, including any claiming theorem or derivation
    status, an empirical status of Present, Invalid or False, a
    deleted scope sentence, an omitted missing step, or a supplied
    "r preserves cross-branch phase" property.

No measurement derivation, Born rule, or empirical content is claimed
or supplied by this suite.
"""
import copy
import pathlib
from fractions import Fraction as F

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


# ------------------------------------------------------------ (i) defect
# basis order (u, v, w, z); matrices as lists of rows over Q
def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(4)) for j in range(4)]
            for i in range(4)]


def matvec(A, v):
    return [sum(A[i][k] * v[k] for k in range(4)) for i in range(4)]


Z4 = [[F(0)] * 4 for _ in range(4)]
Q = [[F(0)] * 4 for _ in range(4)]
# Qu = v + w ; Qv = z ; Qw = -z ; Qz = 0  (columns are images)
Q[1][0] = F(1); Q[2][0] = F(1)
Q[3][1] = F(1)
Q[3][2] = F(-1)
P = [[F(1) if i == j and i != 2 else F(0) for j in range(4)] for i in range(4)]
I4 = [[F(1) if i == j else F(0) for j in range(4)] for i in range(4)]
ImP = [[I4[i][j] - P[i][j] for j in range(4)] for i in range(4)]

Q2 = matmul(Q, Q)
check(Q2 == Z4, "full carrier: Q^2 = 0 (the two paths through v and w cancel)")
QP = matmul(matmul(P, Q), P)
QP2 = matmul(QP, QP)
u_vec = [F(1), F(0), F(0), F(0)]
check(matvec(QP2, u_vec) == [F(0), F(0), F(0), F(1)],
      "projected carrier: Q_P^2 u = z (the lost path is a real defect)")
rhs = [[matmul(matmul(P, Q2), P)[i][j]
        - matmul(matmul(matmul(matmul(P, Q), ImP), Q), P)[i][j]
        for j in range(4)] for i in range(4)]
check(QP2 == rhs, "eq. (1.7): Q_P^2 = P Q^2 P - P Q (I-P) Q P exactly")
check(matmul(P, P) == P, "P is a projector")

# --------------------------------------- (ii) scalar record vs phase
# Gaussian rationals as (re, im) Fraction pairs
def gmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def gconj(a):
    return (a[0], -a[1])


def gabs2(a):
    return a[0] ** 2 + a[1] ** 2


PHASES = [(F(1), F(0)), (F(0), F(1)), (F(-1), F(0)), (F(0), F(-1)),
          (F(3, 5), F(4, 5)), (F(4, 5), F(-3, 5))]
A = (F(1, 2), F(1, 3))
B = (F(2, 5), F(-1, 7))
scalar_records = set()
interference_terms = set()
for ph in PHASES:
    check(gabs2(ph) == F(1), "phase factors are exact unit Gaussian rationals")
    Bp = gmul(B, ph)
    scalar_records.add(gabs2(A) + gabs2(Bp))
    interference_terms.add(2 * gmul(A, gconj(Bp))[0])
check(len(scalar_records) == 1,
      "scalar record (branch weights alone) is the same for every relative phase")
check(len(interference_terms) >= 4,
      "interference term varies with the relative phase the scalar record discards")

# ------------------------------------------------------------ (iii) text
ch1 = (pathlib.Path(__file__).resolve().parent.parent
       / "Witness_State_Theory_Chapter_1.md").read_text()
i = ch1.find("## 1.8.4")
j = ch1.find("## 1.8.5", i)
check(i >= 0 and j > i, "Section 1.8.4 present in Ch 1 .md")
body = ch1[i:j]
check("0" not in body, "Section 1.8.4 body contains no zero digit")
for phrase in ("hypothesis / proposed_dynamics",
               "preserves cross-branch phase",
               "M-MEAS-1", "M-MEAS-2", "M-MEAS-3", "M-MEAS-4",
               "Absent", "not a derivation of measurement",
               "verify_measurement_hypothesis.py"):
    check(phrase in body, f"Section 1.8.4 names: {phrase}")
check("They are not axioms about wavefunction collapse or additional forces."
      in ch1, "Section 1.1.3 scope sentence stands verbatim (not deleted)")

# ---------------------------------------------------------- (iv) records
MISSING = ["measurement-map-definition", "r-preserves-cross-branch-phase",
           "quantitative-derivation", "empirical-witness-record"]
HONEST = {
    "format": "wst-measurement-hypothesis-v1",
    "status": "hypothesis",
    "tag": "hypothesis / proposed_dynamics",
    "empirical_status": "Absent",
    "scope_sentence_kept": True,
    "missing_steps": list(MISSING),
    "claims_derivation": False,
    "claims_theorem": False,
    "claims_dynamics": False,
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
    if rec["missing_steps"] != MISSING:
        return False
    return not (rec["claims_derivation"] or rec["claims_theorem"]
                or rec["claims_dynamics"])


check(accept(copy.deepcopy(HONEST)), "honest H-MEAS record accepted")
forged = []
r = copy.deepcopy(HONEST); r["status"] = "theorem"; forged.append(r)
r = copy.deepcopy(HONEST); r["claims_derivation"] = True; forged.append(r)
r = copy.deepcopy(HONEST); r["claims_theorem"] = True; forged.append(r)
r = copy.deepcopy(HONEST); r["claims_dynamics"] = True; forged.append(r)
r = copy.deepcopy(HONEST); r["empirical_status"] = "Present"; forged.append(r)
r = copy.deepcopy(HONEST); r["empirical_status"] = "Invalid"; forged.append(r)
r = copy.deepcopy(HONEST); r["empirical_status"] = "False"; forged.append(r)
r = copy.deepcopy(HONEST); r["scope_sentence_kept"] = False; forged.append(r)
r = copy.deepcopy(HONEST)
r["missing_steps"] = [m for m in MISSING if m != "r-preserves-cross-branch-phase"]
forged.append(r)
r = copy.deepcopy(HONEST); r["missing_steps"] = MISSING[:3]; forged.append(r)
r = copy.deepcopy(HONEST); r["tag"] = "proved"; forged.append(r)
r = copy.deepcopy(HONEST); r["extra"] = "born rule derived"; forged.append(r)
for k, r in enumerate(forged):
    check(not accept(r), f"forged record {k} rejected")

print(f"verify_measurement_hypothesis: ALL {CHECKS} CHECKS PASSED")
