"""T45.1 (Rev 55): D0 spectral kind beyond fifth-e.s.f. strength.

Section 11.6.166.  Item T45.1 (frontier F54.1) asks for a kind carrying
a sixth-moment field or equivalent separating P/G (they match on
zeta(1..5), differ at e6 by +1/562949953421312 in G's polynomial), or a
sharper obstruction.  This suite takes the supply branch for the kind
and exhibits its sharpness: the Rev 54 kind augmented by zeta(6).

THE KIND.  Format wst-d0-spectral-id-rev55-v1 carries, beside the fields
of the Rev 54 kind (Laurent pair, zeta(1..5), head segment below 16),
one further field: zeta(6), exact rational.

(i) THE KIND SEPARATES P AND G (the pair of Section 11.6.155).
zeta_P(6) = 1/63 while zeta_G(6) = 1/63 - 6/562949953421312: by Newton's
identities for the six replaced reciprocals, p6 differs by
-6 * (e6 difference) = -6/562949953421312.  Their Rev 54 fields are
identical (Section 11.6.155(ii)).

(ii) SHARPNESS.  The kind does NOT separate every finite modification.
Let H be P with {16, 32, 64, 128, 256, 512, 1024} replaced by the seven
algebraic eigenvalues 1/x_i, where the x_i are the seven roots of
  t^7 - (127/1024) t^6 + (2667/524288) t^5 - (11811/134217728) t^4
      + (11811/17179869184) t^3 - (2667/1099511627776) t^2
      + (127/35184372088832) t - 127/72057594037927936.
The first six elementary symmetric functions of the x_i equal those of
{1/16, ..., 1/1024}, so by Newton's identities the reciprocal power
sums agree to sixth order.  Hence zeta_H(k) = zeta_P(k) = 1/(2^k - 1)
for k = 1..6.  Only the seventh symmetric function differs:
127/72057594037927936 against the original 128/72057594037927936
(= 1/562949953421312), by exactly -1/72057594037927936.  NOTE: the
unit-numerator perturbation at the 2^49 scale used in earlier passes
(e7 -> 2/562949953421312, a doubling) does NOT work here -- it moves
the two smallest roots off the real line, and a positive perturbation
at the smaller scale pushes the largest root above 1/16, which would
move an eigenvalue below 16 and change the head segment (both checked
numerically in the campaign work, not in this suite); the perturbation
must be taken NEGATIVE at the scale 1/72057594037927936, under which
the seven roots are
distinct, positive and below 1/16, proved by exact rational sign
changes on seven disjoint intervals inside (0, 1/16).  So H's head
segment below 16 is [2, 4, 8], its Laurent pair is P's (seven terms
against seven), and H carries a record of this kind identical to P's
-- yet H is not P: no root equals any of 1/16, ..., 1/1024 (checked
exactly).

(iii) FENCES.  No spectral identification of the wrapped D0 is
supplied; the eleven-field acceptance of Section 11.6.125 stands
unchanged.  Sharpness is proved for this registered field list by
exhibition (the instance k = 6 of the mechanism named in
Section 11.6.142(iii)), not extended to other field-list shapes.

Code layer (layer-tagged notation): plain 0 is used in this suite
under the declared code-layer exemption.
"""
# WST-BINDING: Proposition 11.6fq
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

# G data (Rev 54 sharpness example, Section 11.6.155).
REMOVED6 = [Fraction(16), Fraction(32), Fraction(64), Fraction(128),
            Fraction(256), Fraction(512)]
G_E = (Fraction(63, 512), Fraction(651, 131072), Fraction(1395, 16777216),
       Fraction(651, 1073741824), Fraction(63, 34359738368))
G_E6_NEW = Fraction(1025, 562949953421312)
G_E6_OLD = Fraction(1, 549755813888)
ZETA_G6 = Fraction(1, 63) - Fraction(6, 562949953421312)
G_INTERVALS = [(Fraction(193, 100000), Fraction(99, 50000)),
               (Fraction(387, 100000), Fraction(49, 12500)),
               (Fraction(39, 5000), Fraction(157, 20000)),
               (Fraction(39, 2500), Fraction(313, 20000)),
               (Fraction(3123, 100000), Fraction(391, 12500)),
               (Fraction(6249993, 100000000), Fraction(62499999, 1000000000))]

