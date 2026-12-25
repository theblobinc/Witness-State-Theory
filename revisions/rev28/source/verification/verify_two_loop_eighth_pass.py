"""Eighth pass over the two-loop steps D1-D4 (Tier T10.6).

Section 11.6.25 extended D1's polarisation substep to dimension 6,
extended D3's composition law to six insertions, separated D4 by a
third scheme direction, and separated D2 (five pairs) and D1/D2
jointly (five channels).  This suite (Section 11.6.28) works those
forms an eighth time:

  * D1 polarisation EXTENDED to dimension 7: polarisation recovers
    sym(M) for 7x7 M from the twenty-eight probes Q(e_i), Q(e_i+e_j);
    the kernel is exactly the antisymmetric part, now a
    21-dimensional space (twenty-one basis antisymmetric matrices).
  * D3's composition law EXTENDED to seven insertions on one line:
    prod(1+w_i) - 1 = e1+...+e7; at all-ones the increment is 127,
    not the additive 7.  Separating counterpoint: at
    (-3,-3,3,3,1,1,-2) the additive part e1 is exactly 0 yet the
    increment is -257, with every insertion nonzero.
  * D2 separated further at six pairs: the total 25 has the
    decompositions (5,0,0,0,0,0), (3,4,0,0,0,0), (1,2,2,4,0,0),
    (0,0,3,0,4,0) and the rational (7/2,7/2,1/2,1/2,0,0) -- a
    six-pair total determines neither the number of nonzero pairs,
    nor their magnitudes, nor their rationality type.
  * D4 separated further by a FOURTH scheme direction: at
    L = (1,2,3,4) the combinations c1 = (1,-2,1,0) (value 7) and
    c2 = (2,1,0,-1) (value 9) are L-invariant; under M = (1,0,1,0)
    both shift by 2*sigma2, under N = (1,1,0,0) by -sigma3 and
    +3*sigma3, and under the fourth independent direction
    P = (0,1,1,0) by -sigma4 and +sigma4 respectively.  Invariance
    is relative to the whole scheme group present.
  * D1/D2 separated further at six channels: the total
    S = V + u1^2 + u2^2 + u3^2 + u4^2 + u5^2 = 90 has seven distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop8-v1": accepted only with status
"eighth-pass-substeps-extended", the step registry exactly as
below, and the factual booleans exactly True.  No two-loop
coefficient is derived; every full D-step remains open.
"""
from fractions import Fraction as F
import copy, itertools

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

GRID = [F(n, d) for n in range(-3, 4) for d in (1, 2)]
SMALL = [F(0), F(1), F(2), F(-1), F(1, 2)]

def sym7(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(7)] for i in range(7)]

def Q7(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(7) for j in range(7))

def main_polarisation7():
    e = [tuple(F(1) if k == i else F(0) for k in range(7)) for i in range(7)]
    pairs = [(i, j) for i in range(7) for j in range(i + 1, 7)]
    ok(len(pairs) == 21)  # probes: 7 + 21 = 28; antisymmetric dimension 21
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(7)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=7)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        M = [[a, b, c, F(1), F(0), F(2), F(-1)],
             [F(1), a, F(-1), b, c, F(0), F(2)],
             [c, F(2), a, F(1), b, F(-1), F(0)],
             [F(-1), F(0), c, a, F(-1), b, F(1)],
             [b, F(-1), F(0), c, a, F(1), F(-2)],
             [F(0), c, F(2), F(-2), F(0), a, b],
             [F(1), F(-1), b, F(0), c, F(2), a]]
        S = sym7(M)
        for i in range(7):
            ok(S[i][i] == Q7(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q7(M, x) - Q7(M, e[i]) - Q7(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q7(M, x) == Q7(S, x))
    # named antisymmetric witness: above-diagonal entries 1..21 pattern
    A = [[F(0)] * 7 for _ in range(7)]
    nxt = 1
    for (i, j) in pairs:
        A[i][j] = F(nxt); A[j][i] = F(-nxt); nxt += 1
    ok(nxt - 1 == 21)
    ok(any(A[i][j] != 0 for i in range(7) for j in range(7)))
    for x in xs:
        ok(Q7(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * 7 for _ in range(7)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q7(B, x) == 0)
    ok(len(basis) == 21)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(7)]
             for i in range(7)]
        for x in xs[:8]:
            ok(Q7(M, x) == 0)

def line_inc(ws):
    p = F(1)
    for w in ws:
        p *= (1 + w)
    return p - 1

def _prod(c):
    p = F(1)
    for v in c:
        p *= v
    return p

def elem_syms(ws):
    return [sum(_prod(c) for c in itertools.combinations(ws, k))
            for k in range(1, len(ws) + 1)]

def main_insertion7():
    ok(line_inc([F(1)] * 7) == 127)                   # seven same-line: 127, not additive 7
    for ws in itertools.product((F(0), F(1), F(-1), F(2)), repeat=7):
        ok(line_inc(list(ws)) == sum(elem_syms(list(ws))))
    for ws in itertools.product(SMALL, repeat=4):
        w7 = list(ws) + [F(1), F(-1), F(1, 2)]
        ok(line_inc(w7) == sum(elem_syms(w7)))
    ws = [F(-3), F(-3), F(3), F(3), F(1), F(1), F(-2)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-21), F(-2), F(135), F(36), F(-243), F(-162)])
    ok(line_inc(ws) == F(-257))                       # yet the increment is -257
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_six_pairs():
    reps = [(F(5), F(0), F(0), F(0), F(0), F(0)), (F(3), F(4), F(0), F(0), F(0), F(0)),
            (F(1), F(2), F(2), F(4), F(0), F(0)),
            (F(0), F(0), F(3), F(0), F(4), F(0)),
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2), F(0), F(0)),
            (F(-5), F(0), F(0), F(0), F(0), F(0))]
    for r in reps:
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 4)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[4] if v != 0]) == 4)

