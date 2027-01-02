"""T39.1 (frontier F48.1): the extended Laurent record kind.

Section 11.6.124 registered the Laurent record kind
(format wst-laurent-record-v1): a spectrum descriptor
(kind sum-exp, integer base a >= 2, polynomial degree k >= 1
or the pure-tower marker), pole order, residue, finite part,
and fence flags.  Its Laurent datum (1/log a, -1/2) is
independent of k and shared by the pure tower, so the datum
alone distinguishes no same-base member (Sections 11.6.124(ii)
and 11.6.125(ii)).

This suite DEFINES and REGISTERS the extended kind
(format wst-laurent-record-v2), which carries every v1 field
plus one distinguishing field, zeta_at_one: the value of the
descriptor's spectral zeta at s = 1,

  zeta_{a,k}(1) = sum_n 1 / (n^k + a^n),
  zeta_{a,pure}(1) = sum_n a^{-n} = 1 / (a - 1).

Checker semantics is recomputation, exactly as in v1: from
the record's own descriptor the checker recomputes the
residue, the finite part and zeta_at_one, and accepts only
agreement (finite part exactly -1/2), pole order exactly 1, and
the fence flags (a2_determined, d0_record_supplied,
prefactor_computed) all False.

Numerical claims are certified, not tolerance-based (external
review, Rev 50).  Non-finite claimed values (the strings
'nan'/'inf', float or mpf nan/inf) are rejected before any
comparison, since comparisons against nan are False and would
otherwise pass silently.  The residue is compared at 1e-40,
which is far below every inter-base gap.  zeta_at_one is
compared against a certified exact-rational enclosure of the
recomputed value (high-precision partial sum plus a rigorous
geometric tail bound; enclosure width below 1e-60) with an
acceptance slack of 1e-45: the degree-140 record at base 2
therefore REJECTS the degree-141 regular value, whose gap of
about 3.59e-43 is certified, whereas the former absolute
tolerance of 1e-40 accepted it.  A claimed value that also
fits a neighbouring descriptor's certified window is ambiguous
at the certified precision and is rejected for both, rather
than accepted: where a distinction exceeds the certified
precision the checker returns fail, not accept.  The exact
monotonicity theorem itself is unchanged.

Distinguishing power (termwise, not merely numerical): at
fixed base a, for n >= 2 and k1 < k2, n^k1 < n^k2, hence
1/(n^k1 + a^n) > 1/(n^k2 + a^n), while the n = 1 terms are
equal; and a^{-n} > 1/(n^k + a^n) at every n.  So zeta_at_one
is strictly decreasing in k and the pure tower sits strictly
above every mixed member: the field is injective on the
registered family at fixed base.  The Laurent datum itself
is unchanged and remains base-only; the distinguishing field
is a regular value of the zeta function away from its pole,
not part of the datum.  The extension determines no A^2,
supplies no record for the wrapped D0 (whose spectrum is
still not identified), and computes no prefactor.
"""
from fractions import Fraction
import math

from mpmath import mp, mpf, log

mp.dps = 50

STATUS = ("laurent-record-extended-kind-registered-"
          "distinguishing-field-supplied-for-named-sum-exp-"
          "spectra-no-d0-record-no-a2-determined")
MISSING = [
    "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
    "laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-outside-the-finite-zeta-classes",
]
TERMS = 400

CHECKS = 0


def check(cond):
    global CHECKS
    CHECKS += 1
    assert cond


def lam(n, a, k):
    if k is None:
        return mpf(a) ** n
    return mpf(n) ** k + mpf(a) ** n


def zeta_at_one(a, k, terms=TERMS):
    return sum(lam(n, a, k) ** (-1) for n in range(1, terms + 1))


def residue_of(a):
    return 1 / log(a)


# --- certified numerical comparison (external review, Rev 50) --------------

ZETA_EPS = Fraction(1, 10 ** 45)


def _finite_mpf(value):
    """The claimed value as an mpf if it is a finite number, else
    None.  Non-finite claims (string 'nan'/'inf', float nan/inf,
    mpf nan/inf) are rejected here, before any tolerance is
    applied: comparisons against nan are False, so a tolerance
    test alone would let them pass silently."""
    try:
        if isinstance(value, float) and not math.isfinite(value):
            return None
        v = mpf(value)
    except Exception:
        return None
    return v if mp.isfinite(v) else None


def _claimed_fraction(value):
    """The claimed value as an exact Fraction, or None if it is
    not a finite decimal/rational literal."""
    try:
        if isinstance(value, Fraction):
            return value
        if isinstance(value, int):
            return Fraction(value)
        if isinstance(value, float):
            return Fraction(value) if math.isfinite(value) else None
        return Fraction(str(value).strip())
    except Exception:
        return None


