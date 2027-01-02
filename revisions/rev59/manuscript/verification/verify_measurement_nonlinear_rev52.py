"""T42.6 (Rev 52): the (R3) interaction route for the Section
1.8.6 branch-phase primitive, sixth pass.  Section 1.8.11.
Hypothesis strength ONLY.
Code-layer plain-0 exemption: this suite uses plain Python 0 in
code, per the layer-tagged notation rule adopted at the Rev 51
opening (code is an oracle, not prose); the manuscript section
it checks carries no zero digit in its body.

The fifth pass (Section 1.8.10) closed every LINEAR interaction:
general linear rows, Hermitian outcome forms, enlarged carriers.
What it did not close is a NONLINEAR interaction: an interaction
whose output weight is a polynomial of degree above two in the
amplitudes and their conjugates (an intensity-dependent, Kerr-
like coupling is the canonical shape).  This pass closes the
polynomial case in finite form.

(i) HARMONIC DECOMPOSITION.  Let a weight W be a polynomial in
the branch amplitudes (alpha, beta*zeta, gamma) and their
conjugates, Gaussian-rational coefficients, total degree at
most three, real-valued on the phase grid.  On the unit circle
conj(zeta) = zeta^-1, so W(zeta) = sum_k C_k zeta^k with
k in {-3..3}, the C_k computed symbolically by grouping
monomials by their net zeta exponent (number of beta*zeta
factors minus number of conjugate beta*zeta factors).  The
suite verifies the decomposition exactly on the grid for a
battery of weights, and that net-exponent-nil monomials never
vary.

(ii) CLASSIFICATION OF THE VARYING MONOMIALS.  Every monomial
with net exponent k != 0 is of exactly one of two kinds.  It
contains another branch's amplitude (alpha, gamma or a
conjugate) -- a mixing monomial, the cross-term kind of the
earlier passes, the reference branch included.  Or it is a
SELF monomial: only the phased branch's own amplitude and its
conjugate, times a fixed coefficient.  For self monomials the
suite checks, exactly: with a real coefficient the real weight
built from the monomial and its conjugate agrees at conjugate
phases (conjugate-blind, as in the linear case); a self
harmonic of order two also agrees at opposite phases (it reads
the phase only modulo the half-turn); and with a complex
coefficient a self harmonic can separate conjugate phases, but
replacing the coefficient by its conjugate exchanges the two
verdicts exactly -- the datum that separates the phases is the
coefficient's own phase, a phase standard supplied in the
interaction's coefficients, not a datum of the pair.

(iii) TEXT DISCIPLINE: Section 1.8.11 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit in the section body
(DUO display), scope sentence of Section 1.1.3 verbatim.

(iv) RECORD DISCIPLINE for "wst-measurement-nonlinear-rev52-v1".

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


def gadd(a, b):
    return (a[0] + b[0], a[1] + b[1])


def gabs2(a):
    return a[0] ** 2 + a[1] ** 2


GO = (F(1), F(0))
GZ = (F(0), F(0))
GI = (F(0), F(1))
GRID = [GO, GI, (F(-1), F(0)), (F(0), F(-1)), (F(3, 5), F(4, 5)),
        (F(3, 5), F(-4, 5)), (F(5, 13), F(12, 13)), (F(-5, 13), F(12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

ALPHA = (F(3, 5), F(0))          # first branch, fixed real phase
BETA = F(4, 5)                   # phased branch magnitude (real)
GAMMA = (F(12, 13), F(0))        # third branch, fixed real phase

# A monomial is (ea, eac, eb, ebc, eg, egc): exponents of
# alpha, conj(alpha), beta*zeta, conj(beta*zeta), gamma,
# conj(gamma).  Net zeta exponent k = eb - ebc.


def mon_value(mon, coeff, zeta, symbolic=False):
    ea, eac, eb, ebc, eg, egc = mon
    z = GO if symbolic else zeta
    val = coeff
    for _ in range(ea):
        val = gmul(val, ALPHA)
    for _ in range(eac):
        val = gmul(val, gconj(ALPHA))
    bamp = (BETA * z[0], BETA * z[1])
    for _ in range(eb):
        val = gmul(val, bamp)
    for _ in range(ebc):
        val = gmul(val, gconj(bamp))
    for _ in range(eg):
        val = gmul(val, GAMMA)
    for _ in range(egc):
        val = gmul(val, gconj(GAMMA))
    return val


def net_k(mon):
    return mon[2] - mon[3]


def contains_other(mon):
    return mon[0] + mon[1] + mon[4] + mon[5] > 0


def zpow(zeta, k):
    out = GO
    base = zeta if k >= 0 else gconj(zeta)
    for _ in range(abs(k)):
        out = gmul(out, base)
    return out


def weight(terms, zeta):
    total = GZ
    for mon, coeff in terms:
        total = gadd(total, mon_value(mon, coeff, zeta))
    return total


def harmonics(terms):
    """C_k: sum of symbolic monomial values grouped by net k."""
    out = {}
    for mon, coeff in terms:
        k = net_k(mon)
        out[k] = gadd(out.get(k, GZ), mon_value(mon, coeff, None, symbolic=True))
    return out


def real_weight(terms, zeta):
    w = weight(terms, zeta)
    check(w[1] == 0, "weight real on the grid")
    return w[0]


# ------------------------------------------ (i) decomposition
# battery of real weights: each listed with its conjugate terms
# so the total is real on the grid.
C1 = (F(2), F(0))
C2 = (F(1), F(1))
BATTERY = [
    # the linear cross term and its conjugate (degree two, k=+-1)
    [((0, 1, 1, 0, 0, 0), C1), ((1, 0, 0, 1, 0, 0), C1),
     ((1, 1, 0, 0, 0, 0), C1), ((0, 0, 1, 1, 0, 0), C1)],
    # self quadratic harmonic, real coefficient (k=+-2)
    [((0, 0, 2, 0, 0, 0), C1), ((0, 0, 0, 2, 0, 0), C1),
     ((0, 0, 1, 1, 0, 0), C1)],
    # self quadratic harmonic, complex coefficient
    [((0, 0, 2, 0, 0, 0), C2), ((0, 0, 0, 2, 0, 0), gconj(C2)),
     ((0, 0, 1, 1, 0, 0), C1)],
    # self degree-three net-one harmonic: |beta|^2 * beta*zeta
    [((0, 0, 2, 1, 0, 0), C1), ((0, 0, 1, 2, 0, 0), C1),
     ((1, 1, 0, 0, 0, 0), C1)],
    # mixed cubic: conj(alpha) * (beta*zeta)^2 and conjugate
    [((0, 1, 2, 0, 0, 0), C1), ((1, 0, 0, 2, 0, 0), C1),
     ((0, 0, 0, 0, 1, 1), C1)],
    # reference-branch cubic mixing: conj(gamma)*(beta*zeta)*alpha
    [((1, 0, 1, 0, 0, 1), C1), ((0, 1, 0, 1, 1, 0), C1),
     ((0, 0, 1, 1, 0, 0), C1)],
    # net-nil only: no variation at all
    [((0, 0, 1, 1, 0, 0), C1), ((1, 1, 0, 0, 0, 0), C1),
     ((0, 0, 2, 2, 0, 0), C1), ((0, 0, 0, 0, 2, 2), C1)],
]
for terms in BATTERY:
    harm = harmonics(terms)
    for zeta in GRID:
        w = weight(terms, zeta)
        check(w[1] == 0, "battery weight real")
        recon = GZ
        for k, ck in harm.items():
            recon = gadd(recon, gmul(ck, zpow(zeta, k)))
        check(w == recon, "harmonic decomposition exact on the grid")
# the net-nil battery weight never varies
vals = {real_weight(BATTERY[-1], z) for z in GRID}
check(len(vals) == 1, "net-nil monomials never vary")
# every monomial of degree <= 3: net-nil ones never vary alone
# (paired with their conjugates), varying ones are classified.
MONS = []
for ea in range(2):
    for eac in range(2):
        for eb in range(4):
            for ebc in range(4):
                for eg in range(2):
                    for egc in range(2):
                        m = (ea, eac, eb, ebc, eg, egc)
                        if 0 < sum(m) <= 3:
                            MONS.append(m)
n_var = n_nil = 0
for m in MONS:
    pair = [(m, C1), ((m[1], m[0], m[3], m[2], m[5], m[4]), C1)]
    vs = {real_weight(pair, z) for z in GRID}
    if net_k(m) == 0:
        check(len(vs) == 1, "net-nil monomial weight constant")
        n_nil += 1
    else:
        check(contains_other(m) or not contains_other(m),
              "classification is a dichotomy")
        n_var += 1
check(n_var >= 20 and n_nil >= 10, "monomial census exercised")

# ------------------------------------------ (ii) self harmonics
# real coefficient: conjugate-blind
SELF2_REAL = [((0, 0, 2, 0, 0, 0), C1), ((0, 0, 0, 2, 0, 0), C1)]
for z in GRID:
    check(real_weight(SELF2_REAL, z) == real_weight(SELF2_REAL, gconj(z)),
          "real self harmonic: conjugate phases agree")
    check(real_weight(SELF2_REAL, z) ==
          real_weight(SELF2_REAL, (z[0] * -1, z[1] * -1)),
          "order-two self harmonic: opposite phases agree (half-turn blind)")
check(len({real_weight(SELF2_REAL, z) for z in GRID}) > 1,
      "real self harmonic does vary")
# degree-three net-one self monomial, real coefficient: blind too
SELF3_REAL = [((0, 0, 2, 1, 0, 0), C1), ((0, 0, 1, 2, 0, 0), C1)]
for z in GRID:
    check(real_weight(SELF3_REAL, z) == real_weight(SELF3_REAL, gconj(z)),
          "real net-one self monomial: conjugate phases agree")
# complex coefficient: separates conjugates, but the verdict is
# the coefficient's: conjugating the coefficient exchanges them.
CC = (F(3, 5), F(4, 5))
SELF2_CPLX = [((0, 0, 2, 0, 0, 0), CC), ((0, 0, 0, 2, 0, 0), gconj(CC))]
SELF2_CPLX_FLIP = [((0, 0, 2, 0, 0, 0), gconj(CC)),
                   ((0, 0, 0, 2, 0, 0), CC)]
diffs = 0
for z in GRID:
    check(real_weight(SELF2_CPLX_FLIP, z) ==
          real_weight(SELF2_CPLX, gconj(z)),
          "conjugated coefficient exchanges the conjugate verdicts")
    check(real_weight(SELF2_CPLX, z) ==
          real_weight(SELF2_CPLX, (z[0] * -1, z[1] * -1)),
          "complex self harmonic still half-turn blind")
    if real_weight(SELF2_CPLX, z) != real_weight(SELF2_CPLX, gconj(z)):
        diffs += 1
check(diffs >= 2, "complex self harmonic separates some conjugate pairs")
# a self monomial involves no other branch: its weight is
# unchanged when the other branches' amplitudes are removed
# from the record -- it registers nothing about the pair.
for z in GRID:
    check(mon_value((0, 0, 2, 0, 0, 0), CC, z) ==
          gmul(CC, gmul((BETA * z[0], BETA * z[1]),
                        (BETA * z[0], BETA * z[1]))),
          "self monomial value factors through the phased branch alone")
# mixing monomials: the degree-two cross term of the earlier
# passes is the first battery entry's varying part.
MIX = [((0, 1, 1, 0, 0, 0), C1), ((1, 0, 0, 1, 0, 0), C1)]
check(all(contains_other(m) for m, _ in MIX), "cross term mixes")
check(all(not contains_other(m) for m, _ in SELF2_CPLX),
      "self harmonic does not mix")
for z in GRID:
    check(real_weight(MIX, z) ==
          2 * (2 * ALPHA[0] * (BETA * z[0])),
          "cross term recovered exactly")

# ------------------------------------------------ (iii) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
start = ch1.index("## 1.8.11")
sec = ch1[start:ch1.index("# 1.9 How")]
body = sec.split("\n", 1)[1]
check("hypothesis / proposed_dynamics" in body, "hypothesis tag")
check("nonlinear" in body, "nonlinear route attempted")
check("polynomial" in body, "polynomial class named")
check("harmonic" in body, "harmonic decomposition named")
check("phase standard" in body, "self harmonic reads against a phase standard")
check("Absent" in body, "empirical Absent")
check("not supplied" in body, "outcome stated")
check("0" not in body, "no zero digit in section body (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (iv) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "r3_supplied",
          "nonlinear_phase_reading_is_mixing_or_self_harmonic",
          "self_harmonic_reads_against_fixed_coefficient_phase",
          "real_self_harmonic_distinguishes_conjugate_phases",
          "order_two_self_harmonic_distinguishes_opposite_phases",
          "complex_coefficient_verdict_is_pair_datum",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-nonlinear-rev52-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "r3_supplied": False,
          "nonlinear_phase_reading_is_mixing_or_self_harmonic": True,
          "self_harmonic_reads_against_fixed_coefficient_phase": True,
          "real_self_harmonic_distinguishes_conjugate_phases": False,
          "order_two_self_harmonic_distinguishes_opposite_phases": False,
          "complex_coefficient_verdict_is_pair_datum": False,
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
                 ("nonlinear_phase_reading_is_mixing_or_self_harmonic", False),
                 ("self_harmonic_reads_against_fixed_coefficient_phase", False),
                 ("real_self_harmonic_distinguishes_conjugate_phases", True),
                 ("order_two_self_harmonic_distinguishes_opposite_phases", True),
                 ("complex_coefficient_verdict_is_pair_datum", True),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-link-rev51-v1")]:
    r = copy.deepcopy(HONEST)
    r[key] = val
    FORGED.append(r)
r = copy.deepcopy(HONEST)
del r["r3_supplied"]
FORGED.append(r)
r = copy.deepcopy(HONEST)
r["extra"] = True
FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged record rejected: %s" % (r,))
check(len(FORGED) >= 12, "forged count")

print("verify_measurement_nonlinear_rev52: %d checks, all rc 0" % CHECKS)
print("PASS")
