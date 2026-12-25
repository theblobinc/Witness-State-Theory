"""S, seventh attempt (Tier T17.3, from T16.3): supply a
bath-ratio record value or a four-field timescale record, the
two records' typings both closed; or further decided regimes.

Section 8.7 (Rev 29).  Attempts one to six supplied neither
record, and Rev 28 closed both typings WITHIN their registered
classes: the bath-ratio record's four fields determine
u* = r for a CONSTANT bath (Rev 22), and the timescale record's
four fields are sufficient within C_ts (Rev 28).  This suite
decides a regime outside the constant-bath class, in the same
falsity-boundary style as the varying-strength process of
Rev 28 (outside C_ts) and the interleaved tower of Rev 29
(outside C_shift):

  THE ALTERNATING-BATH REGIME.  Run the Rev 27 dynamics with
  complete re-equilibration (phi = 1) and block length L >= 1,
  but let the bath datum ell_j ALTERNATE between two values
  A (even blocks) and B (odd blocks): at each block start the
  target is set to c = rho/2 + ell_j/4 with ell_j in {A, B}.

  (i) BLOCK MAP AND LIMIT CYCLE, decided exactly.  With
      a = (1-theta)^L in [0,1) and Q = (1+a)/2 in [1/2,1), the
      block-start sequence obeys R_{j+1} = Q R_j + (1-a) ell_j/4,
      the two-block map contracts by exactly Q^2, and the
      sequence converges to the unique 2-cycle
        R_A* = (Q A + B) / (2(1+Q)),
        R_B* = (Q B + A) / (2(1+Q)),
      with cycle amplitude R_A* - R_B* = (1-Q)(B-A)/(2(1+Q))
      and cycle mean (R_A* + R_B*)/2 = (A+B)/4.  Verified by
      step-level simulation against the block map and the
      two-block contraction identity on the whole grid.
  (ii) SELECTION DECIDED.  A point limit exists if and only if
      A = B, and then it is ell/2 with ell = A = B, selecting S
      if and only if A = B = 0.  In particular the symmetric
      alternating bath A = -B != 0 has cycle mean 0 -- S's
      radius -- but amplitude (1-Q)|B|/(1+Q) > 0: averaging
      to the balanced bath does NOT select S, the trajectory
      never settles at 0.  At theta = 1/2, L = 2 (a = 1/4,
      Q = 5/8) and (A, B) = (2, -2) the cycle is exactly
      (-3/13, 3/13).
  (iii) CONSTANT-RECORD FALSITY.  A constant bath-ratio record
      stated for an alternating process is FALSE, not
      underdetermined: at theta = 1/2, L = 2, (A, B) = (0, 4),
      rho_0 = 5 the block starts 5, 25/8, 173/64, ... converge
      to the 2-cycle (16/13, 10/13), while the constant record
      with ell = (A+B)/2 = 2 predicts the point limit 1; the
      block starts stay at distance -> 3/13 from 1 and their
      successive difference tends to -6/13 / +6/13, never to
      0, so no point limit exists.  A bath-ratio record for
      such a process would have to carry the alternating pair
      (A, B); that pair is outside the Rev 22 constant-bath
      record type, whose typing remains closed within its
      class.

Neither record is supplied: the bath values (constant or
alternating) and the timescale values are an external
computation's output, admitted as a cited trusted leaf; finite
checks decide the regime, they do not originate values.  The
remaining gap for S is supply alone, for both records.

A `wst-s-alternating-bath-v1` record may assert this outcome
only with status
"alternating-bath-regime-decided-no-point-limit-supply-external",
regime_decided, point_limit_iff_equal_baths and
selects_s_iff_both_zero True, mean_of_cycle_selects_s,
bath_ratio_record_supplied, timescale_record_supplied and
relaxation_step_derived all False, and missing_inputs exactly
["bath-ratio-record", "timescale-record"].
"""
from fractions import Fraction as F

