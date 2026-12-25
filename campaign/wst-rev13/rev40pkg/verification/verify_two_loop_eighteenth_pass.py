"""Eighteenth pass over the two-loop steps D1-D4 (Tier T20.6).

Section 11.6.55 extended D1's polarisation substep to dimension 16,
extended D3's composition law to sixteen insertions, separated D2 at
fifteen pairs (full support rational-only), separated D1/D2 jointly
at fifteen channels, and extended D4's joint orthogonal complement
to dimension 12 (eight-dimensional).  This suite (Section 11.6.58)
works those forms an eighteenth time:

  * D1 polarisation EXTENDED to dimension 17: polarisation recovers
    sym(M) for 17x17 M from the 153 probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 136-dimensional
    space (one hundred thirty-six basis antisymmetric matrices).
  * D3's composition law EXTENDED to seventeen insertions on one
    line: prod(1+w_i) - 1 = e1+...+e17; at all-ones the increment is
    131071, not the additive 17.  Separating counterpoint: at
    (-3,2,-2,-4,-2,1,1,2,3,1,1,1,2,-3,1,-2,1) the additive part e1
    is exactly 0 yet the increment is 165887, every insertion nonzero.
  * D2 separated further at sixteen pairs: the total 25 has
    decompositions of support 1, 2, 4, 11, 12 (rational), 13, 14,
    15 (rational) and 16.  Full support at sixteen pairs is INTEGRAL
    again: the exhaustive scan finds the unique sixteen-nonzero
    integer pattern (1x13,2,2,2) (excess 9 = 3+3+3 over the all-ones
    baseline); support fifteen stays rational-only (zero
    fifteen-nonzero integer patterns, excess 10 not a sum of the
    increments 3, 8, 15); support fourteen stays integral with its
    unique pattern (1x12,2,3) (excess 11 = 3+8); support thirteen
    stays integral with its unique pattern (1x9,2,2,2,2) (excess
    12 = 3+3+3+3); support exactly twelve remains rational-only
    (excess 13); the eleven-nonzero integer pattern (1x8,2,2,3)
    remains unique.
  * D4's complement EXTENDED to dimension 13: the four independent
    directions A=(1,0,0,0,0,0,0,0,0,0,0,0,1), B=(0,1,0,0,0,0,0,0,0,0,0,0,1),
    C=(0,0,1,0,0,0,0,0,0,0,0,0,1), D=(0,0,0,1,0,0,0,0,0,0,0,0,1) in a
    thirteen-coefficient space have the nine-dimensional joint
    orthogonal complement spanned by c1*=(1,1,1,1,0,0,0,0,0,0,0,0,-1),
    c2*=e5, c3*=e6, c4*=e7, c5*=e8, c6*=e9, c7*=e10, c8*=e11,
    c9*=e12.  A fifth direction E=(0,0,0,0,1,0,0,0,0,0,0,0,0) kills
    c2* (c2*.E = 1) but none of the others: each added independent
    direction cuts the complement by one.
  * D1/D2 separated further at sixteen channels: the total
    S = V + u1^2 + ... + u15^2 = 90 has eighteen distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop18-v1": accepted only with status
"eighteenth-pass-substeps-extended-d4-complement-dimension-13", the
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
N = 17

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation17():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 136)  # probes: 17 + 136 = 153; antisymmetric dimension 136
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    pool0 = [F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2), F(-2), F(3), F(0), F(1), F(-1), F(2), F(1)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c] + pool0[3:]
        M = [[pool[(i * 3 + j * 5) % 17] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 136)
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
    ok(len(basis) == 136)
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

def main_insertion17():
    ok(line_inc([F(1)] * 17) == 131071)               # seventeen same-line: 131071, not additive 17
    for w10 in itertools.product((0, 1, -1), repeat=10):
        sm = sum(w10)
        ws = list(w10) + [(sm % 3) - 1, ((sm + 1) % 3) - 1, ((sm + 2) % 3) - 1,
                          (sm % 2) * 2 - 1, ((sm + 1) % 2) * 2 - 1, (sm % 3) - 1,
                          ((sm + 2) % 2) * 2 - 1]
        ok(len(ws) == 17)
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
        w17 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1), F(2), F(-2), F(3), F(1), F(-1)]
        ok(len(w17) == 17)
        ok(line_inc(w17) == sum(elem_syms(w17)))
        ok(elem_syms_poly(w17) == elem_syms(w17))
    ws = [F(-3), F(2), F(-2), F(-4), F(-2), F(1), F(1), F(2), F(3), F(1), F(1), F(1), F(2), F(-3), F(1), F(-2), F(1)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-37), F(-28), F(534), F(784), F(-3594), F(-8280), F(9261), F(40192), F(12015), F(-81772), F(-102676), F(13584), F(123088), F(111552), F(44352), F(6912)])
    ok(line_inc(ws) == F(165887))                     # yet the increment is 165887
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])


def main_sixteen_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 15,
            (F(3), F(4)) + (z,) * 14,
            (F(1), F(2), F(2), F(4)) + (z,) * 12,
            (z, z, F(3), z, F(4)) + (z,) * 11,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 12,
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,) * 5,
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)) + (z,) * 4,
            (F(1),) * 9 + (F(2),) * 4 + (z,) * 3,
            (F(1),) * 12 + (F(2), F(3)) + (z,) * 2,
            (F(3, 5), F(4, 5)) + (F(1),) * 11 + (F(2), F(3)) + (z,),
            (F(1),) * 13 + (F(2), F(2), F(2)),
            (F(-5),) + (z,) * 15]
    for r in reps:
        ok(len(r) == 16)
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
    ok(all(v.denominator == 1 for v in reps[10]))
    ok(any(v.denominator != 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[9]))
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
    for _ in range(16):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 13}
    ok(9 in reachable)     # excess at support sixteen: 25-16 = 9 = 3+3+3
    ok(10 not in reachable)
    ok(11 in reachable)
    ok(12 in reachable)
    ok(13 not in reachable)


def main_scheme_complement13():
    A = (1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    B = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    C = (0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    D = (0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    E = (0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0)
    basis = [(1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, -1)]
    for pos in range(4, 12):
        v = [0] * 13; v[pos] = 1; basis.append(tuple(v))
    ok(len(basis) == 9)
    c1, c2, c3, c4, c5, c6, c7, c8, c9 = basis
    T = (5, 1, 4, 2, 3, 6, 7, 8, 9, 10, 11, 12, 11)
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (1 if i == j else 0))
    for cs in basis:
        ok(cs != (0,) * 13)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(13)) == 0)
    vals = (1, 3, 6, 7, 8, 9, 10, 11, 12)
    for cs, v in zip(basis, vals):
        ok(sum(cs[i] * T[i] for i in range(13)) == v)
    for cs in basis:
        v0 = sum(cs[i] * T[i] for i in range(13))
        for X in dirs:
            for sv in (-2, -1, 0, 1, 2):
                shifted = tuple(T[i] + sv * X[i] for i in range(13))
                ok(sum(cs[i] * shifted[i] for i in range(13)) == v0)
    # the complement is exactly span(c1..c9): one exhaustive pass
    # over the ternary grid (integer arithmetic) for the
    # orthogonality characterisation, with per-direction invariance
    # checked on a deterministic subgrid
    for idx, c in enumerate(itertools.product((-1, 0, 1), repeat=13)):
        orth = all(sum(c[i] * X[i] for i in range(13)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[12])
        ok(orth == insp)
        if idx % 37 == 0:
            v0 = sum(c[i] * T[i] for i in range(13))
            for X in (A, B, C, D, E):
                dX = sum(c[i] * X[i] for i in range(13))
                vX = sum(c[i] * (T[i] + X[i]) for i in range(13))
                ok((vX == v0) == (dX == 0))
    for t in (-2, -1, 0, 1, 2):
        for free in itertools.product((-1, 0, 2), repeat=8):
            c = (t, t, t, t) + free + (-t,)
            ok(all(sum(c[i] * X[i] for i in range(13)) == 0 for X in dirs))
            for j in range(4):
                c2v = list(c); c2v[j] += 1
                ok(not all(sum(c2v[i] * X[i] for i in range(13)) == 0 for X in dirs))
    ok(sum(c1[i] * E[i] for i in range(13)) == 0)
    ok(sum(c2[i] * E[i] for i in range(13)) == 1)
    for cs in (c3, c4, c5, c6, c7, c8, c9):
        ok(sum(cs[i] * E[i] for i in range(13)) == 0)
    for idx, cs in enumerate(basis):
        for sv in (-2, -1, 0, 1, 2):
            shifted = tuple(T[i] + sv * E[i] for i in range(13))
            expect = vals[idx] + (sv if idx == 1 else 0)
            ok(sum(cs[i] * shifted[i] for i in range(13)) == expect)


def main_sixteen_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 13,
               (F(9), F(9)) + (z,) * 14,
               (F(25), F(8), F(1)) + (z,) * 13,
               (F(40), F(7), F(1)) + (z,) * 13,
               (F(65), F(5)) + (z,) * 14,
               (F(49), F(6), F(2), F(1)) + (z,) * 12,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 10,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 10,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 9,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 8,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 7,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,) * 6,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, F(1)) + (z,) * 3,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, z, F(1)) + (z,) * 2,
               (F(4), F(9), F(1), F(1), F(1), F(1)) + (z,) * 9 + (F(1),),
               (F(5), F(9), F(1), F(1), F(1)) + (z,) * 10 + (F(1),)]
    for d in decomps:
        ok(len(d) == 16)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 18)
    ok(any(d[15] != 0 for d in decomps))               # a decomposition using u15
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))


STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-17-full-open",
    "D2_cubic_pair": "sixteen-pair-total-separated-full-support-integral-unique-pattern-support-15-rational-only-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-seventeen-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-nine-dimensional-in-dimension-13-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_17": True,
    "antisymmetric_kernel_in_dimension_17_has_dimension_136": True,
    "seventeen_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_seventeen_insertions_does_not_imply_vanishing_increment": True,
    "sixteen_pair_total_25_full_support_is_integral_unique_pattern_but_support_15_is_rational_only": True,
    "four_scheme_directions_in_dimension_13_have_nine_dimensional_joint_orthogonal_complement": True,
    "sixteen_channel_total_90_has_eighteen_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop18-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "eighteenth-pass-substeps-extended-d4-complement-dimension-13"

def honest_records():
    base = {"format": "wst-two-loop18-v1",
            "status": "eighteenth-pass-substeps-extended-d4-complement-dimension-13",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation17()
    main_insertion17()
    main_sixteen_pairs()
    main_scheme_complement13()
    main_sixteen_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop18-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_EIGHTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_eighteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.58 "
                 f"eighteenth pass over D1-D4: D1 polarisation extended to dimension 17 "
                 f"(153 probes, antisymmetric kernel of dimension 136); D3 composition "
                 f"law extended to seventeen insertions (increment 131071 at all-ones; at "
                 f"(-3,2,-2,-4,-2,1,1,2,3,1,1,1,2,-3,1,-2,1) the additive part is 0 yet the "
                 f"increment is 165887); D2 separated further at sixteen pairs (total "
                 f"25: full support is INTEGRAL again with the unique sixteen-nonzero "
                 f"integer pattern (1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,2), excess 9 = 3+3+3; "
                 f"support fifteen stays rational-only, zero fifteen-nonzero integer "
                 f"patterns, excess 10 not a sum of 3, 8, 15; support fourteen stays "
                 f"integral with the unique pattern (1,1,1,1,1,1,1,1,1,1,1,1,2,3), "
                 f"excess 11 = 3+8; support thirteen stays integral with its unique "
                 f"pattern (1,1,1,1,1,1,1,1,1,2,2,2,2); support exactly twelve remains "
                 f"rational-only, excess 13); D4's joint orthogonal complement extended "
                 f"to dimension 13 (four independent directions A, B, C, D with "
                 f"nine-dimensional complement spanned by "
                 f"c1*=(1,1,1,1,0,0,0,0,0,0,0,0,-1), c2*=e5, c3*=e6, c4*=e7, c5*=e8, "
                 f"c6*=e9, c7*=e10, c8*=e11 and c9*=e12; a fifth direction "
                 f"E=(0,0,0,0,1,0,0,0,0,0,0,0,0) kills c2* but none of the others); "
                 f"D1/D2 separated further jointly at sixteen channels (eighteen "
                 f"decompositions of 90 give the identical function 90 g^2). No full "
                 f"D-step is closed, no physical scheme is named, and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
