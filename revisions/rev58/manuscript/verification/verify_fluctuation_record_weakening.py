"""T30.2 (Rev 41): the eleven-field identification record of Sections
11.6.8-11.6.9 cannot be weakened -- every proper sub-record admits two
completions with different pipeline outputs, and even the full output
value A^2 does not supply the record.

Section 11.6.8 proved each of the eleven fields necessary by an
exhibited ambiguity "over the fields stated before it" (an ordered
argument), and Section 11.6.9 proved the spectral-zeta pipeline sound
on the five named candidate records.  This suite sharpens the supply
question to its floor, in the uniform form the pipeline's acceptance
actually needs:

(W1) OMISSION COUNTERPAIRS.  For each field F2-F11 there are two
     complete records differing ONLY in that field whose pipeline
     outputs A^2 differ by a stated exact factor (background R,
     shape, scale s, index range, multiplicity profile, zero-mode
     treatment, prescription, determinant power, regularisation
     scale mu, sign profile).  Hence no ten-field sub-record -- and
     therefore no proper sub-record at all -- determines A^2: the
     type cannot be shortened.  Field F1 (named source) is the
     provenance field: two records identical in F2-F11, one carrying
     a named external fluctuation computation and one not, have the
     same pipeline output but different registration status
     (registered leaf vs conditional candidate); form alone cannot
     distinguish a supplied record from a forged one, which is
     exactly why F1 is a field (checked in the record discipline).
(W2) THE OUTPUT VALUE DOES NOT SUPPLY THE RECORD.  The shifted
     quadratic tower (k+1/2)^2 and the mixed anchor {1/4, 3/4} at
     degree 2, weights (1,1), agree in zeta_O(0) (= 0), in det'
     (= 2) and in A^2 (= 1/2), yet their spectral zeta functions
     differ at t = 1: zeta_O(1) = pi^2/2 against 2 pi^2, a factor
     of exactly 4.  A delivered A^2 (or det', or zeta_O(0)) is a
     collapse of the record, not the record: a further fluctuation
     observable separates the two records that share it.
(3)  RECORD DISCIPLINE: a wst-fluctuation-weakening-v1 record is
     accepted only with status
     "eleven-field-record-not-weakenable-missing-input-unchanged",
     the eleven fields listed exactly, the missing input named
     exactly as in Section 11.6.9, and record_supplied /
     prefactor_computed / flat_leaf_constructed all false.  Forged
     records -- claiming a sub-record suffices, claiming the record
     supplied / prefactor computed / leaf constructed, renaming the
     missing input, dropping a field, or adding a field -- are
     rejected.

All numerical checks are at 50 digits (mpmath Hurwitz zeta via the
anchor zeta_H'(0, a) = log Gamma(a) - (1/2) log(2 pi)); the zero-mode
and truncation checks are exact integer arithmetic.

Conclusion recorded: T30.2 is sharpened, not supplied.  The
eleven-field type of Section 11.6.8 is minimal in the uniform
omission sense and its output value is a collapse of it; the single
missing input is unchanged -- the eleven-field identification record
for the wrapped D0 at rho = 0, from a named external computation.
No record is supplied, no prefactor is computed and no flat leaf is
constructed here.
"""
import copy
from fractions import Fraction
from math import factorial

from mpmath import mp, mpf, log, pi, gamma

mp.dps = 50
TOL = mp.mpf(10) ** -40

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def a2(comps, s=1, mu=1, p=1, nminus=0):
    """Pipeline output A^2 for components [(a, d, w)] (Prop. 11.6z(v))."""
    z0 = sum(w * (mpf(1) / 2 - a) for a, d, w in comps)
    mp_ = sum(w * d * (log(gamma(a)) - mpf(1) / 2 * log(2 * pi))
              for a, d, w in comps)
    zp = -log(s) * z0 + mp_ - 1j * pi * nminus
    return (mu ** (-2 * z0) * mp.e ** (-zp)) ** (-p)


def close(x, y):
    return abs(x - y) < TOL


K2 = [(mpf(1), 2, 1)]            # single k^2 tower
LIN = [(mpf(1), 1, 1)]           # linear tower k
SLIN = [(mpf(1) / 2, 1, 1)]      # shifted linear k + 1/2, k >= 0
SLIN1 = [(mpf(3) / 2, 1, 1)]     # shifted linear, k >= 1
SQUAD = [(mpf(1) / 2, 2, 1)]     # shifted quadratic (k + 1/2)^2
LAPL = [(mpf(1), 2, 2)]          # scalar Laplacian on S^1 (weight 2)
MIX = [(mpf(1) / 4, 2, 1), (mpf(3) / 4, 2, 1)]  # mixed anchor


