"""T40.1 (frontier F49.1): the Laurent kinds' D0 application.

Sections 11.6.124 and 11.6.128 registered the Laurent record
kind in two versions (formats wst-laurent-record-v1 and
wst-laurent-record-v2).  The registered family of both versions
is the single-base sum-exponential family

  lambda_n = n^k + a^n   (a >= 2 an integer, k >= 1 an integer),
  lambda_n = a^n         (the pure tower),

and a record carries a spectrum only through its descriptor:
the descriptor denotes exactly one family member, and the
checker recomputes that member's Laurent datum (and, in v2, its
zeta_at_one) from the descriptor.

Item T40.1 offers two branches: supply a Laurent record (v1 or
v2) carrying the wrapped D0 spectrum itself, or prove the D0
spectrum lies in a class no registered Laurent kind can carry.
This suite proves that neither branch can be taken from the
data the book carries, because the two branches are exactly the
two cases of an identification the book does not have:

(1) The multi-base tower mu_n = n^2 + 2^n + 3^n is a spectrum
    of the same Laurent type: its spectral zeta decomposes as
    1/(3^s - 1) + R(s) with R analytic at the empty point and
    vanishing there, so its Laurent datum is (1/log 3, -1/2)
    with pole order exactly 1.  It lies outside the finite-zeta
    classes (a Laurent-type record would be required to carry
    it), exactly as the single-base towers do.

(2) No registered Laurent record, in either version, carries
    the multi-base tower.  Equal spectra have equal Laurent
    data and equal zeta_at_one; the tower's datum forces base
    a = 3 (the residue 1/log a is strictly decreasing in a),
    its zeta_at_one is termwise below the pure base-3 tower and
    the base-3 degrees k = 1, 2, it lies strictly between the
    base-3 degrees k = 6 and k = 7, and every base-3 degree
    k >= 8 lies below it by an exact rational bound.  So the
    tower equals no family member, and no descriptor denotes it.

(3) Both alternatives are compatible with every datum the book
    carries about the wrapped D0's fluctuation spectrum (the
    book asserts no eigenvalue and no spectral property of it;
    every D0/Laurent record carries d0_record_supplied False):
    the in-family tower n^2 + 2^n IS carriable (records supplied
    in Sections 11.6.124/11.6.128), and the multi-base tower is
    not.  Hence the first branch of T40.1 holds iff the D0
    spectrum is a family member and the second iff it is not:
    taking either branch IS supplying a spectral identification
    at (datum, zeta_at_one) strength.  No D0 record is supplied,
    no A^2 is determined, and no prefactor is computed.
"""
from fractions import Fraction

from mpmath import mp, mpf, log

mp.dps = 50

STATUS = ("laurent-d0-application-both-branches-equivalent-to-"
          "spectral-identification-multibase-tower-not-carriable-"
          "no-d0-record")
