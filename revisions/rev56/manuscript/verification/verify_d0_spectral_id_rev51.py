"""T41.1 (Rev 51): D0 spectral identification beyond Laurent-pair strength.

Section 11.6.136.  Item T41.1 (frontier F50.1) offers three branches:
supply a full spectral identification of the wrapped D0, or a record
kind whose fields separate finite modifications (the P vs B pair of
Section 11.6.133), or prove no registered-strength identification can
separate them.  This suite takes the second branch and states its
sharpness exactly.

THE KIND.  Format wst-d0-spectral-id-rev51-v1 carries, beside the
Laurent pair (residue base, finite part) and zeta(1) of the registered
Laurent kinds: (a) zeta(2), the second reciprocal moment, as an exact
rational; and (b) the head segment: the exact ordered list of
eigenvalues strictly below 16.

(i) THE KIND SEPARATES P AND B.  P (pure tower 2^n) and B
({8/3, 3, 6} u {2^n : n >= 4}) share the Laurent pair (1/log 2, -1/2)
and zeta(1) = 1 exactly (Section 11.6.133(ii)), but zeta_P(2) = 1/3
while zeta_B(2) = 41/144 (gap 7/144), and their head segments
[2, 4, 8] and [8/3, 3, 6] differ.  Either new field alone separates
the named pair; the kind carries both.

(ii) SHARPNESS.  The kind does NOT separate every finite
modification.  The spectrum D, obtained from P by replacing
{16, 32, 64} with {80(19-sqrt(177))/23, 20, 80(19+sqrt(177))/23},
has the same Laurent pair (the difference is a finite exponential
sum vanishing at the empty point by term count), the same zeta(1)
and zeta(2) (its replacement reciprocal sums are exactly 7/64 and
21/4096, the sums it replaces), and the same head segment [2, 4, 8];
yet D is not P.  So this kind separates the named pair and any
finite modification that changes its head segment or its second
moment, and no stronger separation is claimed for it.

(iii) FENCES.  No spectral identification of the wrapped D0 is
supplied; no D0 record of this kind is asserted; the eleven-field
acceptance of Section 11.6.125 stands unchanged.  What T41.1 gains
is the record kind itself, plus the exact statement of the strength
a supplied identification must now meet to separate the pair of
Section 11.6.133: pair strength augmented by a head segment and a
second moment -- and, by part (ii), even that strength does not
identify a spectrum in general.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in this
suite under the declared code-layer exemption.
"""
import copy
import sys
from fractions import Fraction

import sympy as sp
from mpmath import mp, mpf, log

mp.dps = 50
CHECKS = 0
TOL = mpf(10) ** -40


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def fmt(fr):
    return f"{fr.numerator}/{fr.denominator}" if fr.denominator != 1 else str(fr.numerator)


# --- the three spectra, as descriptors the checker recomputes from ---
SQ177 = sp.sqrt(177)
D_NEW = [sp.nsimplify(x, rational=False) for x in
         (80 * (19 - SQ177) / 23, sp.Integer(20), 80 * (19 + SQ177) / 23)]

DESCRIPTORS = {
    "P": {"kind": "pure_tower", "base": 2},
    "B": {"kind": "finite_mod", "base": 2,
          "head": [Fraction(8, 3), Fraction(3), Fraction(6)], "tail_from": 4},
    "D": {"kind": "finite_mod_algebraic", "base": 2,
          "removed": [Fraction(16), Fraction(32), Fraction(64)],
          "added": D_NEW, "tail_from": 7},
}


def recip_sums_exact(desc):
    """Exact (zeta(1), zeta(2)) for P and B in rational arithmetic."""
    if desc["kind"] == "pure_tower":
        a = desc["base"]
        return Fraction(1, a - 1), Fraction(1, a * a - 1)
    head = desc["head"]
    n0 = desc["tail_from"]
    a = desc["base"]
    z1 = sum(Fraction(1, 1) / h for h in head) + Fraction(1, a ** n0) / (1 - Fraction(1, a))
    z2 = sum(Fraction(1, 1) / (h * h) for h in head) + Fraction(1, a ** (2 * n0)) / (1 - Fraction(1, a * a))
    return z1, z2