MISSING = ["bath-ratio-record", "timescale-record"]
STATUS = ("alternating-bath-regime-decided-"
          "no-point-limit-supply-external")


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    keys = {"format", "status", "regime_decided",
            "point_limit_iff_equal_baths",
            "selects_s_iff_both_zero",
            "mean_of_cycle_selects_s",
            "bath_ratio_record_supplied",
            "timescale_record_supplied",
            "relaxation_step_derived", "missing_inputs"}
    if set(rec) != keys:
        return False
    if rec["format"] != "wst-s-alternating-bath-v1":
        return False
    if rec["status"] != STATUS:
        return False
    for k in ("regime_decided", "point_limit_iff_equal_baths",
              "selects_s_iff_both_zero"):
        if rec[k] is not True:
            return False
    for k in ("mean_of_cycle_selects_s",
              "bath_ratio_record_supplied",
              "timescale_record_supplied",
              "relaxation_step_derived"):
        if rec[k] is not False:
            return False
    return rec["missing_inputs"] == MISSING


def honest_records():
    base = {"format": "wst-s-alternating-bath-v1",
            "status": STATUS,
            "regime_decided": True,
            "point_limit_iff_equal_baths": True,
            "selects_s_iff_both_zero": True,
            "mean_of_cycle_selects_s": False,
            "bath_ratio_record_supplied": False,
            "timescale_record_supplied": False,
            "relaxation_step_derived": False,
            "missing_inputs": list(MISSING)}
    return [dict(base, missing_inputs=list(MISSING))
            for _ in range(4)]


def run_blocks(theta, L, A, B, R0, nblocks):
    """Step-level simulation: at each block start the target
    is set completely to rho/2 + ell_j/4 (ell_j alternating
    A, B), then L steps rho -> (1-theta) rho + theta c run
    with the target frozen.  Returns the block starts."""
    rho = R0
    starts = [rho]
    for j in range(nblocks):
        ell = A if j % 2 == 0 else B
        c = rho / 2 + ell / 4
        for _ in range(L):
            rho = (1 - theta) * rho + theta * c
        starts.append(rho)
    return starts


def cycle_values(theta, L, A, B):
    a = (1 - theta) ** L
    Q = (1 + a) / 2
    RA = (Q * A + B) / (2 * (1 + Q))
    RB = (Q * B + A) / (2 * (1 + Q))
    return a, Q, RA, RB


