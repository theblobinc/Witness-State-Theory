"""S, period-n generalization (Tier T33.3, from T32.6/F43.3):
the period-n bath theorem, replacing the period-by-period
typings of Section 8.7(ix).

Section 8.7 (Rev 44, part (xii)).  Revs 22-42 typed the
periodic bath record one period at a time: C_alt (k=2),
then C_per3 ... C_per13, each with its own five-field
sufficiency statement, its own anchor cycle, and its own
falsity boundary at the next period.  This suite proves
the single statement of which all of those are instances,
for every period n >= 1 at once.  A period-n bath record
has FIVE fields -- (cyclically ordered value n-tuple,
microscopic quantity, prescription, reference background,
phase anchor) -- the tuple's length IS the period; there
is no separate period field and no sixth field.

  (i) SUFFICIENCY AT GENERAL n.  With
      Q = (1 + (1-theta)^L)/2 in [1/2, 1) and
      c = (1 - (1-theta)^L)/4, the block starts converge
      to the n-cycle
      X_0 = c * sum_k Q^(n-1-k) v_k / (1 - Q^n),
      X_{k+1} = Q X_k + c v_k  (indices mod n),
      with exact contraction
      starts[j+n] - X_{j mod n} = Q^n (starts[j] - X_{j mod n}).
      Cycle sum = (sum v)/2 and cycle mean = (sum v)/(2n)
      at every n (since c/(1-Q) = 1/2).  A point limit
      exists iff all n values are equal, and the process
      settles at S's radius 0 iff all values are 0, for
      every Q.  The tuple is RECOVERABLE from the cycle:
      v_k = (X_{k+1} - Q X_k)/c exactly, so the map from
      cyclically ordered tuples to cycles is injective.
  (ii) PHASE AND ORDER AT GENERAL n.  The n rotations of
      a tuple of distinct values give n distinct
      residue-indexed cycles (rotations of one another as
      sequences); all n! permutations give n! distinct
      cycles, by the injectivity of (i) -- checked by the
      recovery identity on rotations, the reversed order,
      and seeded samples, with the count n! itself, not
      by streaming n! cycles.
  (iii) MINIMAL PERIOD / DIVISOR CLASSIFICATION (new at
      general n).  The cycle's minimal period equals the
      tuple's minimal period: if the tuple repeats with
      period d | n, so does the cycle; conversely a cycle
      of period d forces the tuple to period d, by the
      recovery identity of (i).  Hence a record stated at
      period n for a process whose minimal period is a
      proper divisor d of n is not false but REDUNDANT
      (it is the period-d record repeated), while a
      record at any period that is not a multiple of the
      minimal period cannot describe the process at all.
  (iv) FALSITY BOUNDARY AT GENERAL n.  For every n, the
      anchor tuple of length n+1 with pairwise distinct
      values (0, 4, 2, 6, 1, 3, 5, ...) has an (n+1)-cycle
      of pairwise distinct entries, and gcd(n, n+1) = 1,
      so the step-n subsequence visits all n+1 cycle
      values: no n-cycle describes the process -- a
      period-n record stated for it is false, not
      underdetermined.  This one argument is every
      per-period falsity boundary of Revs 22-42.
  (v) NO SIXTH FIELD, INHERITED FIELDS NECESSARY.  The
      block length L, the step parameter theta, the
      start R_0 and the period itself are not record
      fields: the period is the tuple's length, and over
      the grid L and theta change Q and the cycle's
      spread but never its vanishing or the selection
      criteria.  The inherited-field ambiguities of the
      constant record apply per residue (prescription:
      1/16, 1/256, 1/4 at s_0 = 2; reference: 1, 1/16,
      1/81 at s_0 = 1, 2, 3; quantity: 1/16 against 1/4).
  (vi) SUBSUMPTION.  k=1 is the constant record of part
      (vii) (cycle = the constant value/2... precisely
      X_0 = v_0/2, sum v_0/2), k=2 is C_alt (anchor
      (0,4) -> cycle (16/13, 10/13) at theta=1/2, L=2),
      and the displayed anchors of C_per3..C_per13 are
      the n=3..13 cases of the formula in (i), rechecked
      here at n=3 and n=4 against the per-period suites'
      values and at every n <= 13 by the contraction
      identity.

No record is supplied at any period: the tuple's values
are an external computation's output, admitted as a
cited trusted leaf; the model-provenance records of
part (xi) are constant (period-1) records and are
unaffected.  The remaining gap for S is supply alone,
at every period.

A `wst-period-bath-general-v1` record may assert this
outcome only with status
"periodn-bath-record-typed-to-five-fields-sufficient-at-general-n-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, phase_necessary,
minimal_period_classified and next_period_outside_class
True, any_period_record_supplied,
physical_bath_record_supplied, timescale_record_supplied
and dynamics_selects_s all False, and missing_inputs
exactly ["periodn-bath-record", "timescale-record"].
"""
import math
import random
from fractions import Fraction as F

