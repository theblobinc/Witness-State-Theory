"""T47.1 (Rev 57): D0 spectral kind beyond seventh-e.s.f. strength.

Section 11.6.186.  Item T47.1 (frontier F56.1) asks for a kind carrying
an eighth-moment field or equivalent separating P/I, or a sharper
obstruction.  This suite takes the supply branch for the kind and
exhibits its sharpness: the Rev 56 kind augmented by zeta(8).

THE KIND.  Format wst-d0-spectral-id-rev57-v1 carries, beside the fields
of the Rev 56 kind (Laurent pair, zeta(1..7), head segment below 16),
one further field: zeta(8), exact rational.

(i) THE KIND SEPARATES P AND I (the pair of Section 11.6.177).
zeta_P(8) = 1/255 while zeta_I(8) = 1/255 - 1/36893488147419103232:
by Newton's identities for the eight replaced reciprocals, p8 differs
by -8 * (e8 difference) = -8 * (1/295147905179352825856).  Their Rev 56
fields are identical (Section 11.6.177(ii)).

(ii) SHARPNESS, WITH THE SIGN CONSTRAINT REVERSED AGAIN.  The kind does
NOT separate every finite modification.  Let J be P with
{16, 32, 64, 128, 256, 512, 1024, 2048, 4096} replaced by the nine
algebraic eigenvalues 1/x_i, where the x_i are the nine roots of the
polynomial with e1..e8 those of {1/16, ..., 1/4096} and
e9 = 511/2417851639229258349412352 (the original
1/4722366482869645213696 = 512/2417851639229258349412352, minus exactly
1/2417851639229258349412352 = 1/2^81).  By Newton's identities the
reciprocal power sums agree to eighth order, so
zeta_J(k) = zeta_P(k) = 1/(2^k - 1) for k = 1..8.  Only the ninth
symmetric function differs, by exactly -1/2^81, and the ninth power
sum differs by 9 * (-1/2^81), so
zeta_J(9) = 1/511 - 9/2417851639229258349412352.
SIGN CONSTRAINT: at this instance the admissible perturbation is
NEGATIVE at the 2^81 scale -- the opposite sign from
Section 11.6.177, restoring the sign of Section 11.6.166 (the
constraint alternates with the instance).  The positive perturbation
at the same scale puts its largest root above 1/16 (checked exactly:
the perturbed polynomial at 1/16 takes the value -1/2^81 relative to
the unperturbed root there, moving the root across 1/16), while the
negative one isolates nine distinct roots in (0, 1/16) by exact
rational sign changes on nine disjoint intervals.  So J's head
segment below 16 is [2, 4, 8], its Laurent pair is P's (nine terms
against nine), and J carries a record of this kind identical to P's
-- yet J is not P: no root equals any of 1/16, ..., 1/4096 (checked
exactly).

(iii) FENCES.  No spectral identification of the wrapped D0 is
supplied; the eleven-field acceptance of Section 11.6.125 stands
unchanged.  Sharpness is proved for this registered field list by
exhibition (the instance k = 8 of the mechanism named in
Section 11.6.142(iii)), not extended to other field-list shapes.

Code layer (layer-tagged notation): plain 0 is used in this suite
under the declared code-layer exemption.
"""
# WST-BINDING: Proposition 11.6gi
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

# I data (Rev 56 sharpness example): e8 differs by +1/2^68.
I_E8_DIFF = Fraction(1, 295147905179352825856)
ZETA_I8 = Fraction(1, 255) - Fraction(1, 36893488147419103232)

# J data (this pass): nine removed reciprocals 1/16 .. 1/4096.
REMOVED9 = [Fraction(2 ** k) for k in range(4, 13)]
J_E9_OLD = Fraction(1, 4722366482869645213696)
J_E9_NEW = Fraction(511, 2417851639229258349412352)
J_DELTA = Fraction(-1, 2417851639229258349412352)
ZETA_J9 = Fraction(1, 511) + 9 * J_DELTA
J_INTERVALS = [(Fraction(15497, 64000000), Fraction(15753, 64000000)),
               (Fraction(3093, 6400000), Fraction(3157, 6400000)),
               (Fraction(3109, 3200000), Fraction(3141, 3200000)),
               (Fraction(15609, 8000000), Fraction(15641, 8000000)),
               (Fraction(15623, 4000000), Fraction(15627, 4000000)),
               (Fraction(1953, 250000), Fraction(7813, 1000000)),
               (Fraction(31249, 2000000), Fraction(31251, 2000000)),
               (Fraction(62499, 2000000), Fraction(62501, 2000000)),
               (Fraction(62499999, 1000000000), Fraction(1, 16))]


def _es(recips):
    coeff = [Fraction(1)]
    for r in recips:
        nxt = [Fraction(0)] * (len(coeff) + 1)
        for i, c in enumerate(coeff):
            nxt[i] += c
            nxt[i + 1] += -c * r
        coeff = nxt
    return [((-1) ** k) * coeff[k] for k in range(len(recips) + 1)]


RECIPS9 = [Fraction(1, 1) / h for h in REMOVED9]
J_E = _es(RECIPS9)


def poly_j(x, e9=J_E9_NEW):
    e = list(J_E)
    e[9] = e9
    return sum(((-1) ** k) * e[k] * x ** (9 - k) for k in range(10))


def zeta_pure(k):
    return Fraction(1, 2 ** k - 1)


def zeta_B(k):
    head = sum(Fraction(1, 1) / h ** k for h in B_HEAD)
    tail = Fraction(1, 2 ** (4 * k)) / (1 - Fraction(1, 2 ** k))
    return head + tail


def zeta_of(name, k):
    if name in ("P", "J"):
        return zeta_pure(k)
    if name == "I":
        return zeta_pure(k) if k <= 7 else ZETA_I8
    if name == "B":
        return zeta_B(k)
    raise KeyError(name)


