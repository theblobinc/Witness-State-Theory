"""S, fourteenth attempt (Tier T24.3, from T23.3): type the
period-8 bath record (outside C_per7).

Section 8.7 (Rev 36, consolidated form of part (ix)).
Rev 35 typed the period-7 bath record to five fields,
sufficient within C_per7, and showed a period-8 bath
lies outside C_per7: at theta = 1/2, L = 2,
(A, B, C, D, E, F, G, H) = (0, 4, 2, 6, 1, 3, 5, 7) the
block starts converge to the pairwise-distinct 8-cycle
(13511632/5462197, 8444770/5462197, 9374629/5462197,
7907467/5462197, 22174277/10924394, 15907247/10924394,
16087001/10924394, 20295995/10924394).  This suite types
the record such a process needs, in the registered
class C_per8: a period-8 bath record has FIVE fields
-- (value octuple (A, B, C, D, E, F, G, H) in cyclic
order, microscopic quantity, prescription, reference
background, phase anchor) -- the Rev 22 record's four
fields with its ratio value becoming a cyclically
ordered octuple of values, one per block residue
mod 8, and the fifth field stating which value sits
on blocks j = 0 mod 8.  The octuple's length IS the
period: no separate period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic octuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 8-cycle
      X_0 = c (H + Q G + Q^2 F + Q^3 E + Q^4 D + Q^5 C
      + Q^6 B + Q^7 A) / (1 - Q^8), X_1 = Q X_0 + c A,
      ..., X_7 = Q X_6 + c G, with cycle sum
      (A + B + C + D + E + F + G + H)/2 and mean
      (A + B + C + D + E + F + G + H)/16; a point limit
      exists iff A = B = C = D = E = F = G = H, and the
      process settles at S's radius 0 iff all eight
      values are 0, for every Q in [1/2, 1).  The
      octuple is moreover RECOVERABLE from the cycle:
      A = (X_1 - Q X_0)/c, ..., H = (X_0 - Q X_7)/c
      exactly on the whole grid, so the value field
      carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The eight phase
      rotations of (0, 4, 2, 6, 1, 3, 5, 7) give eight
      distinct residue-indexed cycles -- rotations of
      one another as sequences -- and the first block
      starts from R_0 = 5 already differ (25/8, 31/8,
      7/2, 17/4, 53/16, 59/16, 65/16, 71/16 for
      ell_0 = 0, 4, 2, 6, 1, 3, 5, 7).  All 40320
      permutations of the set {0, 4, 2, 6, 1, 3, 5, 7}
      give 40320 distinct cycles, so the reversed
      cyclic order (0, 7, 5, 3, 1, 6, 2, 4), with cycle
      (9636124/5462197, 12045155/10924394,
      21866489/10924394, 23908175/10924394,
      21087581/10924394, 7614031/5462197,
      10903741/5462197, 8863162/5462197), is a different
      process from (0, 4, 2, 6, 1, 3, 5, 7), not a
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
      the octuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all
      eight values equal) and never the selection
      criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-9 bath lies outside
      C_per8: at theta = 1/2, L = 2, (A, B, C, D, E, F,
      G, H, I) = (0, 4, 2, 6, 1, 3, 5, 7, 9) the block
      starts converge by exact Q^9 contraction to the
      9-cycle (143055632/44088201, 89409770/44088201,
      88947257/44088201, 72125111/44088201,
      189354841/88176402, 134879851/88176402,
      133899133/88176402, 166352335/88176402,
      219701737/88176402), pairwise distinct; the
      step-8 subsequence visits all nine values
      (gcd(8, 9) = 1), so no 8-cycle describes the
      process -- a period-8 record stated for it is
      false, not underdetermined.

No record is supplied: the octuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period8-bath-record-v1` record may assert this
outcome only with status
"period8-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, octuple_necessary, phase_necessary
and period9_outside_class True, period8_record_supplied,
period7_record_supplied, period6_record_supplied,
period5_record_supplied, period4_record_supplied,
period3_record_supplied, alternating_record_supplied,
bath_ratio_record_supplied, timescale_record_supplied
and dynamics_selects_s all False, and missing_inputs
exactly ["period8-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-octuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period8-bath-record", "timescale-record"]
STATUS = ("period8-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "octuple_necessary", "phase_necessary",
            "period9_outside_class",
            "period8_record_supplied",
            "period7_record_supplied",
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
    if rec["format"] != "wst-period8-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "octuple_necessary", "phase_necessary",
              "period9_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("period8_record_supplied",
              "period7_record_supplied",
              "period6_record_supplied",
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
    base = {"format": "wst-period8-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "octuple_necessary": True,
            "phase_necessary": True,
            "period9_outside_class": True,
            "period8_record_supplied": False,
            "period7_record_supplied": False,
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
    octs = [(F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7)),
            (F(2), F(-2), F(1), F(3), F(0), F(5), F(4), F(-1)),
            (F(3), F(3), F(3), F(3), F(3), F(3), F(3), F(3)),
            (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
            (F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8)),
            (F(-5), F(7, 2), F(0), F(1), F(2), F(-1), F(3), F(4)),
            (F(2), F(2), F(-1), F(2), F(2), F(2), F(2), F(2))]
    NB = 80
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in octs:
                ells = [vals[j % 8] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 7):
                    assert starts[j + 8] - cyc[j % 8] == \
                        Q ** 8 * (starts[j] - cyc[j % 8])
                    n += 1
                assert Q * cyc[7] + c * vals[7] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 8 == sum(vals) / 16
                n += 1
                assert (len(set(cyc)) == 1) == \
                    (len(set(vals)) == 1)
                n += 1
                assert (all(x == 0 for x in cyc)) == \
                    (all(v == 0 for v in vals))
                n += 1
                assert c > 0; n += 1
                for k in range(8):
                    assert (cyc[(k + 1) % 8]
                            - Q * cyc[k]) / c == vals[k]
                    n += 1
                assert (max(cyc) - min(cyc) == 0) == \
                    (len(set(vals)) == 1); n += 1
    # Anchor cycle (Rev 35's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7)])
    assert cyc == (F(13511632, 5462197), F(8444770, 5462197),
                   F(9374629, 5462197), F(7907467, 5462197),
                   F(22174277, 10924394), F(15907247, 10924394),
                   F(16087001, 10924394), F(20295995, 10924394))
    n += 1
    assert len(set(cyc)) == 8; n += 1
    # (ii) Phase rotations.
    base8 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7)]
    rots = [base8[i:] + base8[:i] for i in range(8)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(8):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 8] for k in range(8))
        n += 1
    assert len(set(rot_cycles)) == 8; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 8] for j in range(8)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16), F(65, 16), F(71, 16)]
    n += 1
    assert len(set(firsts)) == 8; n += 1
    # (ii) All 40320 permutations: 40320 distinct cycles.
    import itertools
    seen = set()
    for p in itertools.permutations(base8):
        seen.add(cycle(F(1, 2), 2, list(p))[2])
    assert len(seen) == 40320; n += 1
    assert cycle(F(1, 2), 2,
                 [F(0), F(7), F(5), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(9636124, 5462197), F(12045155, 10924394),
         F(21866489, 10924394), F(23908175, 10924394),
         F(21087581, 10924394), F(7614031, 5462197),
         F(10903741, 5462197), F(8863162, 5462197)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-9 falsity boundary.
    vals9 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9)]
    Q9, c9, cyc9 = cycle(F(1, 2), 2, vals9)
    assert cyc9 == (F(143055632, 44088201), F(89409770, 44088201),
                    F(88947257, 44088201), F(72125111, 44088201),
                    F(189354841, 88176402), F(134879851, 88176402),
                    F(133899133, 88176402), F(166352335, 88176402),
                    F(219701737, 88176402))
    n += 1
    assert len(set(cyc9)) == 9; n += 1
    assert sum(cyc9) == sum(vals9) / 2; n += 1
    ells9 = [vals9[j % 9] for j in range(90)]
    starts9 = run_blocks(F(1, 2), 2, ells9, F(5), 90)
    for j in range(81):
        assert starts9[j + 9] - cyc9[j % 9] == \
            Q9 ** 9 * (starts9[j] - cyc9[j % 9]); n += 1
    assert {cyc9[(8 * k) % 9] for k in range(9)} == set(cyc9)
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
    r["record_fields"] = ["value-septuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["octuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period9_outside_class"] = False; forged.append(r)
    r = honest_records()[0]
    r["period8_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["period7_record_supplied"] = True; forged.append(r)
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
    r["missing_inputs"] = ["period7-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period8_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