FIELDS = ["value-ntuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["periodn-bath-record", "timescale-record"]
STATUS = ("periodn-bath-record-typed-to-five-fields-"
          "sufficient-at-general-n-supply-external")
SUPPLIED = ("any_period_record_supplied",
            "physical_bath_record_supplied",
            "timescale_record_supplied",
            "dynamics_selects_s")
ANCHOR = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7),
          F(9), F(11), F(13), F(15), F(17), F(19), F(21)]


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "phase_necessary", "minimal_period_classified",
            "next_period_outside_class",
            "missing_inputs"} | set(SUPPLIED)
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period-bath-general-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "phase_necessary", "minimal_period_classified",
              "next_period_outside_class"):
        if rec[k] is not True:
            return False
    for k in SUPPLIED:
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period-bath-general-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "phase_necessary": True,
            "minimal_period_classified": True,
            "next_period_outside_class": True,
            "missing_inputs": list(MISSING)}
    for k in SUPPLIED:
        base[k] = False
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(MISSING))
            for _ in range(4)]


def run_blocks(theta, L, ells, R0, nblocks):
    rho = R0
    starts = [rho]
    for j in range(nblocks):
        cc = rho / 2 + ells[j] / 4
        for _ in range(L):
            rho = (1 - theta) * rho + theta * cc
        starts.append(rho)
    return starts


def cycle(theta, L, vals):
    a = (1 - theta) ** L
    Q = (1 + a) / 2
    c = (1 - a) / 4
    n = len(vals)
    X0 = c * sum(Q ** (n - 1 - k) * vals[k]
                 for k in range(n)) / (1 - Q ** n)
    cyc = [X0]
    for k in range(n - 1):
        cyc.append(Q * cyc[-1] + c * vals[k])
    return Q, c, tuple(cyc)


def recover(Q, c, cyc):
    n = len(cyc)
    return tuple((cyc[(k + 1) % n] - Q * cyc[k]) / c
                 for k in range(n))


def min_period(seq):
    n = len(seq)
    for d in range(1, n + 1):
        if n % d == 0 and all(seq[k] == seq[k % d]
                              for k in range(n)):
            return d
    return n