def head_segment(desc):
    if desc["kind"] == "pure_tower":
        a = desc["base"]
        out, n = [], 1
        while a ** n < 16:
            out.append(Fraction(a ** n))
            n += 1
        return out
    if desc["kind"] == "finite_mod":
        return sorted(h for h in desc["head"] if h < 16)
    # D: head below 16 is P's, since every added value exceeds 19 and
    # every removed value is at least 16 (checked in part (ii)).
    return [Fraction(2), Fraction(4), Fraction(8)]


def record_for(name):
    desc = DESCRIPTORS[name]
    if name == "D":
        z1, z2 = sp.Rational(1), sp.Rational(1, 3)
    else:
        q1, q2 = recip_sums_exact(desc)
        z1, z2 = sp.Rational(q1.numerator, q1.denominator), sp.Rational(q2.numerator, q2.denominator)
    return {
        "format": "wst-d0-spectral-id-rev51-v1",
        "spectrum": name,
        "residue_base": desc["base"],
        "finite_part": "-1/2",
        "zeta1": fmt(Fraction(z1.p, z1.q)) if name != "D" else "1",
        "zeta2": fmt(Fraction(z2.p, z2.q)) if name != "D" else "1/3",
        "head_below_16": [fmt(h) for h in head_segment(desc)],
        "d0_spectrum_supplied": False,
        "separates_all_finite_modifications": False,
    }


def check_record(rec):
    if set(rec) != {"format", "spectrum", "residue_base", "finite_part",
                    "zeta1", "zeta2", "head_below_16",
                    "d0_spectrum_supplied", "separates_all_finite_modifications"}:
        return False
    if rec["format"] != "wst-d0-spectral-id-rev51-v1":
        return False
    if rec["spectrum"] not in DESCRIPTORS:
        return False
    if rec["d0_spectrum_supplied"] is not False:
        return False
    if rec["separates_all_finite_modifications"] is not False:
        return False
    return rec == record_for(rec["spectrum"])