# H data (this pass): seven removed reciprocals.
REMOVED7 = REMOVED6 + [Fraction(1024)]
H_E = (Fraction(127, 1024), Fraction(2667, 524288),
       Fraction(11811, 134217728), Fraction(11811, 17179869184),
       Fraction(2667, 1099511627776), Fraction(127, 35184372088832))
H_E7_NEW = Fraction(127, 72057594037927936)
H_E7_OLD = Fraction(1, 562949953421312)
H_INTERVALS = [(Fraction(951, 1000000), Fraction(119, 125000)),
               (Fraction(2003, 1000000), Fraction(501, 250000)),
               (Fraction(121, 31250), Fraction(3873, 1000000)),
               (Fraction(7821, 1000000), Fraction(3911, 500000)),
               (Fraction(15623, 1000000), Fraction(1953, 125000)),
               (Fraction(1, 32), Fraction(31251, 1000000)),
               (Fraction(62499, 1000000), Fraction(1, 16))]


def poly_g(x, e6=G_E6_NEW):
    return (x ** 6 - G_E[0] * x ** 5 + G_E[1] * x ** 4 - G_E[2] * x ** 3
            + G_E[3] * x ** 2 - G_E[4] * x + e6)


def poly_h(x, e7=H_E7_NEW):
    return (x ** 7 - H_E[0] * x ** 6 + H_E[1] * x ** 5 - H_E[2] * x ** 4
            + H_E[3] * x ** 3 - H_E[4] * x ** 2 + H_E[5] * x - e7)


def zeta_pure(k):
    return Fraction(1, 2 ** k - 1)


def zeta_B(k):
    head = sum(Fraction(1, 1) / h ** k for h in B_HEAD)
    tail = Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))
    return head + tail


def zeta_of(name, k):
    if name in ("P", "H"):
        return zeta_pure(k)
    if name == "G":
        return zeta_pure(k) if k <= 5 else ZETA_G6
    if name == "B":
        return zeta_B(k)
    raise KeyError(name)


def record_for(name):
    z = [zeta_of(name, k) for k in (1, 2, 3, 4, 5, 6)]
    head = B_HEAD if name == "B" else P_HEAD
    return {
        "format": "wst-d0-spectral-id-rev55-v1",
        "spectrum": name,
        "residue_base": 2,
        "finite_part": "-1/2",
        "zeta1": fmt(z[0]),
        "zeta2": fmt(z[1]),
        "zeta3": fmt(z[2]),
        "zeta4": fmt(z[3]),
        "zeta5": fmt(z[4]),
        "zeta6": fmt(z[5]),
        "head_below_16": [fmt(h) for h in head],
        "d0_spectrum_supplied": False,
        "separates_all_finite_modifications": False,
    }


FIELDS = {"format", "spectrum", "residue_base", "finite_part", "zeta1",
          "zeta2", "zeta3", "zeta4", "zeta5", "zeta6", "head_below_16",
          "d0_spectrum_supplied", "separates_all_finite_modifications"}


def check_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-d0-spectral-id-rev55-v1":
        return False
    if rec["spectrum"] not in ("P", "B", "G", "H"):
        return False
    if rec["d0_spectrum_supplied"] is not False:
        return False
    if rec["separates_all_finite_modifications"] is not False:
        return False
    return rec == record_for(rec["spectrum"])


