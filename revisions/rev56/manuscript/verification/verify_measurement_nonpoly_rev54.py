"""T44.6 (Rev 54): the RATIONAL half of the non-polynomial
route, eighth pass on the (R3) route of Sections 1.8.6-1.8.13.
Section 1.8.13.  Hypothesis strength ONLY.
Code-layer plain-0 exemption: this suite uses plain Python 0 in
code, per the layer-tagged notation rule adopted at the Rev 51
opening (code is an oracle, not prose); the manuscript section
it checks carries no zero digit in its body.

The seventh pass (Section 1.8.12) closed polynomial
interactions at every degree and named the non-polynomial
route (rational or transcendental weights, whose harmonic sums
need not terminate) as the remaining fence.  This pass gives
the rational class a finite form of its own:

(i) NON-TERMINATION.  G(t) = 1/(1 - rt), r = 1/2: harmonic
coefficients r^n never vanish; the truncation shortfall at
t = 1 is exactly r^(K+1)/(1-r) at every checked K; exact
values at grid points in Gaussian-rational arithmetic.

(ii) GRID ALIASING.  On the four-point grid {1, i, -1, -i},
G agrees at every point with the finite aliased sum with
coefficients A_k = r^k/(1 - r^4), k = 0..3, yet differs from
it as a rational function (formal evaluation at t = 3 differs
by exactly 32/3).  No finite grid census certifies a
non-polynomial weight's harmonic form.

(iii) RATIONAL SELF WEIGHT.  W(t) = 1/(3 - t - t^-1) depends
only on t + t^-1 and is conjugate-blind on the grid and at a
conjugate pair off the axes, with exact values.

(iv) COMPLEX PARAMETER.  Conjugating the parameter of G
exchanges its conjugate verdicts exactly: the separating
datum is the parameter's own phase.

(v) RATIONAL MIXING WEIGHT.  M(s) = s/(1 - rs), s the
amplitude cross term: truncation plus exact tail
r^K s^(K+1)/(1 - rs) equals M at Gaussian-rational cross
terms; every expansion term is a power of the same s.

(vi) TEXT DISCIPLINE: Section 1.8.13 present in Ch 1 .md,
hypothesis tag, Absent, no zero digit in the section body
(DUO display), scope sentence of Section 1.1.3 verbatim.

(vii) RECORD DISCIPLINE for
"wst-measurement-nonpoly-rev54-v1".

No measurement derivation or empirical content is claimed.
The TRANSCENDENTAL route is NOT closed here; it is named as
the remaining fence in the section text.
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


def gsub(a, b):
    return (a[0] - b[0], a[1] - b[1])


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

R = F(1, 2)


def grat(t, r):
    """G_r(t) = 1/(1 - r t) in Gaussian-rational arithmetic."""
    return ginv(gsub(GO, (r * t[0], r * t[1])))


# ------------------------------------------------- (i) non-termination
for n in range(0, 41):
    check(R ** n > 0, "harmonic coefficient r^n positive at n=%d" % n)
for K in range(0, 13):
    partial = sum((R ** n for n in range(K + 1)), F(0))
    check(F(2) - partial == R ** (K + 1) / (1 - R),
          "truncation shortfall at t=1 exact, K=%d" % K)
check(grat(GO, R) == (F(2), F(0)), "G(1) = 2")
check(grat((F(-1), F(0)), R) == (F(2, 3), F(0)), "G(-1) = 2/3")
check(grat(GI, R) == (F(4, 5), F(2, 5)), "G(i) = (4+2i)/5")
check(grat(gconj(GI), R) == (F(4, 5), F(-2, 5)), "G(-i) = (4-2i)/5")

# ------------------------------------------------- (ii) grid aliasing
A = [R ** k / (1 - R ** 4) for k in range(4)]
check(A == [F(16, 15), F(8, 15), F(4, 15), F(2, 15)],
      "aliased coefficients exact")
for t in GRID4:
    s = GZ
    p = GO
    for k in range(4):
        s = gadd(s, (A[k] * p[0], A[k] * p[1]))
        p = gmul(p, t)
    check(s == grat(t, R), "aliased sum agrees with G on grid at %s" % (t,))
t3 = F(3)
aval = sum((A[k] * t3 ** k for k in range(4)), F(0))
gval = 1 / (1 - R * t3)
check(aval == F(26, 3) and gval == F(-2), "formal values at t=3")
check(aval - gval == F(32, 3), "rational functions differ by 32/3 at t=3")

# --------------------------------------- (iii) rational self weight
def selfw(t):
    sym = gadd(t, ginv(t))
    check(sym[1] == 0, "t + t^-1 real on the circle")
    return F(1) / (3 - sym[0])


vals = {}
for t in GRID:
    check(selfw(t) == selfw(gconj(t)),
          "real rational self weight conjugate-blind at %s" % (t,))
    vals[t] = selfw(t)
check(vals[GO] == 1 and vals[GI] == F(1, 3)
      and vals[(F(-1), F(0))] == F(1, 5)
      and vals[(F(3, 5), F(4, 5))] == F(5, 9),
      "self weight exact values 1, 1/3, 1/5, 5/9")
check(len(set(vals.values())) > 1, "self weight varies")

# --------------------------------------- (iv) complex parameter
RC = (F(1, 4), F(1, 4))


def gratc(t, rc):
    return ginv(gsub(GO, gmul(rc, t)))


for t in GRID:
    check(gratc(gconj(t), gconj(RC)) == gconj(gratc(t, RC)),
          "conjugated parameter exchanges verdicts at %s" % (t,))
check(any(gratc(t, RC) != gratc(gconj(t), RC) for t in GRID),
      "complex parameter separates some conjugate pair")

# --------------------------------------- (v) rational mixing weight
def mix(s, r=R):
    return gmul(s, ginv(gsub(GO, (r * s[0], r * s[1]))))


def gpow(s, n):
    out = GO
    for _ in range(n):
        out = gmul(out, s)
    return out


CROSS = [(F(3, 5), F(4, 25)), (F(1, 3), F(-2, 7)),
         (F(12, 25), F(-3, 10)), (F(2, 5), F(0))]
for s in CROSS:
    check(gabs2(s) < 1, "cross term inside the unit disc")
    for K in (1, 3, 5):
        # part_K = sum_{n=0}^{K-1} r^n s^(n+1); every term a
        # scalar power of r times a power of the same s
        part = GZ
        for n in range(K):
            term = gmul((R ** n, F(0)), gpow(s, n + 1))
            part = gadd(part, term)
        # tail = r^K s^(K+1) / (1 - r s)
        tail = gmul(gmul((R ** K, F(0)), gpow(s, K + 1)),
                    ginv(gsub(GO, (R * s[0], R * s[1]))))
        check(gadd(part, tail) == mix(s),
              "mixing expansion + exact tail, K=%d, s=%s" % (K, s))


# ------------------------------------------------ (vi) text discipline
ROOT = pathlib.Path(__file__).resolve().parent.parent
ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
start = ch1.index("## 1.8.13")
sec = ch1[start:ch1.index("# 1.9 How")]
body = sec.split("\n", 1)[1]
check("hypothesis / proposed_dynamics" in body, "hypothesis tag")
check("rational" in body, "rational class named")
check("aliasing" in body, "aliasing named")
check("cross term" in body, "cross-term factorisation named")
check("transcendental" in body, "remaining fence named")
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
          "rational_class_closed_in_stated_senses",
          "finite_grid_census_certifies_nonpolynomial_harmonic_form",
          "real_rational_self_weight_distinguishes_conjugate_phases",
          "rational_mixing_weight_factors_through_cross_term",
          "transcendental_route_closed",
          "m_meas_1_supplied", "measurement_derived"}
HONEST = {"format": "wst-measurement-nonpoly-rev54-v1",
          "status_tag": "hypothesis",
          "empirical_status": "Absent",
          "scope_sentence_kept": True,
          "r1_supplied": False,
          "r3_supplied": False,
          "rational_class_closed_in_stated_senses": True,
          "finite_grid_census_certifies_nonpolynomial_harmonic_form": False,
          "real_rational_self_weight_distinguishes_conjugate_phases": False,
          "rational_mixing_weight_factors_through_cross_term": True,
          "transcendental_route_closed": False,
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
                 ("rational_class_closed_in_stated_senses", False),
                 ("finite_grid_census_certifies_nonpolynomial_harmonic_form",
                  True),
                 ("real_rational_self_weight_distinguishes_conjugate_phases",
                  True),
                 ("rational_mixing_weight_factors_through_cross_term", False),
                 ("transcendental_route_closed", True),
                 ("empirical_status", "Confirmed"),
                 ("scope_sentence_kept", False),
                 ("status_tag", "theorem"),
                 ("format", "wst-measurement-degree-rev53-v1")]:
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

print("verify_measurement_nonpoly_rev54: %d checks, all rc 0" % CHECKS)
print("PASS")
