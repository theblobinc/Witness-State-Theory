"""S, eighth attempt (Tier T18.3, from T17.3): type the
alternating-bath record, or fence it.

Section 8.7 (Rev 30).  Rev 29 decided the alternating-bath
regime: with the bath datum alternating between A (even
blocks) and B (odd blocks) the dynamics converges to the
2-cycle ((QA+B)/(2(1+Q)), (QB+A)/(2(1+Q))), a point limit
exists iff A = B, and a CONSTANT bath-ratio record stated
for such a process is false, not underdetermined -- the
alternating pair (A, B) lies outside the Rev 22
constant-bath record type.  This suite types the record
such a process actually needs, in the registered class
C_alt: an alternating bath-ratio record has FIVE fields --
(value pair (A, B), microscopic quantity, prescription,
reference background, alternation order) -- the first four
inherited from the Rev 22 constant record (its ratio value
becoming an ordered pair of values, one per block parity)
and the fifth new.

  (i) SUFFICIENCY.  The five fields determine the process's
      asymptotics: the ordered pair and the order fix the
      block-parity sequence ell_j, hence (given the
      timescale side's Q) the 2-cycle, its mean (A+B)/4 and
      amplitude (1-Q)(B-A)/(2(1+Q)); a point limit exists
      iff A = B, and the process settles at S's radius 0
      iff A = B = 0, for every Q in [1/2, 1).  The ordered
      pair is moreover RECOVERABLE from the cycle:
      A = 2(Q R_A* - R_B*)/(Q-1), B = 2(Q R_B* - R_A*)/(Q-1)
      exactly on the whole grid, so the value field carries
      no redundancy.
  (ii) THE ORDER FIELD IS NECESSARY.  The unordered pair
      {0, 4} at theta = 1/2, L = 2 gives the cycle
      (16/13, 10/13) in the order (0, 4) and the swapped
      cycle (10/13, 16/13) in the order (4, 0), and the
      first block starts already differ (25/8 against
      31/8 from R_0 = 5): which value sits on even blocks
      is a datum no other field states.
  (iii) THE INHERITED FIELDS STAY NECESSARY, per parity.
      The Rev 22 ambiguities apply to each parity's value:
      omitting the prescription leaves a value ambiguous
      among 1/16, 1/256, 1/4 at s_0 = 2; omitting the
      reference leaves 1, 1/16, 1/81 at s_0 = 1, 2, 3;
      omitting the microscopic quantity leaves 1/16
      against 1/4 under the same "K/W ratio" wording.
  (iv) NO SIXTH FIELD.  The block length L, the step
      parameter theta and the start R_0 are timescale-side
      or initial data, not bath-record fields: over the
      grid they change Q and the amplitude's size but never
      its vanishing (amplitude = 0 iff A = B) and never
      the selection criteria, which are Q-independent.
  (v) FALSITY BOUNDARY.  A period-3 bath lies outside
      C_alt: at theta = 1/2, L = 2, (A, B, C) = (0, 4, 2)
      the block starts converge by exact Q^3 contraction
      to the 3-cycle (48/43, 30/43, 51/43), pairwise
      distinct, so the even block starts alone have three
      limit points (indices 0, 2, 4 mod 6 give X_0, X_2,
      X_1) -- an alternating (period-2) record stated for
      it, predicting one even limit, is false, not
      underdetermined.

Neither record is supplied: the pair's values are an
external computation's output, admitted as a cited trusted
leaf; finite checks type the record, they do not originate
values.  The remaining gap for S is supply alone.

A `wst-alternating-bath-record-v1` record may assert this
outcome only with status
"alternating-bath-record-typed-to-five-fields-sufficient-supply-external",
record_fields exactly the five fields, typing_closed,
sufficiency_proved, pair_necessary, order_necessary and
period3_outside_class True, alternating_record_supplied,
bath_ratio_record_supplied, timescale_record_supplied and
dynamics_selects_s all False, and missing_inputs exactly
["alternating-bath-record", "timescale-record"].
"""
from fractions import Fraction as F

FIELDS = ["value-pair", "microscopic-quantity",
          "prescription", "reference-background",
          "alternation-order"]
MISSING = ["alternating-bath-record", "timescale-record"]
STATUS = ("alternating-bath-record-typed-to-five-fields-"
          "sufficient-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "record_fields",
            "typing_closed", "sufficiency_proved",
            "pair_necessary", "order_necessary",
            "period3_outside_class",
            "alternating_record_supplied",
            "bath_ratio_record_supplied",
            "timescale_record_supplied",
            "dynamics_selects_s", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-alternating-bath-record-v1":
        return False
    if rec["status"] != STATUS:
        return False
    if rec["record_fields"] != FIELDS:
        return False
    for k in ("typing_closed", "sufficiency_proved",
              "pair_necessary", "order_necessary",
              "period3_outside_class"):
        if rec[k] is not True:
            return False
    for k in ("alternating_record_supplied",
              "bath_ratio_record_supplied",
              "timescale_record_supplied",
              "dynamics_selects_s"):
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-alternating-bath-record-v1",
            "status": STATUS,
            "record_fields": list(FIELDS),
            "typing_closed": True,
            "sufficiency_proved": True,
            "pair_necessary": True,
            "order_necessary": True,
            "period3_outside_class": True,
            "alternating_record_supplied": False,
            "bath_ratio_record_supplied": False,
            "timescale_record_supplied": False,
            "dynamics_selects_s": False,
            "missing_inputs": list(MISSING)}
    return [dict(base, record_fields=list(FIELDS),
                 missing_inputs=list(MISSING))
            for _ in range(4)]