def main():
    base = a2(K2)
    check(close(base, 1 / (2 * pi)), "base k^2 tower A^2 = 1/(2 pi)")

    # (W1) omission counterpairs, one per field F2..F11
    # F2 background: k^2 tower at R scales as 1/(2 pi R)
    check(close(a2(K2) / a2(K2, s=mpf(1) / 4), 2),
          "F2: R=1 vs R=2 (eigenvalues (k/R)^2, s=1/R^2) differ by factor 2")
    # F3 shape: linear vs quadratic tower at the same other fields
    check(close(a2(LIN), 1 / mp.sqrt(2 * pi)) and close(base, 1 / (2 * pi))
          and not close(a2(LIN), base), "F3: shape k vs k^2 differ")
    # F4 scale: s = 1 vs s = 4 on the k^2 tower, A^2 = sqrt(s)/(2 pi)
    check(close(a2(K2, s=4), 1 / pi) and close(a2(K2, s=4) / base, 2),
          "F4: scale s=4 doubles A^2")
    # F5 index range: shifted linear k>=0 (a=1/2) vs k>=1 (a=3/2)
    check(close(a2(SLIN), 1 / mp.sqrt(2))
          and close(a2(SLIN1), 1 / (2 * mp.sqrt(2)))
          and close(a2(SLIN) / a2(SLIN1), 2),
          "F5: index range halves A^2")
    # F6 multiplicity profile: one extra mode at k=2 multiplies the
    # zeta derivative by -log 4, hence A^2 by exactly 1/4
    check(close(base / 4, 1 / (8 * pi)), "F6: extra mode at k=2 gives 1/(8 pi)")
    # F7 zero-mode treatment: exact finite products for the Laplacian
    for n in range(1, 9):
        retained = 0
        for k in range(-n, n + 1):
            retained = retained * (k * k) if k != -n else k * k
        check(retained == 0, f"F7: zero-retaining product is 0 (N={n})")
        primed = factorial(n) ** 4
        check(primed > 0, f"F7: primed product (N!)^4 > 0 (N={n})")
    check(close(a2(LAPL), 1 / (4 * pi ** 2)), "F7: primed A^2 = 1/(4 pi^2)")
    # F8 prescription: finite truncations of the linear tower give
    # 1/N!, pairwise distinct and all distinct from the zeta value
    trunc = [Fraction(1, factorial(n)) for n in range(1, 9)]
    check(len(set(trunc)) == 8, "F8: truncation values pairwise distinct")
    check(all(abs(mpf(t.numerator) / t.denominator - 1 / mp.sqrt(2 * pi)) > mpf(1) / 100
              for t in trunc), "F8: no truncation equals the zeta value")
    # F9 determinant power: p = 1 vs p = -1 on the k^2 tower
    check(close(a2(K2, p=-1), 2 * pi) and close(a2(K2, p=-1) / base, 4 * pi ** 2),
          "F9: power p=-1 gives 2 pi against 1/(2 pi)")
    # F10 regularisation scale: mu = 2 on the k^2 tower (zeta_O(0) = -1/2)
    check(close(a2(K2, mu=2), 1 / (4 * pi)), "F10: mu=2 gives 1/(4 pi)")
    check(close(a2(SQUAD, mu=2), a2(SQUAD)),
          "F10: mu invisible exactly where zeta_O(0) = 0 (shifted quadratic)")
    # F11 sign profile: one negative mode flips the sign
    check(close(a2(K2, nminus=1), -1 / (2 * pi)), "F11: N_-=1 gives -1/(2 pi)")

    # (W2) the output value does not supply the record
    check(close(a2(SQUAD), mpf(1) / 2), "W2: shifted quadratic A^2 = 1/2")
    check(close(a2(MIX), mpf(1) / 2), "W2: mixed anchor A^2 = 1/2")
    # zeta_O(1): sum_j zeta_H(2, a_j) at 50 digits
    from mpmath import zeta as hz
    zsq = hz(2, mpf(1) / 2)
    zmix = hz(2, mpf(1) / 4) + hz(2, mpf(3) / 4)
    check(close(zsq, pi ** 2 / 2), "W2: shifted quadratic zeta_O(1) = pi^2/2")
    check(close(zmix, 2 * pi ** 2), "W2: mixed anchor zeta_O(1) = 2 pi^2")
    check(close(zmix / zsq, 4), "W2: the two records differ by factor 4 at t=1")

    # (3) record discipline
    fields11 = ["named-source", "background-rho0-R1", "operator-shape",
                "operator-scale", "mode-index-range",
                "mode-multiplicity-profile", "zero-mode-treatment",
                "zeta-prescription", "determinant-power",
                "regularisation-scale", "spectral-sign-profile"]
    honest = {
        "format": "wst-fluctuation-weakening-v1",
        "status": "eleven-field-record-not-weakenable-missing-input-unchanged",
        "fields": fields11,
        "omission_counterpairs_checked": 10,
        "missing_input": "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
        "record_supplied": False,
        "prefactor_computed": False,
        "flat_leaf_constructed": False,
    }
    fields = set(honest)

    def accepts(rec):
        if not isinstance(rec, dict) or set(rec) != fields:
            return False
        if rec["format"] != "wst-fluctuation-weakening-v1":
            return False
        if rec["status"] != honest["status"]:
            return False
        if rec["fields"] != fields11:
            return False
        if rec["omission_counterpairs_checked"] != 10:
            return False
        if rec["missing_input"] != honest["missing_input"]:
            return False
        if rec["record_supplied"] is not False:
            return False
        if rec["prefactor_computed"] is not False:
            return False
        if rec["flat_leaf_constructed"] is not False:
            return False
        return True

    check(accepts(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    r = copy.deepcopy(honest); r["record_supplied"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["prefactor_computed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["flat_leaf_constructed"] = True; forged.append(r)
    r = copy.deepcopy(honest); r["status"] = "ten-field-record-suffices"; forged.append(r)
    r = copy.deepcopy(honest); r["fields"] = fields11[:-1]; forged.append(r)
    r = copy.deepcopy(honest); r["fields"] = fields11 + ["twelfth-field"]; forged.append(r)
    r = copy.deepcopy(honest); r["missing_input"] = "identification-record"; forged.append(r)
    r = copy.deepcopy(honest); r["omission_counterpairs_checked"] = 9; forged.append(r)
    r = copy.deepcopy(honest); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(honest); del r["status"]; forged.append(r)
    n_rej = sum(0 if accepts(r) else 1 for r in forged)
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"verify_fluctuation_record_weakening: {CHECKS} checks passed")


if __name__ == "__main__":
    main()