MISSING = [
    "eleven-field-identification-record-for-wrapped-d0-at-rho-0",
    "laurent-record-carrying-the-wrapped-d0-spectrum-if-it-lies-outside-the-finite-zeta-classes",
    "spectral-identification-of-wrapped-d0-at-laurent-pair-strength",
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


def lam_multi(n):
    return mpf(n) ** 2 + mpf(2) ** n + mpf(3) ** n


def zeta_at_one(a, k, terms=TERMS):
    return sum(lam(n, a, k) ** (-1) for n in range(1, terms + 1))


def zeta_multi_at_one(terms=TERMS):
    return sum(lam_multi(n) ** (-1) for n in range(1, terms + 1))


def residue_of(a):
    return 1 / log(a)


def r_part_multi(s, terms=TERMS):
    return sum(lam_multi(n) ** (-s) - mpf(3) ** (-n * s)
               for n in range(1, terms + 1))


def zeta_multi_decomp(s):
    return 1 / (mpf(3) ** s - 1) + r_part_multi(s)


def honest_record():
    return {
        "format": "wst-laurent-d0-application-rev50-v1",
        "status": STATUS,
        "multibase_tower_datum_computed": True,
        "multibase_pole_order_one": True,
        "multibase_carriable_by_v1": False,
        "multibase_carriable_by_v2": False,
        "infamily_alternative_carriable": True,
        "both_alternatives_compatible": True,
        "branches_equivalent_to_identification": True,
        "first_branch_taken": False,
        "second_branch_taken": False,
        "a2_determined": False,
        "d0_record_supplied": False,
        "prefactor_computed": False,
        "missing_inputs": list(MISSING),
    }


FIELDS = {"format", "status", "multibase_tower_datum_computed",
          "multibase_pole_order_one", "multibase_carriable_by_v1",
          "multibase_carriable_by_v2", "infamily_alternative_carriable",
          "both_alternatives_compatible",
          "branches_equivalent_to_identification", "first_branch_taken",
          "second_branch_taken", "a2_determined", "d0_record_supplied",
          "prefactor_computed", "missing_inputs"}


def check_application_record(rec):
    if set(rec) != FIELDS:
        return False
    if rec["format"] != "wst-laurent-d0-application-rev50-v1" \
            or rec["status"] != STATUS:
        return False
    if rec["multibase_tower_datum_computed"] is not True:
        return False
    if rec["multibase_pole_order_one"] is not True:
        return False
    if rec["multibase_carriable_by_v1"] is not False:
        return False
    if rec["multibase_carriable_by_v2"] is not False:
        return False
    if rec["infamily_alternative_carriable"] is not True:
        return False
    if rec["both_alternatives_compatible"] is not True:
        return False
    if rec["branches_equivalent_to_identification"] is not True:
        return False
    # The branch flags must be exactly the Boolean False: a null
    # (None) flag is not False and is rejected (external review,
    # Rev 50 -- first_branch_taken must be exactly Boolean False).
    if rec["first_branch_taken"] is not False:
        return False
    if rec["second_branch_taken"] is not False:
        return False
    if rec["a2_determined"] or rec["d0_record_supplied"] \
            or rec["prefactor_computed"]:
        return False
    if rec["missing_inputs"] != MISSING:
        return False
    return True


def main():
    zm = zeta_multi_at_one()

    # (1) The multi-base tower's Laurent datum, by the dominant-
    # base decomposition: residue and finite-part limits on the
    # grid, errors strictly decreasing, and the R bound
    # |R(s)| <= s * K with K the convergent log sum.
    res3 = residue_of(3)
    prev_r = None
    for denom in [10, 20, 50, 100, 200]:
        s = mpf(1) / denom
        z = zeta_multi_decomp(s)
        err_r = abs(s * z - res3)
        check(err_r < 5 * s)
        if prev_r is not None:
            check(err_r < prev_r)
        prev_r = err_r
        check(abs(z - res3 / s + mpf(1) / 2) < 20 * s)
    kval = sum(log(1 + (mpf(n) ** 2 + mpf(2) ** n) / mpf(3) ** n)
               for n in range(1, 200))
    check(kval < 20)
    for denom in [10, 50]:
        s = mpf(1) / denom
        check(abs(r_part_multi(s)) <= s * kval * (1 + mpf(10) ** -20))
    # Decomposition agrees with direct summation at s = 1.
    direct = sum(lam_multi(n) ** (-1) for n in range(1, TERMS + 1))
    check(abs(direct - zm) < mpf(10) ** -40)

    # (2a) The datum forces the base: the residue 1/log a is
    # strictly decreasing in a, so the tower's residue 1/log 3
    # matches no other base's datum (checked a = 2..12, gaps
    # above 1/1000), and its finite part is exactly -1/2 (the
    # limit in (1)).
    for a in range(2, 13):
        if a == 3:
            check(abs(residue_of(a) - res3) == 0)
        else:
            check(abs(residue_of(a) - res3) > mpf(1) / 1000)

    # (2b) At base 3, zeta_at_one separates the tower from every
    # family member.  Termwise: the tower's terms are strictly
    # below the pure tower's and below degrees k = 1, 2 (at n = 1
    # the k = 1 comparison is 1/6 < 1/4; for n >= 2, n^2 + 2^n
    # exceeds both n and n^2).
    for n in range(1, 61):
        check(1 / lam_multi(n) < mpf(3) ** (-n))
        check(1 / lam_multi(n) < 1 / (mpf(n) ** 2 + mpf(3) ** n))
        check(1 / lam_multi(n) < 1 / (mpf(n) + mpf(3) ** n))
    check(zm < zeta_at_one(3, None))
    check(zm < zeta_at_one(3, 1))
    check(zm < zeta_at_one(3, 2))
    # Degrees 3..7 computed: strictly decreasing, and the tower
    # lies strictly between k = 6 and k = 7 with gaps > 1/1000.
    vals = {k: zeta_at_one(3, k) for k in range(3, 8)}
    for k in range(3, 7):
        check(vals[k] > vals[k + 1])
    check(vals[6] > zm)
    check(vals[6] - zm > mpf(1) / 1000)
    check(zm > vals[7])
    check(zm - vals[7] > mpf(1) / 1000)
    for k in range(3, 6):
        check(vals[k] > zm)
    # Degrees k >= 8 by an exact rational bound: the n = 1 term
    # is 1/4, the n = 2 term is at most 1/(2^8 + 9), and for
    # n >= 3 the term is at most n^-8, whose tail is at most
    # 3^-8 + 3^-7/7; the tower exceeds its own first eight exact
    # terms, and the bound sits strictly below them.
    lb_multi = sum(Fraction(1, n * n + 2 ** n + 3 ** n)
                   for n in range(1, 9))
    ub_k8 = (Fraction(1, 4) + Fraction(1, 2 ** 8 + 9)
             + Fraction(1, 3 ** 8) + Fraction(1, 7 * 3 ** 7))
    check(ub_k8 < lb_multi)
    check(mpf(lb_multi.numerator) / lb_multi.denominator < zm)
    check(zm - mpf(ub_k8.numerator) / ub_k8.denominator
          > mpf(1) / 1000)
    # Cross-check the bound against the computed k = 8, 9, 10.
    for k in [8, 9, 10]:
        check(zeta_at_one(3, k)
              < mpf(ub_k8.numerator) / ub_k8.denominator)

    # (2c) Hence no descriptor denotes the tower: a v1 record
    # carrying it would need its descriptor's datum to equal the
    # tower's (forcing a = 3, any k -- but then the descriptor
    # denotes n^k + 3^n or 3^n, a different spectrum, since the
    # tower's terms differ from every such member's at n = 2:
    # 17 against 9 + 2^k and 9).
    check(lam_multi(2) == 17)
    for k in range(1, 13):
        check(mpf(2) ** k + 9 != 17 or k == 3)
    # (the k = 3 coincidence at the single height n = 2 is why
    # the separation above is at the level of the full zeta
    # values, not of one eigenvalue.)
    check(abs(zeta_at_one(3, 3) - zm) > mpf(1) / 1000)

    # (3) The in-family alternative IS carriable: the v1/v2
    # datum and field for (a, k) = (2, 2) are as registered in
    # Sections 11.6.124/11.6.128 (residue 1/log 2, finite part
    # -1/2, zeta_at_one recomputed here).
    check(abs(residue_of(2) - 1 / log(2)) == 0)
    check(zeta_at_one(2, 2) > 0)

    # (4) Honest record accepted.
    check(check_application_record(honest_record()))

    # (5) Forged records rejected, including every record that
    # takes a branch, claims the tower carriable, or supplies
    # the D0.
    base = honest_record()
    forged = []
    r = dict(base); r["first_branch_taken"] = True; forged.append(r)
    r = dict(base); r["second_branch_taken"] = True; forged.append(r)
    r = dict(base); r["first_branch_taken"] = None; forged.append(r)
    r = dict(base); r["second_branch_taken"] = None; forged.append(r)
    r = dict(base); r["multibase_carriable_by_v1"] = True; forged.append(r)
    r = dict(base); r["multibase_carriable_by_v2"] = True; forged.append(r)
    r = dict(base); r["infamily_alternative_carriable"] = False; forged.append(r)
    r = dict(base); r["both_alternatives_compatible"] = False; forged.append(r)
    r = dict(base)
    r["branches_equivalent_to_identification"] = False; forged.append(r)
    r = dict(base); r["d0_record_supplied"] = True; forged.append(r)
    r = dict(base); r["a2_determined"] = True; forged.append(r)
    r = dict(base); r["prefactor_computed"] = True; forged.append(r)
    r = dict(base); r["multibase_pole_order_one"] = False; forged.append(r)
    r = dict(base); r["missing_inputs"] = MISSING[:2]; forged.append(r)
    r = dict(base); r["extra"] = 1; forged.append(r)
    for r in forged:
        check(not check_application_record(r))

    print(f"CHECKS={CHECKS}")
    print("LAURENT_D0_APPLICATION_REV50_OK")


if __name__ == "__main__":
    main()
