"""S, nineteenth attempt (Tier T31.6, from T30.7): type the
period-13 bath record (outside C_per12).

Section 8.7 (Rev 42, consolidated form of part (ix)).
Rev 41 typed the period-12 bath record to five fields,
sufficient within C_per12, and showed a period-13 bath
lies outside C_per12: at theta = 1/2, L = 2,
(A, B, C, D, E, F, G, H, I, J, K, L, M) = (0, 4, 2, 6, 1,
3, 5, 7, 9, 11, 13, 15, 17) the block starts converge to
the pairwise-distinct 13-cycle
(1262405603856/182845036921, 789003502410/182845036921,
630260966697/182845036921, 462479993031/182845036921,
989501324361/365690073842, 687005216571/365690073842,
635078926893/365690073842, 739758773535/365690073842,
942317455377/365690073842, 1206050409219/365690073842,
1508017283061/365690073842, 1833880356903/365690073842,
2174678555745/365690073842).
This suite types the record such a process needs, in
the registered class C_per13: a period-13 bath record
has FIVE fields -- (value tridecuple (A, B, C, D, E, F,
G, H, I, J, K, L, M) in cyclic order, microscopic
quantity, prescription, reference background, phase
anchor) -- the Rev 22 record's four fields with its
ratio value becoming a cyclically ordered tridecuple
of values, one per block residue mod 13, and the
fifth field stating which value sits on blocks
j = 0 mod 13.  The tridecuple's length IS the period:
no separate period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic tridecuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 13-cycle
      X_0 = c (M + Q L + Q^2 K + Q^3 J + Q^4 I + Q^5 H
      + Q^6 G + Q^7 F + Q^8 E + Q^9 D + Q^10 C + Q^11 B
      + Q^12 A) / (1 - Q^13),
      X_1 = Q X_0 + c A, ..., X_12 = Q X_11 + c L,
      with cycle sum (A + B + C + D + E + F + G + H
      + I + J + K + L + M)/2 and mean (A + B + C + D + E
      + F + G + H + I + J + K + L + M)/26; a point limit
      exists iff A = B = C = D = E = F = G = H = I
      = J = K = L = M, and the process settles at S's
      radius 0 iff all thirteen values are 0, for every
      Q in [1/2, 1).  The tridecuple is moreover
      RECOVERABLE from the cycle: A = (X_1 - Q X_0)/c,
      ..., M = (X_0 - Q X_12)/c exactly on the whole
      grid, so the value field carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The thirteen phase
      rotations of (0, 4, 2, 6, 1, 3, 5, 7, 9, 11, 13,
      15, 17) give thirteen distinct residue-indexed
      cycles -- rotations of one another as sequences --
      and the first block starts from R_0 = 5 already
      differ (25/8, 31/8, 7/2, 17/4, 53/16, 59/16,
      65/16, 71/16, 77/16, 83/16, 89/16, 95/16, 101/16
      for ell_0 = 0, 4, 2, 6, 1, 3, 5, 7, 9, 11, 13, 15,
      17).  All 6227020800 permutations of the set {0, 4,
      2, 6, 1, 3, 5, 7, 9, 11, 13, 15, 17} give 6227020800
      distinct cycles, so the reversed cyclic order
      (0, 17, 15, 13, 11, 9, 7, 5, 3, 1, 6, 2, 4), with
      cycle (350584323732/182845036921,
      438230404665/365690073842, 1439531113287/365690073842,
      1928210278485/365690073842,
      2096500979043/365690073842,
      2064548889201/365690073842,
      1907445055359/365690073842,
      1672121381517/365690073842,
      1387910307675/365690073842,
      1073144608833/365690073842, 369641134683/182845036921,
      436726375713/182845036921, 341520873666/182845036921),
      is a different process from (0, 4, 2, 6, 1, 3, 5,
      7, 9, 11, 13, 15, 17), not a relabelling.
      ENUMERATION: the permutation count is NOT by
      streaming (13! = 6227020800 Fraction cycles is out
      of reach); it is the recovery identity of part
      (i) -- the cycle determines the tridecuple exactly,
      so the map from cyclically ordered tridecuple to
      cycle is injective, and the 6227020800 permutations
      of thirteen distinct values are 6227020800 distinct
      tridecuples, hence 6227020800 distinct cycles.  The
      identity is checked on the whole grid below and
      on sampled permutations (all rotations, the
      reversed order, and a seeded random sample).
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
      the tridecuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all
      thirteen values equal) and never the selection
      criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-14 bath lies outside
      C_per13: at theta = 1/2, L = 2, (A, B, C, D, E,
      F, G, H, I, J, K, L, M, N) = (0, 4, 2, 6, 1, 3, 5, 7,
      9, 11, 13, 15, 17, 19) the block starts converge by
      exact Q^14 contraction to the 14-cycle
      (11534708251216/1463980998493,
      7209192657010/1463980998493,
      5603731159501/1463980998493,
      4051324849123/1463980998493,
      8358113308013/2927961996986,
      5772813691943/2927961996986,
      5254987180769/2927961996986,
      6029331360155/2927961996986,
      7611282221141/2927961996986,
      9697987258127/2927961996986,
      12100163655113/2927961996986,
      14699509652099/2927961996986,
      17422086649085/2927961996986,
      20221683021071/2927961996986), pairwise distinct;
      the step-13 subsequence visits all fourteen
      values (gcd(13, 14) = 1), so no 13-cycle describes
      the process -- a period-13 record stated for it
      is false, not underdetermined.

No record is supplied: the tridecuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period13-bath-record-v1` record may assert this
outcome only with status
"period13-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, tridecuple_necessary, phase_necessary
and period14_outside_class True, period13_record_supplied,
period12_record_supplied, period11_record_supplied,
period10_record_supplied, period9_record_supplied,
period8_record_supplied, period7_record_supplied,
period6_record_supplied, period5_record_supplied,
period4_record_supplied, period3_record_supplied,
alternating_record_supplied, bath_ratio_record_supplied,
timescale_record_supplied and dynamics_selects_s all
False, and missing_inputs
exactly ["period13-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-tridecuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period13-bath-record", "timescale-record"]
STATUS = ("period13-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")
SUPPLIED = ("period13_record_supplied",
            "period12_record_supplied",
            "period11_record_supplied",
            "period10_record_supplied",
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
            "dynamics_selects_s")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "tridecuple_necessary", "phase_necessary",
            "period14_outside_class",
            "missing_inputs"} | set(SUPPLIED)
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period13-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "tridecuple_necessary", "phase_necessary",
              "period14_outside_class"):
        if rec[k] is not True:
            return False
    for k in SUPPLIED:
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period13-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "tridecuple_necessary": True,
            "phase_necessary": True,
            "period14_outside_class": True,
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


def recover(Q, c, cyc):
    n = len(cyc)
    return tuple((cyc[(k + 1) % n] - Q * cyc[k]) / c
                 for k in range(n))



def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    unds = [(F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15), F(17)),
            (F(2), F(-2), F(1), F(3), F(0), F(5), F(4), F(-1), F(6), F(7), F(8), F(9), F(10)),
            (F(3),) * 13,
            (F(0),) * 13,
            (F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11), F(12), F(13)),
            (F(-5), F(7, 2), F(0), F(1), F(2), F(-1), F(3), F(4), F(5), F(6), F(7), F(8), F(9)),
            (F(2), F(2), F(-1), F(2), F(2), F(2), F(2), F(2), F(2), F(2), F(2), F(2), F(2))]
    NB = 130
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in unds:
                ells = [vals[j % 13] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 12):
                    assert starts[j + 13] - cyc[j % 13] == \
                        Q ** 13 * (starts[j] - cyc[j % 13])
                    n += 1
                assert Q * cyc[12] + c * vals[12] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 13 == sum(vals) / 26
                n += 1
                assert (len(set(cyc)) == 1) == \
                    (len(set(vals)) == 1)
                n += 1
                assert (all(x == 0 for x in cyc)) == \
                    (all(v == 0 for v in vals))
                n += 1
                assert c > 0; n += 1
                assert recover(Q, c, cyc) == tuple(vals)
                n += 1
                assert (max(cyc) - min(cyc) == 0) == \
                    (len(set(vals)) == 1); n += 1
    # Anchor cycle (Rev 41's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15), F(17)])
    assert cyc == (F(1262405603856, 182845036921), F(789003502410, 182845036921),
                   F(630260966697, 182845036921), F(462479993031, 182845036921),
                   F(989501324361, 365690073842), F(687005216571, 365690073842),
                   F(635078926893, 365690073842), F(739758773535, 365690073842),
                   F(942317455377, 365690073842), F(1206050409219, 365690073842),
                   F(1508017283061, 365690073842), F(1833880356903, 365690073842),
                   F(2174678555745, 365690073842))
    n += 1
    assert len(set(cyc)) == 13; n += 1
    # (ii) Phase rotations.
    base13 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15), F(17)]
    rots = [base13[i:] + base13[:i] for i in range(13)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(13):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 13] for k in range(13))
        n += 1
    assert len(set(rot_cycles)) == 13; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 13] for j in range(13)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16), F(65, 16), F(71, 16),
                      F(77, 16), F(83, 16), F(89, 16), F(95, 16), F(101, 16)]
    n += 1
    assert len(set(firsts)) == 13; n += 1
    # (ii) Permutation distinctness by the recovery
    # identity: 13! distinct tridecuples, injective map.
    import math, random
    assert math.factorial(13) == 6227020800; n += 1
    rng = random.Random(20261213)
    sample = [tuple(base13[i:] + base13[:i]) for i in range(13)]
    sample.append(tuple(F(x) for x in
                        (0, 17, 15, 13, 11, 9, 7, 5, 3, 1, 6, 2, 4)))
    for _ in range(200):
        p = base13[:]
        rng.shuffle(p)
        sample.append(tuple(p))
    seen_cycles = set()
    for p in sample:
        Qp, cp, cycp = cycle(F(1, 2), 2, list(p))
        assert recover(Qp, cp, cycp) == p
        n += 1
        seen_cycles.add(cycp)
    assert len(seen_cycles) == len({tuple(p) for p in sample})
    n += 1
    assert cycle(F(1, 2), 2,
                 [F(0), F(17), F(15), F(13), F(11), F(9), F(7), F(5), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(350584323732, 182845036921), F(438230404665, 365690073842),
         F(1439531113287, 365690073842), F(1928210278485, 365690073842),
         F(2096500979043, 365690073842), F(2064548889201, 365690073842),
         F(1907445055359, 365690073842), F(1672121381517, 365690073842),
         F(1387910307675, 365690073842), F(1073144608833, 365690073842),
         F(369641134683, 182845036921), F(436726375713, 182845036921),
         F(341520873666, 182845036921)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-14 falsity boundary.
    vals14 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15), F(17), F(19)]
    Q14, c14, cyc14 = cycle(F(1, 2), 2, vals14)
    assert cyc14 == (F(11534708251216, 1463980998493), F(7209192657010, 1463980998493),
                     F(5603731159501, 1463980998493), F(4051324849123, 1463980998493),
                     F(8358113308013, 2927961996986), F(5772813691943, 2927961996986),
                     F(5254987180769, 2927961996986), F(6029331360155, 2927961996986),
                     F(7611282221141, 2927961996986), F(9697987258127, 2927961996986),
                     F(12100163655113, 2927961996986), F(14699509652099, 2927961996986),
                     F(17422086649085, 2927961996986), F(20221683021071, 2927961996986))
    n += 1
    assert len(set(cyc14)) == 14; n += 1
    assert sum(cyc14) == sum(vals14) / 2; n += 1
    ells14 = [vals14[j % 14] for j in range(140)]
    starts14 = run_blocks(F(1, 2), 2, ells14, F(5), 140)
    for j in range(126):
        assert starts14[j + 14] - cyc14[j % 14] == \
            Q14 ** 14 * (starts14[j] - cyc14[j % 14]); n += 1
    assert {cyc14[(13 * k) % 14] for k in range(14)} == set(cyc14)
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
    r["record_fields"] = ["value-dodecuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["tridecuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period14_outside_class"] = False; forged.append(r)
    for k in SUPPLIED[:-1]:
        r = honest_records()[0]; r[k] = True
        forged.append(r)
    r = honest_records()[0]; r["dynamics_selects_s"] = True
    forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["period12-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period13_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