def zeta_enclosure(a, k):
    """Certified enclosure [lo, hi] of zeta_at_one(a, k) as exact
    Fractions: a partial sum recomputed at 80 digits and converted
    to an exact rational, widened by the rigorous geometric tail
    bound sum_{n>TERMS} a^{-n} = 1/(a^TERMS (a-1)) and a rounding
    slack of 1e-60.  The enclosure width is below 1e-59, so
    distinctions down to about 1e-43 (the degree-140/141 gap at
    base 2) are certified rather than tolerance-based."""
    if k is None:
        v = Fraction(1, a - 1)
        return v, v
    with mp.workdps(80):
        s = zeta_at_one(a, k)
        centre = Fraction(str(s))
    tail = Fraction(1, a ** TERMS * (a - 1))
    slack = Fraction(1, 10 ** 60)
    return centre - tail - slack, centre + tail + slack


def _zeta_accepted(a, k, claimed):
    """Accept a claimed zeta_at_one only if it lies in the
    certified window of the record's own descriptor (slack
    ZETA_EPS) and in no neighbouring descriptor's window: a
    value fitting two descriptors is ambiguous at the certified
    precision and is rejected for both rather than accepted."""
    lo, hi = zeta_enclosure(a, k)
    if not (lo - ZETA_EPS <= claimed <= hi + ZETA_EPS):
        return False
    neighbours = []
    if k is not None:
        if k >= 2:
            neighbours.append(k - 1)
        neighbours.append(k + 1)
    for k2 in neighbours:
        lo2, hi2 = zeta_enclosure(a, k2)
        if lo2 - ZETA_EPS <= claimed <= hi2 + ZETA_EPS:
            return False
    return True


def honest_record(a, k):
    return {
        "format": "wst-laurent-record-v2",
        "status": STATUS,
        "spectrum": {"kind": "sum-exp", "base_a": a, "poly_degree": k},
        "pole_order": 1,
        "residue_value": str(residue_of(a)),
        "finite_part": "-1/2",
        "zeta_at_one": str(zeta_at_one(a, k)),
        "datum_supplied": True,
        "record_kind_registered": True,
        "extended_kind_registered": True,
        "distinguishes_same_base": True,
        "datum_still_base_only": True,
        "a2_determined": False,
        "d0_record_supplied": False,
        "prefactor_computed": False,
        "missing_inputs": list(MISSING),
    }


FIELDS = {"format", "status", "spectrum", "pole_order",
          "residue_value", "finite_part", "zeta_at_one",
          "datum_supplied", "record_kind_registered",
          "extended_kind_registered", "distinguishes_same_base",
          "datum_still_base_only", "a2_determined",
          "d0_record_supplied", "prefactor_computed",
          "missing_inputs"}


def check_extended_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-laurent-record-v2" or rec["status"] != STATUS:
        return False
    spec = rec["spectrum"]
    if not isinstance(spec, dict) or set(spec) != {"kind", "base_a",
                                                   "poly_degree"}:
        return False
    if spec["kind"] != "sum-exp":
        return False
    a, k = spec["base_a"], spec["poly_degree"]
    if not isinstance(a, int) or a < 2:
        return False
    if k is not None and (not isinstance(k, int) or k < 1):
        return False
    if rec["pole_order"] != 1:
        return False
    claimed_res = _finite_mpf(rec["residue_value"])
    if claimed_res is None:
        return False
    if abs(claimed_res - residue_of(a)) > mpf(10) ** -40:
        return False
    try:
        if Fraction(rec["finite_part"]) != Fraction(-1, 2):
            return False
    except Exception:
        return False
    # Recompute the distinguishing field from the descriptor and
    # compare against its certified enclosure (not a bare
    # tolerance): non-finite claims are rejected by
    # _claimed_fraction returning None.
    claimed_z1 = _claimed_fraction(rec["zeta_at_one"])
    if claimed_z1 is None:
        return False
    if not _zeta_accepted(a, k, claimed_z1):
        return False
    if rec["datum_supplied"] is not True:
        return False
    if rec["record_kind_registered"] is not True:
        return False
    if rec["extended_kind_registered"] is not True:
        return False
    if rec["distinguishes_same_base"] is not True:
        return False
    if rec["datum_still_base_only"] is not True:
        return False
    if rec["a2_determined"] or rec["d0_record_supplied"] \
            or rec["prefactor_computed"]:
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    return True


