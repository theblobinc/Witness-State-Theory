"""T^2 extension of the Ch. 8 gas sector (Tier T2.7 / B8, fenced sub-item).

Section 11.6.2, Proposition 11.6b.  Registered product model: two
independent circles with radii rho_1, rho_2, u_i = e^{2 rho_i} > 0, and
additive KK/winding gas potential

    U(rho_1, rho_2) = U_1 + U_2,   U_i = a_i / u_i + b_i u_i,  a_i, b_i > 0.

Exact statements checked here (rational squares a_i = p_i^2, b_i = q_i^2
so all square roots are rational):

  (i) Minimum identity per factor:
      U_i - 2 sqrt(a_i b_i) = (sqrt(b_i) u_i - sqrt(a_i))^2 / u_i >= 0,
      with equality iff u_i = u_i^* = sqrt(a_i / b_i) = p_i / q_i.
  (ii) Strict convexity in rho_i: d^2 U_i / d rho_i^2 = 4 U_i > 0
      everywhere, so the per-factor minimum is unique; the joint
      Hessian is diagonal, d^2 U / d rho_1 d rho_2 = 0 identically
      (checked symbolically), hence positive definite everywhere and
      the joint minimum is unique, at (u_1^*, u_2^*), with value
      2 (p_1 q_1 + p_2 q_2); the per-factor curvature at the minimum
      is 8 sqrt(a_i b_i) = 8 p_i q_i.
  (iii) Self-duality is per-factor: u_i^* = 1 iff a_i = b_i.  A joint
      self-dual minimum holds iff BOTH factors have a_i = b_i; one
      self-dual factor does not make the joint minimum self-dual.
  (iv) No coupling: the additive model has identically zero mixed
      derivative, so it cannot couple the two radii.  Any rho_1-rho_2
      coupling requires a non-additive term, which is not in the model.

A `wst-torus-v1` record carries the two factors' (a_i, b_i) as exact
rational strings, a status ("self_dual" iff both factors are self-dual
at the joint minimum, else "displaced"), and coupled=False.  Records
claiming coupling, or a joint self-dual status from one factor, are
rejected.  This is a registered product model, not a derivation of a
T^2 compactification of the full theory: no dilaton, no fluxes, no
interacting amplitudes are claimed.
"""
from fractions import Fraction as F
import copy
import sympy as sp


def parse(s):
    if not isinstance(s, str):
        return None
    try:
        return F(s)
    except (ValueError, ZeroDivisionError):
        return None


def is_square(fr):
    """Return the rational square root of a positive Fraction, or None."""
    if fr <= 0:
        return None
    import math
    rn = math.isqrt(fr.numerator)
    rd = math.isqrt(fr.denominator)
    if rn * rn == fr.numerator and rd * rd == fr.denominator:
        return F(rn, rd)
    return None


def check_torus_record(rec):
    if set(rec) != {"format", "factors", "status", "coupled"}:
        return False
    if rec["format"] != "wst-torus-v1":
        return False
    if rec["coupled"] is not False:
        return False
    fac = rec["factors"]
    if not isinstance(fac, list) or len(fac) != 2:
        return False
    self_dual = True
    for pair in fac:
        if not isinstance(pair, list) or len(pair) != 2:
            return False
        a, b = parse(pair[0]), parse(pair[1])
        if a is None or b is None:
            return False
        if is_square(a) is None or is_square(b) is None:
            return False
        if a != b:
            self_dual = False
    return rec["status"] == ("self_dual" if self_dual else "displaced")


def honest_records():
    return [
        {"format": "wst-torus-v1",
         "factors": [["1", "1"], ["4", "4"]],
         "status": "self_dual", "coupled": False},
        {"format": "wst-torus-v1",
         "factors": [["1", "1"], ["1", "4"]],
         "status": "displaced", "coupled": False},
        {"format": "wst-torus-v1",
         "factors": [["9/4", "1/4"], ["16", "1"]],
         "status": "displaced", "coupled": False},
        {"format": "wst-torus-v1",
         "factors": [["25/9", "25/9"], ["1/16", "1/16"]],
         "status": "self_dual", "coupled": False},
    ]


def main():
    n = 0
    # (i)+(ii) Per-factor identity, minimum, and curvature on exact grids.
    vals = [F(k, 3) for k in range(1, 13)]  # p, q candidates
    us = [F(k, 5) for k in range(1, 16)]
    for p in vals:
        for q in vals:
            a, b = p * p, q * q
            ustar = p / q
            assert a / ustar + b * ustar == 2 * p * q; n += 1
            # curvature at the minimum: 4 * U_i(u*) = 8 p q
            assert 4 * (a / ustar + b * ustar) == 8 * p * q; n += 1
            for u in us:
                lhs = a / u + b * u - 2 * p * q
                rhs = (q * u - p) ** 2 / u
                assert lhs == rhs >= 0; n += 1
                assert (lhs == 0) == (u == ustar); n += 1
                # strict convexity value: second derivative 4 U_i > 0
                assert 4 * (a / u + b * u) > 0; n += 1
    # (ii) Symbolic: mixed derivative of the additive potential is zero,
    # and the rho-curvature is 4 U_i.
    r1, r2 = sp.symbols("r1 r2")
    a1, b1, a2, b2 = sp.symbols("a1 b1 a2 b2", positive=True)
    U = a1 * sp.exp(-2 * r1) + b1 * sp.exp(2 * r1) \
        + a2 * sp.exp(-2 * r2) + b2 * sp.exp(2 * r2)
    assert sp.simplify(sp.diff(U, r1, r2)) == 0; n += 1
    assert sp.simplify(sp.diff(U, r1, 2)
                       - 4 * (a1 * sp.exp(-2 * r1) + b1 * sp.exp(2 * r1))) == 0
    n += 1
    # Joint minimum value on factor pairs.
    for (p1, q1, p2, q2) in [(1, 1, 2, 2), (1, 1, 1, 2), (3, 1, 4, 1),
                             (5, 3, 1, 4)]:
        p1, q1, p2, q2 = F(p1), F(q1), F(p2), F(q2)
        tot = 2 * p1 * q1 + 2 * p2 * q2
        direct = (p1 * p1 / (p1 / q1) + q1 * q1 * (p1 / q1)
                  + p2 * p2 / (p2 / q2) + q2 * q2 * (p2 / q2))
        assert direct == tot; n += 1
        # (iii) joint self-dual iff both factors have a == b
        sd = (p1 == q1) and (p2 == q2)
        assert sd == (p1 / q1 == 1 and p2 / q2 == 1); n += 1
    # Records: honest accepted, forged rejected.
    recs = honest_records()
    for r in recs:
        assert check_torus_record(r); n += 1
    forged = []
    r = copy.deepcopy(recs[1]); r["status"] = "self_dual"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["coupled"] = True; forged.append(r)
    r = copy.deepcopy(recs[2]); r["status"] = "self_dual"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-torus-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["coupled"]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["factors"] = [["1", "1"]]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["factors"][0] = ["2", "1"]; forged.append(r)
    r = copy.deepcopy(recs[3]); r["status"] = "displaced"; forged.append(r)
    for r in forged:
        assert not check_torus_record(r); n += 1
    print(f"TORUS_SECTOR_OK checks={n} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_torus_sector: {n} exact checks passed; "
                 f"{len(recs)} honest torus records accepted, "
                 f"{len(forged)} forged records rejected. Registered "
                 f"product model only; no T^2 compactification of the "
                 f"full theory is claimed.\n")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")


if __name__ == "__main__":
    main()
