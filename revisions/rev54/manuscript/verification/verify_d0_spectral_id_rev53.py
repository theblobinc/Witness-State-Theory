"""T43.1 (Rev 53): D0 spectral identification beyond third-moment strength.

Section 11.6.146.  Item T43.1 (frontier F52.1) asks for a record kind
separating finite modifications at fourth-e.s.f. strength, or a sharper
obstruction.  This suite takes the supply branch for the kind and then
exhibits its sharpness: the Rev 52 kind augmented by a fourth moment.

THE KIND.  Format wst-d0-spectral-id-rev53-v1 carries, beside the
Laurent pair and zeta(1) of the registered Laurent kinds, the fields of
the Rev 52 kind (zeta(2), zeta(3), head segment below 16) and one
further field: zeta(4), the fourth reciprocal moment, exact rational.

(i) THE KIND SEPARATES P AND E (the pair of Section 11.6.142).
zeta_P(4) = 1/15 while zeta_E(4) = 20971517/314572800, a gap of exactly
1/104857600: by Newton's identities for the four replaced reciprocals,
p4 differs by -4 * (e4 difference) = -4/419430400.  Their Rev 52 fields
are identical (Section 11.6.142(ii)).

(ii) SHARPNESS.  The kind does NOT separate every finite modification.
Let F be P with {16, 32, 64, 128, 256} replaced by the five algebraic
eigenvalues 1/x_i, where the x_i are the five roots of
  t^5 - (31/256) t^4 + (155/32768) t^3 - (155/2097152) t^2
      + (31/67108864) t - 1023/1099511627776.
The first four elementary symmetric functions of the x_i equal those
of {1/16, 1/32, 1/64, 1/128, 1/256} (e1 = 31/256, e2 = 155/32768,
e3 = 155/2097152, e4 = 31/67108864), so by Newton's identities the
reciprocal power sums agree to fourth order: the replacement
contributes exactly 31/256, 341/65536, 4681/16777216, 69905/4294967296
to zeta(1..4) -- the sums it replaces.  Hence zeta_F(k) = zeta_P(k) =
1/(2^k - 1) for k = 1,2,3,4.  Only the fifth symmetric function
differs: 1023/1099511627776 against the original 1/1073741824
(= 1024/1099511627776), by exactly -1/1099511627776.  The five roots
are distinct, positive and below 1/16, proved by exact rational sign
changes of the polynomial on five disjoint intervals inside
(0, 1/16); a degree-5 polynomial with a sign change on each of five
disjoint intervals has exactly one root in each, hence no others.
So every eigenvalue of F beyond the head exceeds 16, the head segment
below 16 is [2, 4, 8] as for P, the term count is preserved (5 against
5, so the Laurent pair is unchanged by the finite-difference argument
of Section 11.6.133), and F carries a record of this kind identical to
P's -- yet F is not P: no root equals any of 1/16, ..., 1/256 (the
polynomial does not vanish at any of them, checked exactly).

(iii) FENCES.  No spectral identification of the wrapped D0 is
supplied; no D0 record of this kind is asserted; the eleven-field
acceptance of Section 11.6.125 stands unchanged.  The sharpness is
proved for this registered field list by exhibition (the instance
k = 4 of the mechanism named in Section 11.6.142(iii)), and is not
extended to field lists of other shapes.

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


# --- spectra data -----------------------------------------------------
P_HEAD = [Fraction(2), Fraction(4), Fraction(8)]
B_HEAD = [Fraction(8, 3), Fraction(3), Fraction(6)]
REMOVED = [Fraction(16), Fraction(32), Fraction(64), Fraction(128), Fraction(256)]
E1, E2, E3, E4 = (Fraction(31, 256), Fraction(155, 32768),
                  Fraction(155, 2097152), Fraction(31, 67108864))
E5_NEW = Fraction(1023, 1099511627776)
E5_OLD = Fraction(1, 1073741824)
ZETA_E4 = Fraction(20971517, 314572800)
# disjoint rational intervals in (0, 1/16), one root of the F-polynomial each
INTERVALS = [(Fraction(389, 100000), Fraction(39, 10000)),
             (Fraction(783, 100000), Fraction(49, 6250)),
             (Fraction(1561, 100000), Fraction(781, 50000)),
             (Fraction(1, 32), Fraction(1563, 50000)),
             (Fraction(6249, 100000), Fraction(624999, 10000000))]


def poly(x, e5=E5_NEW):
    return x ** 5 - E1 * x ** 4 + E2 * x ** 3 - E3 * x ** 2 + E4 * x - e5


def zeta_pure(k):
    return Fraction(1, 2 ** k - 1)


def zeta_B(k):
    head = sum(Fraction(1, 1) / h ** k for h in B_HEAD)
    tail = Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))
    return head + tail


def zeta_of(name, k):
    if name == "P" or name == "F":
        return zeta_pure(k)
    if name == "E":
        return zeta_pure(k) if k <= 3 else ZETA_E4
    if name == "B":
        return zeta_B(k)
    raise KeyError(name)


def record_for(name):
    z = [zeta_of(name, k) for k in (1, 2, 3, 4)]
    head = B_HEAD if name == "B" else P_HEAD
    return {
        "format": "wst-d0-spectral-id-rev53-v1",
        "spectrum": name,
        "residue_base": 2,
        "finite_part": "-1/2",
        "zeta1": fmt(z[0]),
        "zeta2": fmt(z[1]),
        "zeta3": fmt(z[2]),
        "zeta4": fmt(z[3]),
        "head_below_16": [fmt(h) for h in head],
        "d0_spectrum_supplied": False,
        "separates_all_finite_modifications": False,
    }


FIELDS = {"format", "spectrum", "residue_base", "finite_part", "zeta1",
          "zeta2", "zeta3", "zeta4", "head_below_16", "d0_spectrum_supplied",
          "separates_all_finite_modifications"}


def check_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-d0-spectral-id-rev53-v1":
        return False
    if rec["spectrum"] not in ("P", "B", "E", "F"):
        return False
    if rec["d0_spectrum_supplied"] is not False:
        return False
    if rec["separates_all_finite_modifications"] is not False:
        return False
    return rec == record_for(rec["spectrum"])


def main():
    # (0) removed segment: power sums and symmetric functions, exact.
    recips = [Fraction(1, 1) / h for h in REMOVED]
    p = [sum(x ** k for x in recips) for k in (1, 2, 3, 4, 5)]
    check(p == [Fraction(31, 256), Fraction(341, 65536),
                Fraction(4681, 16777216), Fraction(69905, 4294967296),
                Fraction(1082401, 1099511627776)],
          "removed reciprocal power sums")
    check(p[0] == E1, "e1 = p1")
    check((E1 * p[0] - p[1]) / 2 == E2, "e2 by Newton")
    check((p[2] - E1 * p[1] + E2 * p[0]) / 3 == E3, "e3 by Newton")
    check((E1 * p[2] - E2 * p[1] + E3 * p[0] - p[3]) / 4 == E4, "e4 by Newton")
    prod = Fraction(1)
    for x in recips:
        prod *= x
    check(prod == E5_OLD == Fraction(1024, 1099511627776), "original e5")
    check(E5_NEW != E5_OLD and E5_OLD - E5_NEW == Fraction(1, 1099511627776),
          "new e5 differs by exactly -1/1099511627776")
    for x in recips:
        check(poly(x, E5_OLD) == 0, "original polynomial root check")

    # (i) the kind separates P and E; zeta(4) alone does (Rev 52 fields agree).
    check(zeta_pure(4) == Fraction(1, 15), "zeta_P(4) = 1/15")
    check(ZETA_E4 == zeta_pure(4) - Fraction(1, 104857600),
          "zeta_E(4) = 1/15 - 1/104857600 (Newton: -4 * de4)")
    check(zeta_pure(4) - ZETA_E4 == Fraction(1, 104857600), "zeta(4) gap")
    rp, re_ = record_for("P"), record_for("E")
    check(all(rp[f] == re_[f] for f in ("zeta1", "zeta2", "zeta3", "head_below_16")),
          "P and E agree in every Rev 52 field")
    check(rp["zeta4"] != re_["zeta4"], "P and E differ in zeta4 alone")

    # (ii) sharpness: the F-polynomial has exactly five roots, all in
    # (0, 1/16), none a removed reciprocal; power sums match by Newton.
    prev_hi = Fraction(0)
    for lo, hi in INTERVALS:
        check(Fraction(0) < lo < hi < Fraction(1, 16), "interval inside (0,1/16)")
        check(lo > prev_hi, "intervals disjoint and ordered")
        prev_hi = hi
        check(poly(lo) * poly(hi) < 0, "exact sign change on interval")
    for x in recips:
        check(poly(x) != 0, "removed reciprocal is not a new root")
    rf = record_for("F")
    check(rf == {**rp, "spectrum": "F"}, "F and P records identical apart from name")
    check(len(REMOVED) == 5, "term count preserved (Laurent pair unchanged)")
    rb = record_for("B")
    check(rb["zeta4"] != rp["zeta4"], "B separated as well")

    # Records: honest accepted, forged rejected.
    honest = [record_for(n) for n in ("P", "B", "E", "F")]
    for r in honest:
        check(check_record(r), "honest record accepted")
    forged = []
    r = copy.deepcopy(rp); r["zeta4"] = "1/16"; forged.append(r)
    r = copy.deepcopy(re_); r["zeta4"] = fmt(zeta_pure(4)); forged.append(r)
    r = copy.deepcopy(rf); r["zeta3"] = "1/8"; forged.append(r)
    r = copy.deepcopy(rp); r["separates_all_finite_modifications"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["d0_spectrum_supplied"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["head_below_16"] = ["2", "4", "8", "16"]; forged.append(r)
    r = copy.deepcopy(rp); del r["zeta4"]; forged.append(r)
    r = copy.deepcopy(rp); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(rp); r["format"] = "wst-d0-spectral-id-rev52-v1"; forged.append(r)
    for r in forged:
        check(not check_record(r), "forged record rejected")
    print(f"verify_d0_spectral_id_rev53: {CHECKS} checks, rc 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
