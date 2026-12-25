"""T44.1 (Rev 54): D0 spectral kind beyond fourth-e.s.f. strength.

Section 11.6.155.  Item T44.1 (frontier F53.1) asks for a kind carrying
zeta(5) or an equivalent field separating F from P (they match on
zeta(1..4), differ at e5 by -1/1099511627776), or a sharper obstruction.
This suite takes the supply branch for the kind and exhibits its
sharpness: the Rev 53 kind augmented by the fifth moment.

THE KIND.  Format wst-d0-spectral-id-rev54-v1 carries, beside the fields
of the Rev 53 kind (Laurent pair, zeta(1..4), head segment below 16),
one further field: zeta(5), exact rational.

(i) THE KIND SEPARATES P AND F (the pair of Section 11.6.146).
zeta_P(5) = 1/31 while zeta_F(5) = 1/31 - 5/1099511627776: by Newton's
identities for the five replaced reciprocals, p5 differs by
5 * (e5 difference) = -5/1099511627776.  Their Rev 53 fields are
identical (Section 11.6.146(ii)).

(ii) SHARPNESS.  The kind does NOT separate every finite modification.
Let G be P with {16, 32, 64, 128, 256, 512} replaced by the six
algebraic eigenvalues 1/x_i, where the x_i are the six roots of
  t^6 - (63/512) t^5 + (651/131072) t^4 - (1395/16777216) t^3
      + (651/1073741824) t^2 - (63/34359738368) t
      + 1025/562949953421312.
The first five elementary symmetric functions of the x_i equal those of
{1/16, ..., 1/512} (e1 = 63/512, e2 = 651/131072, e3 = 1395/16777216,
e4 = 651/1073741824, e5 = 63/34359738368), so by Newton's identities the
reciprocal power sums agree to fifth order.  Hence zeta_G(k) =
zeta_P(k) = 1/(2^k - 1) for k = 1..5.  Only the sixth symmetric
function differs: 1025/562949953421312 against the original
1/549755813888 (= 1024/562949953421312), by exactly
+1/562949953421312.  The six roots are distinct, positive and below
1/16, proved by exact rational sign changes on six disjoint intervals
inside (0, 1/16).  So G's head segment below 16 is [2, 4, 8], its
Laurent pair is P's (six terms against six), and G carries a record of
this kind identical to P's -- yet G is not P: no root equals any of
1/16, ..., 1/512 (checked exactly).

(iii) FENCES.  No spectral identification of the wrapped D0 is
supplied; the eleven-field acceptance of Section 11.6.125 stands
unchanged.  Sharpness is proved for this registered field list by
exhibition (the instance k = 5 of the mechanism named in
Section 11.6.142(iii)), not extended to other field-list shapes.

Code layer (layer-tagged notation): plain 0 is used in this suite
under the declared code-layer exemption.
"""
import copy
from fractions import Fraction

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def fmt(fr):
    return f"{fr.numerator}/{fr.denominator}" if fr.denominator != 1 else str(fr.numerator)


P_HEAD = [Fraction(2), Fraction(4), Fraction(8)]
B_HEAD = [Fraction(8, 3), Fraction(3), Fraction(6)]
REMOVED5 = [Fraction(16), Fraction(32), Fraction(64), Fraction(128), Fraction(256)]
F_E = (Fraction(31, 256), Fraction(155, 32768), Fraction(155, 2097152),
       Fraction(31, 67108864))
F_E5_NEW = Fraction(1023, 1099511627776)
F_E5_OLD = Fraction(1, 1073741824)
ZETA_F5 = Fraction(1, 31) - Fraction(5, 1099511627776)
ZETA_E4 = Fraction(20971517, 314572800)

REMOVED6 = REMOVED5 + [Fraction(512)]
G_E = (Fraction(63, 512), Fraction(651, 131072), Fraction(1395, 16777216),
       Fraction(651, 1073741824), Fraction(63, 34359738368))
