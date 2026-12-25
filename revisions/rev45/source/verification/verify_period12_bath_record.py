"""S, eighteenth attempt (Tier T30.7, from T28.3): type the
period-12 bath record (outside C_per11).

Section 8.7 (Rev 41, consolidated form of part (ix)).
Rev 40 typed the period-11 bath record to five fields,
sufficient within C_per11, and showed a period-12 bath
lies outside C_per11: at theta = 1/2, L = 2,
(A, B, C, D, E, F, G, H, I, J, K, L) = (0, 4, 2, 6, 1,
3, 5, 7, 9, 11, 13, 15) the block starts converge to
the pairwise-distinct 12-cycle
(19379715760/3260730291, 12112322350/3260730291,
10015749187/3260730291, 7482617101/3260730291,
16689914531/6521460582, 11653970441/6521460582,
10952053103/6521460582, 12958902485/6521460582,
16658731067/6521460582, 21416671649/6521460582,
26835932231/6521460582, 32668517813/6521460582).
This suite types the record such a process needs, in
the registered class C_per12: a period-12 bath record
has FIVE fields -- (value dodecuple (A, B, C, D, E, F,
G, H, I, J, K, L) in cyclic order, microscopic
quantity, prescription, reference background, phase
anchor) -- the Rev 22 record's four fields with its
ratio value becoming a cyclically ordered dodecuple
of values, one per block residue mod 12, and the
fifth field stating which value sits on blocks
j = 0 mod 12.  The dodecuple's length IS the period:
no separate period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic dodecuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 12-cycle
      X_0 = c (L + Q K + Q^2 J + Q^3 I + Q^4 H + Q^5 G
      + Q^6 F + Q^7 E + Q^8 D + Q^9 C + Q^10 B
      + Q^11 A) / (1 - Q^12),
      X_1 = Q X_0 + c A, ..., X_11 = Q X_10 + c K,
      with cycle sum (A + B + C + D + E + F + G + H
      + I + J + K + L)/2 and mean (A + B + C + D + E
      + F + G + H + I + J + K + L)/24; a point limit
      exists iff A = B = C = D = E = F = G = H = I
      = J = K = L, and the process settles at S's
      radius 0 iff all twelve values are 0, for every
      Q in [1/2, 1).  The dodecuple is moreover
      RECOVERABLE from the cycle: A = (X_1 - Q X_0)/c,
      ..., L = (X_0 - Q X_11)/c exactly on the whole
      grid, so the value field carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The twelve phase
      rotations of (0, 4, 2, 6, 1, 3, 5, 7, 9, 11, 13,
      15) give twelve distinct residue-indexed cycles
      -- rotations of one another as sequences -- and
      the first block starts from R_0 = 5 already
      differ (25/8, 31/8, 7/2, 17/4, 53/16, 59/16,
      65/16, 71/16, 77/16, 83/16, 89/16, 95/16 for
      ell_0 = 0, 4, 2, 6, 1, 3, 5, 7, 9, 11, 13, 15).
      All 479001600 permutations of the set {0, 4, 2,
      6, 1, 3, 5, 7, 9, 11, 13, 15} give 479001600
      distinct cycles, so the reversed cyclic order
      (0, 15, 13, 11, 9, 7, 5, 3, 1, 6, 2, 4), with
      cycle (43408001404/22825112037,
      54260001755/45650224074, 162303756305/45650224074,
      212712268871/45650224074,
      227098755197/45650224074,
      218971475123/45650224074,
      196773091049/45650224074,
      165780266975/45650224074,
      129290917901/45650224074, 44683120351/22825112037,
      53605201261/22825112037, 42062667802/22825112037),
      is a different process from (0, 4, 2, 6, 1, 3, 5,
      7, 9, 11, 13, 15), not a relabelling.
      ENUMERATION: the permutation count is NOT by
      streaming (12! = 479001600 Fraction cycles is out
      of reach); it is the recovery identity of part
      (i) -- the cycle determines the dodecuple exactly,
      so the map from cyclically ordered dodecuple to
      cycle is injective, and the 479001600 permutations
      of twelve distinct values are 479001600 distinct
      dodecuples, hence 479001600 distinct cycles.  The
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
      the dodecuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all
      twelve values equal) and never the selection
      criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-13 bath lies outside
      C_per12: at theta = 1/2, L = 2, (A, B, C, D, E,
      F, G, H, I, J, K, L, M) = (0, 4, 2, 6, 1, 3, 5, 7,
      9, 11, 13, 15, 17) the block starts converge by
      exact Q^13 contraction to the 13-cycle
      (1262405603856/182845036921,
      789003502410/182845036921,
      630260966697/182845036921,
      462479993031/182845036921,
      989501324361/365690073842,
      687005216571/365690073842,
      635078926893/365690073842,
      739758773535/365690073842,
      942317455377/365690073842,
      1206050409219/365690073842,
      1508017283061/365690073842,
      1833880356903/365690073842,
      2174678555745/365690073842), pairwise distinct;
      the step-12 subsequence visits all thirteen
      values (gcd(12, 13) = 1), so no 12-cycle describes
      the process -- a period-12 record stated for it
      is false, not underdetermined.

No record is supplied: the dodecuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period12-bath-record-v1` record may assert this
outcome only with status
"period12-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, dodecuple_necessary, phase_necessary
and period13_outside_class True, period12_record_supplied,
period11_record_supplied, period10_record_supplied,
period9_record_supplied, period8_record_supplied,
period7_record_supplied, period6_record_supplied,
period5_record_supplied, period4_record_supplied,
period3_record_supplied, alternating_record_supplied,
bath_ratio_record_supplied, timescale_record_supplied
and dynamics_selects_s all False, and missing_inputs
exactly ["period12-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-dodecuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period12-bath-record", "timescale-record"]
STATUS = ("period12-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")
SUPPLIED = ("period12_record_supplied",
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
            "dodecuple_necessary", "phase_necessary",
            "period13_outside_class",
            "missing_inputs"} | set(SUPPLIED)
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period12-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "dodecuple_necessary", "phase_necessary",
              "period13_outside_class"):
        if rec[k] is not True:
            return False
    for k in SUPPLIED:
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period12-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "dodecuple_necessary": True,
            "phase_necessary": True,
            "period13_outside_class": True,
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
    unds = [(F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15)),
            (F(2), F(-2), F(1), F(3), F(0), F(5), F(4), F(-1), F(6), F(7), F(8), F(9)),
            (F(3),) * 12,
            (F(0),) * 12,
            (F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10), F(11), F(12)),
            (F(-5), F(7, 2), F(0), F(1), F(2), F(-1), F(3), F(4), F(5), F(6), F(7), F(8)),
            (F(2), F(2), F(-1), F(2), F(2), F(2), F(2), F(2), F(2), F(2), F(2), F(2))]
    NB = 120
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in unds:
                ells = [vals[j % 12] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 11):
                    assert starts[j + 12] - cyc[j % 12] == \
                        Q ** 12 * (starts[j] - cyc[j % 12])
                    n += 1
                assert Q * cyc[11] + c * vals[11] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 12 == sum(vals) / 24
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
    # Anchor cycle (Rev 40's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15)])
    assert cyc == (F(19379715760, 3260730291), F(12112322350, 3260730291),
                   F(10015749187, 3260730291), F(7482617101, 3260730291),
                   F(16689914531, 6521460582), F(11653970441, 6521460582),
                   F(10952053103, 6521460582), F(12958902485, 6521460582),
                   F(16658731067, 6521460582), F(21416671649, 6521460582),
                   F(26835932231, 6521460582), F(32668517813, 6521460582))
    n += 1
    assert len(set(cyc)) == 12; n += 1
    # (ii) Phase rotations.
    base12 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15)]
    rots = [base12[i:] + base12[:i] for i in range(12)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(12):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 12] for k in range(12))
        n += 1
    assert len(set(rot_cycles)) == 12; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 12] for j in range(12)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16), F(65, 16), F(71, 16),
                      F(77, 16), F(83, 16), F(89, 16), F(95, 16)]
    n += 1
    assert len(set(firsts)) == 12; n += 1
    # (ii) Permutation distinctness by the recovery
    # identity: 12! distinct dodecuples, injective map.
    import math, random
    assert math.factorial(12) == 479001600; n += 1
    rng = random.Random(20261213)
    sample = [tuple(base12[i:] + base12[:i]) for i in range(12)]
    sample.append(tuple(F(x) for x in
                        (0, 15, 13, 11, 9, 7, 5, 3, 1, 6, 2, 4)))
    for _ in range(200):
        p = base12[:]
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
                 [F(0), F(15), F(13), F(11), F(9), F(7), F(5), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(43408001404, 22825112037), F(54260001755, 45650224074),
         F(162303756305, 45650224074), F(212712268871, 45650224074),
         F(227098755197, 45650224074), F(218971475123, 45650224074),
         F(196773091049, 45650224074), F(165780266975, 45650224074),
         F(129290917901, 45650224074), F(44683120351, 22825112037),
         F(53605201261, 22825112037), F(42062667802, 22825112037)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-13 falsity boundary.
    vals13 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13), F(15), F(17)]
    Q13, c13, cyc13 = cycle(F(1, 2), 2, vals13)
    assert cyc13 == (F(1262405603856, 182845036921), F(789003502410, 182845036921),
                     F(630260966697, 182845036921), F(462479993031, 182845036921),
                     F(989501324361, 365690073842), F(687005216571, 365690073842),
                     F(635078926893, 365690073842), F(739758773535, 365690073842),
                     F(942317455377, 365690073842), F(1206050409219, 365690073842),
                     F(1508017283061, 365690073842), F(1833880356903, 365690073842),
                     F(2174678555745, 365690073842))
    n += 1
    assert len(set(cyc13)) == 13; n += 1
    assert sum(cyc13) == sum(vals13) / 2; n += 1
    ells13 = [vals13[j % 13] for j in range(130)]
    starts13 = run_blocks(F(1, 2), 2, ells13, F(5), 130)
    for j in range(117):
        assert starts13[j + 13] - cyc13[j % 13] == \
            Q13 ** 13 * (starts13[j] - cyc13[j % 13]); n += 1
    assert {cyc13[(12 * k) % 13] for k in range(13)} == set(cyc13)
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
    r["record_fields"] = ["value-undecuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["dodecuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period13_outside_class"] = False; forged.append(r)
    for k in SUPPLIED[:-1]:
        r = honest_records()[0]; r[k] = True
        forged.append(r)
    r = honest_records()[0]; r["dynamics_selects_s"] = True
    forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["period11-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period12_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
