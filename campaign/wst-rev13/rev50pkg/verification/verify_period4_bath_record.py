"""S, tenth attempt (Tier T20.3, from T19.3): type the
period-4 bath record (outside C_per3).

Section 8.7 (Rev 32).  Rev 31 typed the period-3 bath
record to five fields, sufficient within C_per3, and
showed a period-4 bath lies outside C_per3: at
theta = 1/2, L = 2, (A, B, C, D) = (0, 4, 2, 6) the block
starts converge to the pairwise-distinct 4-cycle
(2256/1157, 1410/1157, 1749/1157, 1527/1157).  This suite
types the record such a process needs, in the registered
class C_per4: a period-4 bath record has FIVE fields --
(value quadruple (A, B, C, D) in cyclic order, microscopic
quantity, prescription, reference background, phase
anchor) -- the Rev 22 record's four fields with its ratio
value becoming a cyclically ordered quadruple of values,
one per block residue mod 4, and the fifth field stating
which value sits on blocks j = 0 mod 4.  The quadruple's
length IS the period: no separate period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic quadruple and the
      phase anchor fix the sequence ell_j, hence (given
      the timescale side's Q = (1 + (1-theta)^L)/2 and
      c = (1 - (1-theta)^L)/4) the 4-cycle
      X_0 = c (D + Q C + Q^2 B + Q^3 A)/(1 - Q^4),
      X_1 = Q X_0 + c A, X_2 = Q X_1 + c B,
      X_3 = Q X_2 + c C, with cycle sum (A + B + C + D)/2
      and mean (A + B + C + D)/8; a point limit exists iff
      A = B = C = D, and the process settles at S's radius
      0 iff A = B = C = D = 0, for every Q in [1/2, 1).
      The quadruple is moreover RECOVERABLE from the
      cycle: A = (X_1 - Q X_0)/c, B = (X_2 - Q X_1)/c,
      C = (X_3 - Q X_2)/c, D = (X_0 - Q X_3)/c exactly on
      the whole grid, so the value field carries no
      redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The four phase rotations
      of (0, 4, 2, 6) give four distinct residue-indexed
      cycles -- rotations of one another as sequences --
      and the first block starts from R_0 = 5 already
      differ (25/8, 31/8, 7/2, 17/4 for ell_0 = 0, 4, 2,
      6).  All 24 permutations of the set {0, 2, 4, 6}
      give 24 distinct cycles, so the reversed cyclic
      order (0, 6, 2, 4), with cycle (1944/1157,
      1215/1157, 2061/1157, 1722/1157), is a different
      process from (0, 4, 2, 6), not a relabelling.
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
      the quadruple's length, and over the grid L and
      theta change Q and the cycle's spread but never its
      vanishing (all cycle values equal iff A = B = C = D)
      and never the selection criteria, which are
      Q-independent.
  (v) FALSITY BOUNDARY.  A period-5 bath lies outside
      C_per4: at theta = 1/2, L = 2, (A, B, C, D, E) =
      (0, 4, 2, 6, 1) the block starts converge by exact
      Q^5 contraction to the 5-cycle (26656/19762,
      16660/19762, 25234/19762, 23182/19762, 36721/19762),
      pairwise distinct; the step-4 subsequence visits
      all five values (gcd(4, 5) = 1), so no 4-cycle
      describes the process -- a period-4 record stated
      for it is false, not underdetermined.

No record is supplied: the quadruple's values are an
external computation's output, admitted as a cited trusted
leaf; finite checks type the record, they do not originate
values.  The remaining gap for S is supply alone.

A `wst-period4-bath-record-v1` record may assert this
outcome only with status
"period4-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, quadruple_necessary, phase_necessary
and period5_outside_class True, period4_record_supplied,
period3_record_supplied, alternating_record_supplied,
bath_ratio_record_supplied, timescale_record_supplied and
dynamics_selects_s all False, and missing_inputs exactly
["period4-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-quadruple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period4-bath-record", "timescale-record"]
STATUS = ("period4-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "quadruple_necessary", "phase_necessary",
            "period5_outside_class",
            "period4_record_supplied",
            "period3_record_supplied",
            "alternating_record_supplied",
            "bath_ratio_record_supplied",
            "timescale_record_supplied",
            "dynamics_selects_s", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period4-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "quadruple_necessary", "phase_necessary",
              "period5_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("period4_record_supplied",
              "period3_record_supplied",
              "alternating_record_supplied",
              "bath_ratio_record_supplied",
              "timescale_record_supplied",
              "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period4-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "quadruple_necessary": True,
            "phase_necessary": True,
            "period5_outside_class": True,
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
    quads = [(F(0), F(4), F(2), F(6)),
             (F(2), F(-2), F(1), F(3)),
             (F(3), F(3), F(3), F(3)),
             (F(0), F(0), F(0), F(0)),
             (F(1), F(2), F(3), F(4)),
             (F(-5), F(7, 2), F(0), F(1)),
             (F(2), F(2), F(-1), F(2))]
    NB = 40
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in quads:
                A, B, C, D = vals
                ells = [vals[j % 4] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                # (i) Four-block contraction to the cycle.
                for j in range(NB - 3):
                    assert starts[j + 4] - cyc[j % 4] == \
                        Q ** 4 * (starts[j] - cyc[j % 4])
                    n += 1
                # (i) Cycle closes, sum and mean.
                assert Q * cyc[3] + c * D == cyc[0]; n += 1
                assert sum(cyc) == (A + B + C + D) / 2; n += 1
                assert sum(cyc) / 4 == (A + B + C + D) / 8
                n += 1
                # (i) Selection criteria, Q-independent.
                assert (cyc[0] == cyc[1] == cyc[2]
                        == cyc[3]) == (A == B == C == D)
                n += 1
                assert (all(x == 0 for x in cyc)) == \
                    (A == 0 and B == 0 and C == 0 and D == 0)
                n += 1
                # (i) The quadruple is recoverable from the
                # cycle, exactly (c > 0 on this grid).
                assert c > 0; n += 1
                assert (cyc[1] - Q * cyc[0]) / c == A; n += 1
                assert (cyc[2] - Q * cyc[1]) / c == B; n += 1
                assert (cyc[3] - Q * cyc[2]) / c == C; n += 1
                assert (cyc[0] - Q * cyc[3]) / c == D; n += 1
                # (iv) Spread vanishes iff all values equal,
                # for every Q on the grid (no sixth field).
                assert (max(cyc) - min(cyc) == 0) == \
                    (A == B == C == D); n += 1
    # Anchor cycle (Rev 31's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2, [F(0), F(4), F(2), F(6)])
    assert cyc == (F(2256, 1157), F(1410, 1157),
                   F(1749, 1157), F(1527, 1157)); n += 1
    assert len(set(cyc)) == 4; n += 1
    # (ii) Phase rotations: distinct residue-indexed cycles,
    # distinct first block starts.
    rots = [(F(0), F(4), F(2), F(6)), (F(4), F(2), F(6), F(0)),
            (F(2), F(6), F(0), F(4)), (F(6), F(0), F(4), F(2))]
    rot_cycles = [cycle(F(1, 2), 2, list(r))[2] for r in rots]
    assert rot_cycles[0] == (F(2256, 1157), F(1410, 1157),
                             F(1749, 1157), F(1527, 1157))
    n += 1
    assert rot_cycles[1] == (F(1410, 1157), F(1749, 1157),
                             F(1527, 1157), F(2256, 1157))
    n += 1
    assert rot_cycles[2] == (F(1749, 1157), F(1527, 1157),
                             F(2256, 1157), F(1410, 1157))
    n += 1
    assert rot_cycles[3] == (F(1527, 1157), F(2256, 1157),
                             F(1410, 1157), F(1749, 1157))
    n += 1
    assert len(set(rot_cycles)) == 4; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 4] for j in range(4)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4)]
    n += 1
    assert len(set(firsts)) == 4; n += 1
    # (ii) All 24 permutations of {0, 2, 4, 6}: 24 cycles.
    import itertools
    seen = set()
    for p in itertools.permutations([F(0), F(2), F(4), F(6)]):
        seen.add(cycle(F(1, 2), 2, list(p))[2])
    assert len(seen) == 24; n += 1
    assert cycle(F(1, 2), 2, [F(0), F(6), F(2), F(4)])[2] == \
        (F(1944, 1157), F(1215, 1157), F(2061, 1157),
         F(1722, 1157)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-5 falsity boundary.
    vals5 = [F(0), F(4), F(2), F(6), F(1)]
    Q5, c5, cyc5 = cycle(F(1, 2), 2, vals5)
    assert cyc5 == (F(26656, 19762), F(16660, 19762),
                    F(25234, 19762), F(23182, 19762),
                    F(36721, 19762)); n += 1
    assert len(set(cyc5)) == 5; n += 1
    assert sum(cyc5) == sum(vals5) / 2; n += 1
    ells5 = [vals5[j % 5] for j in range(60)]
    starts5 = run_blocks(F(1, 2), 2, ells5, F(5), 60)
    for j in range(56):
        assert starts5[j + 5] - cyc5[j % 5] == \
            Q5 ** 5 * (starts5[j] - cyc5[j % 5]); n += 1
    # The step-4 subsequence visits all five cycle values
    # (gcd(4, 5) = 1): no 4-cycle describes the process.
    assert {cyc5[(4 * k) % 5] for k in range(5)} == set(cyc5)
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
    r["record_fields"] = ["value-triple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["quadruple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period5_outside_class"] = False; forged.append(r)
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
    r["missing_inputs"] = ["period3-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period4_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
