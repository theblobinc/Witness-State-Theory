"""Nineteenth pass over the two-loop steps D1-D4 (Tier T21.6).

Section 11.6.58 extended D1's polarisation substep to dimension 17,
extended D3's composition law to seventeen insertions, separated D2 at
sixteen pairs (full support integral again), separated D1/D2 jointly
at sixteen channels, and extended D4's joint orthogonal complement
to dimension 13 (nine-dimensional).  This suite (Section 11.6.61)
works those forms a nineteenth time:

  * D1 polarisation EXTENDED to dimension 18: polarisation recovers
    sym(M) for 18x18 M from the 171 probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 153-dimensional
    space (one hundred fifty-three basis antisymmetric matrices).
  * D3's composition law EXTENDED to eighteen insertions on one
    line: prod(1+w_i) - 1 = e1+...+e18; at all-ones the increment is
    262143, not the additive 18.  Separating counterpoint: at
    (-3,-2,-3,2,1,-3,2,-3,-2,3,3,2,-3,2,2,1,-3,4) the additive part
    e1 is exactly 0 yet the increment is 4976639, every insertion
    nonzero.
  * D2 separated further at seventeen pairs: the total 25 has
    decompositions of support 1, 2, 4, 11, 12 (rational), 13, 14,
    15 (rational), 16 and 17.  Full support at seventeen pairs is
    INTEGRAL with the unique seventeen-nonzero integer pattern
    (1x16,3) (excess 8 = 8 over the all-ones baseline); support
    sixteen stays integral with its unique pattern (1x13,2,2,2)
    (excess 9 = 3+3+3); support fifteen stays rational-only (excess
    10 not a sum of the increments 3, 8, 15); support fourteen stays
    integral with its unique pattern (1x12,2,3) (excess 11 = 3+8);
    support thirteen stays integral with its unique pattern
    (1x9,2,2,2,2) (excess 12 = 3+3+3+3); support exactly twelve
    remains rational-only (excess 13); the eleven-nonzero integer
    pattern (1x8,2,2,3) remains unique.
  * D4's complement EXTENDED to dimension 14: the four independent
    directions A=(1,0,0,0,0,0,0,0,0,0,0,0,0,1),
    B=(0,1,0,0,0,0,0,0,0,0,0,0,0,1), C=(0,0,1,0,0,0,0,0,0,0,0,0,0,1),
    D=(0,0,0,1,0,0,0,0,0,0,0,0,0,1) in a fourteen-coefficient space
    have the ten-dimensional joint orthogonal complement spanned by
    c1*=(1,1,1,1,0,0,0,0,0,0,0,0,0,-1), c2*=e5, c3*=e6, c4*=e7,
    c5*=e8, c6*=e9, c7*=e10, c8*=e11, c9*=e12, c10*=e13.  A fifth
    direction E=(0,0,0,0,1,0,0,0,0,0,0,0,0,0) kills c2* (c2*.E = 1)
    but none of the others: each added independent direction cuts
    the complement by one.
  * D1/D2 separated further at seventeen channels: the total
    S = V + u1^2 + ... + u16^2 = 90 has nineteen distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop19-v1": accepted only with status
"nineteenth-pass-substeps-extended-d4-complement-dimension-14", the
step registry exactly as below, and the factual booleans exactly
True.  No two-loop coefficient is derived; every full D-step remains
open.
"""
from fractions import Fraction as F
import copy, itertools

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