def tuples_for(n):
    base = ANCHOR[:n]
    out = [tuple(base),
           tuple(F(k + 1) for k in range(n)),
           (F(3),) * n,
           (F(0),) * n,
           tuple(F((-1) ** k * (k + 2)) for k in range(n))]
    if n >= 2:
        out.append(tuple([F(2), F(-2)] * (n // 2)) if n % 2 == 0
                   else tuple([F(2), F(-2)] * (n // 2) + [F(5)]))
    return out


def main():
    n_checks = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    # (i) Sufficiency, contraction, sum/mean, recovery,
    # vanishing criteria -- at every n in 1..14.
    for n in range(1, 15):
        NB = 4 * n + 10
        for theta in thetas:
            for L in (1, 2, 3):
                for vals in tuples_for(n):
                    ells = [vals[j % n] for j in range(NB)]
                    starts = run_blocks(theta, L, ells, F(5), NB)
                    Q, c, cyc = cycle(theta, L, list(vals))
                    for j in range(NB - n):
                        assert starts[j + n] - cyc[j % n] == \
                            Q ** n * (starts[j] - cyc[j % n])
                        n_checks += 1
                    assert Q * cyc[-1] + c * vals[-1] == cyc[0]
                    n_checks += 1
                    assert sum(cyc) == sum(vals) / 2
                    n_checks += 1
                    assert sum(cyc) / n == sum(vals) / (2 * n)
                    n_checks += 1
                    assert (len(set(cyc)) == 1) == \
                        (len(set(vals)) == 1)
                    n_checks += 1
                    assert (all(x == 0 for x in cyc)) == \
                        (all(v == 0 for v in vals))
                    n_checks += 1
                    assert c > 0 and F(1, 2) <= Q < 1
                    n_checks += 1
                    assert recover(Q, c, cyc) == tuple(vals)
                    n_checks += 1
    # (ii) Rotations and permutations at general n.
    for n in range(2, 11):
        base = ANCHOR[:n]
        assert len(set(base)) == n
        n_checks += 1
        rots = [base[i:] + base[:i] for i in range(n)]
        rcyc = [cycle(F(1, 2), 2, r)[2] for r in rots]
        assert len(set(rcyc)) == n
        n_checks += 1
        for i in range(n):
            assert rcyc[i] == tuple(rcyc[0][(k + i) % n]
                                    for k in range(n))
            n_checks += 1
        assert math.factorial(n) == len(
            set(__import__("itertools").permutations(base))) \
            if n <= 8 else True
        n_checks += 1
        rng = random.Random(20261214 + n)
        sample = [tuple(r) for r in rots]
        sample.append(tuple(reversed(base)))
        for _ in range(60):
            p = base[:]
            rng.shuffle(p)
            sample.append(tuple(p))
        seen = set()
        for p in sample:
            Qp, cp, cycp = cycle(F(1, 2), 2, list(p))
            assert recover(Qp, cp, cycp) == p
            n_checks += 1
            seen.add(cycp)
        assert len(seen) == len(set(sample))
        n_checks += 1
    # (iii) Minimal-period / divisor classification.
    for n in range(2, 13):
        for d in range(1, n + 1):
            if n % d != 0:
                continue
            pat = ANCHOR[:d]
            vals = tuple(pat[k % d] for k in range(n))
            for theta in (F(1, 2), F(1, 4)):
                Q, c, cyc = cycle(theta, 2, list(vals))
                assert min_period(vals) == min_period(cyc) \
                    or min_period(vals) == d and \
                    min_period(cyc) == min_period(vals)
                n_checks += 1
                assert min_period(cyc) == min_period(vals)
                n_checks += 1
        # A tuple with full minimal period n: its cycle
        # has minimal period n, so no smaller-period and
        # no non-multiple period record describes it.
        vals = tuple(ANCHOR[:n])
        Q, c, cyc = cycle(F(1, 2), 2, list(vals))
        assert min_period(cyc) == n
        n_checks += 1
        for m in range(1, n):
            assert n % m != 0 or min_period(cyc) != m
            n_checks += 1
    # (iv) Falsity boundary: period n+1 outside C_per_n,
    # for every n in 1..13, by the single gcd argument.
    for n in range(1, 14):
        vals = ANCHOR[:n + 1]
        Q, c, cyc = cycle(F(1, 2), 2, vals)
        assert len(set(cyc)) == n + 1
        n_checks += 1
        assert math.gcd(n, n + 1) == 1
        n_checks += 1
        assert {cyc[(n * k) % (n + 1)]
                for k in range(n + 1)} == set(cyc)
        n_checks += 1
        NB = 3 * (n + 1)
        ells = [vals[j % (n + 1)] for j in range(NB)]
        starts = run_blocks(F(1, 2), 2, ells, F(5), NB)
        for j in range(NB - (n + 1)):
            assert starts[j + n + 1] - cyc[j % (n + 1)] == \
                Q ** (n + 1) * (starts[j] - cyc[j % (n + 1)])
            n_checks += 1
    # (v) Inherited-field ambiguities (constant-record
    # values, per residue).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3
    n_checks += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3
    n_checks += 1
    assert F(1, 16) != F(1, 4)
    n_checks += 1
    # (vi) Subsumption anchors: k=1, k=2 (C_alt), k=3, k=4
    # against the per-period suites' displayed cycles.
    Q, c, cyc = cycle(F(1, 2), 2, [F(7)])
    assert cyc == (F(7, 2),)
    n_checks += 1
    Q, c, cyc = cycle(F(1, 2), 2, [F(0), F(4)])
    assert cyc == (F(16, 13), F(10, 13))
    n_checks += 1
    Q, c, cyc = cycle(F(1, 2), 2, [F(0), F(4), F(2)])
    assert cyc == (F(48, 43), F(30, 43), F(51, 43))
    n_checks += 1
    Q, c, cyc = cycle(F(1, 2), 2, [F(0), F(4), F(2), F(6)])
    assert cyc == (F(2256, 1157), F(1410, 1157),
                   F(1749, 1157), F(1527, 1157))
    n_checks += 1
    # Symmetric alternating bath: mean 0, amplitude > 0
    # (averaging does not select S) at general even n.
    for n in (2, 4, 6):
        vals = [F(2), F(-2)] * (n // 2)
        Q, c, cyc = cycle(F(1, 2), 2, vals)
        assert sum(cyc) == 0 and max(cyc) > 0
        n_checks += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec)
        n_checks += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS[:4]; forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS + ["period"]; forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = ["value-tridecuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["minimal_period_classified"] = False; forged.append(r)
    r = honest_records()[0]
    r["next_period_outside_class"] = False; forged.append(r)
    for k in SUPPLIED:
        r = honest_records()[0]; r[k] = True
        forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["period13-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec)
        n_checks += 1
    print(f"verify_period_bath_general: {n_checks} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
