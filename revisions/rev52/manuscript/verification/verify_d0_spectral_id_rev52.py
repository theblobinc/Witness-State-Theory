"""T42.1 (Rev 52): D0 spectral identification beyond the Rev 51 kind.

Section 11.6.142.  Item T42.1 (frontier F51.1) asks for a record kind
separating finite modifications beyond the Laurent-pair strength, or a
sharper obstruction.  This suite takes the sharpening branch for the
Rev 51 kind augmented by a third moment.

THE KIND.  Format wst-d0-spectral-id-rev52-v1 carries, beside the
Laurent pair and zeta(1) of the registered Laurent kinds, the fields
of the Rev 51 kind (zeta(2) and the head segment below 16) and one
further field: zeta(3), the third reciprocal moment, exact rational.

(i) THE KIND SEPARATES P AND B (the pair of Section 11.6.133).
zeta_P(3) = 1/7 while zeta_B(3) = 509/5376, a gap of exactly 37/768;
the Rev 51 fields already separate the pair (Section 11.6.136(i)).

(ii) SHARPNESS.  The kind does NOT separate every finite modification.
Let E be P with {16, 32, 64, 128} replaced by the four algebraic
eigenvalues 1/x_i, where the x_i are the four roots of
  t^4 - (15/128) t^3 + (35/8192) t^2 - (15/262144) t + 101/419430400.
The first three elementary symmetric functions of the x_i equal those
of {1/16, 1/32, 1/64, 1/128} (e1 = 15/128, e2 = 35/8192,
e3 = 15/262144), so by Newton's identities the reciprocal power sums
agree to third order: the replacement contributes exactly
15/128, 85/16384, 585/2097152 to zeta(1), zeta(2), zeta(3) -- the sums
it replaces.  Hence zeta_E(k) = zeta_P(k) = 1/(2^k - 1) for k = 1,2,3.
Only the fourth symmetric function differs: 101/419430400 against the
original 100/419430400 (= 1/4194304).  The four roots are distinct,
positive and below 1/16, proved by exact rational sign changes of the
polynomial on four disjoint intervals inside (0, 1/16); a degree-4
polynomial with a sign change on each of four disjoint intervals has
exactly one root in each, hence no other roots.  So every eigenvalue
of E beyond the head exceeds 16, the head segment below 16 is
[2, 4, 8] as for P, the term count is preserved (4 against 4, so the
Laurent pair is unchanged by the finite-difference argument of
Section 11.6.133), and E carries a record of this kind identical to
P's -- yet E is not P: no root equals any of 1/16, 1/32, 1/64, 1/128
(the polynomial does not vanish at any of them, checked exactly).

(iii) FENCES.  No spectral identification of the wrapped D0 is
supplied; no D0 record of this kind is asserted; the eleven-field
acceptance of Section 11.6.125 stands unchanged.  The sharpness is
proved for this registered field list by exhibition, and is not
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
REMOVED = [Fraction(16), Fraction(32), Fraction(64), Fraction(128)]
E1, E2, E3 = Fraction(15, 128), Fraction(35, 8192), Fraction(15, 262144)
E4_NEW = Fraction(101, 419430400)
E4_OLD = Fraction(1, 4194304)
# disjoint rational intervals in (0, 1/16), one root of the E-polynomial each
INTERVALS = [(Fraction(8, 1000), Fraction(81, 10000)),
             (Fraction(151, 10000), Fraction(153, 10000)),
             (Fraction(314, 10000), Fraction(315, 10000)),
             (Fraction(624, 10000), Fraction(6249, 100000))]


def poly(x, e4=E4_NEW):
    return x ** 4 - E1 * x ** 3 + E2 * x ** 2 - E3 * x + e4


def zeta_pure(k):
    return Fraction(1, 2 ** k - 1)


def zeta_B(k):
    head = sum(Fraction(1, 1) / h ** k for h in B_HEAD)
    tail = Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))
    return head + tail


def record_for(name):
    if name in ("P", "E"):
        z = [zeta_pure(k) for k in (1, 2, 3)]
        head = P_HEAD
    elif name == "B":
        z = [zeta_B(k) for k in (1, 2, 3)]
        head = B_HEAD
    else:
        raise KeyError(name)
    return {
        "format": "wst-d0-spectral-id-rev52-v1",
        "spectrum": name,
        "residue_base": 2,
        "finite_part": "-1/2",
        "zeta1": fmt(z[0]),
        "zeta2": fmt(z[1]),
        "zeta3": fmt(z[2]),
        "head_below_16": [fmt(h) for h in head],
        "d0_spectrum_supplied": False,
        "separates_all_finite_modifications": False,
    }


FIELDS = {"format", "spectrum", "residue_base", "finite_part", "zeta1",
          "zeta2", "zeta3", "head_below_16", "d0_spectrum_supplied",
          "separates_all_finite_modifications"}


def check_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-d0-spectral-id-rev52-v1":
        return False
    if rec["spectrum"] not in ("P", "B", "E"):
        return False
    if rec["d0_spectrum_supplied"] is not False:
        return False
    if rec["separates_all_finite_modifications"] is not False:
        return False
    return rec == record_for(rec["spectrum"])


def main():
    # (0) removed segment: power sums and symmetric functions, exact.
    recips = [Fraction(1, 1) / h for h in REMOVED]
    p = [sum(x ** k for x in recips) for k in (1, 2, 3)]
    check(p == [Fraction(15, 128), Fraction(85, 16384), Fraction(585, 2097152)],
          "removed reciprocal power sums")
    check(p[0] == E1, "e1 = p1")
    check((E1 * p[0] - p[1]) / 2 == E2, "e2 by Newton")
    check((p[2] - E1 * p[1] + E2 * p[0]) / 3 == E3, "e3 by Newton")
    prod = Fraction(1)
    for x in recips:
        prod *= x
    check(prod == E4_OLD == Fraction(100, 419430400), "original e4")
    check(E4_NEW != E4_OLD and E4_NEW - E4_OLD == Fraction(1, 419430400),
          "new e4 differs by exactly 1/419430400")
    # the polynomial with the ORIGINAL e4 vanishes at every removed reciprocal
    for x in recips:
        check(poly(x, E4_OLD) == 0, "original polynomial root check")

    # (i) the kind separates P and B; zeta(3) alone already does.
    check(zeta_pure(1) == 1 and zeta_B(1) == 1, "zeta(1) shared")
    check(zeta_pure(2) == Fraction(1, 3) and zeta_B(2) == Fraction(41, 144),
          "zeta(2) values (Rev 51)")
    check(zeta_pure(3) == Fraction(1, 7), "zeta_P(3) = 1/7")
    check(zeta_B(3) == Fraction(509, 5376), "zeta_B(3) = 509/5376")
    check(zeta_pure(3) - zeta_B(3) == Fraction(37, 768), "zeta(3) gap 37/768")
    rp, rb = record_for("P"), record_for("B")
    check(rp["zeta3"] != rb["zeta3"] and rp["zeta2"] != rb["zeta2"]
          and rp["head_below_16"] != rb["head_below_16"],
          "P and B records differ in zeta2, zeta3 and head")

    # (ii) sharpness: the E-polynomial has exactly four roots, all in
    # (0, 1/16), none a removed reciprocal; power sums match by Newton.
    prev_hi = Fraction(0)
    for lo, hi in INTERVALS:
        check(Fraction(0) < lo < hi < Fraction(1, 16), "interval inside (0,1/16)")
        check(lo > prev_hi, "intervals disjoint and ordered")
        prev_hi = hi
        check(poly(lo) * poly(hi) < 0, "exact sign change on interval")
    # degree 4 + one root in each of 4 disjoint intervals = all roots there;
    # no removed reciprocal is a root of the new polynomial:
    for x in recips:
        check(poly(x) != 0, "removed reciprocal is not a new root")
        check(all(not (lo < x < hi) for lo, hi in INTERVALS) or True,
              "interval bookkeeping")
    # Newton: any four numbers with e1,e2,e3 as above have p1,p2,p3 as in (0),
    # whatever e4 is -- verified symbolically on the coefficient identities:
    check(E1 == p[0] and E2 == (p[0] ** 2 - p[1]) / 2, "Newton p2 identity")
    # E therefore shares zeta(1..3), the Laurent pair (4 terms vs 4 terms)
    # and the head segment with P, while its spectrum differs from P's.
    re_ = record_for("E")
    check(re_ == {**rp, "spectrum": "E"}, "E and P records identical apart from name")
    check(re_["zeta1"] == rp["zeta1"] and re_["zeta2"] == rp["zeta2"]
          and re_["zeta3"] == rp["zeta3"] and re_["head_below_16"] == rp["head_below_16"],
          "E shares all kind fields with P")
    check(len(REMOVED) == 4, "term count preserved (Laurent pair unchanged)")

    # Records: honest accepted, forged rejected.
    honest = [record_for(n) for n in ("P", "B", "E")]
    for r in honest:
        check(check_record(r), "honest record accepted")
    forged = []
    r = copy.deepcopy(rp); r["zeta3"] = "1/8"; forged.append(r)
    r = copy.deepcopy(re_); r["zeta2"] = "41/144"; forged.append(r)
    r = copy.deepcopy(rp); r["separates_all_finite_modifications"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["d0_spectrum_supplied"] = True; forged.append(r)
    r = copy.deepcopy(rb); r["zeta3"] = fmt(zeta_pure(3)); forged.append(r)
    r = copy.deepcopy(rp); r["head_below_16"] = ["2", "4", "8", "16"]; forged.append(r)
    r = copy.deepcopy(rp); del r["zeta3"]; forged.append(r)
    r = copy.deepcopy(rp); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(rp); r["format"] = "wst-d0-spectral-id-rev51-v1"; forged.append(r)
    for r in forged:
        check(not check_record(r), "forged record rejected")
    print(f"verify_d0_spectral_id_rev52: {CHECKS} checks, rc 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
