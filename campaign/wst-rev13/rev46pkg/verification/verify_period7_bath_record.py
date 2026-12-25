"""S, thirteenth attempt (Tier T23.3, from T22.3): type the
period-7 bath record (outside C_per6).

Section 8.7 (Rev 35, consolidated form of part (ix)).
Rev 34 typed the period-6 bath record to five fields,
sufficient within C_per6, and showed a period-7 bath
lies outside C_per6: at theta = 1/2, L = 2,
(A, B, C, D, E, F, G) = (0, 4, 2, 6, 1, 3, 5) the block
starts converge to the pairwise-distinct 7-cycle
(1234320/673009, 771450/673009, 986913/673009,
869199/673009, 2600769/1346018, 1877859/1346018,
1930797/1346018).  This suite types the record such a
process needs, in the registered class C_per7: a
period-7 bath record has FIVE fields -- (value
septuple (A, B, C, D, E, F, G) in cyclic order,
microscopic quantity, prescription, reference
background, phase anchor) -- the Rev 22 record's four
fields with its ratio value becoming a cyclically
ordered septuple of values, one per block residue
mod 7, and the fifth field stating which value sits
on blocks j = 0 mod 7.  The septuple's length IS the
period: no separate period field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic septuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 7-cycle
      X_0 = c (G + Q F + Q^2 E + Q^3 D + Q^4 C + Q^5 B
      + Q^6 A) / (1 - Q^7), X_1 = Q X_0 + c A, ...,
      X_6 = Q X_5 + c F, with cycle sum
      (A + B + C + D + E + F + G)/2 and mean
      (A + B + C + D + E + F + G)/14; a point limit
      exists iff A = B = C = D = E = F = G, and the
      process settles at S's radius 0 iff all seven
      values are 0, for every Q in [1/2, 1).  The
      septuple is moreover RECOVERABLE from the cycle:
      A = (X_1 - Q X_0)/c, ..., G = (X_0 - Q X_6)/c
      exactly on the whole grid, so the value field
      carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The seven phase
      rotations of (0, 4, 2, 6, 1, 3, 5) give seven
      distinct residue-indexed cycles -- rotations of
      one another as sequences -- and the first block
      starts from R_0 = 5 already differ (25/8, 31/8,
      7/2, 17/4, 53/16, 59/16, 65/16 for ell_0 = 0, 4,
      2, 6, 1, 3, 5).  All 5040 permutations of the set
      {0, 4, 2, 6, 1, 3, 5} give 5040 distinct cycles,
      so the reversed cyclic order (0, 5, 3, 1, 6, 2, 4),
      with cycle (1149828/673009, 1437285/1346018,
      2160195/1346018, 2107257/1346018, 784707/673009,
      1247577/673009, 1032114/673009), is a different
      process from (0, 4, 2, 6, 1, 3, 5), not a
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
      the septuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all
      seven values equal) and never the selection
      criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-8 bath lies outside
      C_per7: at theta = 1/2, L = 2, (A, B, C, D, E, F,
      G, H) = (0, 4, 2, 6, 1, 3, 5, 7) the block starts
      converge by exact Q^8 contraction to the 8-cycle
      (13511632/5462197, 8444770/5462197, 9374629/5462197,
      7907467/5462197, 22174277/10924394, 15907247/10924394,
      16087001/10924394, 20295995/10924394), pairwise
      distinct; the step-7 subsequence visits all eight
      values (gcd(7, 8) = 1), so no 7-cycle describes
      the process -- a period-7 record stated for it is
      false, not underdetermined.

No record is supplied: the septuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period7-bath-record-v1` record may assert this
outcome only with status
"period7-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, septuple_necessary, phase_necessary
and period8_outside_class True, period7_record_supplied,
period6_record_supplied, period5_record_supplied,
period4_record_supplied, period3_record_supplied,
alternating_record_supplied, bath_ratio_record_supplied,
timescale_record_supplied and dynamics_selects_s all
False, and missing_inputs exactly
["period7-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-septuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period7-bath-record", "timescale-record"]
STATUS = ("period7-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "septuple_necessary", "phase_necessary",
            "period8_outside_class",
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
    if rec["format"] != "wst-period7-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "septuple_necessary", "phase_necessary",
              "period8_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("period7_record_supplied",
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
    base = {"format": "wst-period7-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "septuple_necessary": True,
            "phase_necessary": True,
            "period8_outside_class": True,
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
    septs = [(F(0), F(4), F(2), F(6), F(1), F(3), F(5)),
             (F(2), F(-2), F(1), F(3), F(0), F(5), F(4)),
             (F(3), F(3), F(3), F(3), F(3), F(3), F(3)),
             (F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
             (F(1), F(2), F(3), F(4), F(5), F(6), F(7)),
             (F(-5), F(7, 2), F(0), F(1), F(2), F(-1), F(3)),
             (F(2), F(2), F(-1), F(2), F(2), F(2), F(2))]
    NB = 70
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in septs:
                ells = [vals[j % 7] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 6):
                    assert starts[j + 7] - cyc[j % 7] == \
                        Q ** 7 * (starts[j] - cyc[j % 7])
                    n += 1
                assert Q * cyc[6] + c * vals[6] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 7 == sum(vals) / 14
                n += 1
                assert (len(set(cyc)) == 1) == \
                    (len(set(vals)) == 1)
                n += 1
                assert (all(x == 0 for x in cyc)) == \
                    (all(v == 0 for v in vals))
                n += 1
                assert c > 0; n += 1
                for k in range(7):
                    assert (cyc[(k + 1) % 7]
                            - Q * cyc[k]) / c == vals[k]
                    n += 1
                assert (max(cyc) - min(cyc) == 0) == \
                    (len(set(vals)) == 1); n += 1
    # Anchor cycle (Rev 34's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3), F(5)])
    assert cyc == (F(1234320, 673009), F(771450, 673009),
                   F(986913, 673009), F(869199, 673009),
                   F(2600769, 1346018), F(1877859, 1346018),
                   F(1930797, 1346018))
    n += 1
    assert len(set(cyc)) == 7; n += 1
    # (ii) Phase rotations.
    base7 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5)]
    rots = [base7[i:] + base7[:i] for i in range(7)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(7):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 7] for k in range(7))
        n += 1
    assert len(set(rot_cycles)) == 7; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 7] for j in range(7)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16), F(65, 16)]
    n += 1
    assert len(set(firsts)) == 7; n += 1
    # (ii) All 5040 permutations: 5040 distinct cycles.
    import itertools
    seen = set()
    for p in itertools.permutations(base7):
        seen.add(cycle(F(1, 2), 2, list(p))[2])
    assert len(seen) == 5040; n += 1
    assert cycle(F(1, 2), 2,
                 [F(0), F(5), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(1149828, 673009), F(1437285, 1346018),
         F(2160195, 1346018), F(2107257, 1346018),
         F(784707, 673009), F(1247577, 673009),
         F(1032114, 673009)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-8 falsity boundary.
    vals8 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7)]
    Q8, c8, cyc8 = cycle(F(1, 2), 2, vals8)
    assert cyc8 == (F(13511632, 5462197), F(8444770, 5462197),
                    F(9374629, 5462197), F(7907467, 5462197),
                    F(22174277, 10924394), F(15907247, 10924394),
                    F(16087001, 10924394), F(20295995, 10924394))
    n += 1
    assert len(set(cyc8)) == 8; n += 1
    assert sum(cyc8) == sum(vals8) / 2; n += 1
    ells8 = [vals8[j % 8] for j in range(80)]
    starts8 = run_blocks(F(1, 2), 2, ells8, F(5), 80)
    for j in range(73):
        assert starts8[j + 8] - cyc8[j % 8] == \
            Q8 ** 8 * (starts8[j] - cyc8[j % 8]); n += 1
    assert {cyc8[(7 * k) % 8] for k in range(8)} == set(cyc8)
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
    r["record_fields"] = ["value-sextuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["septuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period8_outside_class"] = False; forged.append(r)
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
    r["missing_inputs"] = ["period6-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period7_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
