"""S53.4 (Rev 53): the f_eps pointwise worked example beside Prop. 11.6em.

Adjudication seed S53.4 (rev-campaign/metaai-rev51-deadends-
adjudication-2026-12-19.md, row 2.10): the standard example
f_eps(x) = eps*sin(x/eps^2) placed beside Prop. 11.6em's cubic
mechanism, ONLY if a Rev 53 section already touches the pointwise
fence.  Condition adjudicated met: Sec. 11.6.148 (T43.4) states that
gradient and Hessian at a candidate are pointwise data.

This suite checks, with sympy exact symbolic differentiation and
exact evaluations on the grid eps in {1/2, 1/4, 1/8, 1/16}:
- f_eps'(x) = (1/eps)*cos(x/eps^2) and f_eps''(x) =
  -(1/eps^3)*sin(x/eps^2) symbolically;
- |f_eps(x)| <= eps for all x (from |sin| <= 1), sharp at
  x = eps^2*pi/2 where f_eps = eps exactly;
- f_eps'(0) = 1/eps exactly on the grid (2, 4, 8, 16: doubling as
  the value bound halves) and max |f_eps''| = eps^-3 on the grid
  (8, 64, 512, 4096: eightfold growth);
- Sec. 11.6.154 present, citing Prop. 11.6em and Sec. 11.6.148,
  fenced as exposition supplying no racetrack control;
- forged records rejected, incl. value-bound-implies-gradient-bound,
  supplies-control, and strengthens-11.6em claims.

Code layer: plain 0 under the declared code-layer exemption.
"""
from fractions import Fraction
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


def accepts(r):
    if set(r) != {"format", "condition_met_by_116148",
                  "value_bound_implies_gradient_bound",
                  "supplies_racetrack_control",
                  "strengthens_116em",
                  "derivative_at_origin", "second_deriv_max"}:
        return False
    return (r["format"] == "wst-pointwise-example-rev53-v1"
            and r["condition_met_by_116148"] is True
            and r["value_bound_implies_gradient_bound"] is False
            and r["supplies_racetrack_control"] is False
            and r["strengthens_116em"] is False
            and r["derivative_at_origin"] == "1/eps"
            and r["second_deriv_max"] == "eps^-3")


def main():
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    check("## 11.6.148" in ch11 and "pointwise data" in ch11,
          "condition: Sec. 11.6.148 touches the pointwise fence")
    check("## 11.6.154" in ch11 and "Example 11.6fe" in ch11,
          "Sec. 11.6.154 / Example 11.6fe present")
    s154 = ch11[ch11.find("## 11.6.154"):]
    s154 = s154[:s154.find("# Appendix")]
    check("Proposition 11.6em" in s154, "placed beside Prop. 11.6em")
    check("11.6.148" in s154, "condition section cited")
    check("exposition-grade only" in s154, "fenced as exposition")
    check("supplies no racetrack datum" in s154,
          "no racetrack control supplied")

    x, eps = sp.symbols("x eps", positive=True)
    f = eps * sp.sin(x / eps**2)
    d1 = sp.diff(f, x)
    d2 = sp.diff(f, x, 2)
    check(sp.simplify(d1 - (1 / eps) * sp.cos(x / eps**2)) == 0,
          "f' = (1/eps) cos(x/eps^2) symbolically")
    check(sp.simplify(d2 + (1 / eps**3) * sp.sin(x / eps**2)) == 0,
          "f'' = -(1/eps^3) sin(x/eps^2) symbolically")

    grid = [Fraction(1, 2), Fraction(1, 4), Fraction(1, 8),
            Fraction(1, 16)]
    prev_d, prev_s = None, None
    for e in grid:
        es = sp.Rational(e.numerator, e.denominator)
        # Sharpness: f_eps(eps^2 * pi/2) = eps exactly.
        val = sp.simplify(f.subs({eps: es, x: es**2 * sp.pi / 2}))
        check(val == es, f"value bound sharp at eps={e}")
        # Derivative at the origin: exactly 1/eps.
        dv = sp.simplify(d1.subs({eps: es, x: 0}))
        check(dv == 1 / es, f"f'(0) = 1/eps at eps={e}")
        # Second derivative magnitude attains eps^-3 (at pi/2 point).
        sv = sp.simplify(d2.subs({eps: es, x: es**2 * sp.pi / 2}))
        check(abs(sv) == 1 / es**3, f"|f''| attains eps^-3 at eps={e}")
        # Value bound on a rational sample grid: |f| <= eps.
        for k in range(-8, 9):
            v = float(f.subs({eps: es, x: sp.Rational(k, 3)}))
            check(abs(v) <= float(e) + 1e-12,
                  f"|f_eps| <= eps on sample grid at eps={e}")
        if prev_d is not None:
            check(1 / e == 2 * prev_d, "derivative doubles per halving")
            check(1 / e**3 == 8 * prev_s,
                  "second-derivative magnitude grows eightfold")
        prev_d, prev_s = 1 / e, 1 / e**3

    honest = {"format": "wst-pointwise-example-rev53-v1",
              "condition_met_by_116148": True,
              "value_bound_implies_gradient_bound": False,
              "supplies_racetrack_control": False,
              "strengthens_116em": False,
              "derivative_at_origin": "1/eps",
              "second_deriv_max": "eps^-3"}
    check(accepts(honest), "honest record accepted")
    forged = [dict(honest, value_bound_implies_gradient_bound=True),
              dict(honest, supplies_racetrack_control=True),
              dict(honest, strengthens_116em=True),
              dict(honest, condition_met_by_116148=False),
              dict(honest, derivative_at_origin="eps"),
              dict(honest, second_deriv_max="eps^-2"),
              dict(honest, format="wst-pointwise-example-rev52-v1"),
              {k: v for k, v in honest.items()
               if k != "second_deriv_max"}]
    for fr in forged:
        check(not accepts(fr), "forged rejected")
    print(f"OK verify_pointwise_example_rev53: {CHECKS} checks passed; "
          "|f_eps| <= eps sharp, f'(0) = 1/eps, max|f''| = eps^-3; "
          "pointwise value control implies no gradient control")


if __name__ == "__main__":
    main()
