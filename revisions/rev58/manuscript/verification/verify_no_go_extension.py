"""Extension of the Proposition 11.4 no-go (Tier T2.4 / B2).

Section 11.4.3 closes two of Proposition 11.4's stated gaps and
sharpens the rest:

  * Vanishing leading term: the obstruction is a statement about
    DERIVATIVE dominance, not about which term is called leading.
    If the designated leading term vanishes, the same proof applies
    to the first term that derivative-dominates the remainder; if no
    term does, the potential is outside the theorem, and the boundary
    is exact (see the sharpness examples).
  * Racetrack dichotomy for V = A z^a + B z^b (z = e^{phi} > 0,
    a > b > 0, A, B nonzero, at fixed rho): if A and B have the same
    sign, dV/dphi never vanishes -- the no-go extends.  If they have
    opposite signs, there is exactly one phi-stationary point,
    z*^{a-b} = -bB/(aA), with
        V*        = B (1 - b/a) z*^b,
        V*_{phi phi} = b (b - a) B z*^b.
    Joint (rho, phi) stationarity additionally requires the envelope
    condition dV*/drho = 0 along the stationary curve; phi
    stationarity alone is not a vacuum, and the worked family below
    has a joint stationary point that is a saddle (minimum in phi,
    maximum in rho along the curve), not a minimum.
  * Sharpness: eta < 1 in (11.12) cannot be relaxed.  V = z - z^2
    has dV/dphi = 0 at z = 1/2, exactly where the competing
    derivative ratio reaches 1; and V = z + 1/z - 2 >= 0, with a
    genuine minimum at z = 1, uses exponents of opposite sign, so it
    lies outside the positive-exponent class entirely.

Records ("wst-nogo-v1") are checked against the dichotomy; any
record claiming joint stationarity or a minimum from phi
stationarity alone is forged and rejected.  No microscopic
mechanism for D is produced; the remaining gaps after this section
are opposite-sign racetracks satisfying the envelope condition with
a positive-definite Hessian, infinite uncontrolled series, and new
fields or geometry.
"""
# WST-BINDING: Proposition 11.4a
# WST-BINDING: Proposition 11.4b
# WST-BINDING: Proposition 11.4c
from fractions import Fraction as F
import copy

def V(terms, z):
    """terms: list of (exponent a (int), coefficient c (Fraction))."""
    return sum(c * z ** a for a, c in terms)

def dphi(terms, z):
    return sum(a * c * z ** a for a, c in terms)

def d2phi(terms, z):
    return sum(a * a * c * z ** a for a, c in terms)

def q(x):
    return F(int(x[0]), int(x[1]))

def check_record(rec):
    if set(rec) != {"format", "kind", "A", "B", "a", "b",
                    "verdict", "z_star", "joint_claim"}:
        return False
    if rec["format"] != "wst-nogo-v1":
        return False
    if rec["joint_claim"] is not False:
        return False
    try:
        A, B = q(rec["A"]), q(rec["B"])
        a, b = int(rec["a"]), int(rec["b"])
        if A == 0 or B == 0 or not (a > b > 0):
            return False
        terms = [(a, A), (b, B)]
        same_sign = (A > 0) == (B > 0)
        if rec["kind"] == "same-sign-racetrack":
            return (same_sign and rec["z_star"] is None
                    and rec["verdict"] == "no-phi-stationary")
        if rec["kind"] == "opposite-sign-racetrack":
            if same_sign or rec["z_star"] is None:
                return False
            z = q(rec["z_star"])
            if z <= 0 or dphi(terms, z) != 0:
                return False
            if V(terms, z) != B * (1 - F(b, a)) * z ** b:
                return False
            return rec["verdict"] == "phi-stationary-candidate"
        return False
    except Exception:
        return False

def honest_records():
    # A=1, B=-2, a=2, b=1: z* = 1, dV/dphi = 2z^2 - 2z = 0 at z=1.
    return [
        {"format": "wst-nogo-v1", "kind": "same-sign-racetrack",
         "A": [1, 1], "B": [3, 1], "a": 2, "b": 1,
         "verdict": "no-phi-stationary", "z_star": None,
         "joint_claim": False},
        {"format": "wst-nogo-v1", "kind": "same-sign-racetrack",
         "A": [-2, 1], "B": [-1, 2], "a": 3, "b": 1,
         "verdict": "no-phi-stationary", "z_star": None,
         "joint_claim": False},
        {"format": "wst-nogo-v1", "kind": "opposite-sign-racetrack",
         "A": [1, 1], "B": [-2, 1], "a": 2, "b": 1,
         "verdict": "phi-stationary-candidate", "z_star": [1, 1],
         "joint_claim": False},
        {"format": "wst-nogo-v1", "kind": "opposite-sign-racetrack",
         "A": [1, 1], "B": [-1, 1], "a": 2, "b": 1,
         "verdict": "phi-stationary-candidate", "z_star": [1, 2],
         "joint_claim": False},
    ]