def main():
    family_a2 = [None, 1, 2, 3]

    # (1) Pure tower closed form: zeta_at_one = 1/(a-1) exactly.
    for a in [2, 3, 5]:
        check(abs(zeta_at_one(a, None) - mpf(1) / (a - 1))
              < mpf(10) ** -40)

    # (2) Termwise strict monotonicity at fixed base (the proof
    # mechanism): for n >= 2 the terms strictly decrease in k,
    # the n = 1 terms are equal in k, and the pure term strictly
    # exceeds every mixed term at every n.
    for a in [2, 3]:
        for n in range(1, 61):
            check(mpf(a) ** (-n) > 1 / (mpf(n) + mpf(a) ** n))
            for k1, k2 in [(1, 2), (2, 3), (1, 3)]:
                t1 = 1 / (mpf(n) ** k1 + mpf(a) ** n)
                t2 = 1 / (mpf(n) ** k2 + mpf(a) ** n)
                if n == 1:
                    check(t1 == t2)
                else:
                    check(t1 > t2)

    # (3) Hence zeta_at_one is strictly ordered at fixed base:
    # pure > k=1 > k=2 > k=3, with plain pairwise gaps.
    for a in [2, 3, 5]:
        vals = [zeta_at_one(a, k) for k in [None, 1, 2, 3, 4]]
        for i in range(len(vals)):
            for j in range(i + 1, len(vals)):
                check(vals[i] > vals[j])
                check(vals[i] - vals[j] > mpf(1) / 1000)
    vals2 = [zeta_at_one(2, k) for k in family_a2]
    gaps2 = [vals2[i] - vals2[i + 1] for i in range(3)]
    check(min(gaps2) > mpf(1) / 10)

    # (4) The Laurent datum is unchanged by the extension and
    # still base-only: same residue/finite part for every
    # same-base member checked, while zeta_at_one separates them.
    for k in family_a2:
        r = honest_record(2, k)
        check(r["residue_value"] == honest_record(2, 2)["residue_value"])
        check(r["finite_part"] == "-1/2")
    zvals = {str(zeta_at_one(2, k)) for k in family_a2}
    check(len(zvals) == 4)

    # (5) Cross-base: the distinguishing field is a value of the
    # named spectrum, not of the base alone in disguise -- the
    # same degree at different bases gives different values, and
    # no checked (a, k) pair collides with another.
    seen = {}
    for (a, k) in [(2, 1), (2, 2), (2, 3), (2, None), (3, 1),
                   (3, 2), (3, 3), (5, 3), (5, None)]:
        v = zeta_at_one(a, k)
        for w in seen.values():
            check(abs(v - w) > mpf(1) / 1000)
        seen[(a, k)] = v

    # (6) Honest extended records accepted.
    for (a, k) in [(2, 2), (3, 2), (2, 1), (2, 3), (2, None),
                   (5, 3), (3, 1)]:
        check(check_extended_record(honest_record(a, k)))

    # (7) Forged records rejected, including: a v1 record (no
    # distinguishing field); a record whose zeta_at_one is
    # borrowed from a same-base sibling (the exact failure the
    # extension exists to catch); and every overclaim.
    base = honest_record(2, 2)
    forged = []
    r = dict(base); del r["zeta_at_one"]; forged.append(r)
    r = dict(base); r["format"] = "wst-laurent-record-v1"; forged.append(r)
    r = dict(base)
    r["zeta_at_one"] = str(zeta_at_one(2, 1)); forged.append(r)
    r = dict(base)
    r["zeta_at_one"] = str(zeta_at_one(2, None)); forged.append(r)
    r = dict(base)
    r["spectrum"] = {"kind": "sum-exp", "base_a": 2, "poly_degree": 3}
    forged.append(r)  # descriptor/field mismatch
    r = dict(base); r["residue_value"] = str(residue_of(3)); forged.append(r)
    r = dict(base); r["finite_part"] = "1/2"; forged.append(r)
    r = dict(base); r["pole_order"] = 2; forged.append(r)
    r = dict(base); r["a2_determined"] = True; forged.append(r)
    r = dict(base); r["d0_record_supplied"] = True; forged.append(r)
    r = dict(base); r["prefactor_computed"] = True; forged.append(r)
    r = dict(base); r["distinguishes_same_base"] = False; forged.append(r)
    r = dict(base); r["datum_still_base_only"] = False; forged.append(r)
    r = dict(base); r["missing_inputs"] = []; forged.append(r)
    r = dict(base); r["extra"] = 1; forged.append(r)
    for r in forged:
        check(not check_extended_record(r))

    # (8) External-review regressions (Rev 50): the degree-140
    # record at base 2 must REJECT the degree-141 regular value
    # (certified gap about 3.59e-43, below the former 1e-40
    # tolerance), and non-finite residue / regular values must
    # be rejected before any comparison.
    r140, r141 = honest_record(2, 140), honest_record(2, 141)
    check(check_extended_record(r140))
    check(check_extended_record(r141))
    check(r140["zeta_at_one"] != r141["zeta_at_one"])
    r = dict(r140); r["zeta_at_one"] = r141["zeta_at_one"]
    check(not check_extended_record(r))
    r = dict(base); r["zeta_at_one"] = "nan"; check(not check_extended_record(r))
    r = dict(base); r["residue_value"] = "nan"
    check(not check_extended_record(r))
    r = dict(base); r["zeta_at_one"] = "inf"; check(not check_extended_record(r))
    r = dict(base); r["residue_value"] = float("nan")
    check(not check_extended_record(r))

    print(f"CHECKS={CHECKS}")
    print("LAURENT_RECORD_EXTENDED_OK")


if __name__ == "__main__":
    main()
