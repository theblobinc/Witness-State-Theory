"""Sixteenth pass over the two-loop steps D1-D4 (Tier T18.6).

Section 11.6.49 extended D1's polarisation substep to dimension 14,
extended D3's composition law to fourteen insertions, separated D2 at
thirteen pairs (full support integral again, support twelve
rational-only), separated D1/D2 jointly at thirteen channels, and
extended D4's joint orthogonal complement to dimension 10
(six-dimensional).  This suite (Section 11.6.52) works those forms a
sixteenth time:

  * D1 polarisation EXTENDED to dimension 15: polarisation recovers
    sym(M) for 15x15 M from the 120 probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 105-dimensional
    space (one hundred five basis antisymmetric matrices).
  * D3's composition law EXTENDED to fifteen insertions on one line:
    prod(1+w_i) - 1 = e1+...+e15; at all-ones the increment is 32767,
    not the additive 15.  Separating counterpoint: at
    (-5,2,-2,-4,-2,1,1,2,4,1,1,1,2,-3,1) the additive part e1 is
    exactly 0 yet the increment is -207361, every insertion nonzero.
  * D2 separated further at fourteen pairs: the total 25 has
    decompositions of support 1, 2, 4, 11, 12 (rational), 13 and 14.
    Full support at fourteen pairs is INTEGRAL with the unique
    fourteen-nonzero integer pattern (1,1,1,1,1,1,1,1,1,1,1,1,2,3)
    (excess 11 over the all-ones baseline = 3+8); support thirteen
    stays integral with its unique pattern (1x9,2,2,2,2) (excess
    12 = 3+3+3+3); support exactly twelve remains rational-only: the
    exhaustive scan finds ZERO twelve-nonzero integer patterns
    (excess 13 over the twelve-baseline is not a sum of the
    increments 3, 8, 15), while a twelve-nonzero rational
    decomposition exists; the eleven-nonzero integer pattern
    (1x8,2,2,3) remains unique.
  * D4's complement EXTENDED to dimension 11: the four independent
    directions A=(1,0,0,0,0,0,0,0,0,0,1), B=(0,1,0,0,0,0,0,0,0,0,1),
    C=(0,0,1,0,0,0,0,0,0,0,1), D=(0,0,0,1,0,0,0,0,0,0,1) in an
    eleven-coefficient space have the seven-dimensional joint
    orthogonal complement spanned by c1*=(1,1,1,1,0,0,0,0,0,0,-1),
    c2*=e5, c3*=e6, c4*=e7, c5*=e8, c6*=e9, c7*=e10.  A fifth
    direction E=(0,0,0,0,1,0,0,0,0,0,0) kills c2* (c2*.E = 1) but
    none of the others: each added independent direction cuts the
    complement by one.
  * D1/D2 separated further at fourteen channels: the total
    S = V + u1^2 + ... + u13^2 = 90 has sixteen distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop16-v1": accepted only with status
"sixteenth-pass-substeps-extended-d4-complement-dimension-11", the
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
N = 15

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation15():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 105)  # probes: 15 + 105 = 120; antisymmetric dimension 105
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2), F(-2), F(3)]
        M = [[pool[(i * 3 + j * 5) % 15] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 105)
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
    ok(len(basis) == 105)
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

def main_insertion15():
    ok(line_inc([F(1)] * 15) == 32767)                # fifteen same-line: 32767, not additive 15
    # full ternary grid on the first twelve insertions, the remaining
    # three cycling deterministically with the tuple sum; integer
    # arithmetic (the grid values are exact rationals)
    for w12 in itertools.product((0, 1, -1), repeat=12):
        sm = sum(w12)
        ws = list(w12) + [(sm % 3) - 1, ((sm + 1) % 3) - 1, ((sm + 2) % 3) - 1]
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
        w15 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1), F(2), F(-2), F(3)]
        ok(len(w15) == 15)
        ok(line_inc(w15) == sum(elem_syms(w15)))
        ok(elem_syms_poly(w15) == elem_syms(w15))
    ws = [F(-5), F(2), F(-2), F(-4), F(-2), F(1), F(1), F(2), F(4), F(1), F(1), F(1), F(2), F(-3), F(1)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-46), F(-46), F(732), F(1450), F(-4314), F(-14490), F(1251), F(51118), F(59544), F(-26224), F(-115024), F(-107808), F(-45824), F(-7680)])
    ok(line_inc(ws) == F(-207361))                    # yet the increment is -207361
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])


def main_fourteen_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 13,
            (F(3), F(4)) + (z,) * 12,
            (F(1), F(2), F(2), F(4)) + (z,) * 10,
            (z, z, F(3), z, F(4)) + (z,) * 9,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 10,
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,) * 3,
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)) + (z,) * 2,
            (F(1),) * 9 + (F(2),) * 4 + (z,),
            (F(1),) * 12 + (F(2), F(3)),
            (F(3, 5), F(4, 5)) + (F(1),) * 8 + (F(2),) * 4,
            (F(-5),) + (z,) * 13]
    for r in reps:
        ok(len(r) == 14)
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
    ok(len([v for v in reps[8] if v != 0]) == 14)   # fourteen nonzero, INTEGER
    ok(len([v for v in reps[9] if v != 0]) == 14)   # fourteen nonzero, rational
    ok(all(v.denominator == 1 for v in reps[8]))
    ok(any(v.denominator != 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[9]))
    # the exhaustive multiset scans at fourteen pairs: the
    # fourteen-, thirteen- and eleven-nonzero integer patterns are
    # each unique, and there is NO twelve-nonzero integer pattern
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
    # the arithmetic reasons: over the all-ones baseline the excess
    # at full support fourteen is 25-14 = 11 = 3+8 (one 2 and one 3),
    # at support thirteen it is 12 = 3+3+3+3, while the excess at
    # support twelve is 25-12 = 13, not a sum of the increments
    # v^2 - 1 in {3,8,15}
    incs = {v * v - 1 for v in (2, 3, 4)}
    ok(incs == {3, 8, 15})
    reachable = {0}
    for _ in range(14):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 13}
    ok(11 in reachable)
    ok(12 in reachable)
    ok(13 not in reachable)


def main_scheme_complement11():
    A = (F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    B = (F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    C = (F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    D = (F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    E = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0))
    c1 = (F(1), F(1), F(1), F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(-1))
    c2 = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0))
    c3 = (F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0))
    c4 = (F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0))
    c5 = (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0))
    c6 = (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0))
    c7 = (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0))
    T = (F(5), F(1), F(4), F(2), F(3), F(6), F(7), F(8), F(9), F(10), F(11))
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (F(1) if i == j else F(0)))
    for cs in (c1, c2, c3, c4, c5, c6, c7):
        ok(cs != (F(0),) * 11)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(11)) == 0)
    ok(sum(c1[i] * T[i] for i in range(11)) == 1)
    ok(sum(c2[i] * T[i] for i in range(11)) == 3)
    ok(sum(c3[i] * T[i] for i in range(11)) == 6)
    ok(sum(c4[i] * T[i] for i in range(11)) == 7)
    ok(sum(c5[i] * T[i] for i in range(11)) == 8)
    ok(sum(c6[i] * T[i] for i in range(11)) == 9)
    ok(sum(c7[i] * T[i] for i in range(11)) == 10)
    for cs in (c1, c2, c3, c4, c5, c6, c7):
        v0 = sum(cs[i] * T[i] for i in range(11))
        for X in dirs:
            for sv in GRID:
                shifted = tuple(T[i] + sv * X[i] for i in range(11))
                ok(sum(cs[i] * shifted[i] for i in range(11)) == v0)  # invariant
    # the complement is exactly span(c1..c7): a combination is
    # orthogonal to all four directions iff it is
    # (t,t,t,t,s,r,q,p,m,n,-t); checked exhaustively on the ternary
    # grid and on the structured families with an entry equal to 2
    for c in itertools.product((F(-1), F(0), F(1)), repeat=11):
        orth = all(sum(c[i] * X[i] for i in range(11)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[10])
        ok(orth == insp)
    for t in GRID:
        for free in itertools.product((F(-1), F(0), F(2)), repeat=6):
            c = (t, t, t, t) + free + (-t,)
            ok(all(sum(c[i] * X[i] for i in range(11)) == 0 for X in dirs))
            for j in range(4):
                c2v = list(c); c2v[j] += 1
                ok(not all(sum(c2v[i] * X[i] for i in range(11)) == 0 for X in dirs))
    # a fifth independent direction E kills c2 but none of the others
    ok(sum(c1[i] * E[i] for i in range(11)) == 0)
    ok(sum(c2[i] * E[i] for i in range(11)) == 1)
    for cs in (c3, c4, c5, c6, c7):
        ok(sum(cs[i] * E[i] for i in range(11)) == 0)
    vals = (1, 3, 6, 7, 8, 9, 10)
    for idx, cs in enumerate((c1, c2, c3, c4, c5, c6, c7)):
        for sv in GRID:
            shifted = tuple(T[i] + sv * E[i] for i in range(11))
            expect = vals[idx] + (sv if idx == 1 else 0)
            ok(sum(cs[i] * shifted[i] for i in range(11)) == expect)
    # per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1)), repeat=11):
        v0 = sum(c[i] * T[i] for i in range(11))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(11))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(11))
            ok((vX == v0) == (dX == 0))


def main_fourteen_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 11,
               (F(9), F(9)) + (z,) * 12,
               (F(25), F(8), F(1)) + (z,) * 11,
               (F(40), F(7), F(1)) + (z,) * 11,
               (F(65), F(5)) + (z,) * 12,
               (F(49), F(6), F(2), F(1)) + (z,) * 10,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 8,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 8,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 7,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 6,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1)) + (z,) * 3,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, F(1)) + (z,) * 2,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, F(1)) + (z,),
               (F(4), F(9), F(1), F(1), F(1), F(1)) + (z,) * 7 + (F(1),)]
    for d in decomps:
        ok(len(d) == 14)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 16)
    ok(any(d[13] != 0 for d in decomps))               # a decomposition using u13
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))


STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-15-full-open",
    "D2_cubic_pair": "fourteen-pair-total-separated-full-support-integral-unique-pattern-support-12-rational-only-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-fifteen-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-seven-dimensional-in-dimension-11-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_15": True,
    "antisymmetric_kernel_in_dimension_15_has_dimension_105": True,
    "fifteen_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_fifteen_insertions_does_not_imply_vanishing_increment": True,
    "fourteen_pair_total_25_full_support_is_integral_unique_pattern_but_support_12_is_rational_only": True,
    "four_scheme_directions_in_dimension_11_have_seven_dimensional_joint_orthogonal_complement": True,
    "fourteen_channel_total_90_has_sixteen_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop16-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "sixteenth-pass-substeps-extended-d4-complement-dimension-11"

def honest_records():
    base = {"format": "wst-two-loop16-v1",
            "status": "sixteenth-pass-substeps-extended-d4-complement-dimension-11",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation15()
    main_insertion15()
    main_fourteen_pairs()
    main_scheme_complement11()
    main_fourteen_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop16-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_SIXTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_sixteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.52 "
                 f"sixteenth pass over D1-D4: D1 polarisation extended to dimension 15 "
                 f"(120 probes, antisymmetric kernel of dimension 105); D3 composition "
                 f"law extended to fifteen insertions (increment 32767 at all-ones; at "
                 f"(-5,2,-2,-4,-2,1,1,2,4,1,1,1,2,-3,1) the additive part is 0 yet the "
                 f"increment is -207361); D2 separated further at fourteen pairs (total "
                 f"25: full support is INTEGRAL with the unique fourteen-nonzero "
                 f"integer pattern (1,1,1,1,1,1,1,1,1,1,1,1,2,3), excess 11 = 3+8; "
                 f"support thirteen stays integral with its unique pattern "
                 f"(1,1,1,1,1,1,1,1,1,2,2,2,2); support exactly twelve remains "
                 f"rational-only: zero twelve-nonzero integer patterns, since the "
                 f"excess 13 is not a sum of the increments 3, 8, 15; a twelve-nonzero "
                 f"rational decomposition (3/5,4/5,1,1,1,1,1,1,1,2,2,3,0,0) exists); "
                 f"D4's joint orthogonal complement extended to dimension 11 (four "
                 f"independent directions A, B, C, D with seven-dimensional complement "
                 f"spanned by c1*=(1,1,1,1,0,0,0,0,0,0,-1), c2*=(0,0,0,0,1,0,0,0,0,0,0), "
                 f"c3*=(0,0,0,0,0,1,0,0,0,0,0), c4*=(0,0,0,0,0,0,1,0,0,0,0), "
                 f"c5*=(0,0,0,0,0,0,0,1,0,0,0), c6*=(0,0,0,0,0,0,0,0,1,0,0) and "
                 f"c7*=(0,0,0,0,0,0,0,0,0,1,0); a fifth direction "
                 f"E=(0,0,0,0,1,0,0,0,0,0,0) kills c2* but none of the others); "
                 f"D1/D2 separated further jointly at fourteen channels (sixteen "
                 f"decompositions of 90 give the identical function 90 g^2). No full "
                 f"D-step is closed, no physical scheme is named, and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