SMALL = [F(0), F(1), F(2), F(-1), F(1, 2)]
N = 18

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation18():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 153)  # probes: 18 + 153 = 171; antisymmetric dimension 153
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    pool0 = [F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2), F(-2), F(3), F(0), F(1), F(-1), F(2), F(1), F(-1)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c] + pool0[3:]
        M = [[pool[(i * 3 + j * 5) % 18] for j in range(N)] for i in range(N)]
        S = sym(M)
        for i in range(N):
            ok(S[i][i] == Q(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q(M, x) - Q(M, e[i]) - Q(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q(M, x) == Q(S, x))
    A = [[F(0)] * N for _ in range(N)]
    nxt = 1
    for (i, j) in pairs:
        A[i][j] = F(nxt); A[j][i] = F(-nxt); nxt += 1
    ok(nxt - 1 == 153)
    ok(any(A[i][j] != 0 for i in range(N) for j in range(N)))
    for x in xs[:1024]:
        ok(Q(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * N for _ in range(N)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs[:32]:
            ok(Q(B, x) == 0)
    ok(len(basis) == 153)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(N)]
             for i in range(N)]
        for x in xs[:8]:
            ok(Q(M, x) == 0)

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

def elem_syms_poly(ws):
    coeff = [F(1)]
    for w in ws:
        coeff = coeff + [F(0)]
        for k in range(len(coeff) - 1, 0, -1):
            coeff[k] += w * coeff[k - 1]
    return coeff[1:]

def main_insertion18():
    ok(line_inc([F(1)] * 18) == 262143)               # eighteen same-line: 262143, not additive 18
    for w10 in itertools.product((0, 1, -1), repeat=10):
        sm = sum(w10)
        ws = list(w10) + [(sm % 3) - 1, ((sm + 1) % 3) - 1, ((sm + 2) % 3) - 1,
                          (sm % 2) * 2 - 1, ((sm + 1) % 2) * 2 - 1, (sm % 3) - 1,
                          ((sm + 2) % 2) * 2 - 1, ((sm + 1) % 3) - 1]
        ok(len(ws) == 18)
        coeff = [1]
        for w in ws:
            coeff = coeff + [0]
            for k in range(len(coeff) - 1, 0, -1):
                coeff[k] += w * coeff[k - 1]
        pr = 1
        for w in ws:
            pr *= (1 + w)
        ok(pr - 1 == sum(coeff[1:]))
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=6):
        ws = list(ws)
        ok(elem_syms_poly(ws) == elem_syms(ws))
    for ws in itertools.product(SMALL, repeat=3):
        w18 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1), F(2), F(-2), F(3), F(1), F(-1), F(2)]
        ok(len(w18) == 18)
        ok(line_inc(w18) == sum(elem_syms(w18)))
        ok(elem_syms_poly(w18) == elem_syms(w18))
    ws = [F(-3), F(-2), F(-3), F(2), F(1), F(-3), F(2), F(-3), F(-2), F(3), F(3), F(2), F(-3), F(2), F(2), F(1), F(-3), F(4)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-59), F(-6), F(1486), F(384), F(-20926), F(-9540), F(180149), F(123144), F(-965431), F(-906054), F(3089628), F(3832488), F(-5068656), F(-8670240), F(1912896), F(8118144), F(3359232)])
    ok(line_inc(ws) == F(4976639))                    # yet the increment is 4976639
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])


def main_seventeen_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 16,
            (F(3), F(4)) + (z,) * 15,
            (F(1), F(2), F(2), F(4)) + (z,) * 13,
            (z, z, F(3), z, F(4)) + (z,) * 12,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 13,
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,) * 6,
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)) + (z,) * 5,
            (F(1),) * 9 + (F(2),) * 4 + (z,) * 4,
            (F(1),) * 12 + (F(2), F(3)) + (z,) * 3,
            (F(3, 5), F(4, 5)) + (F(1),) * 11 + (F(2), F(3)) + (z,) * 2,
            (F(1),) * 13 + (F(2), F(2), F(2)) + (z,),
            (F(1),) * 16 + (F(3),),
            (F(-5),) + (z,) * 16]
    for r in reps:
        ok(len(r) == 17)
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 6)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[5] if v != 0]) == 11)   # eleven nonzero, integer
    ok(len([v for v in reps[6] if v != 0]) == 12)   # twelve nonzero, rational only
    ok(len([v for v in reps[7] if v != 0]) == 13)   # thirteen nonzero, integer
    ok(len([v for v in reps[8] if v != 0]) == 14)   # fourteen nonzero, integer
    ok(len([v for v in reps[9] if v != 0]) == 15)   # fifteen nonzero, rational only
    ok(len([v for v in reps[10] if v != 0]) == 16)  # sixteen nonzero, integer
    ok(len([v for v in reps[11] if v != 0]) == 17)  # seventeen nonzero, integer
    ok(all(v.denominator == 1 for v in reps[10]))
    ok(all(v.denominator == 1 for v in reps[11]))
    ok(any(v.denominator != 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[9]))
    pats17 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 17)
              if sum(v * v for v in combo) == 25]
    ok(pats17 == [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 3)])
    pats16 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 16)
              if sum(v * v for v in combo) == 25]
    ok(pats16 == [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2)])
    pats15 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 15)
              if sum(v * v for v in combo) == 25]
    ok(pats15 == [])
    pats14 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 14)
              if sum(v * v for v in combo) == 25]
    ok(pats14 == [(1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 3)])
    pats13 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 13)
              if sum(v * v for v in combo) == 25]
    ok(pats13 == [(1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2)])
    pats12 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 12)
              if sum(v * v for v in combo) == 25]
    ok(pats12 == [])
    pats11 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 11)
              if sum(v * v for v in combo) == 25]
    ok(pats11 == [(1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3)])
    incs = {v * v - 1 for v in (2, 3, 4)}
    ok(incs == {3, 8, 15})
    reachable = {0}
    for _ in range(17):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 13}
    ok(8 in reachable)     # excess at support seventeen: 25-17 = 8 = 8
    ok(9 in reachable)     # excess at support sixteen: 25-16 = 9 = 3+3+3
    ok(10 not in reachable)
    ok(11 in reachable)
    ok(12 in reachable)
    ok(13 not in reachable)


