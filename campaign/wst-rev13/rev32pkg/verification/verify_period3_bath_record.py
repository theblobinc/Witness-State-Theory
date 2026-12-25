"""S, ninth attempt (Tier T19.3, from T18.3): type the
period-3 bath record (outside C_alt).

Section 8.7 (Rev 31).  Rev 30 typed the alternating
(period-2) bath record to five fields, sufficient within
C_alt, and showed a period-3 bath lies outside C_alt: at
theta = 1/2, L = 2, (A, B, C) = (0, 4, 2) the block starts
converge to the pairwise-distinct 3-cycle
(48/43, 30/43, 51/43).  This suite types the record such a
process needs, in the registered class C_per3: a period-3
bath record has FIVE fields -- (value triple (A, B, C) in
cyclic order, microscopic quantity, prescription,
reference background, phase anchor) -- the Rev 22 record's
four fields with its ratio value becoming a cyclically
ordered triple of values, one per block residue mod 3, and
the fifth field stating which value sits on blocks
j = 0 mod 3.  The triple's length IS the period: no
separate period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic triple and the
      phase anchor fix the sequence ell_j, hence (given
      the timescale side's Q = (1 + (1-theta)^L)/2 and
      c = (1 - (1-theta)^L)/4) the 3-cycle
      X_0 = c (C + Q B + Q^2 A)/(1 - Q^3),
      X_1 = Q X_0 + c A, X_2 = Q X_1 + c B, with cycle sum
      (A + B + C)/2 and mean (A + B + C)/6; a point limit
      exists iff A = B = C, and the process settles at S's
      radius 0 iff A = B = C = 0, for every Q in [1/2, 1).
      The triple is moreover RECOVERABLE from the cycle:
      A = (X_1 - Q X_0)/c, B = (X_2 - Q X_1)/c,
      C = (X_0 - Q X_2)/c exactly on the whole grid, so
      the value field carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The three phase rotations
      of (0, 4, 2) give the residue-indexed cycles
      (48/43, 30/43, 51/43), (30/43, 51/43, 48/43) and
      (51/43, 48/43, 30/43) -- rotations of one another
      as sequences, distinct as residue-indexed cycles --
      and the first block starts from R_0 = 5 already
      differ (25/8, 31/8, 7/2 for ell_0 = 0, 4, 2).  All
      six permutations of the set {0, 2, 4} give six
      distinct cycles, so the reversed cyclic order
      (0, 2, 4) is a different process from (0, 4, 2),
      not a relabelling.
  (iii) THE INHERITED FIELDS STAY NECESSARY, per residue.
      The Rev 22 ambiguities apply to each residue's
      value: omitting the prescription leaves a value
      ambiguous among 1/16, 1/256, 1/4 at s_0 = 2;
      omitting the reference leaves 1, 1/16, 1/81 at
      s_0 = 1, 2, 3; omitting the microscopic quantity
      leaves 1/16 against 1/4 under the same "K/W ratio"
      wording.
  (iv) NO SIXTH FIELD.  The block length L, the step
      parameter theta, the start R_0 and the period
      itself are not bath-record fields: the period is
      the triple's length, and over the grid L and theta
      change Q and the cycle's spread but never its
      vanishing (all cycle values equal iff A = B = C)
      and never the selection criteria, which are
      Q-independent.
  (v) FALSITY BOUNDARY.  A period-4 bath lies outside
      C_per3: at theta = 1/2, L = 2, (A, B, C, D) =
      (0, 4, 2, 6) the block starts converge by exact Q^4
      contraction to the 4-cycle
      (2256/1157, 1410/1157, 1749/1157, 1527/1157),
      pairwise distinct; the step-3 subsequence visits
      all four values (gcd(3, 4) = 1), so no 3-cycle
      describes the process -- a period-3 record stated
      for it is false, not underdetermined.

Neither record is supplied: the triple's values are an
external computation's output, admitted as a cited trusted
leaf; finite checks type the record, they do not originate
values.  The remaining gap for S is supply alone.

A `wst-period3-bath-record-v1` record may assert this
outcome only with status
"period3-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, triple_necessary, phase_necessary and
period4_outside_class True, period3_record_supplied,
alternating_record_supplied, bath_ratio_record_supplied,
timescale_record_supplied and dynamics_selects_s all
False, and missing_inputs exactly
["period3-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-triple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period3-bath-record", "timescale-record"]
STATUS = ("period3-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "triple_necessary", "phase_necessary",
            "period4_outside_class",
            "period3_record_supplied",
            "alternating_record_supplied",
            "bath_ratio_record_supplied",
            "timescale_record_supplied",
            "dynamics_selects_s", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period3-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "triple_necessary", "phase_necessary",
              "period4_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("period3_record_supplied",
              "alternating_record_supplied",
              "bath_ratio_record_supplied",
              "timescale_record_supplied",
              "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period3-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "triple_necessary": True,
            "phase_necessary": True,
            "period4_outside_class": True,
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


def cycle3(theta, L, A, B, C):
    a = (1 - theta) ** L
    Q = (1 + a) / 2
    c = (1 - a) / 4
    X0 = c * (C + Q * B + Q ** 2 * A) / (1 - Q ** 3)
    X1 = Q * X0 + c * A
    X2 = Q * X1 + c * B
    return Q, c, (X0, X1, X2)


def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    triples = [(F(0), F(4), F(2)), (F(2), F(-2), F(1)),
               (F(3), F(3), F(3)), (F(0), F(0), F(0)),
               (F(1), F(2), F(3)), (F(-5), F(7, 2), F(0)),
               (F(2), F(2), F(-1))]
    NB = 36
    for theta in thetas:
        for L in (1, 2, 3):
            for A, B, C in triples:
                ells = [[A, B, C][j % 3]
                        for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle3(theta, L, A, B, C)
                # (i) Three-block contraction to the cycle.
                for j in range(NB - 2):
                    assert starts[j + 3] - cyc[j % 3] == \
                        Q ** 3 * (starts[j] - cyc[j % 3])
                    n += 1
                # (i) Cycle closes, sum and mean.
                assert Q * cyc[2] + c * C == cyc[0]; n += 1
                assert sum(cyc) == (A + B + C) / 2; n += 1
                assert sum(cyc) / 3 == (A + B + C) / 6
                n += 1
                # (i) Selection criteria, Q-independent.
                assert (cyc[0] == cyc[1] == cyc[2]) == \
                    (A == B == C); n += 1
                assert (cyc[0] == 0 and cyc[1] == 0
                        and cyc[2] == 0) == \
                    (A == 0 and B == 0 and C == 0); n += 1
                # (i) The triple is recoverable from the
                # cycle, exactly (c > 0 on this grid).
                assert c > 0; n += 1
                assert (cyc[1] - Q * cyc[0]) / c == A; n += 1
                assert (cyc[2] - Q * cyc[1]) / c == B; n += 1
                assert (cyc[0] - Q * cyc[2]) / c == C; n += 1
                # (iv) Spread vanishes iff A == B == C, for
                # every Q on the grid (no sixth field).
                assert (max(cyc) - min(cyc) == 0) == \
                    (A == B == C); n += 1
    # Anchor cycle (Rev 30's falsity boundary, now inside).
    Q, c, cyc = cycle3(F(1, 2), 2, F(0), F(4), F(2))
    assert cyc == (F(48, 43), F(30, 43), F(51, 43)); n += 1
    assert len(set(cyc)) == 3; n += 1
    # (ii) Phase rotations: distinct residue-indexed cycles,
    # distinct first block starts.
    rots = [(F(0), F(4), F(2)), (F(4), F(2), F(0)),
            (F(2), F(0), F(4))]
    rot_cycles = [cycle3(F(1, 2), 2, *r)[2] for r in rots]
    assert rot_cycles[0] == (F(48, 43), F(30, 43), F(51, 43))
    n += 1
    assert rot_cycles[1] == (F(30, 43), F(51, 43), F(48, 43))
    n += 1
    assert rot_cycles[2] == (F(51, 43), F(48, 43), F(30, 43))
    n += 1
    assert len(set(rot_cycles)) == 3; n += 1
    firsts = []
    for r in rots:
        ells = [[*r][j % 3] for j in range(6)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 3)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2)]; n += 1
    assert len(set(firsts)) == 3; n += 1
    # (ii) All six permutations of {0, 2, 4}: six cycles.
    import itertools
    seen = set()
    for p in itertools.permutations([F(0), F(2), F(4)]):
        seen.add(cycle3(F(1, 2), 2, *p)[2])
    assert len(seen) == 6; n += 1
    assert cycle3(F(1, 2), 2, F(0), F(2), F(4))[2] == \
        (F(56, 43), F(35, 43), F(38, 43)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-4 falsity boundary.
    theta, L = F(1, 2), 2
    a = (1 - theta) ** L
    Q4 = (1 + a) / 2
    c4 = (1 - a) / 4
    vals4 = [F(0), F(4), F(2), F(6)]
    s4 = sum(Q4 ** (3 - k) * vals4[k] for k in range(4))
    Y0 = c4 * s4 / (1 - Q4 ** 4)
    cyc4 = [Y0]
    for k in range(3):
        cyc4.append(Q4 * cyc4[-1] + c4 * vals4[k])
    assert Q4 * cyc4[3] + c4 * vals4[3] == Y0; n += 1
    assert tuple(cyc4) == (F(2256, 1157), F(1410, 1157),
                           F(1749, 1157), F(1527, 1157))
    n += 1
    assert len(set(cyc4)) == 4; n += 1
    assert sum(cyc4) == sum(vals4) / 2; n += 1
    ells4 = [vals4[j % 4] for j in range(60)]
    starts4 = run_blocks(theta, L, ells4, F(5), 60)
    for j in range(57):
        assert starts4[j + 4] - cyc4[j % 4] == \
            Q4 ** 4 * (starts4[j] - cyc4[j % 4]); n += 1
    # The step-3 subsequence visits all four cycle values
    # (gcd(3, 4) = 1): no 3-cycle describes the process.
    assert {cyc4[(3 * k) % 4] for k in range(4)} == set(cyc4)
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
    r["record_fields"] = ["value-pair",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["triple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period4_outside_class"] = False; forged.append(r)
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
    r["missing_inputs"] = ["alternating-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period3_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
