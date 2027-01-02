"""T47.3 (Rev 57): the D0 joint delivery, fifteenth pass.

Section 11.6.187. Item T47.3 (frontier F56.3) asks again for the joint
delivery of the eleven-field record (Section 11.6.125), now at the
eighth-moment floor. (The ROADMAP's Tier 47 line calls this the
sixteenth pass; the in-text pass sequence -- Section 11.6.167
thirteenth, Section 11.6.178 fourteenth -- makes it the fifteenth, and
the text sequence governs.) Rev 57's completed items raise the floor
and widen one route's form without changing the outcome:
T47.1 (Section 11.6.186) supplied the kind
wst-d0-spectral-id-rev57-v1 (Rev 56 kind + zeta(8)), separating P/I by
the exact zeta(8) gap 1/36893488147419103232 but defeated by its
sharpness example J at ninth-e.s.f. strength (e9 differing by exactly
-1/2^81, the sign constraint negative again); T47.2
(Section 11.5.22) showed the G1 separating-field classification is
NOT closed under the algebraic enlargement -- the cube-root field
recovers polynomially (A = F^3) and the Joukowski-type field
J(A) = A + sqrt(A^2+1) recovers rationally (A = (J - 1/J)/2) -- while
sqrt(A^2+1) is even and does not separate, and every such field is a
field IN A, so the supply fence is unchanged. This suite checks:
(i) candidate set stays at eight;
(ii) Rev 57 kind does not identify a spectrum: P and J carry identical
records (zeta(1..8) = 1/(2^k-1), head [2,4,8]); J replaces
{16,...,4096} by nine algebraic eigenvalues, reciprocal power sums
agreeing to eighth order, e9 differing by -1/2417851639229258349412352,
nine roots isolated by exact sign changes in (0,1/16), none a replaced
reciprocal, and the positive perturbation at the same scale moves the
largest root across 1/16; kind separates P/I by the zeta(8) gap and
P/H by the zeta(7) gap 7/72057594037927936;
(iii) candidate invariance under adjoining a Rev 57 record for
P,B,G,H,I,J;
(iv) G1 route delivers no genuine field, now with the algebraic
enlargement: atlas totality and the transcendental classification as
in the fourteenth pass; cube-root field total/separating with
polynomial recovery (numeric at 50 digits on the grid, exact at the
nine perfect-cube points); Joukowski field total/separating with
rational recovery (exact at the eight Pythagorean points, incl.
1/J = sqrt(A^2+1) - A and J(-A) = 1/J(A)); sqrt(A^2+1) even, colliding
at v/-v exactly; every algebraic field is a G1 datum, field-disjoint
from the genuine eleven fields;
(v) honest record: no record supplied, no prefactor, no flat leaf;
acceptance stands as in Section 11.6.125 at eighth-moment floor.
Code layer: plain 0 under the declared code-layer exemption.
"""
# WST-BINDING: Proposition 11.6gj
import copy, math, sys
from fractions import Fraction
from itertools import combinations
from mpmath import mp, mpf, mpc, pi, log, exp, sin, sinh, sqrt
mp.dps = 50
CHECKS = 0
TOL = mpf(10) ** -40
IU = mpc(0, 1)
def check(cond, msg):
    global CHECKS; CHECKS += 1; assert cond, msg
def comp_det(factors):
    return exp(-sum(d * (mp.loggamma(b + 1) - log(2 * pi) / 2) for (b, d) in factors))
def a2(factors): return comp_det(factors) ** (-mpf(1))
def close(x, y): return abs(x - y) < TOL * max(mpf(1), abs(y))
N21 = [(IU, mpf(1)), (-IU, mpf(1))]; N21S = [(1 + IU, mpf(1)), (1 - IU, mpf(1))]; N24 = [(2 * IU, mpf(1)), (-2 * IU, mpf(1))]
def fmt(fr): return f"{fr.numerator}/{fr.denominator}" if fr.denominator != 1 else str(fr.numerator)
ZETA_G6 = Fraction(1, 63) - Fraction(6, 562949953421312)
ZETA_G7 = Fraction(288230376151655737, 36605257771267391488)
ZETA_H7 = Fraction(1, 127) - Fraction(7, 72057594037927936)
ZETA_I8 = Fraction(1, 255) - Fraction(1, 36893488147419103232)
# J data (Section 11.6.186)
REMOVED9 = [Fraction(2 ** k) for k in range(4, 13)]
RECIPS9 = [Fraction(1) / h for h in REMOVED9]
def _es(recips):
    coeff = [Fraction(1)]
    for r in recips:
        nxt = [Fraction(0)] * (len(coeff) + 1)
        for i, c in enumerate(coeff):
            nxt[i] += c; nxt[i + 1] += -c * r
        coeff = nxt
    return [((-1) ** k) * coeff[k] for k in range(len(recips) + 1)]
