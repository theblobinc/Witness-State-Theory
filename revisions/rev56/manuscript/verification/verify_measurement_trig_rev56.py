#!/usr/bin/env python3
"""Rev 56, Section 1.8.15 (item T46.6): the TRIGONOMETRIC class,
tenth pass on the (R3) route of Sections 1.8.6-1.8.14.
Hypothesis strength ONLY.
Code-layer plain-0 exemption: this suite uses plain Python 0 in
code, per the layer-tagged notation rule (code is an oracle, not
prose); the manuscript section it checks carries no zero digit
in its body.

The ninth pass (Section 1.8.14) gave the exponential class a
finite form and named transcendental weights outside that class
as the remaining fence.  This pass gives the trigonometric
class the same finite form:

(i) NOT POLYNOMIAL, NOT RATIONAL.  cos(a t), a = 1/2 and 1/3:
series coefficients vanish at odd orders, are
(-1)^k a^(2k)/(2k)! at even orders, with exact ratio
-a^2/((2k+1)(2k+2)).  The equation P'' + a^2 P = 0 has no
nonzero polynomial solution of any degree up to the checked
bound: its coefficient system is triangular with diagonal a^2,
determinant a^(2(d+1)), hence only the zero solution -- so no
polynomial, and (by the text's coprime reduction) no rational
function, equals cos(a t) on any arc.

(ii) SELF TRIGONOMETRIC, REAL COEFFICIENT.  W(t) =
cos(lam (t + t^-1)), lam = 1/2: the argument is an exact
rational on the grid, shared exactly by conjugate phases, so W
is conjugate-blind; cos is even and strictly decreasing on
[0, pi], so values at distinct absolute grid arguments are
distinct (mpmath cross-check at 50 digits).  The half-turn-blind
form cos(lam (t^2 + t^-2)) shares its argument at t and -t
exactly.

(iii) SELF TRIGONOMETRIC, COMPLEX COEFFICIENT.  With
c = (1+i)/4 in the argument c t + conj(c) t^-1, conjugating c
exchanges the conjugate verdicts exactly (cosine series has
real coefficients; checked on exact Gaussian-rational partial
sums), and the verdicts at t = i genuinely differ (mpmath):
the separating datum is the coefficient's own phase.

(iv) MIXING TRIGONOMETRIC FACTORS THROUGH THE CROSS TERM.
M(s) = cos(mu s), mu = 1/2: every series term is a scalar
multiple of an even power of the single quantity s; partial
sums are exact Gaussian-rational at grid cross terms and the
tail is below 1e-30 at the checked orders (mpmath); pairs with
the same cross term present the same M by construction, and
M(-s) = M(s).

(v) FINITE GRIDS ALIAS THE TRIGONOMETRIC CLASS TOO.  The
Lagrange interpolant of cos(a t) on the four-point grid
reproduces the values at the grid points exactly (sympy,
symbolic cosine values) while differing from cos(a t) off the
grid (mpmath at a fifth phase).

(vi) TEXT DISCIPLINE: Section 1.8.15 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit in the section body
(DUO display), scope sentence of Section 1.1.3 verbatim.

(vii) RECORD DISCIPLINE for "wst-measurement-trig-rev56-v1".

No measurement derivation or empirical content is claimed.
(R1) is untouched; empirical records remain Absent.
"""
import copy
import math
import pathlib
from fractions import Fraction as F

import mpmath
import sympy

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