G_E6_NEW = Fraction(1025, 562949953421312)
G_E6_OLD = Fraction(1, 549755813888)
G_INTERVALS = [(Fraction(193, 100000), Fraction(99, 50000)),
               (Fraction(387, 100000), Fraction(49, 12500)),
               (Fraction(39, 5000), Fraction(157, 20000)),
               (Fraction(39, 2500), Fraction(313, 20000)),
               (Fraction(3123, 100000), Fraction(391, 12500)),
               (Fraction(6249993, 100000000), Fraction(62499999, 1000000000))]


def poly_f(x, e5=F_E5_NEW):
    return x ** 5 - F_E[0] * x ** 4 + F_E[1] * x ** 3 - F_E[2] * x ** 2 + F_E[3] * x - e5


def poly_g(x, e6=G_E6_NEW):
    return (x ** 6 - G_E[0] * x ** 5 + G_E[1] * x ** 4 - G_E[2] * x ** 3
            + G_E[3] * x ** 2 - G_E[4] * x + e6)


def zeta_pure(k):
    return Fraction(1, 2 ** k - 1)


def zeta_B(k):
    head = sum(Fraction(1, 1) / h ** k for h in B_HEAD)
    tail = Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))
    return head + tail


def zeta_of(name, k):
    if name in ("P", "G"):
        return zeta_pure(k)
    if name == "F":
        return zeta_pure(k) if k <= 4 else ZETA_F5
    if name == "E":
        if k <= 3:
            return zeta_pure(k)
        return ZETA_E4 if k == 4 else None
    if name == "B":
        return zeta_B(k)
    raise KeyError(name)


def record_for(name):
    # E carries no registered zeta5 in this kind's honest set: its fifth
    # moment is not one of the exhibited values, so E is not in the
    # record set (the Rev 53 kind already separates it at zeta4).
    z = [zeta_of(name, k) for k in (1, 2, 3, 4, 5)]
    head = B_HEAD if name == "B" else P_HEAD
    return {
        "format": "wst-d0-spectral-id-rev54-v1",
        "spectrum": name,
        "residue_base": 2,
        "finite_part": "-1/2",
        "zeta1": fmt(z[0]),
        "zeta2": fmt(z[1]),
        "zeta3": fmt(z[2]),
        "zeta4": fmt(z[3]),
        "zeta5": fmt(z[4]),
        "head_below_16": [fmt(h) for h in head],
        "d0_spectrum_supplied": False,
        "separates_all_finite_modifications": False,
    }


FIELDS = {"format", "spectrum", "residue_base", "finite_part", "zeta1",
          "zeta2", "zeta3", "zeta4", "zeta5", "head_below_16",
          "d0_spectrum_supplied", "separates_all_finite_modifications"}


def check_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-d0-spectral-id-rev54-v1":
        return False
    if rec["spectrum"] not in ("P", "B", "F", "G"):
        return False
    if rec["d0_spectrum_supplied"] is not False:
        return False
    if rec["separates_all_finite_modifications"] is not False:
        return False
    return rec == record_for(rec["spectrum"])


