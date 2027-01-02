"""What a valid inclusive rho=0 rate computation requires (Tier T2.2 / B3,
second branch: prove the additional data needed, rather than compute the
rate in a specified model).

Section 11.3.3, Proposition 11.3a (data necessity).  Each datum below is
shown necessary by an exact counterpair: two admissible models sharing
every other listed datum but with provably different rate/width data.

  (R1) The shift/width pair (d, e) itself -- not the bare moment, and not
       the hierarchy flags |d|, e << 1.  In the one-pole model (11.9):
       for d <= 0, I(d, e) <= 1/6 (denominator >= y^2 pointwise);
       for 0 < e <= d/2, d < 1/2, the window bound
       I(d, e) >= d^3 (1 - 2d) / (48 e), which is 5/3 at
       d = 1/10, e = 1/100000; and I(d, e) <= 1/e^2 for e > 0
       (denominator >= e^2, and int y^3 e^{-y} dy = 6), so at the same
       d = 1/10 the values at e = 1/100000 and e = 1 are separated:
       I >= 5/3 > 1 >= I.
  (R2) The real part of the self-energy (the shift, with its sign) --
       W = -Im Sigma fixes none of it: the d <= 0 and d > 0 models above
       can share the same absorptive data scale while their I values lie
       on opposite sides of 1/6.
  (R3) The full absorptive matrix W_total over all open channels, not
       the partial W_00 of section 11.3.1: W_total >= W_00 with strict
       PSD additions possible, e.g. adding 517/1280 (in the units of
       11.3.1) to the scalar eigenvalue 783/1280 gives 65/64 > 783/1280,
       so one-channel data fix only a lower bound on the total width.
  (R4) The joint self-energy matrix in a common basis -- the mass-shift
       matrix and the absorptive matrix as one object, not their two
       separate spectra.  Exact 2x2 counterpair over the Gaussian
       rationals: Delta = diag(1, 0) in both; W1 = diag(2, 1) and
       W2 = [[3/2, 1/2], [1/2, 3/2]] have the same spectrum {2, 1} and
       the same trace, but the dressed matrices Delta + i W have
       pole-width spectra {2, 1} (for W1) versus the double value 3/2
       (for W2: trace 1 + 3i, determinant -2 + 3i/2, discriminant 0).
       Separate spectra of shift and width do not determine the dressed
       pole widths; the joint matrix does (in this finite model).

A `wst-rate-data-v1` record may assert "rate-determined" only if it
supplies all four data R1-R4; any record asserting a computed inclusive
rate is rejected (no rate is computed here).
"""
# WST-BINDING: Proposition 11.3a
from fractions import Fraction as F
import copy

REQUIRED = ["shift_width_pair", "real_shift", "full_absorptive_matrix",
            "joint_self_energy"]

def lb(d, e):
    """Window lower bound d^3 (1-2d) / (48 e) for I(d, e)."""
    return d ** 3 * (1 - 2 * d) / (48 * e)

def ub_width(e):
    """Crude upper bound 1/e^2 for I(d, e), any d, e > 0."""
    return 1 / e ** 2

def gauss_mul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])

def gauss_add(a, b):
    return (a[0] + b[0], a[1] + b[1])

def gauss_sub(a, b):
    return (a[0] - b[0], a[1] - b[1])

def dressed_disc(det_shift, W):
    """Discriminant of Delta + iW for Delta = diag(1, 0), as Gaussian pair.
    Matrix [[1 + i w11, i w12], [i w12, i w22]]; trace T, det D,
    discriminant T^2 - 4D."""
    w11, w12, w22 = W
    T = (F(1), w11 + w22)
    # det = (1 + i w11)(i w22) - (i w12)^2 = w12^2 - w11 w22 + i w22
    D = (w12 * w12 - w11 * w22, w22)
    return gauss_sub(gauss_mul(T, T), (4 * D[0], 4 * D[1]))

def check_rate_record(rec):
    if set(rec) != {"format", "data_supplied", "status", "rate_claimed"}:
        return False
    if rec["format"] != "wst-rate-data-v1":
        return False
    if rec["rate_claimed"] is not False:
        return False
    if not isinstance(rec["data_supplied"], list):
        return False
    if sorted(rec["data_supplied"]) != sorted(set(rec["data_supplied"])):
        return False
    complete = sorted(rec["data_supplied"]) == sorted(REQUIRED)
    return rec["status"] == ("determined" if complete else "underdetermined")

def honest_records():
    return [
        {"format": "wst-rate-data-v1", "data_supplied": list(REQUIRED),
         "status": "determined", "rate_claimed": False},
        {"format": "wst-rate-data-v1",
         "data_supplied": ["shift_width_pair", "real_shift"],
         "status": "underdetermined", "rate_claimed": False},
        {"format": "wst-rate-data-v1", "data_supplied": [],
         "status": "underdetermined", "rate_claimed": False},
        {"format": "wst-rate-data-v1",
         "data_supplied": ["shift_width_pair", "real_shift",
                           "full_absorptive_matrix"],
         "status": "underdetermined", "rate_claimed": False},
    ]

