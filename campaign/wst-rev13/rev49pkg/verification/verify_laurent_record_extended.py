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
agreement (residue and zeta_at_one to 1e-40 at 50 digits,
finite part exactly -1/2), pole order exactly 1, and the
fence flags (a2_determined, d0_record_supplied,
prefactor_computed) all False.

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
    try:
        claimed_res = mpf(rec["residue_value"])
        claimed_z1 = mpf(rec["zeta_at_one"])
    except Exception:
        return False
    if abs(claimed_res - residue_of(a)) > mpf(10) ** -40:
        return False
    if Fraction(rec["finite_part"]) != Fraction(-1, 2):
        return False
    # Recompute the distinguishing field from the descriptor.
    if abs(claimed_z1 - zeta_at_one(a, k)) > mpf(10) ** -40:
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

    print(f"CHECKS={CHECKS}")
    print("LAURENT_RECORD_EXTENDED_OK")


if __name__ == "__main__":
    main()
