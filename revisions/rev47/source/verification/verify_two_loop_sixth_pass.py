"""Sixth pass over the two-loop steps D1-D4 (Tier T8.6).

Section 11.6.19 extended D1's polarisation substep to dimension 4,
extended D3's composition law to four insertions, closed D4's
scheme-invariant combinations for a single scheme direction, and
separated D2 (three pairs) and D1/D2 jointly (three channels).  This
suite (Section 11.6.22) works those forms a sixth time:

  * D1 polarisation EXTENDED to dimension 5: polarisation recovers
    sym(M) for 5x5 M from the fifteen probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 10-dimensional
    space (ten basis antisymmetric matrices, each with Q == 0).
  * D3's composition law EXTENDED to five insertions on one line:
    prod(1+w_i) - 1 = e1+e2+e3+e4+e5; at all-ones the increment is
    31, not the additive 5.  Separating counterpoint, stronger than
    the fifth pass: at (1,1,2,-2,-2) the additive part e1 is exactly
    0 yet the increment is 11 -- a vanishing additive part at five
    insertions does not mean a vanishing same-line increment.
  * D2 separated further at four pairs: the total 25 has the
    decompositions (5,0,0,0), (3,4,0,0), (1,2,2,4) and the rational
    (7/2,7/2,1/2,1/2) -- a four-pair total determines neither the
    number of nonzero pairs (1, 2, 4 or 4), nor their magnitudes,
    nor their rationality type.
  * D4 separated further by a SECOND scheme direction: invariance
    under one scheme direction does not imply invariance under an
    independent one.  At L = (1,2,3,4) the combinations
    c1 = (1,-2,1,0) (value 7) and c2 = (2,1,0,-1) (value 9) are both
    L-invariant, but under the independent direction M = (1,0,1,0)
    both shift by 2*sigma2 (c.M = 2 for both).  The invariant
    content therefore depends on the scheme group: it is the joint
    orthogonal complement of all scheme directions, not of one.
  * D1/D2 separated further at four channels: the total
    S = V + u1^2 + u2^2 + u3^2 = 50 has seven distinct
    decompositions, all giving the identical function T(g) = 50 g^2.

Record format "wst-two-loop6-v1": accepted only with status
"sixth-pass-substeps-extended", the step registry exactly as below,
and the factual booleans exactly True.  No two-loop coefficient is
derived; every full D-step remains open.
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

def sym5(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(5)] for i in range(5)]

def Q5(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(5) for j in range(5))

def main_polarisation5():
    e = [tuple(F(1) if k == i else F(0) for k in range(5)) for i in range(5)]
    pairs = [(i, j) for i in range(5) for j in range(i + 1, 5)]
    ok(len(pairs) == 10)  # probes: 5 + 10 = 15; antisymmetric dimension 10
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(5)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=5)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        M = [[a, b, c, F(1), F(0)],
             [F(1), a, F(-1), b, c],
             [c, F(2), a, F(1), b],
             [F(-1), F(0), c, a, F(-1)],
             [b, F(-1), F(0), c, a]]
        S = sym5(M)
        for i in range(5):
            ok(S[i][i] == Q5(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q5(M, x) - Q5(M, e[i]) - Q5(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q5(M, x) == Q5(S, x))
    # named antisymmetric witness: above-diagonal entries 1..10 pattern
    A = [[F(0)] * 5 for _ in range(5)]
    nxt = 1
    for (i, j) in pairs:
        A[i][j] = F(nxt); A[j][i] = F(-nxt); nxt += 1
    ok(any(A[i][j] != 0 for i in range(5) for j in range(5)))
    for x in xs:
        ok(Q5(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * 5 for _ in range(5)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q5(B, x) == 0)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(5)]
             for i in range(5)]
        for x in xs[:8]:
            ok(Q5(M, x) == 0)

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

def main_insertion5():
    ok(line_inc([F(1)] * 5) == 31)                    # five same-line: 31, not additive 5
    for ws in itertools.product(SMALL, repeat=5):
        ok(line_inc(list(ws)) == sum(elem_syms(list(ws))))
    ws = [F(1), F(1), F(2), F(-2), F(-2)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-7), F(-2), F(12), F(8)])
    ok(line_inc(ws) == F(11))                         # yet the increment is 11
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_four_pairs():
    reps = [(F(5), F(0), F(0), F(0)), (F(3), F(4), F(0), F(0)),
            (F(1), F(2), F(2), F(4)),
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)),
            (F(-5), F(0), F(0), F(0)), (F(2), F(1), F(2), F(4))]
    for r in reps:
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 4)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[3]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[3] if v != 0]) == 4)

def main_two_scheme_directions():
    L = (F(1), F(2), F(3), F(4))
    M = (F(1), F(0), F(1), F(0))
    T = (F(5), F(1), F(4), F(2))
    c1 = (F(1), F(-2), F(1), F(0))
    c2 = (F(2), F(1), F(0), F(-1))
    ok(sum(c1[i] * L[i] for i in range(4)) == 0)
    ok(sum(c2[i] * L[i] for i in range(4)) == 0)
    ok(c1[0] * c2[1] - c1[1] * c2[0] != 0)            # c1, c2 independent
    ok(sum(c1[i] * T[i] for i in range(4)) == 7)
    ok(sum(c2[i] * T[i] for i in range(4)) == 9)
    ok(sum(c1[i] * M[i] for i in range(4)) == 2)
    ok(sum(c2[i] * M[i] for i in range(4)) == 2)
    for s1 in GRID:
        shifted = tuple(T[i] + s1 * L[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7)   # L-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9)
    for s2 in GRID:
        shifted = tuple(T[i] + s2 * M[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7 + 2 * s2)  # not M-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9 + 2 * s2)
    # joint invariance needs orthogonality to both directions, on a grid
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=4):
        dL = sum(c[i] * L[i] for i in range(4))
        dM = sum(c[i] * M[i] for i in range(4))
        v0 = sum(c[i] * T[i] for i in range(4))
        vL = sum(c[i] * (T[i] + L[i]) for i in range(4))
        vM = sum(c[i] * (T[i] + M[i]) for i in range(4))
        ok((vL == v0) == (dL == 0))
        ok((vM == v0) == (dM == 0))

def main_four_channels():
    decomps = [(F(50), F(0), F(0), F(0)), (F(0), F(5), F(5), F(0)),
               (F(0), F(3), F(4), F(5)), (F(2), F(4), F(4), F(4)),
               (F(18), F(4), F(4), F(0)), (F(41), F(3), F(0), F(0)),
               (F(25), F(3), F(4), F(0))]
    for (V, u1, u2, u3) in decomps:
        ok(V + u1 * u1 + u2 * u2 + u3 * u3 == 50)
    ok(len(set(decomps)) == 7)
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (V + u1 * u1 + u2 * u2 + u3 * u3)
                for (V, u1, u2, u3) in decomps]
        ok(all(v == vals[0] == 50 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-5-full-open",
    "D2_cubic_pair": "four-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-five-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "single-direction-invariance-separated-by-second-direction-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_5": True,
    "antisymmetric_kernel_in_dimension_5_has_dimension_10": True,
    "five_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_five_insertions_does_not_imply_vanishing_increment": True,
    "four_pair_total_25_has_integer_and_rational_decompositions": True,
    "invariance_under_one_scheme_direction_does_not_imply_invariance_under_an_independent_one": True,
    "four_channel_total_50_has_seven_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop6-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "sixth-pass-substeps-extended"

def honest_records():
    base = {"format": "wst-two-loop6-v1", "status": "sixth-pass-substeps-extended",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation5()
    main_insertion5()
    main_four_pairs()
    main_two_scheme_directions()
    main_four_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop6-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_SIXTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_sixth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.22 "
                 f"sixth pass over D1-D4: D1 polarisation extended to dimension 5 "
                 f"(fifteen probes, antisymmetric kernel of dimension 10); D3 composition "
                 f"law extended to five insertions (increment 31 at all-ones; at "
                 f"(1,1,2,-2,-2) the additive part is 0 yet the increment is 11); D2 "
                 f"separated further at four pairs (total 25 = (5,0,0,0) = (3,4,0,0) = "
                 f"(1,2,2,4) = (7/2,7/2,1/2,1/2) in squares); D4 separated further by a "
                 f"second scheme direction (c1=(1,-2,1,0) and c2=(2,1,0,-1) are "
                 f"L-invariant at L=(1,2,3,4) with values 7 and 9, but both shift by "
                 f"2*sigma2 under M=(1,0,1,0)); D1/D2 separated further at four channels "
                 f"(seven decompositions of 50 with identical function 50 g^2). No "
                 f"two-loop coefficient is derived; every full D-step remains open.\n")

if __name__ == "__main__":
    main()
