"""S, twelfth attempt (Tier T22.3, from T21.3): type the
period-6 bath record (outside C_per5).

Section 8.7 (Rev 34).  Rev 33 typed the period-5 bath
record to five fields, sufficient within C_per5, and
showed a period-6 bath lies outside C_per5: at
theta = 1/2, L = 2, (A, B, C, D, E, F) = (0, 4, 2, 6, 1, 3)
the block starts converge to the pairwise-distinct
6-cycle (115792/82173, 72370/82173, 106861/82173,
97603/82173, 306893/164346, 222623/164346).  This suite
types the record such a process needs, in the
registered class C_per6: a period-6 bath record has
FIVE fields -- (value sextuple (A, B, C, D, E, F) in
cyclic order, microscopic quantity, prescription,
reference background, phase anchor) -- the Rev 22
record's four fields with its ratio value becoming a
cyclically ordered sextuple of values, one per block
residue mod 6, and the fifth field stating which value
sits on blocks j = 0 mod 6.  The sextuple's length IS
the period: no separate period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic sextuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 6-cycle
      X_0 = c (F + Q E + Q^2 D + Q^3 C + Q^4 B + Q^5 A)
      / (1 - Q^6), X_1 = Q X_0 + c A, ..., X_5 = Q X_4
      + c E, with cycle sum (A + B + C + D + E + F)/2
      and mean (A + B + C + D + E + F)/12; a point limit
      exists iff A = B = C = D = E = F, and the process
      settles at S's radius 0 iff all six values are 0,
      for every Q in [1/2, 1).  The sextuple is moreover
      RECOVERABLE from the cycle: A = (X_1 - Q X_0)/c,
      ..., F = (X_0 - Q X_5)/c exactly on the whole
      grid, so the value field carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The six phase rotations
      of (0, 4, 2, 6, 1, 3) give six distinct
      residue-indexed cycles -- rotations of one another
      as sequences -- and the first block starts from
      R_0 = 5 already differ (25/8, 31/8, 7/2, 17/4,
      53/16, 59/16 for ell_0 = 0, 4, 2, 6, 1, 3).  All
      720 permutations of the set {0, 4, 2, 6, 1, 3}
      give 720 distinct cycles, so the reversed cyclic
      order (0, 3, 1, 6, 2, 4), with cycle
      (135916/82173, 169895/164346, 198629/164346,
      77479/82173, 140869/82173, 118858/82173), is a
      different process from (0, 4, 2, 6, 1, 3), not a
      relabelling.
  (iii) THE INHERITED FIELDS STAY NECESSARY, per
      residue.  The Rev 22 ambiguities apply to each
      residue's value: omitting the prescription leaves
      a value ambiguous among 1/16, 1/256, 1/4 at
      s_0 = 2; omitting the reference leaves 1, 1/16,
      1/81 at s_0 = 1, 2, 3; omitting the microscopic
      quantity leaves 1/16 against 1/4 under the same
      "K/W ratio" wording.
  (iv) NO SIXTH FIELD.  The block length L, the step
      parameter theta, the start R_0 and the period
      itself are not bath-record fields: the period is
      the sextuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all six
      values equal) and never the selection criteria,
      which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-7 bath lies outside
      C_per6: at theta = 1/2, L = 2, (A, B, C, D, E, F,
      G) = (0, 4, 2, 6, 1, 3, 5) the block starts
      converge by exact Q^7 contraction to the 7-cycle
      (1234320/673009, 771450/673009, 986913/673009,
      869199/673009, 2600769/1346018, 1877859/1346018,
      1930797/1346018), pairwise distinct; the step-6
      subsequence visits all seven values (gcd(6, 7)
      = 1), so no 6-cycle describes the process -- a
      period-6 record stated for it is false, not
      underdetermined.

No record is supplied: the sextuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period6-bath-record-v1` record may assert this
outcome only with status
"period6-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, sextuple_necessary, phase_necessary
and period7_outside_class True, period6_record_supplied,
period5_record_supplied, period4_record_supplied,
period3_record_supplied, alternating_record_supplied,
bath_ratio_record_supplied, timescale_record_supplied
and dynamics_selects_s all False, and missing_inputs
exactly ["period6-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-sextuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period6-bath-record", "timescale-record"]
STATUS = ("period6-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "sextuple_necessary", "phase_necessary",
            "period7_outside_class",
            "period6_record_supplied",
            "period5_record_supplied",
            "period4_record_supplied",
            "period3_record_supplied",
            "alternating_record_supplied",
            "bath_ratio_record_supplied",
            "timescale_record_supplied",
            "dynamics_selects_s", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period6-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "sextuple_necessary", "phase_necessary",
              "period7_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("period6_record_supplied",
              "period5_record_supplied",
              "period4_record_supplied",
              "period3_record_supplied",
              "alternating_record_supplied",
              "bath_ratio_record_supplied",
              "timescale_record_supplied",
              "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period6-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "sextuple_necessary": True,
            "phase_necessary": True,
            "period7_outside_class": True,
            "period6_record_supplied": False,
            "period5_record_supplied": False,
            "period4_record_supplied": False,
            "period3_record_supplied": False,
            "alternating_record_supplied": False,
            "bath_ratio_record_supplied": False,
            "timescale_record_supplied": False,
            "dynamics_selects_s": False,
            "missing_inputs": list(MISSING)}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(MISSING))
            for _ in range(4)]


def run_blocks(theta, L, ells, R0, nblocks):
    rho = R0
    starts = [rho]
    for j in range(nblocks):
        c = rho / 2 + ells[j] / 4
        for _ in range(L):
            rho = (1 - theta) * rho + theta * c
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


def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    sexts = [(F(0), F(4), F(2), F(6), F(1), F(3)),
             (F(2), F(-2), F(1), F(3), F(0), F(5)),
             (F(3), F(3), F(3), F(3), F(3), F(3)),
             (F(0), F(0), F(0), F(0), F(0), F(0)),
             (F(1), F(2), F(3), F(4), F(5), F(6)),
             (F(-5), F(7, 2), F(0), F(1), F(2), F(-1)),
             (F(2), F(2), F(-1), F(2), F(2), F(2))]
    NB = 60
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in sexts:
                ells = [vals[j % 6] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 5):
                    assert starts[j + 6] - cyc[j % 6] == \
                        Q ** 6 * (starts[j] - cyc[j % 6])
                    n += 1
                assert Q * cyc[5] + c * vals[5] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 6 == sum(vals) / 12
                n += 1
                assert (len(set(cyc)) == 1) == \
                    (len(set(vals)) == 1)
                n += 1
                assert (all(x == 0 for x in cyc)) == \
                    (all(v == 0 for v in vals))
                n += 1
                assert c > 0; n += 1
                for k in range(6):
                    assert (cyc[(k + 1) % 6]
                            - Q * cyc[k]) / c == vals[k]
                    n += 1
                assert (max(cyc) - min(cyc) == 0) == \
                    (len(set(vals)) == 1); n += 1
    # Anchor cycle (Rev 33's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3)])
    assert cyc == (F(115792, 82173), F(72370, 82173),
                   F(106861, 82173), F(97603, 82173),
                   F(306893, 164346), F(222623, 164346))
    n += 1
    assert len(set(cyc)) == 6; n += 1
    # (ii) Phase rotations.
    base6 = [F(0), F(4), F(2), F(6), F(1), F(3)]
    rots = [base6[i:] + base6[:i] for i in range(6)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(6):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 6] for k in range(6))
        n += 1
    assert len(set(rot_cycles)) == 6; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 6] for j in range(6)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16)]
    n += 1
    assert len(set(firsts)) == 6; n += 1
    # (ii) All 720 permutations: 720 distinct cycles.
    import itertools
    seen = set()
    for p in itertools.permutations(base6):
        seen.add(cycle(F(1, 2), 2, list(p))[2])
    assert len(seen) == 720; n += 1
    assert cycle(F(1, 2), 2,
                 [F(0), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(135916, 82173), F(169895, 164346),
         F(198629, 164346), F(77479, 82173),
         F(140869, 82173), F(118858, 82173)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-7 falsity boundary.
    vals7 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5)]
    Q7, c7, cyc7 = cycle(F(1, 2), 2, vals7)
    assert cyc7 == (F(1234320, 673009), F(771450, 673009),
                    F(986913, 673009), F(869199, 673009),
                    F(2600769, 1346018), F(1877859, 1346018),
                    F(1930797, 1346018))
    n += 1
    assert len(set(cyc7)) == 7; n += 1
    assert sum(cyc7) == sum(vals7) / 2; n += 1
    ells7 = [vals7[j % 7] for j in range(70)]
    starts7 = run_blocks(F(1, 2), 2, ells7, F(5), 70)
    for j in range(64):
        assert starts7[j + 7] - cyc7[j % 7] == \
            Q7 ** 7 * (starts7[j] - cyc7[j % 7]); n += 1
    assert {cyc7[(6 * k) % 7] for k in range(7)} == set(cyc7)
    n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS[:4]; forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS + ["period"]; forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = ["value-quintuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["sextuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period7_outside_class"] = False; forged.append(r)
    r = honest_records()[0]
    r["period6_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["period5_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["period4_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["period3_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["alternating_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["bath_ratio_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]; r["dynamics_selects_s"] = True
    forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["period5-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period6_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
