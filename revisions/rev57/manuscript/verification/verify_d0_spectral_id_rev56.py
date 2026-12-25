"""T46.1 (Rev 56): D0 spectral kind beyond sixth-e.s.f. strength.

Section 11.6.177.  Item T46.1 (frontier F55.1) asks for a kind carrying
a seventh-moment field or equivalent separating P/H, or a sharper
obstruction.  This suite takes the supply branch for the kind and
exhibits its sharpness: the Rev 55 kind augmented by zeta(7).

THE KIND.  Format wst-d0-spectral-id-rev56-v1 carries, beside the fields
of the Rev 55 kind (Laurent pair, zeta(1..6), head segment below 16),
one further field: zeta(7), exact rational.

(i) THE KIND SEPARATES P AND H (the pair of Section 11.6.166).
zeta_P(7) = 1/127 while zeta_H(7) = 1/127 - 7/72057594037927936: by
Newton's identities for the seven replaced reciprocals, p7 differs by
+7 * (e7 difference) = 7 * (-1/72057594037927936).  Their Rev 55 fields
are identical (Section 11.6.166(ii)).

(ii) SHARPNESS, WITH THE SIGN CONSTRAINT REVERSED.  The kind does NOT
separate every finite modification.  Let I be P with
{16, 32, 64, 128, 256, 512, 1024, 2048} replaced by the eight algebraic
eigenvalues 1/x_i, where the x_i are the eight roots of the polynomial
with e1..e7 those of {1/16, ..., 1/2048} and
e8 = 257/295147905179352825856 (the original 1/1152921504606846976
plus exactly +1/295147905179352825856 = +1/2^68).  By Newton's
identities the reciprocal power sums agree to seventh order, so
zeta_I(k) = zeta_P(k) = 1/(2^k - 1) for k = 1..7.  Only the eighth
symmetric function differs, by exactly +1/2^68, and the eighth power
sum differs by -1/36893488147419103232 (= -1/2^65), so
zeta_P(8) - zeta_I(8) = 1/36893488147419103232.
SIGN CONSTRAINT: at this instance the admissible perturbation is
POSITIVE at the 2^68 scale -- the opposite sign from Section 11.6.166.
The negative perturbation at the same scale leaves only seven sign
changes in (0, 1/16) (its largest root is not below 1/16; checked
numerically in the campaign work, not in this suite), while the
positive one isolates eight distinct roots in (0, 1/16) by exact
rational sign changes on eight disjoint intervals.  So I's head
segment below 16 is [2, 4, 8], its Laurent pair is P's (eight terms
against eight), and I carries a record of this kind identical to P's
-- yet I is not P: no root equals any of 1/16, ..., 1/2048 (checked
exactly).

(iii) FENCES.  No spectral identification of the wrapped D0 is
supplied; the eleven-field acceptance of Section 11.6.125 stands
unchanged.  Sharpness is proved for this registered field list by
exhibition (the instance k = 7 of the mechanism named in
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

# G data (Rev 54/55 sharpness example).
ZETA_G6 = Fraction(1, 63) - Fraction(6, 562949953421312)
ZETA_G7 = Fraction(288230376151655737, 36605257771267391488)
# H data (Rev 55 sharpness example).
ZETA_H7 = Fraction(1, 127) - Fraction(7, 72057594037927936)

# I data (this pass): eight removed reciprocals 1/16 .. 1/2048.
REMOVED8 = [Fraction(16), Fraction(32), Fraction(64), Fraction(128),
            Fraction(256), Fraction(512), Fraction(1024), Fraction(2048)]
I_E = (Fraction(255, 2048), Fraction(10795, 2097152),
       Fraction(97155, 1073741824), Fraction(200787, 274877906944),
       Fraction(97155, 35184372088832), Fraction(10795, 2251799813685248),
       Fraction(255, 72057594037927936))
I_E8_NEW = Fraction(257, 295147905179352825856)
I_E8_OLD = Fraction(1, 1152921504606846976)
I_INTERVALS = [(Fraction(247, 500000), Fraction(99, 200000)),
               (Fraction(963, 1000000), Fraction(241, 250000)),
               (Fraction(1961, 1000000), Fraction(981, 500000)),
               (Fraction(3903, 1000000), Fraction(61, 15625)),
               (Fraction(1953, 250000), Fraction(7813, 1000000)),
               (Fraction(1953, 125000), Fraction(1, 64)),
               (Fraction(1, 32), Fraction(31251, 1000000)),
               (Fraction(62499, 1000000), Fraction(1, 16))]


def poly_i(x, e8=I_E8_NEW):
    return (x ** 8 - I_E[0] * x ** 7 + I_E[1] * x ** 6 - I_E[2] * x ** 5
            + I_E[3] * x ** 4 - I_E[4] * x ** 3 + I_E[5] * x ** 2
            - I_E[6] * x + e8)


def zeta_pure(k):
    return Fraction(1, 2 ** k - 1)


def zeta_B(k):
    head = sum(Fraction(1, 1) / h ** k for h in B_HEAD)
    tail = Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))
    return head + tail


def zeta_of(name, k):
    if name in ("P", "I"):
        return zeta_pure(k)
    if name == "H":
        return zeta_pure(k) if k <= 6 else ZETA_H7
    if name == "G":
        if k <= 5:
            return zeta_pure(k)
        return ZETA_G6 if k == 6 else ZETA_G7
    if name == "B":
        return zeta_B(k)
    raise KeyError(name)


def record_for(name):
    z = [zeta_of(name, k) for k in (1, 2, 3, 4, 5, 6, 7)]
    head = B_HEAD if name == "B" else P_HEAD
    return {
        "format": "wst-d0-spectral-id-rev56-v1",
        "spectrum": name,
        "residue_base": 2,
        "finite_part": "-1/2",
        "zeta1": fmt(z[0]),
        "zeta2": fmt(z[1]),
        "zeta3": fmt(z[2]),
        "zeta4": fmt(z[3]),
        "zeta5": fmt(z[4]),
        "zeta6": fmt(z[5]),
        "zeta7": fmt(z[6]),
        "head_below_16": [fmt(h) for h in head],
        "d0_spectrum_supplied": False,
        "separates_all_finite_modifications": False,
    }


FIELDS = {"format", "spectrum", "residue_base", "finite_part", "zeta1",
          "zeta2", "zeta3", "zeta4", "zeta5", "zeta6", "zeta7",
          "head_below_16", "d0_spectrum_supplied",
          "separates_all_finite_modifications"}


def check_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-d0-spectral-id-rev56-v1":
        return False
    if rec["spectrum"] not in ("P", "B", "G", "H", "I"):
        return False
    if rec["d0_spectrum_supplied"] is not False:
        return False
    if rec["separates_all_finite_modifications"] is not False:
        return False
    return rec == record_for(rec["spectrum"])


def main():
    # (i) the kind separates P and H; zeta(7) alone does.
    check(zeta_pure(7) == Fraction(1, 127), "zeta_P(7) = 1/127")
    check(ZETA_H7 == Fraction(72057594037927047, 9151314442816847872),
          "zeta_H(7) exact")
    rp, rh = record_for("P"), record_for("H")
    check(all(rp[f] == rh[f] for f in ("zeta1", "zeta2", "zeta3", "zeta4",
                                       "zeta5", "zeta6", "head_below_16")),
          "P and H agree in every Rev 55 field")
    check(rp["zeta7"] != rh["zeta7"], "P and H differ in zeta7 alone")
    check(zeta_pure(7) - ZETA_H7 == Fraction(7, 72057594037927936),
          "zeta(7) gap")
    rg = record_for("G")
    check(rg["zeta7"] == fmt(ZETA_G7), "zeta_G(7) exact value carried")

    # (0) I data: eight removed reciprocals, symmetric functions, Newton.
    recips8 = [Fraction(1, 1) / h for h in REMOVED8]
    p8 = [sum(x ** k for x in recips8) for k in range(1, 9)]
    coeff = [Fraction(1)]
    for r in recips8:
        nxt = [Fraction(0)] * (len(coeff) + 1)
        for i, c in enumerate(coeff):
            nxt[i] += c
            nxt[i + 1] += -c * r
        coeff = nxt
    es = [((-1) ** k) * coeff[k] for k in range(9)]
    check(es[1:8] == list(I_E), "I e1..e7 match the registered values")
    check(es[8] == I_E8_OLD == Fraction(256, 295147905179352825856),
          "original e8")
    check(I_E8_NEW - I_E8_OLD == Fraction(1, 295147905179352825856),
          "new e8 differs by +1/2^68 (positive, opposite sign to Sec. 11.6.166)")
    for x in recips8:
        check(poly_i(x, I_E8_OLD) == 0, "original I polynomial root check")
        check(poly_i(x) != 0, "removed reciprocal is not a new I root")
    # Newton for k=8: p8(new) = p8(old) - 8 * (e8 difference) in the
    # alternating convention verified against the full Newton identity.
    check(p8[7] - 8 * (I_E8_NEW - I_E8_OLD) ==
          I_E[0] * p8[6] - I_E[1] * p8[5] + I_E[2] * p8[4]
          - I_E[3] * p8[3] + I_E[4] * p8[2] - I_E[5] * p8[1]
          + I_E[6] * p8[0] - 8 * I_E8_NEW,
          "Newton p8 under the new e8")
    check(Fraction(1, 255) - (zeta_pure(8) - p8[7]
          + (p8[7] - 8 * (I_E8_NEW - I_E8_OLD))) ==
          Fraction(1, 36893488147419103232), "zeta(8) gap for I")

    # (ii) sharpness: eight roots isolated in (0, 1/16), records identical.
    prev_hi = Fraction(0)
    for lo, hi in I_INTERVALS:
        check(Fraction(0) < lo < hi <= Fraction(1, 16),
              "I interval inside (0,1/16]")
        check(lo > prev_hi or prev_hi == 0, "I intervals disjoint and ordered")
        prev_hi = hi
        check(poly_i(lo) * poly_i(hi) < 0, "exact I sign change on interval")
    ri = record_for("I")
    check(ri == {**rp, "spectrum": "I"}, "I and P records identical apart from name")
    check(len(REMOVED8) == 8, "term count preserved (Laurent pair unchanged)")
    rb = record_for("B")
    check(rb["zeta7"] != rp["zeta7"], "B separated as well")

    # Records: honest accepted, forged rejected.
    honest = [record_for(n) for n in ("P", "B", "G", "H", "I")]
    for r in honest:
        check(check_record(r), "honest record accepted")
    forged = []
    r = copy.deepcopy(rp); r["zeta7"] = "1/128"; forged.append(r)
    r = copy.deepcopy(rh); r["zeta7"] = fmt(zeta_pure(7)); forged.append(r)
    r = copy.deepcopy(ri); r["zeta6"] = "1/64"; forged.append(r)
    r = copy.deepcopy(rp); r["separates_all_finite_modifications"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["d0_spectrum_supplied"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["head_below_16"] = ["2", "4", "8", "16"]; forged.append(r)
    r = copy.deepcopy(rp); del r["zeta7"]; forged.append(r)
    r = copy.deepcopy(rp); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(rp); r["format"] = "wst-d0-spectral-id-rev55-v1"; forged.append(r)
    for r in forged:
        check(not check_record(r), "forged record rejected")
    print(f"verify_d0_spectral_id_rev56: {CHECKS} checks, rc 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