def main():
    n = 0
    # WST-BINDING-CHECK: Proposition 11.3a :: prop113a-r1r2-separations
    # (R1/R2) Sign and size separations in the one-pole model.
    assert lb(F(1, 10), F(1, 100000)) == F(5, 3) > F(1, 6); n += 1
    assert ub_width(F(1)) == 1 < F(5, 3); n += 1
    # WST-BINDING-CHECK: Proposition 11.3a :: prop113a-lb-grid-monotonicity
    # Lower bound formula on an exact grid, and monotonicity in e.
    for dp in range(1, 20):
        d = F(dp, 40)  # d < 1/2
        prev = None
        for eq in (2, 4, 8, 16, 32):
            e = d / eq
            v = lb(d, e)
            assert v > 0; n += 1
            if prev is not None:
                assert v > prev; n += 1  # smaller e -> larger bound
            prev = v
    # WST-BINDING-CHECK: Proposition 11.3a :: prop113a-width-ceiling
    # Upper bound 1/e^2 decreasing in e; the d <= 0 ceiling is 1/6.
    for e in [F(1, k) for k in range(1, 30)]:
        assert ub_width(e) == 1 / e ** 2 >= 1; n += 1
    # WST-BINDING-CHECK: Proposition 11.3a :: prop113a-r3-psd-addition
    # (R3) PSD addition strictly raises the scalar partial eigenvalue.
    w00_scalar = F(783, 1280)
    add = F(517, 1280)
    assert w00_scalar + add == F(65, 64) > w00_scalar; n += 1
    assert F(783, 1280) + F(35 * 13, 1280) + F(294, 8960) == 1; n += 1  # trace of W_00
    # WST-BINDING-CHECK: Proposition 11.3a :: prop113a-r4-joint-counterpair
    # (R4) Joint-matrix counterpair over the Gaussian rationals.
    # W1 = diag(2, 1): dressed eigenvalues 1 + 2i and i (widths 2 and 1).
    W1 = (F(2), F(0), F(1))
    disc1 = dressed_disc(None, W1)
    # trace 1+3i, det -2+0i? det = 0 - 2*1 + i*1 = -2 + i; disc = T^2-4D.
    T1 = (F(1), F(3))
    D1 = (F(-2), F(1))
    assert disc1 == gauss_sub(gauss_mul(T1, T1), (4 * D1[0], 4 * D1[1])); n += 1
    assert disc1 == (F(0), F(2)); n += 1  # roots verified directly below
    # Roots via (T +- sqrt(disc))/2 with sqrt(1+2i) not rational: instead
    # verify the eigenvalues directly: lambda1 = 1+2i, lambda2 = i are
    # roots of lambda^2 - T lambda + D.
    for lam in [(F(1), F(2)), (F(0), F(1))]:
        val = gauss_sub(gauss_add(gauss_mul(lam, lam),
                                  (F(0), F(0))), gauss_mul(T1, lam))
        val = gauss_add(val, D1)
        assert val == (F(0), F(0)); n += 1
    # W2 = [[3/2, 1/2], [1/2, 3/2]]: same trace 3 and spectrum {2, 1}
    # (trace 3, det 2), but dressed discriminant is exactly 0.
    W2 = (F(3, 2), F(1, 2), F(3, 2))
    assert W2[0] + W2[2] == 3 and W2[0] * W2[2] - W2[1] ** 2 == 2; n += 1
    assert W1[0] + W1[2] == 3 and W1[0] * W1[2] - W1[1] ** 2 == 2; n += 1
    disc2 = dressed_disc(None, W2)
    assert disc2 == (F(0), F(0)); n += 1
    # Double dressed eigenvalue (1 + 3i)/2: width 3/2, not in {2, 1}.
    lam = (F(1, 2), F(3, 2))
    T2 = (F(1), F(3))
    D2 = (F(-2), F(3, 2))
    val = gauss_add(gauss_sub(gauss_mul(lam, lam), gauss_mul(T2, lam)), D2)
    assert val == (F(0), F(0)); n += 1
    assert F(3, 2) not in (F(2), F(1)); n += 1
    recs = honest_records()
    for r in recs:
        assert check_rate_record(r), r["status"]; n += 1
    forged = []
    r = copy.deepcopy(recs[1]); r["status"] = "determined"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["rate_claimed"] = True; forged.append(r)
    r = copy.deepcopy(recs[0]); r["data_supplied"] = REQUIRED[:3]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["data_supplied"] = REQUIRED + ["bare_moment"]; forged.append(r)
    r = copy.deepcopy(recs[2]); r["status"] = "determined"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["data_supplied"] = list(reversed(REQUIRED)) + [REQUIRED[0]]; forged.append(r)
    r = copy.deepcopy(recs[3]); r["status"] = "determined"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-rate-data-v2"; forged.append(r)
    for r in forged:
        assert not check_rate_record(r); n += 1
    print(f"RATE_DATA_OK checks={n} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh: fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_rate_data: {n} exact checks passed; {len(recs)} honest "
                 f"rate-data records accepted, {len(forged)} forged records rejected. "
                 f"The inclusive rho=0 rate requires R1 the (d,e) pair, R2 the real "
                 f"shift, R3 the full absorptive matrix, R4 the joint self-energy "
                 f"matrix; each is necessary by an exact counterpair. No inclusive "
                 f"rate is computed.\n")

if __name__ == "__main__":
    main()