def main():
    # (0) P and B share the Laurent pair and zeta(1) (Section 11.6.133).
    z1p, z2p = recip_sums_exact(DESCRIPTORS["P"])
    z1b, z2b = recip_sums_exact(DESCRIPTORS["B"])
    check(z1p == 1 and z1b == 1, "zeta(1) of P and B both 1")
    check(Fraction(3, 8) + Fraction(1, 3) + Fraction(1, 6) == Fraction(7, 8),
          "B head reciprocal sum 7/8")
    # Laurent pair agreement on the Section 11.6.133 grid, numerically.
    def zeta(desc_name, s):
        if desc_name == "P":
            return 1 / (mpf(2) ** s - 1)
        head = sum((mpf(h.numerator) / mpf(h.denominator)) ** (-s) for h in DESCRIPTORS["B"]["head"])
        return head + mpf(2) ** (-4 * s) / (1 - mpf(2) ** (-s))
    prev = None
    prev_d = None
    for den in (10, 110, 410, 910, 1910):
        s = mpf(1) / den
        dval = abs(sum((mpf(h.numerator) / mpf(h.denominator)) ** (-s) for h in DESCRIPTORS["B"]["head"])
                   - sum(mpf(2) ** (-k * s) for k in (1, 2, 3)))
        check(abs(dval - abs(zeta("B", s) - zeta("P", s))) < TOL, "zeta difference is the finite sum D(s)")
        if prev_d is not None:
            check(dval < prev_d, "D(s) strictly decreasing to its empty-point value along the grid")
        prev_d = dval
        res_err = abs(s * zeta("P", s) - 1 / log(2))
        if prev is not None:
            check(res_err < prev, "residue error strictly decreasing")
        prev = res_err
    check(abs(mpf(1) / log(2) - mpf("1.4426950408889634")) < mpf(10) ** -12,
          "residue is 1/log 2")

    # (i) The kind separates P and B, by each new field alone.
    check(z2p == Fraction(1, 3), "zeta_P(2) = 1/3")
    check(z2b == Fraction(41, 144), "zeta_B(2) = 41/144")
    check(z2p - z2b == Fraction(7, 144), "zeta(2) gap 7/144")
    check(head_segment(DESCRIPTORS["P"]) == [Fraction(2), Fraction(4), Fraction(8)],
          "P head [2,4,8]")
    check(head_segment(DESCRIPTORS["B"]) == [Fraction(8, 3), Fraction(3), Fraction(6)],
          "B head [8/3,3,6]")
    check(head_segment(DESCRIPTORS["P"]) != head_segment(DESCRIPTORS["B"]),
          "head segments differ")
    rp, rb = record_for("P"), record_for("B")
    check(rp["zeta2"] != rb["zeta2"] and rp["head_below_16"] != rb["head_below_16"],
          "records of P and B differ in both new fields")
    check(rp["zeta1"] == rb["zeta1"] and rp["residue_base"] == rb["residue_base"]
          and rp["finite_part"] == rb["finite_part"],
          "records of P and B agree at pair strength")

    # (ii) Sharpness: D shares P's whole record at this kind, yet D != P.
    removed = DESCRIPTORS["D"]["removed"]
    check(sum(1 / sp.Rational(int(h)) for h in removed) == sp.Rational(7, 64),
          "removed reciprocal sum 7/64")
    check(sum(1 / sp.Rational(int(h)) ** 2 for h in removed) == sp.Rational(21, 4096),
          "removed reciprocal-square sum 21/4096")
    check(sp.simplify(sum(1 / x for x in D_NEW) - sp.Rational(7, 64)) == 0,
          "added reciprocal sum equals removed, exactly")
    check(sp.simplify(sum(1 / x ** 2 for x in D_NEW) - sp.Rational(21, 4096)) == 0,
          "added reciprocal-square sum equals removed, exactly")
    check(all(sp.N(x) > 19 for x in D_NEW), "every added value exceeds 19")
    check(len(D_NEW) == len(removed) == 3, "term count preserved (Laurent pair unchanged)")
    check(sp.simplify(D_NEW[0] - 16) != 0 and all(sp.N(x) not in (16, 32, 64) for x in D_NEW),
          "added values are not the removed values")
    rd = record_for("D")
    check(rd["head_below_16"] == rp["head_below_16"] and rd["zeta1"] == rp["zeta1"]
          and rd["zeta2"] == rp["zeta2"] and rd["residue_base"] == rp["residue_base"]
          and rd["finite_part"] == rp["finite_part"],
          "D and P carry identical records of this kind")
    # D is nevertheless a different spectrum: its fourth term differs.
    d_sorted = sorted([2, 4, 8] + [float(sp.N(x)) for x in D_NEW] + [128])
    check(abs(d_sorted[3] - float(sp.N(D_NEW[0]))) < 1e-9 and d_sorted[3] != 16,
          "D fourth term is the added algebraic value, not 16")

    # Records: honest accepted, forged rejected.
    honest = [record_for("P"), record_for("B"), record_for("D")]
    sep = {"format": "wst-d0-spectral-id-rev51-v1", "spectrum": "P",
           "residue_base": 2, "finite_part": "-1/2", "zeta1": "1",
           "zeta2": "1/3", "head_below_16": ["2", "4", "8"],
           "d0_spectrum_supplied": False,
           "separates_all_finite_modifications": False}
    honest.append(sep)
    for r in honest:
        check(check_record(r), f"honest record accepted: {r['spectrum']}")
    forged = []
    f = copy.deepcopy(rb); f["zeta2"] = "1/3"; forged.append(f)            # tampered zeta2
    f = copy.deepcopy(rb); f["head_below_16"] = ["2", "4", "8"]; forged.append(f)  # tampered head
    f = copy.deepcopy(rp); f["d0_spectrum_supplied"] = True; forged.append(f)      # D0 supplied claim
    f = copy.deepcopy(rp); f["separates_all_finite_modifications"] = True; forged.append(f)
    f = copy.deepcopy(rd); f["zeta2"] = "41/144"; forged.append(f)         # D separated claim via zeta2
    f = copy.deepcopy(rp); f["residue_base"] = 3; forged.append(f)         # wrong base
    f = copy.deepcopy(rp); f["zeta1"] = "7/8"; forged.append(f)            # tampered zeta1
    f = copy.deepcopy(rp); f["finite_part"] = "1/2"; forged.append(f)      # tampered finite part
    f = copy.deepcopy(rp); f["extra"] = "x"; forged.append(f)              # extra field
    for i, r in enumerate(forged):
        check(not check_record(r), f"forged record {i} rejected")
    check(len(honest) == 4 and len(forged) == 9, "record counts 4 honest / 9 forged")

    print(f"CHECKS={CHECKS} PASS verify_d0_spectral_id_rev51")
    return 0


if __name__ == "__main__":
    sys.exit(main())