def main():
    n = 0
    grid = [F(p, q_) for p in range(1, 13) for q_ in range(1, 7)]

    # WST-BINDING-CHECK: Proposition 11.4a :: nogo-dominance-grid
    # 1. Derivative dominance is relabel-invariant; a vanishing
    # designated leading term leaves the next dominant term in charge.
    # T = 3 z^2 dominates R = (1/10) z - (1/20) z^3 in derivative on
    # the grid; the total derivative keeps the sign of T' throughout.
    T = [(2, F(3))]
    R = [(1, F(1, 10)), (3, F(-1, 20))]
    for z in grid:
        ratio = abs(dphi(R, z)) / abs(dphi(T, z))
        assert ratio < 1; n += 1
        assert dphi(T + R, z) > 0; n += 1
    # WST-BINDING-CHECK: Proposition 11.4a :: nogo-vanishing-leading-term
    # Same conclusion with the designated leading term set to zero:
    # V = 0 * z^5 + T + R has no stationary point on the grid either.
    for z in grid:
        assert dphi([(5, F(0))] + T + R, z) == dphi(T + R, z) != 0; n += 1

    # WST-BINDING-CHECK: Proposition 11.4b :: nogo-samesign-racetrack
    # 2. Same-sign racetrack: derivative never vanishes, sign fixed.
    for (A, B, a, b) in [(F(1), F(3), 2, 1), (F(-2), F(-1, 2), 3, 1),
                         (F(2), F(1), 3, 2), (F(-1), F(-5), 4, 2)]:
        for z in grid:
            d = dphi([(a, A), (b, B)], z)
            assert d != 0 and (d > 0) == (A > 0); n += 1

    # WST-BINDING-CHECK: Proposition 11.4b :: nogo-oppsign-stationary-formulas
    # 3. Opposite-sign racetrack: construct B from a chosen rational
    # z*, then verify stationarity, the V* formula and the second
    # derivative formula exactly.
    cases = 0
    for a in (2, 3, 4):
        for b in (1, 2):
            if not a > b:
                continue
            for A in (F(1), F(-2), F(3, 2)):
                for zs in (F(1, 2), F(1), F(2), F(3, 2)):
                    B = -F(a) * A * zs ** (a - b) / F(b)
                    terms = [(a, A), (b, B)]
                    assert dphi(terms, zs) == 0; n += 1
                    assert V(terms, zs) == B * (1 - F(b, a)) * zs ** b; n += 1
                    assert d2phi(terms, zs) == b * (b - a) * B * zs ** b; n += 1
                    cases += 1
    assert cases == 60; n += 1

    # WST-BINDING-CHECK: Proposition 11.4b :: nogo-envelope-saddle
    # 4. Envelope family: A(s) = s, B(s) = -(s+1) (s = e^rho), a=2,
    # b=1.  z*(s) = (s+1)/(2s), V*(s) = -(s+1)^2/(4s) <= -1 with
    # equality only at s = 1; the envelope identity
    # dV/drho|_* = s dV*/ds holds exactly, both sides vanish at
    # s = 1, and the joint stationary point there is a saddle:
    # V_{phi phi} = 2 > 0 while V* is maximal along the curve.
    for p in range(1, 21):
        for q_ in range(1, 11):
            s = F(p, q_)
            A, B = s, -(s + 1)
            zs = (s + 1) / (2 * s)
            terms = [(2, A), (1, B)]
            assert dphi(terms, zs) == 0; n += 1
            vs = V(terms, zs)
            assert vs == -(s + 1) ** 2 / (4 * s) <= -1; n += 1
            assert (vs == -1) == (s == 1); n += 1
            # d/drho A = s, d/drho B = -s (A, B as functions of rho).
            drho = s * zs ** 2 - s * zs
            envelope = s * (-(F(1, 4)) * (1 - 1 / s ** 2))
            assert drho == envelope; n += 1
            assert (drho == 0) == (s == 1); n += 1
    assert d2phi([(2, F(1)), (1, F(-2))], F(1)) == 2; n += 1

    # WST-BINDING-CHECK: Proposition 11.4c :: nogo-sharpness
    # 5. Sharpness of eta < 1 and of the positive-exponent class.
    sharp = [(1, F(1)), (2, F(-1))]           # V = z - z^2
    assert dphi(sharp, F(1, 2)) == 0; n += 1
    # At the stationary point the competing derivative ratio is 1.
    assert abs(dphi([(2, F(-1))], F(1, 2))) == abs(dphi([(1, F(1))], F(1, 2))); n += 1
    mixed = [(1, F(1)), (-1, F(1))]           # V = z + 1/z - 2 >= 0
    for z in grid:
        v = V(mixed, z) - 2
        assert v >= 0 and (v == 0) == (z == 1); n += 1
    assert dphi(mixed, F(1)) == 0 and d2phi(mixed, F(1)) == 2; n += 1

    # 6. Records: honest accepted, forged rejected.
    recs = honest_records()
    for r in recs:
        assert check_record(r), r["kind"]; n += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["verdict"] = "phi-stationary-candidate"; forged.append(r)
    r = copy.deepcopy(recs[2]); r["verdict"] = "no-phi-stationary"; forged.append(r)
    r = copy.deepcopy(recs[2]); r["joint_claim"] = True; forged.append(r)
    r = copy.deepcopy(recs[2]); r["z_star"] = [2, 1]; forged.append(r)
    r = copy.deepcopy(recs[3]); r["z_star"] = [1, 1]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["kind"] = "opposite-sign-racetrack"; forged.append(r)
    r = copy.deepcopy(recs[2]); r["B"] = [2, 1]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[1]); r["a"] = 1; forged.append(r)
    for r in forged:
        assert not check_record(r); n += 1

    print(f"NO_GO_EXTENSION_OK checks={n} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh: fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_no_go_extension: {n} exact checks passed; {len(recs)} honest "
                 f"no-go records accepted, {len(forged)} forged records rejected. "
                 f"Derivative dominance is relabel-invariant, the racetrack "
                 f"dichotomy and envelope condition are checked exactly, and "
                 f"eta < 1 and the positive-exponent class are shown sharp. "
                 f"No microscopic mechanism for D is produced.\n")

if __name__ == "__main__":
    main()