def main_scheme_complement14():
    A = (1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    B = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    C = (0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    D = (0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    E = (0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0)
    basis = [(1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1)]
    for pos in range(4, 13):
        v = [0] * 14; v[pos] = 1; basis.append(tuple(v))
    ok(len(basis) == 10)
    c1, c2, c3, c4, c5, c6, c7, c8, c9, c10 = basis
    T = (5, 1, 4, 2, 3, 6, 7, 8, 9, 10, 11, 12, 13, 11)
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (1 if i == j else 0))
    for cs in basis:
        ok(cs != (0,) * 14)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(14)) == 0)
    vals = (1, 3, 6, 7, 8, 9, 10, 11, 12, 13)
    for cs, v in zip(basis, vals):
        ok(sum(cs[i] * T[i] for i in range(14)) == v)
    for cs in basis:
        v0 = sum(cs[i] * T[i] for i in range(14))
        for X in dirs:
            for sv in (-2, -1, 0, 1, 2):
                shifted = tuple(T[i] + sv * X[i] for i in range(14))
                ok(sum(cs[i] * shifted[i] for i in range(14)) == v0)
    # the complement is exactly span(c1..c10): one exhaustive pass
    # over the ternary grid (integer arithmetic; orthogonality to
    # A, B, C, D is the four scalar conditions c_i + c_13 = 0,
    # i = 0..3) for the orthogonality characterisation, with
    # per-direction invariance checked on a deterministic subgrid
    for idx, c in enumerate(itertools.product((-1, 0, 1), repeat=14)):
        orth = (c[0] + c[13] == 0 and c[1] + c[13] == 0
                and c[2] + c[13] == 0 and c[3] + c[13] == 0)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[13])
        ok(orth == insp)
        if idx % 37 == 0:
            ok(orth == all(sum(c[i] * X[i] for i in range(14)) == 0 for X in dirs))
            v0 = sum(c[i] * T[i] for i in range(14))
            for X in (A, B, C, D, E):
                dX = sum(c[i] * X[i] for i in range(14))
                vX = sum(c[i] * (T[i] + X[i]) for i in range(14))
                ok((vX == v0) == (dX == 0))
    for tt in (-2, -1, 0, 1, 2):
        for free in itertools.product((-1, 0, 2), repeat=9):
            c = (tt, tt, tt, tt) + free + (-tt,)
            ok(all(sum(c[i] * X[i] for i in range(14)) == 0 for X in dirs))
            for j in range(4):
                c2v = list(c); c2v[j] += 1
                ok(not all(sum(c2v[i] * X[i] for i in range(14)) == 0 for X in dirs))
    ok(sum(c1[i] * E[i] for i in range(14)) == 0)
    ok(sum(c2[i] * E[i] for i in range(14)) == 1)
    for cs in (c3, c4, c5, c6, c7, c8, c9, c10):
        ok(sum(cs[i] * E[i] for i in range(14)) == 0)
    for idx, cs in enumerate(basis):
        for sv in (-2, -1, 0, 1, 2):
            shifted = tuple(T[i] + sv * E[i] for i in range(14))
            expect = vals[idx] + (sv if idx == 1 else 0)
            ok(sum(cs[i] * shifted[i] for i in range(14)) == expect)