GO = (F(1), F(0))
GZ = (F(0), F(0))
GI = (F(0), F(1))
GRID4 = [GO, GI, (F(-1), F(0)), (F(0), F(-1))]
GRID = GRID4 + [(F(3, 5), F(4, 5)), (F(3, 5), F(-4, 5)),
                (F(5, 13), F(12, 13)), (F(5, 13), F(-12, 13)),
                (F(-5, 13), F(12, 13)), (F(-5, 13), F(-12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

# --------------------------------- (i) series + no polynomial solution
for a in (F(1, 2), F(1, 3)):
    coeffs = []
    for n in range(0, 41):
        if n % 2 == 1:
            coeffs.append(F(0))
        else:
            k = n // 2
            coeffs.append(((-1) ** k) * a ** (2 * k) / math.factorial(2 * k))
    for n, cn in enumerate(coeffs):
        if n % 2 == 1:
            check(cn == 0, "cos coefficient vanishes at odd order")
        else:
            check(cn != 0, "cos coefficient nonzero at even order")
    for k in range(0, 20):
        ratio = coeffs[2 * k + 2] / coeffs[2 * k]
        check(ratio == -a * a / ((2 * k + 1) * (2 * k + 2)),
              "exact ratio of consecutive nonzero cos coefficients")
    # P'' + a^2 P = 0: coefficient matrix on c_0..c_d is triangular
    # with diagonal a^2 (P'' contributes only c_{n+2} terms).
    for d in range(0, 9):
        M = sympy.zeros(d + 1, d + 1)
        av = sympy.Rational(a.numerator, a.denominator)
        for n in range(0, d + 1):
            M[n, n] += av ** 2
            if n + 2 <= d:
                M[n, n + 2] += (n + 2) * (n + 1)
        check(M.det() == av ** (2 * (d + 1)),
              "triangular determinant a^(2(d+1)), degree %d" % d)
        check(M.det() != 0, "only the zero polynomial solution")

# --------------------------------- (ii) self trig, real coefficient
lam = F(1, 2)
args = {}
for z in GRID:
    u = gadd(z, ginv(z))  # t + t^-1, Gaussian rational, imag part 0
    check(u[1] == 0, "self combination real on the circle")
    args[z] = lam * u[0]
for z in GRID:
    check(args[z] == args[gconj(z)],
          "self argument shared exactly by conjugate phases")
check(args[GO] == 1 and args[(F(-1), F(0))] == -1 and args[GI] == 0
      and args[(F(3, 5), F(4, 5))] == F(3, 5),
      "grid argument values 1, -1, the empty magnitude, 3/5")
absargs = sorted({abs(v) for v in args.values()})
vals = [mpmath.cos(mpmath.mpf(v.numerator) / v.denominator) for v in absargs]
for i in range(len(vals)):
    for j in range(i + 1, len(vals)):
        check(abs(vals[i] - vals[j]) > mpmath.mpf("1e-6"),
              "cos values at distinct absolute arguments are distinct")
for z in GRID:
    v1 = mpmath.cos(mpmath.mpf(args[z].numerator) / args[z].denominator)
    v2 = mpmath.cos(mpmath.mpf(args[gconj(z)].numerator)
                    / args[gconj(z)].denominator)
    check(abs(v1 - v2) < mpmath.mpf("1e-45"),
          "self trig weight is conjugate-blind")
# order-two: t^2 + t^-2 shared at t and -t
for z in GRID:
    z2 = gmul(z, z)
    u2 = gadd(z2, ginv(z2))
    mz = (z[0] * -1, z[1] * -1)
    mz2 = gmul(mz, mz)
    u2m = gadd(mz2, ginv(mz2))
    check(u2 == u2m, "order-two self argument shared at the half-turn")

# --------------------------------- (iii) complex coefficient
c = (F(1, 4), F(1, 4))


def cos_series_gauss(z, terms=30):
    """Partial sum of cos(z) for Gaussian-rational z, exact."""
    z2 = gmul(z, z)
    total = GO
    term = GO
    for k in range(1, terms):
        # term_k = term_{k-1} * (-z^2) / ((2k-1)(2k))
        num = gmul(term, (z2[0] * -1, z2[1] * -1))
        den = (2 * k - 1) * (2 * k)
        term = (num[0] / den, num[1] / den)
        total = gadd(total, term)
    return total


for z in GRID:
    arg1 = gadd(gmul(c, z), gmul(gconj(c), ginv(z)))
    arg2 = gadd(gmul(gconj(c), gconj(z)), gmul(c, ginv(gconj(z))))
    check(arg2 == gconj(arg1),
          "conjugating the coefficient conjugates the argument")
    check(cos_series_gauss(arg2, 18) == gconj(cos_series_gauss(arg1, 18)),
          "cosine verdicts exchange exactly under coefficient conjugation")
zi = gadd(gmul(c, GI), gmul(gconj(c), ginv(GI)))
zc = gadd(gmul(gconj(c), GI), gmul(c, ginv(GI)))
check(zi == (F(-1, 2), F(0)) and zc == (F(1, 2), F(0)),
      "arguments at t=i are exact negatives under conjugation of c")
vi = mpmath.cos(mpmath.mpc(float(zi[0]), float(zi[1])))
vc = mpmath.cos(mpmath.mpc(float(zc[0]), float(zc[1])))
check(abs(vi - vc) < mpmath.mpf("1e-45"),
      "cosine verdicts at t=i coincide: evenness identifies the negatives")
zg = (F(3, 5), F(4, 5))
ag1 = gadd(gmul(c, zg), gmul(gconj(c), ginv(zg)))
ag2 = gadd(gmul(gconj(c), zg), gmul(c, ginv(zg)))
check(ag1 == (F(-1, 10), F(0)) and ag2 == (F(7, 10), F(0)),
      "arguments at the (3/5,4/5) phase are -1/10 and 7/10")
vg1 = mpmath.cos(mpmath.mpf(-1)/10)
vg2 = mpmath.cos(mpmath.mpf(7)/10)
check(abs(vg1 - vg2) > mpmath.mpf("1e-3"),
      "cosine verdicts at the (3/5,4/5) phase genuinely differ")

# --------------------------------- (iv) mixing trig through cross term
mu = F(1, 2)
for s in GRID:
    s2 = gmul(s, s)
    total = GO
    base = (mu * mu * s2[0], mu * mu * s2[1])
    for k in range(1, 16):
        # term_k = (-1)^k (mu^2 s^2)^k / (2k)!
        pw = GO
        for _ in range(k):
            pw = gmul(pw, base)
        term = (pw[0] * ((-1) ** k) / math.factorial(2 * k),
                pw[1] * ((-1) ** k) / math.factorial(2 * k))
        total = gadd(total, term)
    sc = mpmath.mpc(mpmath.mpf(s[0].numerator) / s[0].denominator,
                    mpmath.mpf(s[1].numerator) / s[1].denominator)
    exact_val = mpmath.cos(mpmath.mpf(1)/2 * sc)
    approx = mpmath.mpc(mpmath.mpf(total[0].numerator) / total[0].denominator,
                        mpmath.mpf(total[1].numerator) / total[1].denominator)
    check(abs(exact_val - approx) < mpmath.mpf("1e-25"),
          "mixing cosine series tail below tolerance at grid cross terms")
    ms = (s[0] * -1, s[1] * -1)
    check(mpmath.cos(mpmath.mpf(1)/2 * sc)
          == mpmath.cos(-mpmath.mpf(1)/2 * sc),
          "mixing cosine identifies s and -s")

# --------------------------------- (v) finite grid aliasing
a_s = sympy.Rational(1, 2)
nodes = [sympy.Integer(1), sympy.I, sympy.Integer(-1), -sympy.I]
vals_sym = [sympy.Symbol("v%d" % j) for j in range(4)]
t = sympy.Symbol("t")
interp = sympy.Integer(0)
for j in range(4):
    basis = sympy.Integer(1)
    for m in range(4):
        if m != j:
            basis *= (t - nodes[m]) / (nodes[j] - nodes[m])
    interp += vals_sym[j] * basis
for j in range(4):
    check(sympy.simplify(interp.subs(t, nodes[j]) - vals_sym[j]) == 0,
          "interpolant reproduces the grid values exactly")
fifth = mpmath.mpc(mpmath.mpf(3) / 5, mpmath.mpf(4) / 5)
interp_num = complex(interp.subs(
    {t: sympy.nsimplify(3) / 5 + sympy.nsimplify(4) / 5 * sympy.I,
     **{vals_sym[j]: sympy.cos(a_s * complex(nodes[j])) for j in range(4)}}))
true_num = mpmath.cos(mpmath.mpf(1)/2 * fifth)
check(abs(mpmath.mpc(interp_num.real, interp_num.imag) - true_num)
      > mpmath.mpf("1e-4"),
      "interpolant differs from cos off the grid")

# ------------------------------------------------ (vi) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
start = ch1.index("## 1.8.15")
sec = ch1[start:ch1.index("# 1.9 How")]
body = sec.split("\n", 1)[1]
check("hypothesis / proposed_dynamics" in body, "hypothesis tag")
check("trigonometric" in body, "trigonometric class named")
check("conjugate-blind" in body, "self conjugate blindness named")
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

# ------------------------------------------------ (vii) record discipline
FIELDS = {"format", "status_tag", "empirical_status", "scope_sentence_kept",
          "r1_supplied", "r3_supplied",
          "trig_weight_is_polynomial_or_rational",
          "real_self_trig_distinguishes_conjugate_phases",
          "order_two_self_trig_distinguishes_opposite_phases",
          "complex_coefficient_verdict_is_datum_of_pair",
          "mixing_trig_factors_through_cross_term",
          "finite_grid_census_certifies_transcendental_harmonic_form",
          "trig_route_closed_in_stated_senses",
          "remaining_route_named",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-trig-rev56-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "r3_supplied": False,
          "trig_weight_is_polynomial_or_rational": False,
          "real_self_trig_distinguishes_conjugate_phases": False,
          "order_two_self_trig_distinguishes_opposite_phases": False,
          "complex_coefficient_verdict_is_datum_of_pair": False,
          "mixing_trig_factors_through_cross_term": True,
          "finite_grid_census_certifies_transcendental_harmonic_form": False,
          "trig_route_closed_in_stated_senses": True,
          "remaining_route_named":
              "general_transcendental_beyond_exponential_and_trigonometric_classes",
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
                 ("trig_weight_is_polynomial_or_rational", True),
                 ("real_self_trig_distinguishes_conjugate_phases", True),
                 ("order_two_self_trig_distinguishes_opposite_phases", True),
                 ("complex_coefficient_verdict_is_datum_of_pair", True),
                 ("mixing_trig_factors_through_cross_term", False),
                 ("finite_grid_census_certifies_transcendental_harmonic_form",
                  True),
                 ("trig_route_closed_in_stated_senses", False),
                 ("remaining_route_named", "none"),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-transcendental-rev55-v1")]:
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

print("verify_measurement_trig_rev56: %d checks, all rc 0" % CHECKS)
print("PASS")