def main_four_scheme_directions():
    L = (F(1), F(2), F(3), F(4))
    M = (F(1), F(0), F(1), F(0))
    N = (F(1), F(1), F(0), F(0))
    P = (F(0), F(1), F(1), F(0))
    T = (F(5), F(1), F(4), F(2))
    c1 = (F(1), F(-2), F(1), F(0))
    c2 = (F(2), F(1), F(0), F(-1))
    ok(sum(c1[i] * L[i] for i in range(4)) == 0)
    ok(sum(c2[i] * L[i] for i in range(4)) == 0)
    ok(sum(c1[i] * T[i] for i in range(4)) == 7)
    ok(sum(c2[i] * T[i] for i in range(4)) == 9)
    ok(sum(c1[i] * M[i] for i in range(4)) == 2)
    ok(sum(c2[i] * M[i] for i in range(4)) == 2)
    ok(sum(c1[i] * N[i] for i in range(4)) == -1)
    ok(sum(c2[i] * N[i] for i in range(4)) == 3)
    ok(sum(c1[i] * P[i] for i in range(4)) == -1)
    ok(sum(c2[i] * P[i] for i in range(4)) == 1)
    # L, M, N, P independent: P is not in the span of L, M, N -- solving
    # aL + bM + cN = P on coordinates 2,3,4 forces a=0, b=1, c=1, which
    # fails coordinate 1 (0*1 + 1 + 1 = 2 != 0).
    a = P[3] / L[3]
    ok(a == 0)
    b = P[2] - 3 * a
    c = P[1] - 2 * a
    ok((b, c) == (F(1), F(1)))
    ok(a * L[0] + b * M[0] + c * N[0] != P[0])
    for s1 in GRID:
        shifted = tuple(T[i] + s1 * L[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7)   # L-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9)
    for s2 in GRID:
        shifted = tuple(T[i] + s2 * M[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7 + 2 * s2)  # not M-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9 + 2 * s2)
    for s3 in GRID:
        shifted = tuple(T[i] + s3 * N[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7 - s3)      # not N-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9 + 3 * s3)
    for s4 in GRID:
        shifted = tuple(T[i] + s4 * P[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7 - s4)      # not P-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9 + s4)
    # joint invariance needs orthogonality to all four directions, on a grid
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=4):
        v0 = sum(c[i] * T[i] for i in range(4))
        for D in (L, M, N, P):
            dD = sum(c[i] * D[i] for i in range(4))
            vD = sum(c[i] * (T[i] + D[i]) for i in range(4))
            ok((vD == v0) == (dD == 0))

def main_six_channels():
    decomps = [(F(0), F(9), F(3), F(0), F(0), F(0)), (F(9), F(9), F(0), F(0), F(0), F(0)),
               (F(25), F(8), F(1), F(0), F(0), F(0)), (F(40), F(7), F(1), F(0), F(0), F(0)),
               (F(65), F(5), F(0), F(0), F(0), F(0)), (F(49), F(6), F(2), F(1), F(0), F(0)),
               (F(14), F(8), F(3), F(1), F(1), F(1))]
    for (V, u1, u2, u3, u4, u5) in decomps:
        ok(V + u1 * u1 + u2 * u2 + u3 * u3 + u4 * u4 + u5 * u5 == 90)
    ok(len(set(decomps)) == 7)
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (V + u1 * u1 + u2 * u2 + u3 * u3 + u4 * u4 + u5 * u5)
                for (V, u1, u2, u3, u4, u5) in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-7-full-open",
    "D2_cubic_pair": "six-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-seven-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "invariance-separated-by-fourth-scheme-direction-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_7": True,
    "antisymmetric_kernel_in_dimension_7_has_dimension_21": True,
    "seven_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_seven_insertions_does_not_imply_vanishing_increment": True,
    "six_pair_total_25_has_integer_and_rational_decompositions": True,
    "invariance_under_three_scheme_directions_does_not_imply_invariance_under_a_fourth": True,
    "six_channel_total_90_has_seven_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop8-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "eighth-pass-substeps-extended"

def honest_records():
    base = {"format": "wst-two-loop8-v1", "status": "eighth-pass-substeps-extended",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation7()
    main_insertion7()
    main_six_pairs()
    main_four_scheme_directions()
    main_six_channels()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "coefficient-derived"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    for fact in FACTS:
        r = copy.deepcopy(recs[0]); r["facts"][fact] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop8-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_EIGHTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_eighth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.28 "
                 f"eighth pass over D1-D4: D1 polarisation extended to dimension 7 "
                 f"(twenty-eight probes, antisymmetric kernel of dimension 21); D3 composition "
                 f"law extended to seven insertions (increment 127 at all-ones; at "
                 f"(-3,-3,3,3,1,1,-2) the additive part is 0 yet the increment is -257); D2 "
                 f"separated further at six pairs (total 25 with integer and rational "
                 f"decompositions); D4 separated further by a fourth scheme direction "
                 f"(P=(0,1,1,0), independent of L, M, N; c1 shifts by -sigma4, c2 by +sigma4); "
                 f"D1/D2 separated further jointly at six channels (seven decompositions of 90 "
                 f"give the identical function 90 g^2). No full D-step is closed and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