def main_seventeen_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 14,
               (F(9), F(9)) + (z,) * 15,
               (F(25), F(8), F(1)) + (z,) * 14,
               (F(40), F(7), F(1)) + (z,) * 14,
               (F(65), F(5)) + (z,) * 15,
               (F(49), F(6), F(2), F(1)) + (z,) * 13,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 11,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 11,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 10,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 9,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 8,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,) * 7,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1)) + (z,) * 6,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, z, F(1)) + (z,) * 3,
               (F(4), F(9), F(1), F(1), F(1), F(1)) + (z,) * 10 + (F(1),),
               (F(5), F(9), F(1), F(1), F(1)) + (z,) * 11 + (F(1),),
               (F(3), F(9), F(1), F(1), F(1), F(1)) + (z,) * 9 + (F(1), F(1))]
    for d in decomps:
        ok(len(d) == 17)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 19)
    ok(any(d[16] != 0 for d in decomps))               # a decomposition using u16
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))


STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-18-full-open",
    "D2_cubic_pair": "seventeen-pair-total-separated-full-support-integral-unique-pattern-1x16-3-supports-15-and-12-rational-only-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-eighteen-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-ten-dimensional-in-dimension-14-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_18": True,
    "antisymmetric_kernel_in_dimension_18_has_dimension_153": True,
    "eighteen_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_eighteen_insertions_does_not_imply_vanishing_increment": True,
    "seventeen_pair_total_25_full_support_is_integral_unique_pattern_1x16_3_but_supports_15_and_12_are_rational_only": True,
    "four_scheme_directions_in_dimension_14_have_ten_dimensional_joint_orthogonal_complement": True,
    "seventeen_channel_total_90_has_nineteen_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop19-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "nineteenth-pass-substeps-extended-d4-complement-dimension-14"

def honest_records():
    base = {"format": "wst-two-loop19-v1",
            "status": "nineteenth-pass-substeps-extended-d4-complement-dimension-14",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation18()
    main_insertion18()
    main_seventeen_pairs()
    main_scheme_complement14()
    main_seventeen_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop19-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_NINETEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_nineteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.61 "
                 f"nineteenth pass over D1-D4: D1 polarisation extended to dimension 18 "
                 f"(171 probes, antisymmetric kernel of dimension 153); D3 composition "
                 f"law extended to eighteen insertions (increment 262143 at all-ones; at "
                 f"(-3,-2,-3,2,1,-3,2,-3,-2,3,3,2,-3,2,2,1,-3,4) the additive part is 0 yet the "
                 f"increment is 4976639); D2 separated further at seventeen pairs (total "
                 f"25: full support is INTEGRAL with the unique seventeen-nonzero "
                 f"integer pattern (1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,3), excess 8 = 8; "
                 f"support sixteen stays integral with the unique pattern "
                 f"(1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,2), excess 9 = 3+3+3; "
                 f"support fifteen stays rational-only, zero fifteen-nonzero integer "
                 f"patterns, excess 10 not a sum of 3, 8, 15; support fourteen stays "
                 f"integral with the unique pattern (1,1,1,1,1,1,1,1,1,1,1,1,2,3), "
                 f"excess 11 = 3+8; support thirteen stays integral with its unique "
                 f"pattern (1,1,1,1,1,1,1,1,1,2,2,2,2); support exactly twelve remains "
                 f"rational-only, excess 13); D4's joint orthogonal complement extended "
                 f"to dimension 14 (four independent directions A, B, C, D with "
                 f"ten-dimensional complement spanned by "
                 f"c1*=(1,1,1,1,0,0,0,0,0,0,0,0,0,-1), c2*=e5, c3*=e6, c4*=e7, c5*=e8, "
                 f"c6*=e9, c7*=e10, c8*=e11, c9*=e12 and c10*=e13; a fifth direction "
                 f"E=(0,0,0,0,1,0,0,0,0,0,0,0,0,0) kills c2* but none of the others); "
                 f"D1/D2 separated further jointly at seventeen channels (nineteen "
                 f"decompositions of 90 give the identical function 90 g^2). No full "
                 f"D-step is closed, no physical scheme is named, and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