def main():
    # (0a) G data re-verified: Newton p6 under the new e6.
    recips6 = [Fraction(1, 1) / h for h in REMOVED6]
    p6 = [sum(x ** k for x in recips6) for k in (1, 2, 3, 4, 5, 6)]
    check(G_E6_NEW - G_E6_OLD == Fraction(1, 562949953421312), "G e6 difference")
    check(p6[5] - 6 * (G_E6_NEW - G_E6_OLD) ==
          G_E[0] * p6[4] - G_E[1] * p6[3] + G_E[2] * p6[2]
          - G_E[3] * p6[1] + G_E[4] * p6[0] - 6 * G_E6_NEW,
          "Newton p6 under the new e6")

    # (i) the kind separates P and G; zeta(6) alone does.
    check(zeta_pure(6) == Fraction(1, 63), "zeta_P(6) = 1/63")
    check(ZETA_G6 == Fraction(281474976710467, 17732923532771328), "zeta_G(6) exact")
    rp, rg = record_for("P"), record_for("G")
    check(all(rp[f] == rg[f] for f in ("zeta1", "zeta2", "zeta3", "zeta4",
                                       "zeta5", "head_below_16")),
          "P and G agree in every Rev 54 field")
    check(rp["zeta6"] != rg["zeta6"], "P and G differ in zeta6 alone")
    check(zeta_pure(6) - ZETA_G6 == Fraction(6, 562949953421312), "zeta(6) gap")

    # (0b) H data: seven removed reciprocals, symmetric functions, Newton.
    recips7 = [Fraction(1, 1) / h for h in REMOVED7]
    p7 = [sum(x ** k for x in recips7) for k in (1, 2, 3, 4, 5, 6, 7)]
    check(p7 == [Fraction(127, 1024), Fraction(5461, 1048576),
                 Fraction(299593, 1073741824), Fraction(17895697, 1099511627776),
                 Fraction(1108378657, 1125899906842624),
                 Fraction(69810262081, 1152921504606846976),
                 Fraction(4432676798593, 1180591620717411303424)],
          "H removed power sums")
    coeff = [Fraction(1)]
    for r in recips7:
        nxt = [Fraction(0)] * (len(coeff) + 1)
        for i, c in enumerate(coeff):
            nxt[i] += c
            nxt[i + 1] += -c * r
        coeff = nxt
    es = [((-1) ** k) * coeff[k] for k in range(8)]
    check(es[1:7] == list(H_E), "H e1..e6 match the registered values")
    check(es[7] == H_E7_OLD == Fraction(128, 72057594037927936), "original e7")
    check(H_E7_NEW - H_E7_OLD == Fraction(-1, 72057594037927936),
          "new e7 differs by -1/72057594037927936")
    for x in recips7:
        check(poly_h(x, H_E7_OLD) == 0, "original H polynomial root check")
        check(poly_h(x) != 0, "removed reciprocal is not a new H root")
    # Newton for k=7: p7(new) = p7(old) + 7 * (e7 difference)
    # (the sign is (-1)^(k-1): at k=6 it was -6 * delta, at k=7 +7 * delta)
    check(p7[6] + 7 * (H_E7_NEW - H_E7_OLD) ==
          H_E[0] * p7[5] - H_E[1] * p7[4] + H_E[2] * p7[3]
          - H_E[3] * p7[2] + H_E[4] * p7[1] - H_E[5] * p7[0] + 7 * H_E7_NEW,
          "Newton p7 under the new e7")

    # (ii) sharpness: seven roots isolated in (0, 1/16), records identical.
    prev_hi = Fraction(0)
    for lo, hi in H_INTERVALS:
        check(Fraction(0) < lo < hi <= Fraction(1, 16), "H interval inside (0,1/16] with root strictly inside by the sign change")
        check(lo > prev_hi, "H intervals disjoint and ordered")
        prev_hi = hi
        check(poly_h(lo) * poly_h(hi) < 0, "exact H sign change on interval")
    rh = record_for("H")
    check(rh == {**rp, "spectrum": "H"}, "H and P records identical apart from name")
    check(len(REMOVED7) == 7, "term count preserved (Laurent pair unchanged)")
    rb = record_for("B")
    check(rb["zeta6"] != rp["zeta6"], "B separated as well")

    # Records: honest accepted, forged rejected.
    honest = [record_for(n) for n in ("P", "B", "G", "H")]
    for r in honest:
        check(check_record(r), "honest record accepted")
    forged = []
    r = copy.deepcopy(rp); r["zeta6"] = "1/64"; forged.append(r)
    r = copy.deepcopy(rg); r["zeta6"] = fmt(zeta_pure(6)); forged.append(r)
    r = copy.deepcopy(rh); r["zeta5"] = "1/32"; forged.append(r)
    r = copy.deepcopy(rp); r["separates_all_finite_modifications"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["d0_spectrum_supplied"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["head_below_16"] = ["2", "4", "8", "16"]; forged.append(r)
    r = copy.deepcopy(rp); del r["zeta6"]; forged.append(r)
    r = copy.deepcopy(rp); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(rp); r["format"] = "wst-d0-spectral-id-rev54-v1"; forged.append(r)
    for r in forged:
        check(not check_record(r), "forged record rejected")
    print(f"verify_d0_spectral_id_rev55: {CHECKS} checks, rc 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