def main():
    # (0a) F data: five removed reciprocals, Newton, e5 difference.
    recips5 = [Fraction(1, 1) / h for h in REMOVED5]
    p5 = [sum(x ** k for x in recips5) for k in (1, 2, 3, 4, 5)]
    check(p5 == [Fraction(31, 256), Fraction(341, 65536),
                 Fraction(4681, 16777216), Fraction(69905, 4294967296),
                 Fraction(1082401, 1099511627776)], "F removed power sums")
    check(F_E5_OLD - F_E5_NEW == Fraction(1, 1099511627776), "F e5 difference")
    # Newton for k=5: p5 = e1 p4 - e2 p3 + e3 p2 - e4 p1 + 5 e5
    for e5, want in ((F_E5_OLD, p5[4]), (F_E5_NEW, p5[4] - Fraction(5, 1099511627776))):
        got = (F_E[0] * p5[3] - F_E[1] * p5[2] + F_E[2] * p5[1]
               - F_E[3] * p5[0] + 5 * e5)
        check(got == want, "Newton p5 under each e5")

    # (i) the kind separates P and F; zeta(5) alone does.
    check(zeta_pure(5) == Fraction(1, 31), "zeta_P(5) = 1/31")
    check(ZETA_F5 == Fraction(1099511627621, 34084860461056), "zeta_F(5) exact")
    rp, rf = record_for("P"), record_for("F")
    check(all(rp[f] == rf[f] for f in ("zeta1", "zeta2", "zeta3", "zeta4",
                                       "head_below_16")),
          "P and F agree in every Rev 53 field")
    check(rp["zeta5"] != rf["zeta5"], "P and F differ in zeta5 alone")
    check(zeta_pure(5) - ZETA_F5 == Fraction(5, 1099511627776), "zeta(5) gap")

    # (0b) G data: six removed reciprocals, symmetric functions, Newton.
    recips6 = [Fraction(1, 1) / h for h in REMOVED6]
    p6 = [sum(x ** k for x in recips6) for k in (1, 2, 3, 4, 5, 6)]
    check(p6 == [Fraction(63, 512), Fraction(1365, 262144),
                 Fraction(37449, 134217728), Fraction(1118481, 68719476736),
                 Fraction(34636833, 35184372088832),
                 Fraction(1090785345, 18014398509481984)], "G removed power sums")
    # elementary symmetric functions directly by polynomial product
    coeff = [Fraction(1)]
    for r in recips6:
        nxt = [Fraction(0)] * (len(coeff) + 1)
        for i, c in enumerate(coeff):
            nxt[i] += c
            nxt[i + 1] += -c * r
        coeff = nxt
    es = [((-1) ** k) * coeff[k] for k in range(7)]
    check(es[1:6] == list(G_E), "G e1..e5 match the registered values")
    check(es[6] == G_E6_OLD == Fraction(1024, 562949953421312), "original e6")
    check(G_E6_NEW - G_E6_OLD == Fraction(1, 562949953421312), "new e6 differs by +1/562949953421312")
    for x in recips6:
        check(poly_g(x, G_E6_OLD) == 0, "original G polynomial root check")
        check(poly_g(x) != 0, "removed reciprocal is not a new G root")
    # Newton for k=6: p6(new) = p6(old) - 6 * (e6 difference)
    check(p6[5] - 6 * (G_E6_NEW - G_E6_OLD) ==
          G_E[0] * p6[4] - G_E[1] * p6[3] + G_E[2] * p6[2]
          - G_E[3] * p6[1] + G_E[4] * p6[0] - 6 * G_E6_NEW,
          "Newton p6 under the new e6")

    # (ii) sharpness: six roots isolated in (0, 1/16), records identical.
    prev_hi = Fraction(0)
    for lo, hi in G_INTERVALS:
        check(Fraction(0) < lo < hi < Fraction(1, 16), "G interval inside (0,1/16)")
        check(lo > prev_hi, "G intervals disjoint and ordered")
        prev_hi = hi
        check(poly_g(lo) * poly_g(hi) < 0, "exact G sign change on interval")
    rg = record_for("G")
    check(rg == {**rp, "spectrum": "G"}, "G and P records identical apart from name")
    check(len(REMOVED6) == 6, "term count preserved (Laurent pair unchanged)")
    rb = record_for("B")
    check(rb["zeta5"] != rp["zeta5"], "B separated as well")

    # Records: honest accepted, forged rejected.
    honest = [record_for(n) for n in ("P", "B", "F", "G")]
    for r in honest:
        check(check_record(r), "honest record accepted")
    forged = []
    r = copy.deepcopy(rp); r["zeta5"] = "1/32"; forged.append(r)
    r = copy.deepcopy(rf); r["zeta5"] = fmt(zeta_pure(5)); forged.append(r)
    r = copy.deepcopy(rg); r["zeta4"] = "1/16"; forged.append(r)
    r = copy.deepcopy(rp); r["separates_all_finite_modifications"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["d0_spectrum_supplied"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["head_below_16"] = ["2", "4", "8", "16"]; forged.append(r)
    r = copy.deepcopy(rp); del r["zeta5"]; forged.append(r)
    r = copy.deepcopy(rp); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(rp); r["format"] = "wst-d0-spectral-id-rev53-v1"; forged.append(r)
    for r in forged:
        check(not check_record(r), "forged record rejected")
    print(f"verify_d0_spectral_id_rev54: {CHECKS} checks, rc 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
