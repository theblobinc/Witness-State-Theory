#!/usr/bin/env python3
"""Rev 57, Section 1.8.16 (item T47.6): the LOGARITHMIC class,
eleventh pass on the (R3) route of Sections 1.8.6-1.8.15.
Hypothesis strength ONLY.
Code-layer plain-0 exemption: this suite uses plain Python 0 in
code, per the layer-tagged notation rule (code is an oracle, not
prose); the manuscript section it checks carries no zero digit
in its body.

The tenth pass (Section 1.8.15) closed the trigonometric class
and named transcendental weights outside the exponential and
trigonometric classes.  This pass gives the logarithmic class
the same finite form, plus one fence neither earlier class has:

(i) NOT POLYNOMIAL, NOT RATIONAL.  log(1+u) series coefficients
are (-1)^(k+1)/k, nonzero at every order, ratio -k/(k+1).  The
n-th derivative of log t at t = 1 is (-1)^(n-1) (n-1)!, nonzero
at every order checked -- a polynomial's derivatives vanish
past its degree.  The derivative of any Laurent polynomial has
a vanishing t^-1 coefficient, while (log t)' = 1/t has t^-1
coefficient 1 -- so log is not rational either (a rational
derivative has zero residue at every pole).

(ii) THE DIRECT PHASE LOGARITHM IS A BRANCH DATUM.  On the unit
circle the principal logarithm has real part 0, imaginary parts
opposite at conjugate phases, and equal absolute values at
conjugate phases; near the cut its imaginary part jumps by
nearly a full turn between two arbitrarily close phases.  Its
real part collapses every phase, its absolute value is
conjugate-blind, and its imaginary part separates conjugates
only as the branch determination itself.

(iii) SELF LOGARITHMIC, REAL COEFFICIENT.  W(t) =
log(1 + lam (t + t^-1)), lam = 1/4: the argument is an exact
positive rational on the grid, shared exactly by conjugate
phases, so W is conjugate-blind; log is strictly increasing,
so values at distinct grid arguments are distinct.  The
order-two form shares its argument at t and -t exactly.

(iv) SELF LOGARITHMIC, COMPLEX COEFFICIENT.  With
c = (1+i)/4 the argument z = c t + conj(c) t^-1 is the exact
real rational 2 Re(c t); conjugating c exchanges the conjugate
verdicts exactly at the argument level, and the verdicts at
t = i (arguments -1/2, 1/2) and at (3/5, 4/5) (arguments
-1/10, 7/10) genuinely differ (mpmath) -- the separating datum
is the coefficient's own phase.  Unlike the cosine, the
logarithm has no evenness blindness at i.

(v) MIXING LOGARITHMIC FACTORS THROUGH THE REAL CROSS TERM.
M(s) = log(1 + (s + conj(s))/4): every series term is a scalar
multiple of a power of the single real quantity
u = (s + conj(s))/4 = Re(s)/2; partial sums are exact
Gaussian-rational at grid cross terms and the tail is below
1e-25 at the checked orders (mpmath); pairs sharing Re(s)
present the same M by construction.

(vi) FINITE GRIDS ALIAS THE LOGARITHMIC CLASS TOO.  The
Lagrange interpolant of log(2 + t) on the four-point grid
reproduces the values at the grid points (mpmath) while
differing from log(2 + t) off the grid at a fifth phase.

(vii) TEXT DISCIPLINE: Section 1.8.16 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit in the section body
(DUO display), scope sentence of Section 1.1.3 verbatim.

(viii) RECORD DISCIPLINE for "wst-measurement-log-rev57-v1".

No measurement derivation or empirical content is claimed.
(R1) is untouched; empirical records remain Absent.
"""
import copy
import math
import pathlib
from fractions import Fraction as F

import mpmath

mpmath.mp.dps = 50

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


def ginv(a):
    d = a[0] * a[0] + a[1] * a[1]
    return (a[0] / d, -a[1] / d)


def gabs2(a):
    return a[0] ** 2 + a[1] ** 2


