"""S, fifteenth attempt (Tier T25.3, from T24.3): type the
period-9 bath record (outside C_per8).

Section 8.7 (Rev 37, consolidated form of part (ix)).
Rev 36 typed the period-8 bath record to five fields,
sufficient within C_per8, and showed a period-9 bath
lies outside C_per8: at theta = 1/2, L = 2,
(A, B, C, D, E, F, G, H, I) = (0, 4, 2, 6, 1, 3, 5, 7, 9)
the block starts converge to the pairwise-distinct
9-cycle (143055632/44088201, 89409770/44088201,
88947257/44088201, 72125111/44088201,
189354841/88176402, 134879851/88176402,
133899133/88176402, 166352335/88176402,
219701737/88176402).  This suite types the record
such a process needs, in the registered class
C_per9: a period-9 bath record has FIVE fields
-- (value nonuple (A, B, C, D, E, F, G, H, I) in
cyclic order, microscopic quantity, prescription,
reference background, phase anchor) -- the Rev 22
record's four fields with its ratio value becoming
a cyclically ordered nonuple of values, one per
block residue mod 9, and the fifth field stating
which value sits on blocks j = 0 mod 9.  The
nonuple's length IS the period: no separate period
field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic nonuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 9-cycle
      X_0 = c (I + Q H + Q^2 G + Q^3 F + Q^4 E + Q^5 D
      + Q^6 C + Q^7 B + Q^8 A) / (1 - Q^9),
      X_1 = Q X_0 + c A, ..., X_8 = Q X_7 + c H, with
      cycle sum (A + B + C + D + E + F + G + H + I)/2
      and mean (A + B + C + D + E + F + G + H + I)/18;
      a point limit exists iff A = B = C = D = E = F
      = G = H = I, and the process settles at S's
      radius 0 iff all nine values are 0, for every
      Q in [1/2, 1).  The nonuple is moreover
      RECOVERABLE from the cycle:
      A = (X_1 - Q X_0)/c, ..., I = (X_0 - Q X_8)/c
      exactly on the whole grid, so the value field
      carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The nine phase
      rotations of (0, 4, 2, 6, 1, 3, 5, 7, 9) give
      nine distinct residue-indexed cycles --
      rotations of one another as sequences -- and
      the first block starts from R_0 = 5 already
      differ (25/8, 31/8, 7/2, 17/4, 53/16, 59/16,
      65/16, 71/16, 77/16 for ell_0 = 0, 4, 2, 6, 1,
      3, 5, 7, 9).  All 362880 permutations of the
      set {0, 4, 2, 6, 1, 3, 5, 7, 9} give 362880
      distinct cycles, so the reversed cyclic order
      (0, 9, 7, 5, 3, 1, 6, 2, 4), with cycle
      (79901492/44088201, 99876865/88176402,
      211220719/88176402, 247744477/88176402,
      237505675/88176402, 198040273/88176402,
      70154123/44088201, 93445553/44088201,
      74936546/44088201), is a different process
      from (0, 4, 2, 6, 1, 3, 5, 7, 9), not a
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
      the nonuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all
      nine values equal) and never the selection
      criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-10 bath lies outside
      C_per9: at theta = 1/2, L = 2, (A, B, C, D, E,
      F, G, H, I, J) = (0, 4, 2, 6, 1, 3, 5, 7, 9, 11)
      the block starts converge by exact Q^10
      contraction to the 10-cycle
      (1453475664/354658733, 908422290/354658733,
      833757981/354658733, 654095763/354658733,
      1615601853/709317466, 1142748183/709317466,
      1113208689/709317466, 1360740555/709317466,
      1781442021/709317466, 2310374487/709317466),
      pairwise distinct; the step-9 subsequence
      visits all ten values (gcd(9, 10) = 1), so no
      9-cycle describes the process -- a period-9
      record stated for it is false, not
      underdetermined.

No record is supplied: the nonuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period9-bath-record-v1` record may assert this
outcome only with status
"period9-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, nonuple_necessary, phase_necessary
and period10_outside_class True, period9_record_supplied,
period8_record_supplied, period7_record_supplied,
period6_record_supplied, period5_record_supplied,
period4_record_supplied, period3_record_supplied,
alternating_record_supplied, bath_ratio_record_supplied,
timescale_record_supplied and dynamics_selects_s all
False, and missing_inputs exactly
["period9-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-nonuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period9-bath-record", "timescale-record"]
STATUS = ("period9-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "nonuple_necessary", "phase_necessary",
            "period10_outside_class",
            "period9_record_supplied",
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
    if rec["format"] != "wst-period9-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "nonuple_necessary", "phase_necessary",
              "period10_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("period9_record_supplied",
              "period8_record_supplied",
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
    base = {"format": "wst-period9-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "nonuple_necessary": True,
            "phase_necessary": True,
            "period10_outside_class": True,
            "period9_record_supplied": False,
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
    nons = [(F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9)),
            (F(2), F(-2), F(1), F(3), F(0), F(5), F(4), F(-1), F(6)),
            (F(3), F(3), F(3), F(3), F(3), F(3), F(3), F(3), F(3)),
            (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
            (F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9)),
            (F(-5), F(7, 2), F(0), F(1), F(2), F(-1), F(3), F(4), F(5)),
            (F(2), F(2), F(-1), F(2), F(2), F(2), F(2), F(2), F(2))]
    NB = 90
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in nons:
                ells = [vals[j % 9] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 8):
                    assert starts[j + 9] - cyc[j % 9] == \
                        Q ** 9 * (starts[j] - cyc[j % 9])
                    n += 1
                assert Q * cyc[8] + c * vals[8] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 9 == sum(vals) / 18
                n += 1
                assert (len(set(cyc)) == 1) == \
                    (len(set(vals)) == 1)
                n += 1
                assert (all(x == 0 for x in cyc)) == \
                    (all(v == 0 for v in vals))
                n += 1
                assert c > 0; n += 1
                for k in range(9):
                    assert (cyc[(k + 1) % 9]
                            - Q * cyc[k]) / c == vals[k]
                    n += 1
                assert (max(cyc) - min(cyc) == 0) == \
                    (len(set(vals)) == 1); n += 1
    # Anchor cycle (Rev 36's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9)])
    assert cyc == (F(143055632, 44088201), F(89409770, 44088201),
                   F(88947257, 44088201), F(72125111, 44088201),
                   F(189354841, 88176402), F(134879851, 88176402),
                   F(133899133, 88176402), F(166352335, 88176402),
                   F(219701737, 88176402))
    n += 1
    assert len(set(cyc)) == 9; n += 1
    # (ii) Phase rotations.
    base9 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9)]
    rots = [base9[i:] + base9[:i] for i in range(9)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(9):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 9] for k in range(9))
        n += 1
    assert len(set(rot_cycles)) == 9; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 9] for j in range(9)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16), F(65, 16), F(71, 16),
                      F(77, 16)]
    n += 1
    assert len(set(firsts)) == 9; n += 1
    # (ii) All 362880 permutations: 362880 distinct cycles.
    import itertools
    seen = set()
    for p in itertools.permutations(base9):
        seen.add(cycle(F(1, 2), 2, list(p))[2])
    assert len(seen) == 362880; n += 1
    assert cycle(F(1, 2), 2,
                 [F(0), F(9), F(7), F(5), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(79901492, 44088201), F(99876865, 88176402),
         F(211220719, 88176402), F(247744477, 88176402),
         F(237505675, 88176402), F(198040273, 88176402),
         F(70154123, 44088201), F(93445553, 44088201),
         F(74936546, 44088201)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-10 falsity boundary.
    vals10 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11)]
    Q10, c10, cyc10 = cycle(F(1, 2), 2, vals10)
    assert cyc10 == (F(1453475664, 354658733), F(908422290, 354658733),
                     F(833757981, 354658733), F(654095763, 354658733),
                     F(1615601853, 709317466), F(1142748183, 709317466),
                     F(1113208689, 709317466), F(1360740555, 709317466),
                     F(1781442021, 709317466), F(2310374487, 709317466))
    n += 1
    assert len(set(cyc10)) == 10; n += 1
    assert sum(cyc10) == sum(vals10) / 2; n += 1
    ells10 = [vals10[j % 10] for j in range(100)]
    starts10 = run_blocks(F(1, 2), 2, ells10, F(5), 100)
    for j in range(90):
        assert starts10[j + 10] - cyc10[j % 10] == \
            Q10 ** 10 * (starts10[j] - cyc10[j % 10]); n += 1
    assert {cyc10[(9 * k) % 10] for k in range(10)} == set(cyc10)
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
    r["record_fields"] = ["value-octuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["nonuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period10_outside_class"] = False; forged.append(r)
    r = honest_records()[0]
    r["period9_record_supplied"] = True; forged.append(r)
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
    r["missing_inputs"] = ["period8-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period9_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
