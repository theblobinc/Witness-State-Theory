"""Seventh pass over the two-loop steps D1-D4 (Tier T9.6).

Section 11.6.22 extended D1's polarisation substep to dimension 5,
extended D3's composition law to five insertions, separated D4 by a
second scheme direction, and separated D2 (four pairs) and D1/D2
jointly (four channels).  This suite (Section 11.6.25) works those
forms a seventh time:

  * D1 polarisation EXTENDED to dimension 6: polarisation recovers
    sym(M) for 6x6 M from the twenty-one probes Q(e_i), Q(e_i+e_j);
    the kernel is exactly the antisymmetric part, now a
    15-dimensional space (fifteen basis antisymmetric matrices).
  * D3's composition law EXTENDED to six insertions on one line:
    prod(1+w_i) - 1 = e1+...+e6; at all-ones the increment is 63,
    not the additive 6.  Separating counterpoint, stronger than the
    sixth pass: at (-3,-3,-3,3,3,3) the additive part e1 is exactly
    0 (as are e3 and e5) yet the increment is -513.
  * D2 separated further at five pairs: the total 25 has the
    decompositions (5,0,0,0,0), (3,4,0,0,0), (1,2,2,4,0),
    (0,3,0,4,0) and the rational (7/2,7/2,1/2,1/2,0) -- a five-pair
    total determines neither the number of nonzero pairs, nor their
    magnitudes, nor their rationality type.
  * D4 separated further by a THIRD scheme direction: at
    L = (1,2,3,4) the combinations c1 = (1,-2,1,0) (value 7) and
    c2 = (2,1,0,-1) (value 9) are L-invariant; under the second
    direction M = (1,0,1,0) both shift by 2*sigma2, and under the
    third independent direction N = (1,1,0,0) they shift by
    -sigma3 and +3*sigma3 respectively.  Invariance is relative to
    the whole scheme group present, direction by direction.
  * D1/D2 separated further at five channels: the total
    S = V + u1^2 + u2^2 + u3^2 + u4^2 = 65 has seven distinct
    decompositions, all giving the identical function T(g) = 65 g^2.

Record format "wst-two-loop7-v1": accepted only with status
"seventh-pass-substeps-extended", the step registry exactly as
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

def sym6(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(6)] for i in range(6)]

def Q6(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(6) for j in range(6))

def main_polarisation6():
    e = [tuple(F(1) if k == i else F(0) for k in range(6)) for i in range(6)]
    pairs = [(i, j) for i in range(6) for j in range(i + 1, 6)]
    ok(len(pairs) == 15)  # probes: 6 + 15 = 21; antisymmetric dimension 15
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(6)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=6)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        M = [[a, b, c, F(1), F(0), F(2)],
             [F(1), a, F(-1), b, c, F(0)],
             [c, F(2), a, F(1), b, F(-1)],
             [F(-1), F(0), c, a, F(-1), b],
             [b, F(-1), F(0), c, a, F(1)],
             [F(0), c, F(2), F(-2), F(0), a]]
        S = sym6(M)
        for i in range(6):
            ok(S[i][i] == Q6(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q6(M, x) - Q6(M, e[i]) - Q6(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q6(M, x) == Q6(S, x))
    # named antisymmetric witness: above-diagonal entries 1..15 pattern
    A = [[F(0)] * 6 for _ in range(6)]
    nxt = 1
    for (i, j) in pairs:
        A[i][j] = F(nxt); A[j][i] = F(-nxt); nxt += 1
    ok(nxt - 1 == 15)
    ok(any(A[i][j] != 0 for i in range(6) for j in range(6)))
    for x in xs:
        ok(Q6(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * 6 for _ in range(6)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q6(B, x) == 0)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(6)]
             for i in range(6)]
        for x in xs[:8]:
            ok(Q6(M, x) == 0)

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

def main_insertion6():
    ok(line_inc([F(1)] * 6) == 63)                    # six same-line: 63, not additive 6
    for ws in itertools.product(SMALL, repeat=6):
        ok(line_inc(list(ws)) == sum(elem_syms(list(ws))))
    ws = [F(-3), F(-3), F(-3), F(3), F(3), F(3)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-27), F(0), F(243), F(0), F(-729)])
    ok(line_inc(ws) == F(-513))                       # yet the increment is -513
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_five_pairs():
    reps = [(F(5), F(0), F(0), F(0), F(0)), (F(3), F(4), F(0), F(0), F(0)),
            (F(1), F(2), F(2), F(4), F(0)),
            (F(0), F(3), F(0), F(4), F(0)),
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2), F(0)),
            (F(-5), F(0), F(0), F(0), F(0))]
    for r in reps:
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 4)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[4] if v != 0]) == 4)

def main_three_scheme_directions():
    L = (F(1), F(2), F(3), F(4))
    M = (F(1), F(0), F(1), F(0))
    N = (F(1), F(1), F(0), F(0))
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
    # L, M, N independent: the 3x3 minor on the first three coordinates
    ok(L[0] * (M[1] * N[2] - M[2] * N[1]) - L[1] * (M[0] * N[2] - M[2] * N[0])
       + L[2] * (M[0] * N[1] - M[1] * N[0]) != 0)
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
    # joint invariance needs orthogonality to all three directions, on a grid
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=4):
        v0 = sum(c[i] * T[i] for i in range(4))
        for D in (L, M, N):
            dD = sum(c[i] * D[i] for i in range(4))
            vD = sum(c[i] * (T[i] + D[i]) for i in range(4))
            ok((vD == v0) == (dD == 0))

def main_five_channels():
    decomps = [(F(65), F(0), F(0), F(0), F(0)), (F(64), F(1), F(0), F(0), F(0)),
               (F(49), F(4), F(0), F(0), F(0)), (F(25), F(6), F(2), F(0), F(0)),
               (F(0), F(8), F(1), F(0), F(0)), (F(40), F(3), F(4), F(0), F(0)),
               (F(16), F(7), F(0), F(0), F(0))]
    for (V, u1, u2, u3, u4) in decomps:
        ok(V + u1 * u1 + u2 * u2 + u3 * u3 + u4 * u4 == 65)
    ok(len(set(decomps)) == 7)
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (V + u1 * u1 + u2 * u2 + u3 * u3 + u4 * u4)
                for (V, u1, u2, u3, u4) in decomps]
        ok(all(v == vals[0] == 65 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-6-full-open",
    "D2_cubic_pair": "five-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-six-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "invariance-separated-by-third-scheme-direction-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_6": True,
    "antisymmetric_kernel_in_dimension_6_has_dimension_15": True,
    "six_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_six_insertions_does_not_imply_vanishing_increment": True,
    "five_pair_total_25_has_integer_and_rational_decompositions": True,
    "invariance_under_two_scheme_directions_does_not_imply_invariance_under_a_third": True,
    "five_channel_total_65_has_seven_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop7-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "seventh-pass-substeps-extended"

def honest_records():
    base = {"format": "wst-two-loop7-v1", "status": "seventh-pass-substeps-extended",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation6()
    main_insertion6()
    main_five_pairs()
    main_three_scheme_directions()
    main_five_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop7-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_SEVENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_seventh_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.25 "
                 f"seventh pass over D1-D4: D1 polarisation extended to dimension 6 "
                 f"(twenty-one probes, antisymmetric kernel of dimension 15); D3 composition "
                 f"law extended to six insertions (increment 63 at all-ones; at "
                 f"(-3,-3,-3,3,3,3) the additive part is 0 yet the increment is -513); D2 "
                 f"separated further at five pairs (total 25 with integer and rational "
                 f"decompositions); D4 separated further by a third scheme direction "
                 f"(c1=(1,-2,1,0) and c2=(2,1,0,-1) are L-invariant at L=(1,2,3,4) with "
                 f"values 7 and 9, shift by 2*sigma2 under M=(1,0,1,0), and by -sigma3 "
                 f"and +3*sigma3 under N=(1,1,0,0)); D1/D2 separated further at five "
                 f"channels (seven decompositions of 65 with identical function 65 g^2). "
                 f"No two-loop coefficient is derived; every full D-step remains open.\n")

if __name__ == "__main__":
    main()
