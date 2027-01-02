"""T43.6 (Rev 53): the polynomial interaction class at EVERY
degree, seventh pass on the (R3) route of Sections 1.8.6-1.8.11.
Section 1.8.12.  Hypothesis strength ONLY.
Code-layer plain-0 exemption: this suite uses plain Python 0 in
code, per the layer-tagged notation rule adopted at the Rev 51
opening (code is an oracle, not prose); the manuscript section
it checks carries no zero digit in its body.

The sixth pass (Section 1.8.11) closed polynomial interactions
of total degree at most three: harmonic decomposition, the
mixing/self dichotomy, and the self-harmonic readings.  Its
proofs never used the degree bound -- grouping by net exponent
and the presence or absence of another branch's amplitude are
degree-free -- but the pass as stated covered degree three
only.  This pass removes the bound.

(i) DECOMPOSITION AT DEGREES FOUR AND FIVE.  Battery weights of
total degree four and five decompose exactly into harmonics
C_k zeta^k on the phase grid, grouped by net exponent, exactly
as at degree three.

(ii) CENSUS.  Every monomial of total degree at most five in
the three branch amplitudes and their conjugates: net-nil
monomial weights never vary; every varying monomial is mixing
(contains another branch's amplitude) or self (none), with no
third kind.

(iii) SELF HARMONICS AT EVERY ORDER.  For each net order
k = 1..5 and two self shapes (pure power, and power times an
intensity factor): with a real coefficient, conjugate phases
agree at every order; opposite phases agree exactly when the
order is even (an even-order self harmonic reads the phase
only modulo the half-turn, at every even order, not only at
order two), and differ somewhere on the grid at every odd
order; with a complex coefficient at orders three and four,
conjugating the coefficient exchanges the conjugate verdicts
exactly -- the separating datum is the coefficient's phase.

(iv) TEXT DISCIPLINE: Section 1.8.12 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit in the section body
(DUO display), scope sentence of Section 1.1.3 verbatim.

(v) RECORD DISCIPLINE for "wst-measurement-degree-rev53-v1".

No measurement derivation or empirical content is claimed.
The non-polynomial route (rational or transcendental weights,
whose harmonic sums need not terminate) is NOT closed here;
it is named as the remaining fence in the section text.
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

ALPHA = (F(3, 5), F(0))
BETA = F(4, 5)
GAMMA = (F(12, 13), F(0))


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


def conj_mon(mon):
    ea, eac, eb, ebc, eg, egc = mon
    return (eac, ea, ebc, eb, egc, eg)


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
    out = {}
    for mon, coeff in terms:
        k = net_k(mon)
        out[k] = gadd(out.get(k, GZ), mon_value(mon, coeff, None, symbolic=True))
    return out


def real_weight(terms, zeta):
    w = weight(terms, zeta)
    check(w[1] == 0, "weight real on the grid")
    return w[0]


def paired(mon, coeff):
    """A monomial, its conjugate partner, and a net-nil term,
    forming a real weight."""
    return [(mon, coeff), (conj_mon(mon), gconj(coeff)),
            ((0, 0, 1, 1, 0, 0), (F(2), F(0)))]


C1 = (F(2), F(0))
C2 = (F(1), F(1))

# ------------------------------------------ (i) decomposition at degrees 4-5
BATTERY = [
    paired((0, 0, 4, 0, 0, 0), C1),                    # self, order four
    paired((0, 0, 5, 0, 0, 0), C2),                    # self, order five, complex coeff
    paired((0, 1, 3, 0, 0, 0), C1),                    # mixing, degree four
    paired((1, 0, 2, 1, 1, 0), C1),                    # mixing, degree five, net one
    paired((1, 1, 2, 0, 0, 1), C2),                    # reference mixing, degree five, net two
    paired((0, 0, 3, 1, 0, 0), C1),                    # self with intensity factor, net two, degree four
]
for terms in BATTERY:
    check(max(sum(m) for m, _ in terms) >= 4, "battery reaches degree four or five")
    harm = harmonics(terms)
    for zeta in GRID:
        w = weight(terms, zeta)
        check(w[1] == 0, "battery weight real")
        recon = GZ
        for k, ck in harm.items():
            recon = gadd(recon, gmul(ck, zpow(zeta, k)))
        check(w == recon, "harmonic decomposition exact at degrees four/five")

# ------------------------------------------ (ii) census to degree five
MONS = []
for ea in range(2):
    for eac in range(2):
        for eb in range(6):
            for ebc in range(6):
                for eg in range(2):
                    for egc in range(2):
                        m = (ea, eac, eb, ebc, eg, egc)
                        if 0 < sum(m) <= 5:
                            MONS.append(m)
n_var = n_nil = n_mix = n_self = 0
for m in MONS:
    pair = [(m, C1), (conj_mon(m), C1)]
    vs = {real_weight(pair, z) for z in GRID}
    if net_k(m) == 0:
        check(len(vs) == 1, "net-nil monomial weight constant (degree <= five)")
        n_nil += 1
    else:
        if contains_other(m):
            n_mix += 1
        else:
            n_self += 1
        n_var += 1
check(n_var >= 100 and n_nil >= 20, "census exercised")
check(n_mix >= 50 and n_self >= 10, "both kinds present in census")

# ------------------------------------------ (iii) self harmonics at every order
def self_terms(k, coeff, with_intensity=False):
    mon = (0, 0, k + 1, 1, 0, 0) if with_intensity else (0, 0, k, 0, 0, 0)
    return [(mon, coeff), (conj_mon(mon), gconj(coeff))]


for k in range(1, 6):
    for inten in (False, True):
        terms = self_terms(k, C1, inten)
        for z in GRID:
            check(real_weight(terms, z) == real_weight(terms, gconj(z)),
                  "real self harmonic conjugate-blind at order %d" % k)
            opp = (z[0] * -1, z[1] * -1)
            if k % 2 == 0:
                check(real_weight(terms, z) == real_weight(terms, opp),
                      "even-order self harmonic half-turn blind at order %d" % k)
        if k % 2 == 1:
            check(any(real_weight(terms, z) !=
                      real_weight(terms, (z[0] * -1, z[1] * -1))
                      for z in GRID),
                  "odd-order self harmonic separates some opposite pair, order %d" % k)
        check(len({real_weight(terms, z) for z in GRID}) > 1,
              "self harmonic varies at order %d" % k)

# complex coefficient at orders three and four: verdict is the coefficient's
CC = (F(3, 5), F(4, 5))
for k in (3, 4):
    terms = self_terms(k, CC)
    flip = self_terms(k, gconj(CC))
    diffs = 0
    for z in GRID:
        check(real_weight(flip, z) == real_weight(terms, gconj(z)),
              "conjugated coefficient exchanges verdicts at order %d" % k)
        if real_weight(terms, z) != real_weight(terms, gconj(z)):
            diffs += 1
    check(diffs >= 2, "complex self harmonic separates conjugates at order %d" % k)

# a self monomial factors through the phased branch alone
for z in GRID:
    bamp = (BETA * z[0], BETA * z[1])
    fourth = gmul(gmul(bamp, bamp), gmul(bamp, bamp))
    check(mon_value((0, 0, 4, 0, 0, 0), CC, z) == gmul(CC, fourth),
          "self monomial value factors through the phased branch alone")

# ------------------------------------------------ (iv) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
start = ch1.index("## 1.8.12")
sec = ch1[start:ch1.index("# 1.9 How")]
body = sec.split("\n", 1)[1]
check("hypothesis / proposed_dynamics" in body, "hypothesis tag")
check("polynomial" in body, "polynomial class named")
check("every degree" in body, "degree bound removed")
check("harmonic" in body, "harmonic decomposition named")
check("phase standard" in body, "self harmonic reads against a phase standard")
check("non-polynomial" in body, "remaining fence named")
check("Absent" in body, "empirical Absent")
check("not supplied" in body, "outcome stated")
check("0" not in body, "no zero digit in section body (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (v) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "r3_supplied",
          "polynomial_class_closed_at_every_degree",
          "even_order_self_harmonic_distinguishes_opposite_phases",
          "real_self_harmonic_distinguishes_conjugate_phases",
          "complex_coefficient_verdict_is_pair_datum",
          "nonpolynomial_route_closed",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-degree-rev53-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "r3_supplied": False,
          "polynomial_class_closed_at_every_degree": True,
          "even_order_self_harmonic_distinguishes_opposite_phases": False,
          "real_self_harmonic_distinguishes_conjugate_phases": False,
          "complex_coefficient_verdict_is_pair_datum": False,
          "nonpolynomial_route_closed": False,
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
                 ("polynomial_class_closed_at_every_degree", False),
                 ("even_order_self_harmonic_distinguishes_opposite_phases", True),
                 ("real_self_harmonic_distinguishes_conjugate_phases", True),
                 ("complex_coefficient_verdict_is_pair_datum", True),
                 ("nonpolynomial_route_closed", True),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-nonlinear-rev52-v1")]:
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

print("verify_measurement_degree_rev53: %d checks, all rc 0" % CHECKS)
print("PASS")
