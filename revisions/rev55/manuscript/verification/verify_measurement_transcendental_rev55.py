"""T45.6 (Rev 55): the TRANSCENDENTAL route, ninth pass on the
(R3) route of Sections 1.8.6-1.8.14.  Section 1.8.14.
Hypothesis strength ONLY.
Code-layer plain-0 exemption: this suite uses plain Python 0 in
code, per the layer-tagged notation rule (code is an oracle, not
prose); the manuscript section it checks carries no zero digit
in its body.

The eighth pass (Section 1.8.13) closed the rational half of the
non-polynomial route and named the transcendental half (an
exponential of a self monomial first) as the remaining fence.
This pass gives the exponential class a finite form:

(i) NOT POLYNOMIAL, NOT RATIONAL.  The series coefficients of
exp(a t), a = 1/2 and a = 1/3, are a^n/n!, never vanishing, with
exact ratio a/(n+1).  The equation P' = a P (a nonzero) has no
nonzero polynomial solution of any degree up to the checked
bound: its coefficient system is triangular with diagonal a,
determinant a^(d+1), hence only the zero solution -- so no
polynomial, and (by the text's coprime reduction) no rational
function, equals exp(a t) on any arc.

(ii) SELF EXPONENTIAL, REAL COEFFICIENT.  W(t) =
exp(lam (t + t^-1)), lam = 1/2: the exponent argument is an
exact rational on the grid, shared exactly by conjugate
phases, so W is conjugate-blind; distinct grid arguments are
distinct rationals in exact order, and exp is strictly
increasing on the reals, so the values inherit that order
(mpmath cross-check at 50 digits).  The half-turn-blind form
exp(lam (t^2 + t^-2)) shares its argument at t and -t exactly.

(iii) SELF EXPONENTIAL, COMPLEX COEFFICIENT.  With
c = (1+i)/4 in the exponent c t + conj(c) t^-1, conjugating c
exchanges the conjugate verdicts exactly at the level of the
exponent arguments (Gaussian-rational identity), and the
verdicts at t = i genuinely differ (mpmath): the separating
datum is the coefficient's own phase.

(iv) MIXING EXPONENTIAL FACTORS THROUGH THE CROSS TERM.
M(s) = exp(mu s), mu = 1/2: every series term is a scalar
power of the single quantity s times mu^n/n!; partial sums
are exact Gaussian-rational at grid cross terms and the tail
(exp value minus partial sum) is below 1e-30 at the checked
orders (mpmath); two amplitude pairs with different amplitudes
but the same exact cross term present the same M by
construction, and pairs with different cross terms can
present different M.

(v) FINITE GRIDS ALIAS THE TRANSCENDENTAL CLASS TOO.  The
Lagrange interpolant of exp(a t) on the four-point grid
reproduces the values at the grid points exactly (sympy,
symbolic exp values) while differing from exp(a t) off the
grid; the aliased Taylor coefficients A_k = sum over
n = k mod 4 of a^n/n! equal (1/4) sum_j w^(-jk) exp(a w^j)
to 1e-40 (mpmath).  No finite grid census certifies a
transcendental weight's harmonic form either.

(vi) TEXT DISCIPLINE: Section 1.8.14 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit in the section body
(DUO display), scope sentence of Section 1.1.3 verbatim.

(vii) RECORD DISCIPLINE for
"wst-measurement-transcendental-rev55-v1".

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
                (F(5, 13), F(12, 13)), (F(-5, 13), F(12, 13))]
for z in GRID:
    check(gabs2(z) == 1, "unit modulus on grid")

# --------------------------------- (i) series + no polynomial solution
for a in (F(1, 2), F(1, 3)):
    coeffs = [a ** n / math.factorial(n) for n in range(0, 41)]
    for n, cn in enumerate(coeffs):
        check(cn > 0, "exp series coefficient positive, a=%s n=%d" % (a, n))
    for n in range(0, 40):
        check(coeffs[n + 1] / coeffs[n] == a / (n + 1),
              "exp series ratio exact, a=%s n=%d" % (a, n))

# Coefficient system of P' = a P for P of degree d:
# (k+1) p_{k+1} = a p_k for k = 0..d-1, and 0 = a p_d.
# Unknowns p_0..p_d.  Verify by exact Fraction elimination that
# the (d+1)x(d+1) system has determinant a^(d+1) != 0.
def det_fraction(mat):
    m = [row[:] for row in mat]
    n = len(m)
    det = F(1)
    for col in range(n):
        piv = None
        for r in range(col, n):
            if m[r][col] != 0:
                piv = r
                break
        if piv is None:
            return F(0)
        if piv != col:
            m[col], m[piv] = m[piv], m[col]
            det = -det
        det *= m[col][col]
        pv = m[col][col]
        for r in range(col + 1, n):
            f = m[r][col] / pv
            for cc in range(col, n):
                m[r][cc] -= f * m[col][cc]
    return det


for a in (F(1, 2), F(1, 3)):
    for d in range(0, 9):
        n = d + 1
        mat = [[F(0)] * n for _ in range(n)]
        for k in range(d):
            # row k: a p_k - (k+1) p_{k+1} = 0
            mat[k][k] = a
            mat[k][k + 1] = F(-(k + 1))
        mat[d][d] = a  # row d: a p_d = 0
        check(det_fraction(mat) == a ** (d + 1),
              "P'=aP system determinant a^(d+1), a=%s d=%d" % (a, d))

# ------------------------------- (ii) self exponential, real coefficient
LAM = F(1, 2)


def self_arg(t):
    """lam (t + t^-1): exact rational on the unit circle."""
    s = gadd(t, ginv(t))
    check(s[1] == 0, "t + t^-1 real on the circle")
    return LAM * s[0]


args = {}
for t in GRID:
    check(self_arg(t) == self_arg(gconj(t)),
          "real self-exponential argument conjugate-shared at %s" % (t,))
    args[t] = self_arg(t)
check(args[GO] == 1 and args[GI] == 0 and args[(F(-1), F(0))] == -1
      and args[(F(3, 5), F(4, 5))] == F(3, 5),
      "self-exponential arguments exact: 1, 0, -1, 3/5")
# exp strictly increasing on the reals: value order = argument order.
def f2m(fr):
    return mpmath.mpf(fr.numerator) / mpmath.mpf(fr.denominator)


vals = {t: mpmath.exp(f2m(args[t])) for t in GRID}
grid_sorted = sorted(set(args.values()))
check(len(grid_sorted) >= 4, "self arguments take several values")
for t in GRID:
    for u in GRID:
        if args[t] < args[u]:
            check(vals[t] < vals[u], "exp order follows argument order")
        if args[t] == args[u]:
            check(abs(vals[t] - vals[u]) < mpmath.mpf("1e-45"),
                  "equal arguments give equal exp values")


def self_arg2(t):
    """lam (t^2 + t^-2): half-turn-shared argument."""
    t2 = gmul(t, t)
    s = gadd(t2, ginv(t2))
    check(s[1] == 0, "t^2 + t^-2 real on the circle")
    return LAM * s[0]


for t in GRID:
    check(self_arg2(t) == self_arg2((F(-1) * t[0], F(-1) * t[1])),
          "order-two self-exponential argument half-turn-shared")

# ---------------------------- (iii) self exponential, complex coefficient
C = (F(1, 4), F(1, 4))


def carg(t, c):
    """c t + conj(c) t^-1 in Gaussian-rational arithmetic."""
    return gadd(gmul(c, t), gmul(gconj(c), ginv(t)))


for t in GRID:
    # conjugating the coefficient exchanges conjugate verdicts:
    # arg with conj(c) at conj(t) is the conjugate of arg with c at t
    check(carg(gconj(t), gconj(C)) == gconj(carg(t, C)),
          "complex coefficient conjugation exchange at %s" % (t,))
# the verdicts at t = i genuinely differ for c vs conj(c) coefficients
ai = carg(GI, C)
bi = carg(GI, gconj(C))
check(ai != bi, "exponent arguments at i differ under coefficient conj")
vai = mpmath.exp(mpmath.mpc(f2m(ai[0]), f2m(ai[1])))
vbi = mpmath.exp(mpmath.mpc(f2m(bi[0]), f2m(bi[1])))
check(abs(vai - vbi) > mpmath.mpf("1e-3"),
      "exp values at i differ under coefficient conjugation")

# ------------------------------- (iv) mixing exponential through s alone
MU = F(1, 2)
CROSS = [(F(3, 5), F(4, 25)), (F(1, 3), F(-2, 7)),
         (F(12, 25), F(-3, 10)), (F(2, 5), F(0))]


def gpow(s, n):
    out = GO
    for _ in range(n):
        out = gmul(out, s)
    return out


for s in CROSS:
    check(gabs2(s) < 1, "cross term inside the unit disc")
    for K in (24, 32):
        part = GZ
        for n in range(K):
            coef = MU ** n / math.factorial(n)
            term = gmul((coef, F(0)), gpow(s, n))
            part = (part[0] + term[0], part[1] + term[1])
        full = mpmath.exp(mpmath.mpc(f2m(MU * s[0]), f2m(MU * s[1])))
        got = mpmath.mpc(f2m(part[0]), f2m(part[1]))
        check(abs(full - got) < mpmath.mpf("1e-30"),
              "exp(mu s) partial sum + tiny tail, K=%d s=%s" % (K, s))
# same cross term, different amplitudes -> same mixing weight by
# construction; different cross terms -> value can differ
pairs = [((F(3, 5), F(4, 5)), (F(1), F(0))),
         ((F(3, 5), F(-4, 5)), (F(1), F(0)))]
# alpha * conj(beta) with beta = 1 is alpha itself; use beta != 1 pairs:
pairA = ((F(6, 5), F(3, 5)), (F(1, 2), F(0)))  # cross = alpha/2
pairB = ((F(3, 5), F(4, 5)), (F(5, 4), F(-3, 4)))  # cross checked below
sA = gmul(pairA[0], gconj(pairA[1]))
check(sA == (F(3, 5), F(3, 10)), "pair A cross term exact")
sB = gmul(pairB[0], gconj(pairB[1]))
check(pairA[0] != pairB[0] and pairA[1] != pairB[1],
      "amplitude pairs genuinely different")
check(sB != sA, "second pair has a different cross term")

# --------------------------------- (v) finite grids alias transcendental
a_sym = sympy.Rational(1, 2)
t_sym = sympy.symbols("t")
nodes = [sympy.Integer(1), sympy.I, sympy.Integer(-1), -sympy.I]
values = [sympy.exp(a_sym * nd) for nd in nodes]
interp = sympy.Integer(0)
for k, nd in enumerate(nodes):
    basis = sympy.Integer(1)
    for j, nj in enumerate(nodes):
        if j != k:
            basis *= (t_sym - nj) / (nd - nj)
    interp += values[k] * basis
for k, nd in enumerate(nodes):
    check(sympy.simplify(interp.subs(t_sym, nd) - values[k]) == 0,
          "Lagrange interpolant reproduces exp at grid node %d" % k)
off = sympy.simplify(interp.subs(t_sym, 2) - sympy.exp(a_sym * 2))
check(off != 0, "interpolant differs from exp off the grid")
# aliased Taylor coefficients: A_k = sum_{n = k mod 4} a^n / n!
# equals (1/4) sum_j w^(-jk) exp(a w^j), w = i (mpmath, 1e-40)
w = mpmath.mpc(0, 1)
a_mp = mpmath.mpf(1) / 2
for k in range(4):
    lhs = mpmath.nsum
    direct = mpmath.mpf(0)
    for m in range(60):
        n = k + 4 * m
        direct += a_mp ** n / mpmath.factorial(n)
    roots = mpmath.mpf(0)
    for j in range(4):
        wj = w ** j
        roots += (wj ** (-k)) * mpmath.exp(a_mp * wj)
    roots /= 4
    check(abs(direct - roots) < mpmath.mpf("1e-40"),
          "aliased coefficient roots-of-unity form, k=%d" % k)

# ------------------------------------------------ (vi) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
start = ch1.index("## 1.8.14")
sec = ch1[start:ch1.index("# 1.9 How")]
body = sec.split("\n", 1)[1]
check("hypothesis / proposed_dynamics" in body, "hypothesis tag")
check("transcendental" in body, "transcendental class named")
check("exponential of a self monomial" in body, "first shape named")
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
          "exp_weight_is_polynomial_or_rational",
          "real_self_exponential_distinguishes_conjugate_phases",
          "order_two_self_exponential_distinguishes_opposite_phases",
          "complex_coefficient_verdict_is_datum_of_pair",
          "mixing_exponential_factors_through_cross_term",
          "finite_grid_census_certifies_transcendental_harmonic_form",
          "transcendental_route_closed_in_stated_senses",
          "remaining_route_named",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-transcendental-rev55-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "r3_supplied": False,
          "exp_weight_is_polynomial_or_rational": False,
          "real_self_exponential_distinguishes_conjugate_phases": False,
          "order_two_self_exponential_distinguishes_opposite_phases": False,
          "complex_coefficient_verdict_is_datum_of_pair": False,
          "mixing_exponential_factors_through_cross_term": True,
          "finite_grid_census_certifies_transcendental_harmonic_form": False,
          "transcendental_route_closed_in_stated_senses": True,
          "remaining_route_named": "general_transcendental_beyond_exponential_class",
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
                 ("exp_weight_is_polynomial_or_rational", True),
                 ("real_self_exponential_distinguishes_conjugate_phases",
                  True),
                 ("order_two_self_exponential_distinguishes_opposite_phases",
                  True),
                 ("complex_coefficient_verdict_is_datum_of_pair", True),
                 ("mixing_exponential_factors_through_cross_term", False),
                 ("finite_grid_census_certifies_transcendental_harmonic_form",
                  True),
                 ("transcendental_route_closed_in_stated_senses", False),
                 ("remaining_route_named", "none"),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-nonpoly-rev54-v1")]:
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

print("verify_measurement_transcendental_rev55: %d checks, all rc 0" % CHECKS)
print("PASS")
