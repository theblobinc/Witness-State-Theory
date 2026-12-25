"""Fifteenth pass over the two-loop steps D1-D4 (Tier T17.6).

Section 11.6.46 extended D1's polarisation substep to dimension 13,
extended D3's composition law to thirteen insertions, separated D2 at
twelve pairs (full support rational-only), separated D1/D2 jointly at
twelve channels, and extended D4's joint orthogonal complement to
dimension 9 (five-dimensional).  This suite (Section 11.6.49) works
those forms a fifteenth time:

  * D1 polarisation EXTENDED to dimension 14: polarisation recovers
    sym(M) for 14x14 M from the 105 probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 91-dimensional
    space (ninety-one basis antisymmetric matrices).
  * D3's composition law EXTENDED to fourteen insertions on one line:
    prod(1+w_i) - 1 = e1+...+e14; at all-ones the increment is 16383,
    not the additive 14.  Separating counterpoint: at
    (-5,2,-2,-4,-2,1,1,2,4,1,1,1,3,-3) the additive part e1 is
    exactly 0 yet the increment is -138241, every insertion nonzero.
  * D2 separated further at thirteen pairs: the total 25 has
    decompositions of support 1, 2, 4, 11, 12 (rational) and 13.
    Full support at thirteen pairs is INTEGRAL again -- the unique
    thirteen-nonzero integer pattern is (1,1,1,1,1,1,1,1,1,2,2,2,2)
    (excess 12 over the all-ones baseline = 3+3+3+3) -- reversing
    the twelve-pair rational-only phenomenon; but support exactly
    twelve at thirteen pairs remains rational-only: the exhaustive
    scan finds ZERO twelve-nonzero integer patterns (excess 13 over
    the twelve-baseline is not a sum of the increments 3, 8, 15),
    while a twelve-nonzero rational decomposition exists.
  * D4's complement EXTENDED to dimension 10: the four independent
    directions A=(1,0,0,0,0,0,0,0,0,1), B=(0,1,0,0,0,0,0,0,0,1),
    C=(0,0,1,0,0,0,0,0,0,1), D=(0,0,0,1,0,0,0,0,0,1) in a
    ten-coefficient space have the six-dimensional joint orthogonal
    complement spanned by c1*=(1,1,1,1,0,0,0,0,0,-1),
    c2*=(0,0,0,0,1,0,0,0,0,0), c3*=(0,0,0,0,0,1,0,0,0,0),
    c4*=(0,0,0,0,0,0,1,0,0,0), c5*=(0,0,0,0,0,0,0,1,0,0) and
    c6*=(0,0,0,0,0,0,0,0,1,0).  A fifth direction
    E=(0,0,0,0,1,0,0,0,0,0) kills c2* (c2*.E = 1) but none of the
    others: each added independent direction cuts the complement
    by one.
  * D1/D2 separated further at thirteen channels: the total
    S = V + u1^2 + ... + u12^2 = 90 has fifteen distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop15-v1": accepted only with status
"fifteenth-pass-substeps-extended-d4-complement-dimension-10", the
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

GRID = [F(n, d) for n in range(-3, 4) for d in (1, 2)]
SMALL = [F(0), F(1), F(2), F(-1), F(1, 2)]
N = 14

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation14():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 91)  # probes: 14 + 91 = 105; antisymmetric dimension 91
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2), F(-2)]
        M = [[pool[(i * 3 + j * 5) % 14] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 91)
    ok(any(A[i][j] != 0 for i in range(N) for j in range(N)))
    for x in xs:
        ok(Q(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * N for _ in range(N)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs[:256]:
            ok(Q(B, x) == 0)
    ok(len(basis) == 91)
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

def main_insertion14():
    ok(line_inc([F(1)] * 14) == 16383)                # fourteen same-line: 16383, not additive 14
    # full ternary grid on the first twelve insertions, the thirteenth
    # and fourteenth cycling deterministically with the tuple sum;
    # integer arithmetic (the grid values are exact rationals)
    for w12 in itertools.product((0, 1, -1), repeat=12):
        s = sum(w12)
        ws = list(w12) + [(s % 3) - 1, ((s + 1) % 3) - 1]
        coeff = [1]
        for w in ws:
            coeff = coeff + [0]
            for k in range(len(coeff) - 1, 0, -1):
                coeff[k] += w * coeff[k - 1]
        p = 1
        for w in ws:
            p *= (1 + w)
        ok(p - 1 == sum(coeff[1:]))
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=6):
        ws = list(ws)
        ok(elem_syms_poly(ws) == elem_syms(ws))
    for ws in itertools.product(SMALL, repeat=4):
        w14 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1), F(2)]
        ok(len(w14) == 14)
        ok(line_inc(w14) == sum(elem_syms(w14)))
        ok(elem_syms_poly(w14) == elem_syms(w14))
    ws = [F(-5), F(2), F(-2), F(-4), F(-2), F(1), F(1), F(2), F(4), F(1), F(1), F(1), F(3), F(-3)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-48), F(-40), F(810), F(1296), F(-5472), F(-13608), F(9549), F(53440), F(33480), F(-54912), F(-95920), F(-55296), F(-11520)])
    ok(line_inc(ws) == F(-138241))                    # yet the increment is -138241
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_thirteen_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 12,
            (F(3), F(4)) + (z,) * 11,
            (F(1), F(2), F(2), F(4)) + (z,) * 9,
            (z, z, F(3), z, F(4)) + (z,) * 8,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 9,
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,) * 2,
            (F(1),) * 9 + (F(12, 5), F(16, 5)) + (z,) * 2,
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)) + (z,),
            (F(1),) * 9 + (F(2),) * 4,
            (F(3, 5), F(4, 5), F(3, 5), F(4, 5)) + (F(1),) * 6 + (F(2), F(2), F(3)),
            (F(-5),) + (z,) * 12]
    for r in reps:
        ok(len(r) == 13)
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 6)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[5] if v != 0]) == 11)   # eleven nonzero, integer
    ok(len([v for v in reps[7] if v != 0]) == 12)   # twelve nonzero, rational only
    ok(len([v for v in reps[8] if v != 0]) == 13)   # thirteen nonzero, INTEGER
    ok(len([v for v in reps[9] if v != 0]) == 13)   # thirteen nonzero, rational
    ok(all(v.denominator == 1 for v in reps[8]))
    ok(any(v.denominator != 1 for v in reps[7]))
    ok(any(v.denominator != 1 for v in reps[9]))
    # the exhaustive multiset scans at thirteen pairs: the
    # thirteen-nonzero integer pattern is unique, the eleven-nonzero
    # integer pattern is unique, and there is NO twelve-nonzero
    # integer pattern
    pats13 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 13)
              if sum(v * v for v in combo) == 25]
    ok(pats13 == [(1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2)])
    pats12 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 12)
              if sum(v * v for v in combo) == 25]
    ok(pats12 == [])
    pats11 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 11)
              if sum(v * v for v in combo) == 25]
    ok(pats11 == [(1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3)])
    # the arithmetic reasons: over the all-ones baseline the excess
    # at full support thirteen is 25-13 = 12 = 3+3+3+3 (four 2's),
    # while the excess at support twelve is 25-12 = 13, not a sum of
    # the increments v^2 - 1 in {3,8,15}
    incs = {v * v - 1 for v in (2, 3, 4)}
    ok(incs == {3, 8, 15})
    reachable = {0}
    for _ in range(13):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 13}
    ok(12 in reachable)
    ok(13 not in reachable)

def main_scheme_complement10():
    A = (F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    B = (F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    C = (F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    D = (F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(1))
    E = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0))
    c1 = (F(1), F(1), F(1), F(1), F(0), F(0), F(0), F(0), F(0), F(-1))
    c2 = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0))
    c3 = (F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0))
    c4 = (F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0))
    c5 = (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0))
    c6 = (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0))
    T = (F(5), F(1), F(4), F(2), F(3), F(6), F(7), F(8), F(9), F(10))
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (F(1) if i == j else F(0)))
    for cs in (c1, c2, c3, c4, c5, c6):
        ok(cs != (F(0),) * 10)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(10)) == 0)
    ok(sum(c1[i] * T[i] for i in range(10)) == 2)
    ok(sum(c2[i] * T[i] for i in range(10)) == 3)
    ok(sum(c3[i] * T[i] for i in range(10)) == 6)
    ok(sum(c4[i] * T[i] for i in range(10)) == 7)
    ok(sum(c5[i] * T[i] for i in range(10)) == 8)
    ok(sum(c6[i] * T[i] for i in range(10)) == 9)
    for cs in (c1, c2, c3, c4, c5, c6):
        v0 = sum(cs[i] * T[i] for i in range(10))
        for X in dirs:
            for s in GRID:
                shifted = tuple(T[i] + s * X[i] for i in range(10))
                ok(sum(cs[i] * shifted[i] for i in range(10)) == v0)  # invariant
    # the complement is exactly span(c1..c6): a combination is
    # orthogonal to all four directions iff it is (t,t,t,t,s,r,q,p,m,-t)
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=10):
        orth = all(sum(c[i] * X[i] for i in range(10)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[9])
        ok(orth == insp)
    # a fifth independent direction E kills c2 but none of the others
    ok(sum(c1[i] * E[i] for i in range(10)) == 0)
    ok(sum(c2[i] * E[i] for i in range(10)) == 1)
    ok(sum(c3[i] * E[i] for i in range(10)) == 0)
    ok(sum(c4[i] * E[i] for i in range(10)) == 0)
    ok(sum(c5[i] * E[i] for i in range(10)) == 0)
    ok(sum(c6[i] * E[i] for i in range(10)) == 0)
    for s in GRID:
        shifted = tuple(T[i] + s * E[i] for i in range(10))
        ok(sum(c1[i] * shifted[i] for i in range(10)) == 2)          # c1 survives
        ok(sum(c2[i] * shifted[i] for i in range(10)) == 3 + s)      # c2 shifts
        ok(sum(c3[i] * shifted[i] for i in range(10)) == 6)          # c3 survives
        ok(sum(c4[i] * shifted[i] for i in range(10)) == 7)          # c4 survives
        ok(sum(c5[i] * shifted[i] for i in range(10)) == 8)          # c5 survives
        ok(sum(c6[i] * shifted[i] for i in range(10)) == 9)          # c6 survives
    # per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1)), repeat=10):
        v0 = sum(c[i] * T[i] for i in range(10))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(10))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(10))
            ok((vX == v0) == (dX == 0))

def main_thirteen_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 10,
               (F(9), F(9)) + (z,) * 11,
               (F(25), F(8), F(1)) + (z,) * 10,
               (F(40), F(7), F(1)) + (z,) * 10,
               (F(65), F(5)) + (z,) * 11,
               (F(49), F(6), F(2), F(1)) + (z,) * 9,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 7,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 7,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 6,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,) * 3,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1)) + (z,) * 2,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, F(1)) + (z,),
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, F(1))]
    for d in decomps:
        ok(len(d) == 13)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 15)
    ok(any(d[12] != 0 for d in decomps))               # a decomposition using u12
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-14-full-open",
    "D2_cubic_pair": "thirteen-pair-total-separated-full-support-integral-again-support-12-rational-only-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-fourteen-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-six-dimensional-in-dimension-10-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_14": True,
    "antisymmetric_kernel_in_dimension_14_has_dimension_91": True,
    "fourteen_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_fourteen_insertions_does_not_imply_vanishing_increment": True,
    "thirteen_pair_total_25_full_support_is_integral_unique_pattern_but_support_12_is_rational_only": True,
    "four_scheme_directions_in_dimension_10_have_six_dimensional_joint_orthogonal_complement": True,
    "thirteen_channel_total_90_has_fifteen_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop15-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "fifteenth-pass-substeps-extended-d4-complement-dimension-10"

def honest_records():
    base = {"format": "wst-two-loop15-v1",
            "status": "fifteenth-pass-substeps-extended-d4-complement-dimension-10",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation14()
    main_insertion14()
    main_thirteen_pairs()
    main_scheme_complement10()
    main_thirteen_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop15-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_FIFTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_fifteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.49 "
                 f"fifteenth pass over D1-D4: D1 polarisation extended to dimension 14 "
                 f"(105 probes, antisymmetric kernel of dimension 91); D3 composition "
                 f"law extended to fourteen insertions (increment 16383 at all-ones; at "
                 f"(-5,2,-2,-4,-2,1,1,2,4,1,1,1,3,-3) the additive part is 0 yet the "
                 f"increment is -138241); D2 separated further at thirteen pairs (total "
                 f"25: full support is INTEGRAL again -- the unique thirteen-nonzero "
                 f"integer pattern (1,1,1,1,1,1,1,1,1,2,2,2,2), excess 12 = 3+3+3+3 -- "
                 f"but support exactly twelve remains rational-only: zero "
                 f"twelve-nonzero integer patterns, since the excess 13 is not a sum of "
                 f"the increments 3, 8, 15; a twelve-nonzero rational decomposition "
                 f"(3/5,4/5,1,1,1,1,1,1,1,2,2,3,0) exists); D4's joint orthogonal "
                 f"complement extended to dimension 10 (four independent directions "
                 f"A, B, C, D with six-dimensional complement spanned by "
                 f"c1*=(1,1,1,1,0,0,0,0,0,-1), c2*=(0,0,0,0,1,0,0,0,0,0), "
                 f"c3*=(0,0,0,0,0,1,0,0,0,0), c4*=(0,0,0,0,0,0,1,0,0,0), "
                 f"c5*=(0,0,0,0,0,0,0,1,0,0) and c6*=(0,0,0,0,0,0,0,0,1,0); a fifth "
                 f"direction E=(0,0,0,0,1,0,0,0,0,0) kills c2* but none of the others); "
                 f"D1/D2 separated further jointly at thirteen channels (fifteen "
                 f"decompositions of 90 give the identical function 90 g^2). No full "
                 f"D-step is closed, no physical scheme is named, and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