def record_for(name):
    z = [zeta_of(name, k) for k in (1, 2, 3, 4, 5, 6, 7, 8)]
    head = B_HEAD if name == "B" else P_HEAD
    rec = {"format": "wst-d0-spectral-id-rev57-v1", "spectrum": name,
           "residue_base": 2, "finite_part": "-1/2",
           "head_below_16": [fmt(h) for h in head],
           "d0_spectrum_supplied": False,
           "separates_all_finite_modifications": False}
    for i, v in enumerate(z, start=1):
        rec[f"zeta{i}"] = fmt(v)
    return rec


FIELDS = {"format", "spectrum", "residue_base", "finite_part",
          "head_below_16", "d0_spectrum_supplied",
          "separates_all_finite_modifications"} | {f"zeta{i}" for i in range(1, 9)}


def check_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-d0-spectral-id-rev57-v1":
        return False
    if rec["spectrum"] not in ("P", "B", "I", "J"):
        return False
    if rec["d0_spectrum_supplied"] is not False:
        return False
    if rec["separates_all_finite_modifications"] is not False:
        return False
    return rec == record_for(rec["spectrum"])


def main():
    # (i) the kind separates P and I; zeta(8) alone does.
    check(zeta_pure(8) == Fraction(1, 255), "zeta_P(8) = 1/255")
    check(Fraction(1, 255) - ZETA_I8 == Fraction(1, 36893488147419103232),
          "zeta(8) gap for I = 1/2^65")
    check(Fraction(1, 36893488147419103232) == 8 * I_E8_DIFF,
          "gap is 8 times the e8 difference (Newton)")
    rp, ri = record_for("P"), record_for("I")
    check(all(rp[f] == ri[f] for f in
              tuple(f"zeta{i}" for i in range(1, 8)) + ("head_below_16",)),
          "P and I agree in every Rev 56 field")
    check(rp["zeta8"] != ri["zeta8"], "P and I differ in zeta8 alone")

    # (0) J data: nine removed reciprocals, symmetric functions, Newton.
    check(len(REMOVED9) == 9, "nine terms replaced")
    check(J_E[9] == J_E9_OLD, "original e9 = 1/2^72")
    check(J_E9_NEW - J_E9_OLD == J_DELTA == Fraction(-1, 2 ** 81),
          "new e9 differs by -1/2^81 (negative, opposite sign to Sec. 11.6.177)")
    check(J_E[8] == Fraction(511, 295147905179352825856), "J e8 exact")
    check(J_E[1] == Fraction(511, 4096), "J e1 exact")
    for x in RECIPS9:
        check(poly_j(x, J_E9_OLD) == 0, "original J polynomial root check")
        check(poly_j(x) != 0, "removed reciprocal is not a new J root")
    p = [None] + [sum(x ** k for x in RECIPS9) for k in range(1, 10)]

    def p9_of(e9):
        return (sum(((-1) ** (i - 1)) * J_E[i] * p[9 - i] for i in range(1, 9))
                + 9 * e9)
    check(p9_of(J_E9_OLD) == p[9], "Newton p9 reproduces the replaced sum")
    check(p9_of(J_E9_NEW) - p[9] == 9 * J_DELTA, "p9 differs by 9 * delta")
    check(ZETA_J9 == Fraction(1, 511) - Fraction(9, 2417851639229258349412352),
          "zeta_J(9) exact")
    # Sign constraint: the positive perturbation moves the largest root
    # across 1/16 (poly at 1/16 changes sign relative to the negative case).
    check(poly_j(Fraction(1, 16)) > 0, "negative delta: poly(1/16) > 0, largest root below 1/16")
    check(poly_j(Fraction(1, 16), J_E9_OLD + Fraction(1, 2 ** 81)) < 0,
          "positive delta: poly(1/16) < 0, largest root above 1/16")

    # (ii) sharpness: nine roots isolated in (0, 1/16), records identical.
    prev_hi = Fraction(0)
    for lo, hi in J_INTERVALS:
        check(Fraction(0) < lo < hi <= Fraction(1, 16),
              "J interval inside (0,1/16]")
        check(lo > prev_hi or prev_hi == 0, "J intervals disjoint and ordered")
        prev_hi = hi
        check(poly_j(lo) * poly_j(hi) < 0, "exact J sign change on interval")
    rj = record_for("J")
    check(rj == {**rp, "spectrum": "J"}, "J and P records identical apart from name")
    rb = record_for("B")
    check(rb["zeta8"] != rp["zeta8"], "B separated as well")

    # Records: honest accepted, forged rejected.
    honest = [record_for(n) for n in ("P", "B", "I", "J")]
    for r in honest:
        check(check_record(r), "honest record accepted")
    forged = []
    r = copy.deepcopy(rp); r["zeta8"] = "1/256"; forged.append(r)
    r = copy.deepcopy(ri); r["zeta8"] = fmt(zeta_pure(8)); forged.append(r)
    r = copy.deepcopy(rj); r["zeta7"] = "1/128"; forged.append(r)
    r = copy.deepcopy(rp); r["separates_all_finite_modifications"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["d0_spectrum_supplied"] = True; forged.append(r)
    r = copy.deepcopy(rp); r["head_below_16"] = ["2", "4", "8", "16"]; forged.append(r)
    r = copy.deepcopy(rp); del r["zeta8"]; forged.append(r)
    r = copy.deepcopy(rp); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(rp); r["format"] = "wst-d0-spectral-id-rev56-v1"; forged.append(r)
    for r in forged:
        check(not check_record(r), "forged record rejected")
    print(f"verify_d0_spectral_id_rev57: {CHECKS} checks, rc 0")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