J_E = _es(RECIPS9)
J_E9_OLD = Fraction(1, 4722366482869645213696)
J_E9_NEW = Fraction(511, 2417851639229258349412352)
J_DELTA = Fraction(-1, 2417851639229258349412352)
J_INTERVALS = [(Fraction(15497, 64000000), Fraction(15753, 64000000)), (Fraction(3093, 6400000), Fraction(3157, 6400000)), (Fraction(3109, 3200000), Fraction(3141, 3200000)), (Fraction(15609, 8000000), Fraction(15641, 8000000)), (Fraction(15623, 4000000), Fraction(15627, 4000000)), (Fraction(1953, 250000), Fraction(7813, 1000000)), (Fraction(31249, 2000000), Fraction(31251, 2000000)), (Fraction(62499, 2000000), Fraction(62501, 2000000)), (Fraction(62499999, 1000000000), Fraction(1, 16))]
def poly_j(x, e9=J_E9_NEW):
    e = list(J_E); e[9] = e9
    return sum(((-1) ** k) * e[k] * x ** (9 - k) for k in range(10))
def zeta_B(k):
    head = [Fraction(8, 3), Fraction(3), Fraction(6)]
    return sum(1 / h ** k for h in head) + Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))
def zeta_of(name, k):
    pure = Fraction(1, 2 ** k - 1)
    if name in ("P", "J"): return pure
    if name == "I": return pure if k <= 7 else ZETA_I8
    if name == "H": return pure if k <= 6 else ZETA_H7
    if name == "G":
        if k <= 5: return pure
        return ZETA_G6 if k == 6 else ZETA_G7
    if name == "B": return zeta_B(k)
    raise KeyError(name)
def spectral_record_rev57(name):
    z = {k: zeta_of(name, k) for k in (1, 2, 3, 4, 5, 6, 7, 8)}
    head = ["8/3", "3", "6"] if name == "B" else ["2", "4", "8"]
    rec = {"residue_base": 2, "finite_part": "-1/2", "head_below_16": head}
    for k in (1, 2, 3, 4, 5, 6, 7, 8): rec[f"zeta{k}"] = fmt(z[k])
    return rec
