"""Two-loop sigma-model coefficient fence (Tier T2.7 / B8, fenced sub-item).

Section 11.6.3, Proposition 11.6c.  Section 10.3.2 quotes the two-loop
metric term (1/2) alpha'^2 R_{iklm} R_j^{klm} as a reference input and
checks it on an n-dimensional constant-curvature target,
R_{iklm} = K (G_{il} G_{km} - G_{im} G_{kl}), obtaining
2 (n-1) K^2 G_{ij} for the contraction.  This suite shows exactly what
that check can and cannot fix, in exact arithmetic.

On a constant-curvature target every curvature-squared symmetric
2-tensor collapses to a multiple of G_ij.  With K the sectional
curvature, the four standard structures give (in units of K^2 G_ij):

    A_ij = R_{iklm} R_j^{klm}          -> 2 (n-1)
    B_ij = R_{ik} R_j^k               -> (n-1)^2
    C_ij = R R_{ij}                   -> n (n-1)^2
    D_ij = (R_{abcd} R^{abcd}) G_ij   -> 2 n (n-1)

verified here by explicit component contraction for n = 2..8 and
K in {1, 2, 1/3}.  Consequences checked exactly:

  (i) A constant-curvature check of a general combination
      cA A + cB B + cC C + cD D returns ONE number,
      (2(n-1) cA + (n-1)^2 cB + n(n-1)^2 cC + 2n(n-1) cD) K^2,
      so it fixes only that linear combination of coefficients.
      Counterpair at n = 4: (cA, cB, cC, cD) = (3, 0, 0, 0) and
      (0, 2, 0, 0) both give 18 K^2, with distinct coefficient
      vectors -- the check cannot distinguish them.
  (ii) The collapse deepens in low dimensions: at n = 2, A = C
      (2 K^2); at n = 3, A = B and C = D (4 K^2 and 12 K^2); for
      n in 4..8 all four multiples are pairwise distinct -- and
      pairwise distinctness on one target still says nothing about
      the tensors on a general target.

A `wst-two-loop-v1` record is accepted only with status "fenced",
coefficient_claim False, and steps_open exactly the four steps
Section 10.3.2 names for a direct derivation: the quartic covariant
fluctuation vertex, a connected pair of cubic vertices, one-loop
counterterm insertions, and the scheme definition.  Records claiming
the two-loop coefficient is derived, or dropping a step, are
rejected.  No two-loop counterterm is computed here.
"""
from fractions import Fraction as F
import copy
import itertools

STEPS = ["quartic_vertex", "cubic_pair",
         "one_loop_counterterm_insertions", "scheme_definition"]


def structures(n, K):
    """Explicit component contraction on a constant-curvature target.

    Orthonormal frame, G = delta.  Returns the four multiples of
    K^2 * delta_ij as Fractions (diagonal entries; off-diagonal 0).
    """
    K = F(K)
    # R_{iklm} = K (d_{il} d_{km} - d_{im} d_{kl})
    def R(i, k, l, m):
        return K * ((1 if i == l else 0) * (1 if k == m else 0)
                    - (1 if i == m else 0) * (1 if k == l else 0))
    Ric = [[sum(R(i, k, i, m) for i in range(n)) for m in range(n)]
           for k in range(n)]
    Rscal = sum(Ric[k][k] for k in range(n))
    Kret = sum(R(a, b, c, d) ** 2
               for a, b, c, d in itertools.product(range(n), repeat=4))
    A = [[sum(R(i, k, l, m) * R(j, k, l, m)
               for k, l, m in itertools.product(range(n), repeat=3))
          for j in range(n)] for i in range(n)]
    B = [[sum(Ric[i][k] * Ric[j][k] for k in range(n))
          for j in range(n)] for i in range(n)]
    C = [[Rscal * Ric[i][j] for j in range(n)] for i in range(n)]
    D = [[Kret * (1 if i == j else 0) for j in range(n)] for i in range(n)]
    return A, B, C, D


def expected(n):
    n = F(n)
    return (2 * (n - 1), (n - 1) ** 2, n * (n - 1) ** 2, 2 * n * (n - 1))


def check_two_loop_record(rec):
    if set(rec) != {"format", "status", "coefficient_claim", "steps_open"}:
        return False
    if rec["format"] != "wst-two-loop-v1":
        return False
    if rec["status"] != "fenced":
        return False
    if rec["coefficient_claim"] is not False:
        return False
    return rec["steps_open"] == STEPS


def honest_records():
    return [
        {"format": "wst-two-loop-v1", "status": "fenced",
         "coefficient_claim": False, "steps_open": list(STEPS)},
        {"format": "wst-two-loop-v1", "status": "fenced",
         "coefficient_claim": False, "steps_open": list(STEPS)},
        {"format": "wst-two-loop-v1", "status": "fenced",
         "coefficient_claim": False, "steps_open": list(STEPS)},
        {"format": "wst-two-loop-v1", "status": "fenced",
         "coefficient_claim": False, "steps_open": list(STEPS)},
    ]


def main():
    n_checks = 0
    for n in range(2, 9):
        exp = expected(n)
        for K in (F(1), F(2), F(1, 3)):
            mats = structures(n, K)
            for mat, e in zip(mats, exp):
                for i in range(n):
                    for j in range(n):
                        want = e * K * K if i == j else F(0)
                        assert mat[i][j] == want; n_checks += 1
        # (ii) pairwise pattern of the four multiples
        a, b, c, d = exp
        if n == 3:
            assert a == b and c == d and a != c; n_checks += 1
        elif n == 2:
            assert a == c and len({a, b, d}) == 3; n_checks += 1
        else:
            assert len({a, b, c, d}) == 4; n_checks += 1
        # (i) one linear functional: counterpair at n = 4
        if n == 4:
            def combo(cs):
                return sum(F(cs[k]) * exp[k] for k in range(4))
            assert combo((3, 0, 0, 0)) == combo((0, 2, 0, 0)) == 18
            n_checks += 1
            assert (3, 0, 0, 0) != (0, 2, 0, 0); n_checks += 1
            # and a generic combination is exactly that one number
            cs = (F(1, 2), F(-1), F(2), F(1, 3))
            assert combo(cs) == (2 * (n - 1) * cs[0] + (n - 1) ** 2 * cs[1]
                                 + n * (n - 1) ** 2 * cs[2]
                                 + 2 * n * (n - 1) * cs[3]); n_checks += 1
    recs = honest_records()
    for r in recs:
        assert check_two_loop_record(r); n_checks += 1
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "derived"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["coefficient_claim"] = True; forged.append(r)
    r = copy.deepcopy(recs[0]); r["steps_open"] = STEPS[:-1]; forged.append(r)
    r = copy.deepcopy(recs[0]); r["steps_open"] = []; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    r = copy.deepcopy(recs[0])
    r["steps_open"] = list(reversed(STEPS)); forged.append(r)
    r = copy.deepcopy(recs[0]); r["coefficient_claim"] = "scheme_only"
    forged.append(r)
    for r in forged:
        assert not check_two_loop_record(r); n_checks += 1
    print(f"TWO_LOOP_FENCE_OK checks={n_checks} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_fence: {n_checks} exact checks passed; "
                 f"{len(recs)} honest two-loop fence records accepted, "
                 f"{len(forged)} forged records rejected. The constant-"
                 f"curvature contraction fixes one linear combination of "
                 f"curvature-squared coefficients only; no two-loop "
                 f"counterterm is computed.\n")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")


if __name__ == "__main__":
    main()