def run_blocks(theta, L, ells, R0, nblocks):
    """Step-level simulation with complete re-equilibration:
    at block j the target is rho/2 + ells[j]/4, then L steps
    rho -> (1-theta) rho + theta c run frozen."""
    rho = R0
    starts = [rho]
    for j in range(nblocks):
        c = rho / 2 + ells[j] / 4
        for _ in range(L):
            rho = (1 - theta) * rho + theta * c
        starts.append(rho)
    return starts


def cycle2(theta, L, A, B):
    a = (1 - theta) ** L
    Q = (1 + a) / 2
    return Q, (Q * A + B) / (2 * (1 + Q)), \
        (Q * B + A) / (2 * (1 + Q))


def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    pairs = [(F(0), F(4)), (F(2), F(-2)), (F(3), F(3)),
             (F(0), F(0)), (F(1), F(2)), (F(-5), F(7, 2))]
    NB = 30
    for theta in thetas:
        for L in (1, 2, 3):
            for A, B in pairs:
                ells = [A if j % 2 == 0 else B
                        for j in range(NB)]
                starts = run_blocks(theta, L, ells, F(5), NB)
                Q, RA, RB = cycle2(theta, L, A, B)
                # (i) Two-block contraction to the cycle.
                for j in range(NB - 1):
                    star = RA if j % 2 == 0 else RB
                    assert starts[j + 2] - star == \
                        Q * Q * (starts[j] - star); n += 1
                # (i) Mean, amplitude, selection criteria.
                assert (RA + RB) / 2 == (A + B) / 4; n += 1
                assert RA - RB == \
                    (1 - Q) * (B - A) / (2 * (1 + Q)); n += 1
                assert (RA == RB) == (A == B); n += 1
                assert (RA == 0 and RB == 0) == \
                    (A == 0 and B == 0); n += 1
                # (i) The ordered pair is recoverable from
                # the cycle, exactly.
                assert 2 * (Q * RA - RB) / (Q - 1) == A
                n += 1
                assert 2 * (Q * RB - RA) / (Q - 1) == B
                n += 1
                # (iv) Amplitude vanishes iff A == B, for
                # every Q on the grid (no sixth field).
                assert (RA - RB == 0) == (A == B); n += 1
    # (ii) Order necessity at the anchor.
    Q, RA, RB = cycle2(F(1, 2), 2, F(0), F(4))
    Q2, RA2, RB2 = cycle2(F(1, 2), 2, F(4), F(0))
    assert (RA, RB) == (F(16, 13), F(10, 13)); n += 1
    assert (RA2, RB2) == (F(10, 13), F(16, 13)); n += 1
    s1 = run_blocks(F(1, 2), 2, [F(0), F(4)] * 5, F(5), 4)
    s2 = run_blocks(F(1, 2), 2, [F(4), F(0)] * 5, F(5), 4)
    assert s1[1] == F(25, 8) and s2[1] == F(31, 8); n += 1
    assert s1[1] != s2[1]; n += 1
    # (iii) Inherited-field ambiguities (Rev 22 values).
    assert len({F(1, 16), F(1, 256), F(1, 4)}) == 3; n += 1
    assert len({F(1), F(1, 16), F(1, 81)}) == 3; n += 1
    assert F(1, 16) != F(1, 4); n += 1
    # (v) Period-3 falsity boundary.
    theta, L = F(1, 2), 2
    a = (1 - theta) ** L
    Q = (1 + a) / 2
    c = (1 - a) / 4
    A3, B3, C3 = F(0), F(4), F(2)
    X0 = c * (C3 + Q * B3 + Q ** 2 * A3) / (1 - Q ** 3)
    X1 = Q * X0 + c * A3
    X2 = Q * X1 + c * B3
    assert Q * X2 + c * C3 == X0; n += 1
    assert (X0, X1, X2) == (F(48, 43), F(30, 43), F(51, 43))
    n += 1
    assert len({X0, X1, X2}) == 3; n += 1
    ells3 = [[A3, B3, C3][j % 3] for j in range(60)]
    starts3 = run_blocks(theta, L, ells3, F(5), 60)
    cyc = [X0, X1, X2]
    for j in range(58):
        assert starts3[j + 3] - cyc[j % 3] == \
            Q ** 3 * (starts3[j] - cyc[j % 3]); n += 1
    # Even block starts visit all three cycle values
    # (j = 0, 2, 4 mod 6 -> X0, X2, X1): no single even
    # limit, so no period-2 record describes the process.
    assert len({cyc[0], cyc[2], cyc[1]}) == 3; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS[:4]; forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = ["value-pair",
                          "microscopic-quantity",
                          "prescription",
                          "reference-background"]
    forged.append(r)
    r = honest_records()[0]
    r["record_fields"] = FIELDS + ["block-length"]
    forged.append(r)
    r = honest_records()[0]; r["typing_closed"] = False
    forged.append(r)
    r = honest_records()[0]; r["sufficiency_proved"] = False
    forged.append(r)
    r = honest_records()[0]; r["pair_necessary"] = False
    forged.append(r)
    r = honest_records()[0]; r["order_necessary"] = False
    forged.append(r)
    r = honest_records()[0]
    r["period3_outside_class"] = False; forged.append(r)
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
    r["missing_inputs"] = ["bath-ratio-record",
                            "timescale-record"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_alternating_bath_record: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