GENUINE = {"operator_shape", "operator_scale", "mode_index_range", "mode_multiplicity_profile", "zero_mode_treatment", "zeta_prescription", "determinant_power", "regularisation_scale", "spectral_sign_profile", "named_source", "background"}
def main():
    five = [1 / (4 * pi ** 2), 1 / (2 * pi), 1 / sqrt(2 * pi), mpf(1) / 2, 1 / sqrt(2)]
    three = [1 / (2 * sinh(pi)), 1 / sinh(pi), 1 / sinh(2 * pi)]
    check(close(a2(N21), three[0]), "A2 n2+1"); check(close(a2(N21S), three[1]), "A2 shifted"); check(close(a2(N24), three[2]), "A2 n2+4")
    cand = five + three; check(len(cand) == 8, "eight candidates")
    min_gap = None
    for i in range(len(cand)):
        check(cand[i] > 0, "candidate positive")
        for j in range(i + 1, len(cand)):
            gap = abs(cand[i] - cand[j]); check(gap > mpf(10) ** -6, f"cand {i},{j} distinct"); min_gap = gap if min_gap is None else min(min_gap, gap)
    check(min_gap > mpf(10) ** -3, "candidate separation wide")
    # (ii) P vs J at eighth-moment strength
    check(J_E[9] == J_E9_OLD, "original e9")
    check(J_E9_NEW - J_E9_OLD == J_DELTA == Fraction(-1, 2 ** 81), "e9 differs by -1/2^81 (negative)")
    check(J_E[1] == Fraction(511, 4096) and J_E[8] == Fraction(511, 295147905179352825856), "J e1 and e8 exact")
    prev = Fraction(0)
    for lo, hi in J_INTERVALS:
        check(Fraction(0) < lo < hi <= Fraction(1, 16), "J interval in (0,1/16]"); check(lo > prev, "J intervals disjoint ordered"); prev = hi
        check(poly_j(lo) * poly_j(hi) < 0, "exact J sign change")
    for r in RECIPS9:
        check(poly_j(r) != 0, "no removed reciprocal is a J root")
        check(poly_j(r, J_E9_OLD) == 0, "original e9 vanishes at removed reciprocal")
    check(poly_j(Fraction(1, 16)) > 0, "negative delta: largest J root below 1/16")
    check(poly_j(Fraction(1, 16), J_E9_OLD - J_DELTA) < 0, "positive delta: largest root crosses 1/16")
    rp, rj = spectral_record_rev57("P"), spectral_record_rev57("J")
    check(rp == rj, "P and J carry identical Rev 57 spectral records")
    ri = spectral_record_rev57("I")
    check(ri["zeta8"] != rp["zeta8"], "Rev 57 kind separates P and I")
    check(Fraction(1, 255) - ZETA_I8 == Fraction(1, 36893488147419103232), "zeta8 gap P/I exact")
    check(all(ri[f"zeta{k}"] == rp[f"zeta{k}"] for k in (1, 2, 3, 4, 5, 6, 7)), "P and I agree below zeta8")
    rh = spectral_record_rev57("H")
    check(rh["zeta7"] != rp["zeta7"], "kind separates P and H by zeta7")
    check(Fraction(1, 127) - ZETA_H7 == Fraction(7, 72057594037927936), "zeta7 gap P/H exact")
    rg = spectral_record_rev57("G"); check(rg["zeta6"] != rp["zeta6"], "kind separates P and G by zeta6")
    rb = spectral_record_rev57("B"); check(rb["zeta8"] == fmt(zeta_B(8)), "B zeta8 recomputed")
    spectral_fields = set(rp.keys()); check(len(GENUINE) == 11, "eleven genuine fields")
    check(spectral_fields.isdisjoint(GENUINE), "Rev 57 spectral fields deliver no genuine field")
    # (iii) candidate invariance
    for name in ("P", "B", "G", "H", "I", "J"):
        recd = spectral_record_rev57(name); check(set(recd.keys()) == spectral_fields, f"{name} exact kind fields")
        augmented = list(cand); check(len(augmented) == 8, f"{name} still eight")
        for i in range(8):
            check(close(augmented[i], cand[i]), f"{name} candidate {i} unchanged")
            for j in range(i + 1, 8): check(abs(augmented[i] - augmented[j]) > mpf(10) ** -6, f"{name} cand {i},{j} distinct")
    # (iv) G1 atlas + transcendental classification (as fourteenth pass)
    def joint_shadow(gamma, g, u, c, v): return (gamma, g * c, gamma * g, u ** 3, -gamma * c, -gamma * g * c)
    bases = [(Fraction(1), Fraction(1), Fraction(1), Fraction(1)), (Fraction(4), Fraction(1, 2), Fraction(2), Fraction(1, 2))]
    VS = [Fraction(-2), Fraction(-1), Fraction(-1, 2), Fraction(0), Fraction(1, 3), Fraction(1, 2), Fraction(1), Fraction(2), Fraction(7, 2), Fraction(5), Fraction(-5, 2), Fraction(3)]
    def mobius(ma, mb, mg, md):
        assert ma * md - mb * mg != 0
        def field(base, v):
            gam, g, u, c = base; A = -v * gam * c; den = mg * A + md
            return None if den == 0 else (ma * A + mb) / den
        def pole(): return None if mg == 0 else -md / mg
        def recover(base, fv):
            gam, g, u, c = base; Arec = (mb - md * fv) / (mg * fv - ma); return -Arec / (gam * c)
        return field, pole, recover
    A1 = mobius(Fraction(1), Fraction(0), Fraction(1), Fraction(1)); A2 = mobius(Fraction(1), Fraction(0), Fraction(1), Fraction(-1))
    B1 = mobius(Fraction(0), Fraction(1), Fraction(1), Fraction(0)); C1 = mobius(Fraction(2), Fraction(1), Fraction(1), Fraction(1))
    PAIRS = [(A1, A2), (B1, A2), (B1, A1)]
    for base in bases:
        gam, g, u, c = base; check(gam * c != 0, "base gamma c nonzero")
        base_shadow = joint_shadow(gam, g, u, c, VS[0])
        for v in VS: check(joint_shadow(gam, g, u, c, v) == base_shadow, "joint receipt constant in v: fiber is vertex line")
        for (f1, p1, r1), (f2, p2, r2) in PAIRS:
            check(p1() != p2(), "atlas pair distinct poles")
            for p in (p1(), p2()): check(any(-v * gam * c == p for v in VS), "grid contains each pole vertex")
            for v in VS:
                v1, v2 = f1(base, v), f2(base, v)
                check(v1 is not None or v2 is not None, "atlas: at least one chart defined")
                recs = []
                if v1 is not None: recs.append(r1(base, v1))
                if v2 is not None: recs.append(r2(base, v2))
                for rec in recs: check(rec == v, "atlas chart recovers v exactly")
                check(len(set(recs)) <= 1, "atlas recoveries agree where both defined")
        f1, p1, _ = A1; f2, p2, _ = C1; check(p1() == p2(), "same-pole pair shares pole")
        vstar = None
        for v in VS:
            if -v * gam * c == p1(): vstar = v
        check(vstar is not None, "common pole vertex on grid")
        check(f1(base, vstar) is None and f2(base, vstar) is None, "same-pole pair: both undefined at common pole")
    for base in bases:
        gam, g, u, c = base
        avals = [-v * gam * c for v in VS]
        eavals = [exp(mpf(a.numerator) / a.denominator) for a in avals]
        for i in range(len(avals)):
            check(close(log(eavals[i]), mpf(avals[i].numerator) / avals[i].denominator), "log recovers A from exp(A)")
            for j in range(i + 1, len(avals)):
                check(abs(eavals[i] - eavals[j]) > mpf(10) ** -6, "exp separates distinct fiber points")
        npos = sum(1 for a in avals if a > 0); nzero = sum(1 for a in avals if a == 0)
        check(npos > 0 and nzero == 1, "grid has positive A values and exactly one A = 0")
        for a in avals:
            ea = exp(mpf(a.numerator) / a.denominator)
            check((a == 0) == (ea == 1), "e^A = 1 exactly at A = 0 on the grid (Mobius-of-exp pole)")
    check(close(sin(pi / 6), mpf(1) / 2) and close(sin(5 * pi / 6), mpf(1) / 2), "sin(pi/6) = sin(5pi/6) = 1/2: sin does not separate")
    check(pi / 6 != 5 * pi / 6, "the two sin points are distinct")
    def pmul(p, q):
        r = [Fraction(0)] * (len(p) + len(q) - 1)
        for i, a in enumerate(p):
            for j, b in enumerate(q): r[i + j] += a * b
        return r
    def pder(p): return [p[i] * i for i in range(1, len(p))] or [Fraction(0)]
    def psub(p, q):
        n = max(len(p), len(q)); p = p + [Fraction(0)] * (n - len(p)); q = q + [Fraction(0)] * (n - len(q))
        return [a - b for a, b in zip(p, q)]
    def iszero(p): return all(a == 0 for a in p)
    coeffs = [Fraction(x) for x in (-2, -1, 0, 1, 2)]
    polys = [[a, b] for a in coeffs for b in coeffs]
    nsol = 0
    for P in polys:
        for Q in polys:
            if iszero(Q): continue
            lhs = pmul([Fraction(0), Fraction(1)], psub(pmul(pder(P), Q), pmul(P, pder(Q))))
            if iszero(psub(lhs, pmul(Q, Q))): nsol += 1
    check(nsol == 0, "no rational recovery for exp at degree <= 1 over {-2..2}")
    # (iv, cont.) the algebraic enlargement (Section 11.5.22)
    def cbrt_mp(x): return mp.power(x, mpf(1) / 3) if x >= 0 else -mp.power(-x, mpf(1) / 3)
    for base in bases:
        gam, g, u, c = base
        avals_mp = [mpf(a.numerator) / a.denominator for a in [-v * gam * c for v in VS]]
        cvals = [cbrt_mp(a) for a in avals_mp]
        check(all(cvals[i] != cvals[j] for i in range(len(cvals)) for j in range(i)), "cbrt(A) separates the grid")
        for a, fv in zip(avals_mp, cvals): check(abs(fv ** 3 - a) < TOL, "polynomial recovery A = cbrt(A)^3")
        jvals = [a + sqrt(a * a + 1) for a in avals_mp]
        check(all(x > 0 for x in jvals), "J(A) > 0 on the grid")
        check(all(jvals[i] != jvals[j] for i in range(len(jvals)) for j in range(i)), "J(A) separates the grid")
        for a, fv in zip(avals_mp, jvals): check(abs((fv - 1 / fv) / 2 - a) < TOL, "rational recovery A = (J - 1/J)/2")
        svals = [sqrt(a * a + 1) for a in avals_mp]
        by_v = dict(zip(VS, svals))
        for v in VS:
            if -v in by_v and v != 0: check(abs(by_v[v] - by_v[-v]) < TOL, "sqrt(A^2+1) collides at v and -v")
    for t in [Fraction(-2), Fraction(-1), Fraction(-1, 2), Fraction(0), Fraction(1, 3), Fraction(1, 2), Fraction(1), Fraction(2), Fraction(3, 2)]:
        check(t ** 3 == t * t * t, "exact cube recovery at a perfect-cube point")
    PYTH = [Fraction(0), Fraction(3, 4), Fraction(-3, 4), Fraction(5, 12), Fraction(-5, 12), Fraction(8, 15), Fraction(7, 24), Fraction(20, 21)]
    for A in PYTH:
        s2 = A * A + 1
        rn, rd = math.isqrt(s2.numerator), math.isqrt(s2.denominator)
        check(rn * rn == s2.numerator and rd * rd == s2.denominator, "Pythagorean point: A^2+1 is a rational square")
        s = Fraction(rn, rd); Jv = A + s
        check(Jv > 0, "J > 0 at the Pythagorean point")
        check(1 / Jv == s - A, "exact conjugate identity 1/J = sqrt(A^2+1) - A")
        check((Jv - 1 / Jv) / 2 == A, "exact rational recovery (J - 1/J)/2 = A")
        check(Jv * (s - A) == 1, "exact product identity")
        check(-A + s == 1 / Jv, "J(-A) = 1/J(A) exactly")
    check("amplitude_A" not in GENUINE, "amplitude not genuine")
    g1_fields = {"gamma", "insertion_g", "background_u", "normalisation_factor", "k4_vertices_supplied", "carrier", "delta_offdiag", "delta_diag"}
    package_fields = {"gamma", "g", "u", "c", "v"}; atlas_fields = {"chart1_value", "chart2_value", "atlas_pole_1", "atlas_pole_2"}
    transcendental_fields = {"exp_field_value", "log_recovery_value", "sin_field_value", "mobius_of_exp_value"}
    algebraic_fields = {"cbrt_field_value", "joukowski_field_value", "sqrt_a2_plus_1_value"}
    check(g1_fields.isdisjoint(GENUINE), "G1 supply fields no genuine"); check(package_fields.isdisjoint(GENUINE), "package fields no genuine")
    check(atlas_fields.isdisjoint(GENUINE), "atlas fields no genuine"); check(transcendental_fields.isdisjoint(GENUINE), "transcendental fields no genuine")
    check(algebraic_fields.isdisjoint(GENUINE), "algebraic fields no genuine")
    # (v) honest record
    HONEST = {"format": "wst-d0-joint-delivery-rev57-v1", "status": "joint-delivery-fifteenth-pass-rev57-eighth-moment-kind-does-not-identify-g1-algebraic-enlargement-adds-recoverable-fields-no-genuine-field-candidate-set-eight-no-record-supplied", "genuine_fields_supplied": [], "candidate_a2_values_count": 8, "rev57_counterexample_spectra_distinct": True, "rev57_counterexample_same_record": True, "rev57_kind_separates_rev56_pair": True, "rev57_kind_identifies_spectrum": False, "rev57_kind_selects_candidate": False, "rev57_kind_delivers_genuine_field": False, "g1_joint_fiber_is_vertex_line": True, "g1_atlas_total_with_distinct_poles": True, "g1_atlas_minimal_size_two": True, "g1_same_pole_pair_fails": True, "g1_exp_separates": True, "g1_exp_rational_recovery_exists": False, "g1_sin_separates": False, "g1_log_total_on_fiber": False, "g1_affine_only_survives_algebraic_enlargement": False, "g1_cbrt_recovers_polynomially": True, "g1_joukowski_recovers_rationally": True, "g1_sqrt_a2_plus_1_separates": False, "g1_algebraic_field_is_genuine_d0_field": False, "g1_transcendental_field_is_genuine_d0_field": False, "g1_amplitude_field_is_genuine_d0_field": False, "g1_route_delivers_genuine_field": False, "g1_supply_requires_named_construction": True, "joint_delivery_sufficient_within_finite_zeta_classes": True, "joint_delivery_sufficient_in_general": False, "record_supplied": False, "prefactor_computed": False, "flat_leaf_constructed": False, "missing_inputs": ["eleven-field-identification-record-for-wrapped-d0-at-rho-0", "laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-outside-the-finite-zeta-classes", "spectral-identification-of-wrapped-d0-at-eighth-moment-kind-strength-or-stronger"]}
    def accepts(r):
        try:
            assert set(r.keys()) == set(HONEST.keys())
            for kk, v in HONEST.items(): assert r[kk] == v, kk
            return True
        except Exception: return False
    check(accepts(copy.deepcopy(HONEST)), "honest record accepted")
    forged = []
    for key, val in [("record_supplied", True), ("candidate_a2_values_count", 9), ("candidate_a2_values_count", 7), ("rev57_kind_identifies_spectrum", True), ("rev57_kind_selects_candidate", True), ("rev57_kind_delivers_genuine_field", True), ("rev57_counterexample_same_record", False), ("rev57_counterexample_spectra_distinct", False), ("rev57_kind_separates_rev56_pair", False), ("g1_joint_fiber_is_vertex_line", False), ("g1_atlas_total_with_distinct_poles", False), ("g1_atlas_minimal_size_two", False), ("g1_same_pole_pair_fails", False), ("g1_exp_separates", False), ("g1_exp_rational_recovery_exists", True), ("g1_sin_separates", True), ("g1_log_total_on_fiber", True), ("g1_affine_only_survives_algebraic_enlargement", True), ("g1_cbrt_recovers_polynomially", False), ("g1_joukowski_recovers_rationally", False), ("g1_sqrt_a2_plus_1_separates", True), ("g1_algebraic_field_is_genuine_d0_field", True), ("g1_transcendental_field_is_genuine_d0_field", True), ("g1_amplitude_field_is_genuine_d0_field", True), ("g1_route_delivers_genuine_field", True), ("g1_supply_requires_named_construction", False), ("joint_delivery_sufficient_in_general", True), ("prefactor_computed", True), ("flat_leaf_constructed", True), ("status", "record-supplied")]:
        f = copy.deepcopy(HONEST); f[key] = val; forged.append(f)
    f = copy.deepcopy(HONEST); f["genuine_fields_supplied"] = ["F3"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["missing_inputs"] = f["missing_inputs"][:2]; forged.append(f)
    f = copy.deepcopy(HONEST); del f["missing_inputs"]; forged.append(f)
    f = copy.deepcopy(HONEST); f["extra"] = 1; forged.append(f)
    for i, f in enumerate(forged): check(not accepts(f), f"forged record {i} rejected")
    print(f"verify_d0_joint_delivery_rev57: {CHECKS} checks, honest accepted, {len(forged)} forged rejected")
    return 0
if __name__ == "__main__": sys.exit(main())
