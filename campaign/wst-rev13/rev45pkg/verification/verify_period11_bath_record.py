"""S, seventeenth attempt (Tier T27.3, from T26.3): type the
period-11 bath record (outside C_per10).

Section 8.7 (Rev 39, consolidated form of part (ix)).
Rev 38 typed the period-10 bath record to five fields,
sufficient within C_per10, and showed a period-11 bath
lies outside C_per10: at theta = 1/2, L = 2,
(A, B, C, D, E, F, G, H, I, J, K) = (0, 4, 2, 6, 1, 3,
5, 7, 9, 11, 13) the block starts converge to the
pairwise-distinct 11-cycle (14246700176/2847035489,
8904187610/2847035489, 7700393873/2847035489,
5880384479/2847035489, 13756310449/5694070978,
9665332339/5694070978, 9243747637/5694070978,
11115533815/5694070978, 14420676793/5694070978,
18621667771/5694070978, 23382563749/5694070978).
This suite types the record such a process needs, in
the registered class C_per11: a period-11 bath record
has FIVE fields -- (value undecuple (A, B, C, D, E, F,
G, H, I, J, K) in cyclic order, microscopic quantity,
prescription, reference background, phase anchor) --
the Rev 22 record's four fields with its ratio value
becoming a cyclically ordered undecuple of values,
one per block residue mod 11, and the fifth field
stating which value sits on blocks j = 0 mod 11.
The undecuple's length IS the period: no separate
period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic undecuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 11-cycle
      X_0 = c (K + Q J + Q^2 I + Q^3 H + Q^4 G + Q^5 F
      + Q^6 E + Q^7 D + Q^8 C + Q^9 B + Q^10 A)
      / (1 - Q^11),
      X_1 = Q X_0 + c A, ..., X_10 = Q X_9 + c J, with
      cycle sum (A + B + C + D + E + F + G + H + I
      + J + K)/2 and mean (A + B + C + D + E + F + G
      + H + I + J + K)/22; a point limit exists iff
      A = B = C = D = E = F = G = H = I = J = K, and
      the process settles at S's radius 0 iff all
      eleven values are 0, for every Q in [1/2, 1).
      The undecuple is moreover RECOVERABLE from the
      cycle: A = (X_1 - Q X_0)/c, ..., K = (X_0
      - Q X_10)/c exactly on the whole grid, so the
      value field carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The eleven phase
      rotations of (0, 4, 2, 6, 1, 3, 5, 7, 9, 11, 13)
      give eleven distinct residue-indexed cycles --
      rotations of one another as sequences -- and
      the first block starts from R_0 = 5 already
      differ (25/8, 31/8, 7/2, 17/4, 53/16, 59/16,
      65/16, 71/16, 77/16, 83/16, 89/16 for ell_0 = 0,
      4, 2, 6, 1, 3, 5, 7, 9, 11, 13).  All 39916800
      permutations of the set {0, 4, 2, 6, 1, 3, 5, 7,
      9, 11, 13} give 39916800 distinct cycles, so the
      reversed cyclic order (0, 13, 11, 9, 7, 5, 3, 1,
      6, 2, 4), with cycle
      (5352757988/2847035489, 6690947485/5694070978,
      18061140187/5694070978, 23032234009/5694070978,
      24003891031/5694070978, 22475900053/5694070978,
      19385629075/5694070978, 15318933097/5694070978,
      5320985747/2847035489, 6528531017/2847035489,
      5147970194/2847035489), is a different process
      from (0, 4, 2, 6, 1, 3, 5, 7, 9, 11, 13), not a
      relabelling.  ENUMERATION: the permutation count
      is NOT by streaming (11! = 39916800 Fraction
      cycles is out of reach, and the Rev 38 integer
      key would need a 39916800-entry set); it is the
      recovery identity of part (i) -- the cycle
      determines the undecuple exactly, so the map
      from cyclically ordered undecuple to cycle is
      injective, and the 39916800 permutations of
      eleven distinct values are 39916800 distinct
      undecuples, hence 39916800 distinct cycles.
      The identity is checked on the whole grid below
      and on sampled permutations (all rotations, the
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
      the undecuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all
      eleven values equal) and never the selection
      criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-12 bath lies outside
      C_per11: at theta = 1/2, L = 2, (A, B, C, D, E,
      F, G, H, I, J, K, L) = (0, 4, 2, 6, 1, 3, 5, 7,
      9, 11, 13, 15) the block starts converge by exact
      Q^12 contraction to the 12-cycle
      (19379715760/3260730291, 12112322350/3260730291,
      10015749187/3260730291, 7482617101/3260730291,
      16689914531/6521460582, 11653970441/6521460582,
      10952053103/6521460582, 12958902485/6521460582,
      16658731067/6521460582, 21416671649/6521460582,
      26835932231/6521460582, 32668517813/6521460582),
      pairwise distinct; the step-11 subsequence visits
      all twelve values (gcd(11, 12) = 1), so no
      11-cycle describes the process -- a period-11
      record stated for it is false, not
      underdetermined.

No record is supplied: the undecuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period11-bath-record-v1` record may assert this
outcome only with status
"period11-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, undecuple_necessary, phase_necessary
and period12_outside_class True, period11_record_supplied,
period10_record_supplied, period9_record_supplied,
period8_record_supplied, period7_record_supplied,
period6_record_supplied, period5_record_supplied,
period4_record_supplied, period3_record_supplied,
alternating_record_supplied, bath_ratio_record_supplied,
timescale_record_supplied and dynamics_selects_s all
False, and missing_inputs exactly
["period11-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-undecuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period11-bath-record", "timescale-record"]
STATUS = ("period11-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")
SUPPLIED = ("period11_record_supplied",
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
            "undecuple_necessary", "phase_necessary",
            "period12_outside_class",
            "missing_inputs"} | set(SUPPLIED)
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period11-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "undecuple_necessary", "phase_necessary",
              "period12_outside_class"):
        if rec[k] is not True:
            return False
    for k in SUPPLIED:
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period11-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "undecuple_necessary": True,
            "phase_necessary": True,
            "period12_outside_class": True,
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
    unds = [(F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13)),
            (F(2), F(-2), F(1), F(3), F(0), F(5), F(4), F(-1), F(6), F(7), F(8)),
            (F(3),) * 11,
            (F(0),) * 11,
            (F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11)),
            (F(-5), F(7, 2), F(0), F(1), F(2), F(-1), F(3), F(4), F(5), F(6), F(7)),
            (F(2), F(2), F(-1), F(2), F(2), F(2), F(2), F(2), F(2), F(2), F(2))]
    NB = 110
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in unds:
                ells = [vals[j % 11] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 10):
                    assert starts[j + 11] - cyc[j % 11] == \
                        Q ** 11 * (starts[j] - cyc[j % 11])
                    n += 1
                assert Q * cyc[10] + c * vals[10] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 11 == sum(vals) / 22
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
    # Anchor cycle (Rev 38's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13)])
    assert cyc == (F(14246700176, 2847035489), F(8904187610, 2847035489),
                   F(7700393873, 2847035489), F(5880384479, 2847035489),
                   F(13756310449, 5694070978), F(9665332339, 5694070978),
                   F(9243747637, 5694070978), F(11115533815, 5694070978),
                   F(14420676793, 5694070978), F(18621667771, 5694070978),
                   F(23382563749, 5694070978))
    n += 1
    assert len(set(cyc)) == 11; n += 1
    # (ii) Phase rotations.
    base11 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13)]
    rots = [base11[i:] + base11[:i] for i in range(11)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(11):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 11] for k in range(11))
        n += 1
    assert len(set(rot_cycles)) == 11; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 11] for j in range(11)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16), F(65, 16), F(71, 16),
                      F(77, 16), F(83, 16), F(89, 16)]
    n += 1
    assert len(set(firsts)) == 11; n += 1
    # (ii) Permutation distinctness by the recovery
    # identity: 11! distinct undecuples, injective map.
    import math, random
    assert math.factorial(11) == 39916800; n += 1
    rng = random.Random(20261212)
    sample = [tuple(base11[i:] + base11[:i]) for i in range(11)]
    sample.append(tuple(F(x) for x in
                        (0, 13, 11, 9, 7, 5, 3, 1, 6, 2, 4)))
    for _ in range(200):
        p = base11[:]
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
                 [F(0), F(13), F(11), F(9), F(7), F(5), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(5352757988, 2847035489), F(6690947485, 5694070978),
         F(18061140187, 5694070978), F(23032234009, 5694070978),
         F(24003891031, 5694070978), F(22475900053, 5694070978),
         F(19385629075, 5694070978), F(15318933097, 5694070978),
         F(5320985747, 2847035489), F(6528531017, 2847035489),
         F(5147970194, 2847035489)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-12 falsity boundary.
    vals12 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15)]
    Q12, c12, cyc12 = cycle(F(1, 2), 2, vals12)
    assert cyc12 == (F(19379715760, 3260730291), F(12112322350, 3260730291),
                     F(10015749187, 3260730291), F(7482617101, 3260730291),
                     F(16689914531, 6521460582), F(11653970441, 6521460582),
                     F(10952053103, 6521460582), F(12958902485, 6521460582),
                     F(16658731067, 6521460582), F(21416671649, 6521460582),
                     F(26835932231, 6521460582), F(32668517813, 6521460582))
    n += 1
    assert len(set(cyc12)) == 12; n += 1
    assert sum(cyc12) == sum(vals12) / 2; n += 1
    ells12 = [vals12[j % 12] for j in range(120)]
    starts12 = run_blocks(F(1, 2), 2, ells12, F(5), 120)
    for j in range(108):
        assert starts12[j + 12] - cyc12[j % 12] == \
            Q12 ** 12 * (starts12[j] - cyc12[j % 12]); n += 1
    assert {cyc12[(11 * k) % 12] for k in range(12)} == set(cyc12)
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
    r["record_fields"] = ["value-decuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["undecuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period12_outside_class"] = False; forged.append(r)
    for k in SUPPLIED[:-1]:
        r = honest_records()[0]; r[k] = True
        forged.append(r)
    r = honest_records()[0]; r["dynamics_selects_s"] = True
    forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["period10-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period11_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