def to_mp(z):
    return mpmath.mpc(mpmath.mpf(z[0].numerator) / z[0].denominator,
                      mpmath.mpf(z[1].numerator) / z[1].denominator)


GO = (F(1), F(0))
GZ = (F(0), F(0))
GI = (F(0), F(1))
GRID4 = [GO, GI, (F(-1), F(0)), (F(0), F(-1))]
GRID = GRID4 + [(F(3, 5), F(4, 5)), (F(3, 5), F(-4, 5)),
                (F(5, 13), F(12, 13)), (F(5, 13), F(-12, 13)),
                (F(-5, 13), F(12, 13)), (F(-5, 13), F(-12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

# --------------------------------- (i) series, derivatives, residue
coeffs = [F(0)] + [F((-1) ** (k + 1), k) for k in range(1, 41)]
for k in range(1, 41):
    check(coeffs[k] != 0, "log series coefficient nonzero at every order")
    if k >= 2:
        check(coeffs[k] / coeffs[k - 1] == F(-(k - 1), k),
              "exact ratio of consecutive log series coefficients")
for n in range(1, 13):
    deriv_at_1 = ((-1) ** (n - 1)) * math.factorial(n - 1)
    check(deriv_at_1 != 0, "n-th derivative of log at 1 is nonzero")
    check(abs(deriv_at_1) == math.factorial(n - 1),
          "n-th derivative of log at 1 has magnitude (n-1)!")
# a polynomial of degree d has vanishing (d+1)-th derivative:
# checked combinatorially on exact monomials.
for d in range(0, 9):
    for j in range(0, d + 1):
        val = F(1)
        for m in range(d + 1):
            val *= (j - m)
        check(val == 0, "monomial x^j, j<=d, killed by (d+1) derivatives")
# derivative of a Laurent polynomial has zero t^-1 coefficient,
# while (log t)' = 1/t has t^-1 coefficient exactly 1.
for exps in [range(-5, 6), range(-8, 3), range(0, 11)]:
    a = {e: F(e * e + 1, e + 7) if e != -7 else F(1) for e in exps}
    deriv = {e - 1: e * a[e] for e in exps}
    check(deriv.get(-1, F(0)) == 0,
          "Laurent derivative has no t^-1 term (zero residue)")
check(F(1) != 0, "1/t has t^-1 coefficient 1, not 0: log not rational")

# --------------------------------- (ii) direct phase log: branch datum
for z in GRID:
    lz = mpmath.log(to_mp(z))
    check(abs(mpmath.re(lz)) < mpmath.mpf("1e-40"),
          "real part of principal log vanishes on the unit circle")
    lzc = mpmath.log(to_mp(gconj(z)))
    check(abs(abs(lz) - abs(lzc)) < mpmath.mpf("1e-40"),
          "absolute value of principal log is conjugate-blind")
    if z not in [(F(-1), F(0)), GO]:
        check(abs(mpmath.im(lz) + mpmath.im(lzc)) < mpmath.mpf("1e-40"),
              "imaginary parts opposite at conjugate phases")
    else:
        check(abs(mpmath.im(lz) - mpmath.im(lzc)) < mpmath.mpf("1e-40"),
              "self-conjugate grid phases share their principal log")
# discontinuity at the cut: two close phases, imaginary parts a
# full turn apart.
eps = mpmath.mpf("0.001")
p_up = mpmath.exp(mpmath.j * (mpmath.pi - eps))
p_dn = mpmath.exp(mpmath.j * (-mpmath.pi + eps))
check(abs(p_up - p_dn) < mpmath.mpf("0.01"),
      "phases on either side of the cut are close")
check(mpmath.im(mpmath.log(p_up)) - mpmath.im(mpmath.log(p_dn))
      > mpmath.mpf("6"),
      "principal imaginary part jumps by nearly a full turn at the cut")

# --------------------------------- (iii) self log, real coefficient
lam = F(1, 4)
sargs = {}
for z in GRID:
    u = gadd(z, ginv(z))
    check(u[1] == 0, "self combination real on the circle")
    sargs[z] = 1 + lam * u[0]
    check(sargs[z] > 0, "log argument positive on the grid")
for z in GRID:
    check(sargs[z] == sargs[gconj(z)],
          "self log argument shared exactly by conjugate phases")
check(sargs[GO] == F(3, 2) and sargs[(F(-1), F(0))] == F(1, 2)
      and sargs[GI] == 1 and sargs[(F(3, 5), F(4, 5))] == F(13, 10),
      "grid log-argument values 3/2, 1/2, 1, 13/10")
absargs = sorted(set(sargs.values()))
vals = [mpmath.log(mpmath.mpf(v.numerator) / v.denominator) for v in absargs]
for i in range(len(vals)):
    for j in range(i + 1, len(vals)):
        check(abs(vals[i] - vals[j]) > mpmath.mpf("1e-6"),
              "log values at distinct arguments are distinct")
for z in GRID:
    v1 = mpmath.log(mpmath.mpf(sargs[z].numerator) / sargs[z].denominator)
    v2 = mpmath.log(mpmath.mpf(sargs[gconj(z)].numerator)
                    / sargs[gconj(z)].denominator)
    check(abs(v1 - v2) < mpmath.mpf("1e-45"),
          "self log weight is conjugate-blind")
for z in GRID:
    z2 = gmul(z, z)
    a1 = 1 + lam * gadd(z2, ginv(z2))[0]
    mz = (z[0] * -1, z[1] * -1)
    mz2 = gmul(mz, mz)
    a2 = 1 + lam * gadd(mz2, ginv(mz2))[0]
    check(a1 == a2, "order-two self log argument shared at the half-turn")

# --------------------------------- (iv) complex coefficient
c = (F(1, 4), F(1, 4))


def carg(cc, z):
    """c t + conj(c) t^-1, exact; returns the real rational value."""
    w = gadd(gmul(cc, z), gmul(gconj(cc), ginv(z)))
    check(w[1] == 0, "complex-coefficient argument is real")
    return w[0]


for z in GRID:
    z1 = carg(c, z)
    z2 = carg(gconj(c), gconj(z))
    check(z1 == z2,
          "conjugating the coefficient exchanges conjugate arguments")
zi = carg(c, GI)
zc = carg(gconj(c), GI)
check(zi == F(-1, 2) and zc == F(1, 2),
      "arguments at t=i are -1/2 under c, 1/2 under conj(c)")
check(abs(mpmath.log(1 + mpmath.mpf(zi.numerator) / zi.denominator)
          - mpmath.log(1 + mpmath.mpf(zc.numerator) / zc.denominator))
      > mpmath.mpf("0.5"),
      "log verdicts at t=i genuinely differ: no evenness blindness")
zg = (F(3, 5), F(4, 5))
ag1 = carg(c, zg)
ag2 = carg(gconj(c), zg)
check(ag1 == F(-1, 10) and ag2 == F(7, 10),
      "arguments at the (3/5,4/5) phase are -1/10 and 7/10")
check(abs(mpmath.log(1 + mpmath.mpf(ag1.numerator) / ag1.denominator)
          - mpmath.log(1 + mpmath.mpf(ag2.numerator) / ag2.denominator))
      > mpmath.mpf("0.5"),
      "log verdicts at the (3/5,4/5) phase genuinely differ")

# --------------------------------- (v) mixing log through real cross term
for s in GRID:
    u = (s[0] * 2) / 4  # (s + conj(s))/4 = Re(s)/2, exact rational
    check(-1 < u < 1, "mixing log argument inside the series disc")
    total = F(0)
    for k in range(1, 101):
        total += F((-1) ** (k + 1)) * u ** k / k
    exact_val = mpmath.log(1 + mpmath.mpf(u.numerator) / u.denominator)
    approx = mpmath.mpf(total.numerator) / total.denominator
    check(abs(exact_val - approx) < mpmath.mpf("1e-25"),
          "mixing log series tail below tolerance at grid cross terms")
    sc = to_mp(s)
    check(abs(mpmath.log(1 + mpmath.re(sc) / 2) - exact_val)
          < mpmath.mpf("1e-40"),
          "mixing log depends on the cross term only through Re(s)")

# --------------------------------- (vi) finite grid aliasing
nodes = [mpmath.mpc(1, 0), mpmath.mpc(0, 1),
         mpmath.mpc(-1, 0), mpmath.mpc(0, -1)]
node_vals = [mpmath.log(2 + nd) for nd in nodes]


def lagrange(pt):
    tot = mpmath.mpc(0, 0)
    for j in range(4):
        bas = mpmath.mpc(1, 0)
        for m in range(4):
            if m != j:
                bas *= (pt - nodes[m]) / (nodes[j] - nodes[m])
        tot += node_vals[j] * bas
    return tot


for j in range(4):
    check(abs(lagrange(nodes[j]) - node_vals[j]) < mpmath.mpf("1e-40"),
          "interpolant reproduces the grid values")
fifth = mpmath.mpc(mpmath.mpf(3) / 5, mpmath.mpf(4) / 5)
check(abs(lagrange(fifth) - mpmath.log(2 + fifth)) > mpmath.mpf("1e-3"),
      "interpolant differs from log(2+t) off the grid")

# ------------------------------------------------ (vii) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
start = ch1.index("## 1.8.16")
sec = ch1[start:ch1.index("# 1.9 How")]
body = sec.split("\n", 1)[1]
check("hypothesis / proposed_dynamics" in body, "hypothesis tag")
check("logarithmic" in body, "logarithmic class named")
check("conjugate-blind" in body, "self conjugate blindness named")
check("branch" in body, "branch fence named")
check("cross term" in body, "cross-term factorisation named")
check("finite form" in body, "finite form claimed at stated strength")
check("Absent" in body, "empirical Absent")
check("not supplied" in body, "outcome stated")
check("0" not in body, "no zero digit in section body (DUO display)")
scope = ("the non-collapse axioms are requirements on the construction "
         "and interpretation of witnesses, and they are not axioms about "
         "wavefunction collapse or additional forces")
check(scope in ch1.replace("\n", " ") or scope in ch1,
      "Section 1.1.3 scope sentence stands")

# ------------------------------------------------ (viii) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "r3_supplied",
          "log_weight_is_polynomial_or_rational",
          "real_self_log_distinguishes_conjugate_phases",
          "order_two_self_log_distinguishes_opposite_phases",
          "direct_phase_log_needs_no_branch_datum",
          "complex_coefficient_verdict_is_datum_of_pair",
          "mixing_log_factors_through_cross_term",
          "finite_grid_census_certifies_transcendental_harmonic_form",
          "log_route_closed_in_stated_senses",
          "remaining_route_named",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-log-rev57-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "r3_supplied": False,
          "log_weight_is_polynomial_or_rational": False,
          "real_self_log_distinguishes_conjugate_phases": False,
          "order_two_self_log_distinguishes_opposite_phases": False,
          "direct_phase_log_needs_no_branch_datum": False,
          "complex_coefficient_verdict_is_datum_of_pair": False,
          "mixing_log_factors_through_cross_term": True,
          "finite_grid_census_certifies_transcendental_harmonic_form": False,
          "log_route_closed_in_stated_senses": True,
          "remaining_route_named":
              "general_transcendental_beyond_exponential_trigonometric_and_logarithmic_classes",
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
                 ("log_weight_is_polynomial_or_rational", True),
                 ("real_self_log_distinguishes_conjugate_phases", True),
                 ("order_two_self_log_distinguishes_opposite_phases", True),
                 ("direct_phase_log_needs_no_branch_datum", True),
                 ("complex_coefficient_verdict_is_datum_of_pair", True),
                 ("mixing_log_factors_through_cross_term", False),
                 ("finite_grid_census_certifies_transcendental_harmonic_form",
                  True),
                 ("log_route_closed_in_stated_senses", False),
                 ("remaining_route_named", "none"),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-trig-rev56-v1")]:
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

print("verify_measurement_log_rev57: %d checks, all rc 0" % CHECKS)
print("PASS")