def main():
    n = 0
    thetas = [F(1, 4), F(1, 2), F(3, 4), F(1)]
    pairs = [(F(0), F(4)), (F(2), F(-2)), (F(-2), F(2)),
             (F(3), F(3)), (F(0), F(0)), (F(1), F(2)),
             (F(-5), F(7, 2)), (F(1, 3), F(-1, 6))]
    NB = 40
    for theta in thetas:
        for L in (1, 2, 3):
            a = (1 - theta) ** L
            Q = (1 + a) / 2
            assert F(0) <= a < 1; n += 1
            assert F(1, 2) <= Q < 1; n += 1
            for A, B in pairs:
                a2, Q2, RA, RB = cycle_values(theta, L, A, B)
                assert (a2, Q2) == (a, Q); n += 1
                starts = run_blocks(theta, L, A, B, F(5), NB)
                # (i) Step simulation obeys the block map.
                for j in range(NB):
                    ell = A if j % 2 == 0 else B
                    assert starts[j + 1] == (Q * starts[j]
                                             + (1 - a) * ell / 4)
                    n += 1
                # (i) Two-block contraction to the cycle, exact.
                for j in range(NB - 1):
                    star = RA if j % 2 == 0 else RB
                    assert (starts[j + 2] - star
                            == Q * Q * (starts[j] - star)); n += 1
                # (i) Cycle amplitude and mean, exact.
                assert RA - RB == (1 - Q) * (B - A) / (2 * (1 + Q))
                n += 1
                assert (RA + RB) / 2 == (A + B) / 4; n += 1
                # (i) The cycle is a genuine 2-cycle of the
                # block map (fixed by the two-block map).
                assert Q * RA + (1 - a) * A / 4 == RB; n += 1
                assert Q * RB + (1 - a) * B / 4 == RA; n += 1
                # (ii) Point limit iff A == B, at ell/2.
                if A == B:
                    assert RA == RB == A / 2; n += 1
                else:
                    assert RA != RB; n += 1
                    # Successive block-start differences tend
                    # to the nonzero cycle jump, never to 0:
                    # |starts[j+1]-starts[j] - (star jump)|
                    # contracts by Q^2 every two blocks.
                    jump = RB - RA
                    for j in range(0, NB - 2, 2):
                        d0 = starts[j + 1] - starts[j]
                        d2 = starts[j + 3] - starts[j + 2]
                        assert d2 - jump == Q * Q * (d0 - jump)
                        n += 1
                # (ii) No finite attainment from off-cycle start.
                if F(5) != RA and F(5) != RB:
                    for j, v in enumerate(starts):
                        star = RA if j % 2 == 0 else RB
                        assert v != star; n += 1
    # (ii) Symmetric alternating bath: mean 0, no selection.
    a, Q, RA, RB = cycle_values(F(1, 2), 2, F(2), F(-2))
    assert (a, Q) == (F(1, 4), F(5, 8)); n += 1
    assert (RA, RB) == (F(-3, 13), F(3, 13)); n += 1
    assert (RA + RB) / 2 == 0; n += 1
    assert RA != 0 and RB != 0; n += 1
    # (iii) Anchor: (A, B) = (0, 4), theta = 1/2, L = 2.
    a, Q, RA, RB = cycle_values(F(1, 2), 2, F(0), F(4))
    assert (RA, RB) == (F(16, 13), F(10, 13)); n += 1
    assert RA - RB == F(6, 13); n += 1
    starts = run_blocks(F(1, 2), 2, F(0), F(4), F(5), 30)
    assert starts[:3] == [F(5), F(25, 8), F(173, 64)]; n += 1
    # The constant record ell = (A+B)/2 = 2 predicts limit 1;
    # the block starts instead keep distance -> 3/13 from 1.
    for j, v in enumerate(starts):
        star = RA if j % 2 == 0 else RB
        assert abs(star - 1) == F(3, 13); n += 1
        # Exact distance to the cycle value of its parity:
        # two-block contraction Q^2 applied j//2 times.
        if j % 2 == 0:
            assert v - star == Q ** j * (starts[0] - RA); n += 1
        else:
            assert v - star == Q ** (j - 1) * (starts[1] - RB)
            n += 1
        assert v != 1; n += 1
    # Successive differences do not tend to 0 (no point limit):
    # |starts[j+1] - starts[j]| >= 6/13 - Q^j * |starts[1]-starts[0]|
    # is checked exactly via the two-block jump identity above;
    # here the exact limiting jump:
    assert abs(RB - RA) == F(6, 13) > 0; n += 1
    # Records.
    for rec in honest_records():
        assert check_record(rec); n += 1
    forged = []
    r = honest_records()[0]; r["status"] = "record-supplied"
    forged.append(r)
    r = honest_records()[0]; r["regime_decided"] = False
    forged.append(r)
    r = honest_records()[0]
    r["point_limit_iff_equal_baths"] = False; forged.append(r)
    r = honest_records()[0]
    r["selects_s_iff_both_zero"] = False; forged.append(r)
    r = honest_records()[0]
    r["mean_of_cycle_selects_s"] = True; forged.append(r)
    r = honest_records()[0]
    r["bath_ratio_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["timescale_record_supplied"] = True; forged.append(r)
    r = honest_records()[0]
    r["relaxation_step_derived"] = True; forged.append(r)
    r = honest_records()[0]; r["missing_inputs"] = []
    forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = ["bath-ratio-record"]; forged.append(r)
    r = honest_records()[0]
    r["missing_inputs"] = MISSING + ["alternating-bath-pair"]
    forged.append(r)
    r = honest_records()[0]; del r["status"]; forged.append(r)
    r = honest_records()[0]; r["extra"] = 1; forged.append(r)
    for rec in forged:
        assert not check_record(rec); n += 1
    print(f"verify_s_alternating_bath: {n} checks passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
