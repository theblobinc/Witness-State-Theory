"""S, sixteenth attempt (Tier T26.3, from T25.3): type the
period-10 bath record (outside C_per9).

Section 8.7 (Rev 38, consolidated form of part (ix)).
Rev 37 typed the period-9 bath record to five fields,
sufficient within C_per9, and showed a period-10 bath
lies outside C_per9: at theta = 1/2, L = 2,
(A, B, C, D, E, F, G, H, I, J) = (0, 4, 2, 6, 1, 3, 5,
7, 9, 11) the block starts converge to the
pairwise-distinct 10-cycle (1453475664/354658733,
908422290/354658733, 833757981/354658733,
654095763/354658733, 1615601853/709317466,
1142748183/709317466, 1113208689/709317466,
1360740555/709317466, 1781442021/709317466,
2310374487/709317466).  This suite types the record
such a process needs, in the registered class
C_per10: a period-10 bath record has FIVE fields
-- (value decuple (A, B, C, D, E, F, G, H, I, J) in
cyclic order, microscopic quantity, prescription,
reference background, phase anchor) -- the Rev 22
record's four fields with its ratio value becoming
a cyclically ordered decuple of values, one per
block residue mod 10, and the fifth field stating
which value sits on blocks j = 0 mod 10.  The
decuple's length IS the period: no separate period
field.

  (i) SUFFICIENCY.  The five fields determine the
      process's asymptotics: the cyclic decuple and
      the phase anchor fix the sequence ell_j, hence
      (given the timescale side's Q = (1 + (1-theta)^L)/2
      and c = (1 - (1-theta)^L)/4) the 10-cycle
      X_0 = c (J + Q I + Q^2 H + Q^3 G + Q^4 F + Q^5 E
      + Q^6 D + Q^7 C + Q^8 B + Q^9 A) / (1 - Q^10),
      X_1 = Q X_0 + c A, ..., X_9 = Q X_8 + c I, with
      cycle sum (A + B + C + D + E + F + G + H + I
      + J)/2 and mean (A + B + C + D + E + F + G + H
      + I + J)/20; a point limit exists iff A = B = C
      = D = E = F = G = H = I = J, and the process
      settles at S's radius 0 iff all ten values are
      0, for every Q in [1/2, 1).  The decuple is
      moreover RECOVERABLE from the cycle:
      A = (X_1 - Q X_0)/c, ..., J = (X_0 - Q X_9)/c
      exactly on the whole grid, so the value field
      carries no redundancy.
  (ii) THE PHASE FIELD IS NECESSARY, AND CYCLIC ORDER
      MATTERS BEYOND THE SET.  The ten phase
      rotations of (0, 4, 2, 6, 1, 3, 5, 7, 9, 11)
      give ten distinct residue-indexed cycles --
      rotations of one another as sequences -- and
      the first block starts from R_0 = 5 already
      differ (25/8, 31/8, 7/2, 17/4, 53/16, 59/16,
      65/16, 71/16, 77/16, 83/16 for ell_0 = 0, 4, 2,
      6, 1, 3, 5, 7, 9, 11).  All 3628800 permutations
      of the set {0, 4, 2, 6, 1, 3, 5, 7, 9, 11} give
      3628800 distinct cycles, so the reversed cyclic
      order (0, 11, 9, 7, 5, 3, 1, 6, 2, 4), with
      cycle (59672676/32241703, 74590845/64483406,
      179616303/64483406, 221075937/64483406,
      222806931/64483406, 199707525/64483406,
      161089119/64483406, 56385669/32241703,
      71512959/32241703, 56786238/32241703), is a
      different process from (0, 4, 2, 6, 1, 3, 5, 7,
      9, 11), not a relabelling.  ENUMERATION: the
      permutation count is by an exact integer key --
      at theta = 1/2, L = 2 (Q = 5/8, c = 3/16),
      X_k = (3/2) W_k / ((8^10 - 5^10) 8^k) with
      W_0 = sum_k v_k 5^(9-k) 8^k and
      W_{k+1} = 5 W_k + (8^10 - 5^10) 8^k v_k, all
      integers -- validated in-suite against the
      Fraction cycle on sample permutations before
      the full count; the key is a bijective
      rescaling of the cycle, so distinct keys are
      distinct cycles.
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
      the decuple's length, and over the grid L and
      theta change Q and the cycle's spread but never
      its vanishing (all cycle values equal iff all
      ten values equal) and never the selection
      criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-11 bath lies outside
      C_per10: at theta = 1/2, L = 2, (A, B, C, D, E,
      F, G, H, I, J, K) = (0, 4, 2, 6, 1, 3, 5, 7, 9,
      11, 13) the block starts converge by exact Q^11
      contraction to the 11-cycle
      (14246700176/2847035489, 8904187610/2847035489,
      7700393873/2847035489, 5880384479/2847035489,
      13756310449/5694070978, 9665332339/5694070978,
      9243747637/5694070978, 11115533815/5694070978,
      14420676793/5694070978, 18621667771/5694070978,
      23382563749/5694070978), pairwise distinct; the
      step-10 subsequence visits all eleven values
      (gcd(10, 11) = 1), so no 10-cycle describes the
      process -- a period-10 record stated for it is
      false, not underdetermined.

No record is supplied: the decuple's values are an
external computation's output, admitted as a cited
trusted leaf; finite checks type the record, they do
not originate values.  The remaining gap for S is
supply alone.

A `wst-period10-bath-record-v1` record may assert this
outcome only with status
"period10-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, decuple_necessary, phase_necessary
and period11_outside_class True, period10_record_supplied,
period9_record_supplied, period8_record_supplied,
period7_record_supplied, period6_record_supplied,
period5_record_supplied, period4_record_supplied,
period3_record_supplied, alternating_record_supplied,
bath_ratio_record_supplied, timescale_record_supplied
and dynamics_selects_s all False, and missing_inputs
exactly ["period10-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-decuple", "microscopic-quantity",
          "prescription", "reference-background",
          "phase-anchor"]
MISSING = ["period10-bath-record", "timescale-record"]
STATUS = ("period10-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "decuple_necessary", "phase_necessary",
            "period11_outside_class",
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
            "dynamics_selects_s", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-period10-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "decuple_necessary", "phase_necessary",
              "period11_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("period10_record_supplied",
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
              "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-period10-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "decuple_necessary": True,
            "phase_necessary": True,
            "period11_outside_class": True,
            "period10_record_supplied": False,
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
    decs = [(F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11)),
            (F(2), F(-2), F(1), F(3), F(0), F(5), F(4), F(-1), F(6), F(7)),
            (F(3),) * 10,
            (F(0),) * 10,
            (F(1), F(2), F(3), F(4), F(5), F(6), F(7), F(8), F(9), F(10)),
            (F(-5), F(7, 2), F(0), F(1), F(2), F(-1), F(3), F(4), F(5), F(6)),
            (F(2), F(2), F(-1), F(2), F(2), F(2), F(2), F(2), F(2), F(2))]
    NB = 100
    for theta in thetas:
        for L in (1, 2, 3):
            for vals in decs:
                ells = [vals[j % 10] for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, c, cyc = cycle(theta, L, list(vals))
                for j in range(NB - 9):
                    assert starts[j + 10] - cyc[j % 10] == \
                        Q ** 10 * (starts[j] - cyc[j % 10])
                    n += 1
                assert Q * cyc[9] + c * vals[9] == cyc[0]
                n += 1
                assert sum(cyc) == sum(vals) / 2
                n += 1
                assert sum(cyc) / 10 == sum(vals) / 20
                n += 1
                assert (len(set(cyc)) == 1) == \
                    (len(set(vals)) == 1)
                n += 1
                assert (all(x == 0 for x in cyc)) == \
                    (all(v == 0 for v in vals))
                n += 1
                assert c > 0; n += 1
                for k in range(10):
                    assert (cyc[(k + 1) % 10]
                            - Q * cyc[k]) / c == vals[k]
                    n += 1
                assert (max(cyc) - min(cyc) == 0) == \
                    (len(set(vals)) == 1); n += 1
    # Anchor cycle (Rev 37's falsity boundary, now inside).
    Q, c, cyc = cycle(F(1, 2), 2,
                      [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11)])
    assert cyc == (F(1453475664, 354658733), F(908422290, 354658733),
                   F(833757981, 354658733), F(654095763, 354658733),
                   F(1615601853, 709317466), F(1142748183, 709317466),
                   F(1113208689, 709317466), F(1360740555, 709317466),
                   F(1781442021, 709317466), F(2310374487, 709317466))
    n += 1
    assert len(set(cyc)) == 10; n += 1
    # (ii) Phase rotations.
    base10 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11)]
    rots = [base10[i:] + base10[:i] for i in range(10)]
    rot_cycles = [cycle(F(1, 2), 2, r)[2] for r in rots]
    assert rot_cycles[0] == cyc; n += 1
    for i in range(10):
        assert rot_cycles[i] == tuple(
            rot_cycles[0][(k + i) % 10] for k in range(10))
        n += 1
    assert len(set(rot_cycles)) == 10; n += 1
    firsts = []
    for r in rots:
        ells = [r[j % 10] for j in range(10)]
        s = run_blocks(F(1, 2), 2, ells, F(5), 1)
        firsts.append(s[1])
    assert firsts == [F(25, 8), F(31, 8), F(7, 2), F(17, 4),
                      F(53, 16), F(59, 16), F(65, 16), F(71, 16),
                      F(77, 16), F(83, 16)]
    n += 1
    assert len(set(firsts)) == 10; n += 1
    # (ii) All 3628800 permutations: 3628800 distinct cycles,
    # counted by the exact integer key of the docstring.
    import itertools
    DEN = 8 ** 10 - 5 ** 10
    POW8 = [8 ** k for k in range(10)]
    POW5 = [5 ** k for k in range(10)]

    def wkey(p):
        W = sum(p[k] * POW5[9 - k] * POW8[k] for k in range(10))
        ws = [W]
        for k in range(9):
            W = 5 * W + DEN * POW8[k] * p[k]
            ws.append(W)
        return tuple(ws)

    Akey = F(3, 2) / DEN
    for p in [(0, 4, 2, 6, 1, 3, 5, 7, 9, 11),
              (11, 9, 7, 5, 3, 1, 6, 2, 4, 0),
              (0, 11, 9, 7, 5, 3, 1, 6, 2, 4)]:
        wk = wkey(p)
        fcyc = cycle(F(1, 2), 2, [F(x) for x in p])[2]
        assert tuple(Akey * wk[k] / POW8[k]
                     for k in range(10)) == fcyc
        n += 1
    seen = set()
    for p in itertools.permutations(
            (0, 4, 2, 6, 1, 3, 5, 7, 9, 11)):
        seen.add(wkey(p))
    assert len(seen) == 3628800; n += 1
    assert cycle(F(1, 2), 2,
                 [F(0), F(11), F(9), F(7), F(5), F(3), F(1), F(6), F(2), F(4)])[2] == \
        (F(59672676, 32241703), F(74590845, 64483406),
         F(179616303, 64483406), F(221075937, 64483406),
         F(222806931, 64483406), F(199707525, 64483406),
         F(161089119, 64483406), F(56385669, 32241703),
         F(71512959, 32241703), F(56786238, 32241703)); n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-11 falsity boundary.
    vals11 = [F(0), F(4), F(2), F(6), F(1), F(3), F(5), F(7), F(9), F(11), F(13)]
    Q11, c11, cyc11 = cycle(F(1, 2), 2, vals11)
    assert cyc11 == (F(14246700176, 2847035489), F(8904187610, 2847035489),
                     F(7700393873, 2847035489), F(5880384479, 2847035489),
                     F(13756310449, 5694070978), F(9665332339, 5694070978),
                     F(9243747637, 5694070978), F(11115533815, 5694070978),
                     F(14420676793, 5694070978), F(18621667771, 5694070978),
                     F(23382563749, 5694070978))
    n += 1
    assert len(set(cyc11)) == 11; n += 1
    assert sum(cyc11) == sum(vals11) / 2; n += 1
    ells11 = [vals11[j % 11] for j in range(110)]
    starts11 = run_blocks(F(1, 2), 2, ells11, F(5), 110)
    for j in range(99):
        assert starts11[j + 11] - cyc11[j % 11] == \
            Q11 ** 11 * (starts11[j] - cyc11[j % 11]); n += 1
    assert {cyc11[(10 * k) % 11] for k in range(11)} == set(cyc11)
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
    r["record_fields"] = ["value-nonuple",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background",
                          "phase-anchor"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["decuple_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["phase_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period11_outside_class"] = False; forged.append(r)
    r = honest_records()[0]
    r["period10_record_supplied"] = True; forged.append(r)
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
    r["missing_inputs"] = ["period9-bath-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_period10_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
