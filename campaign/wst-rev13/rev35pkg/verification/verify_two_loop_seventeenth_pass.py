"""Seventeenth pass over the two-loop steps D1-D4 (Tier T19.6).

Section 11.6.52 extended D1's polarisation substep to dimension 15,
extended D3's composition law to fifteen insertions, separated D2 at
fourteen pairs (full support integral, support twelve rational-only),
separated D1/D2 jointly at fourteen channels, and extended D4's joint
orthogonal complement to dimension 11 (seven-dimensional).  This
suite (Section 11.6.55) works those forms a seventeenth time:

  * D1 polarisation EXTENDED to dimension 16: polarisation recovers
    sym(M) for 16x16 M from the 136 probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 120-dimensional
    space (one hundred twenty basis antisymmetric matrices).
  * D3's composition law EXTENDED to sixteen insertions on one line:
    prod(1+w_i) - 1 = e1+...+e16; at all-ones the increment is 65535,
    not the additive 16.  Separating counterpoint: at
    (-3,2,-2,-4,-2,1,1,2,4,1,1,1,2,-3,1,-2) the additive part e1 is
    exactly 0 yet the increment is 103679, every insertion nonzero.
  * D2 separated further at fifteen pairs: the total 25 has
    decompositions of support 1, 2, 4, 11, 12 (rational), 13, 14 and
    15 (rational).  Full support at fifteen pairs is RATIONAL-ONLY:
    the exhaustive scan finds ZERO fifteen-nonzero integer patterns
    (excess 10 over the all-ones baseline is not a sum of the
    increments 3, 8, 15), while a fifteen-nonzero rational
    decomposition exists; support fourteen stays integral with its
    unique pattern (1x12,2,3) (excess 11 = 3+8); support thirteen
    stays integral with its unique pattern (1x9,2,2,2,2) (excess
    12 = 3+3+3+3); support exactly twelve remains rational-only
    (excess 13 not a sum of 3, 8, 15); the eleven-nonzero integer
    pattern (1x8,2,2,3) remains unique.
  * D4's complement EXTENDED to dimension 12: the four independent
    directions A=(1,0,0,0,0,0,0,0,0,0,0,1), B=(0,1,0,0,0,0,0,0,0,0,0,1),
    C=(0,0,1,0,0,0,0,0,0,0,0,1), D=(0,0,0,1,0,0,0,0,0,0,0,1) in a
    twelve-coefficient space have the eight-dimensional joint
    orthogonal complement spanned by c1*=(1,1,1,1,0,0,0,0,0,0,0,-1),
    c2*=e5, c3*=e6, c4*=e7, c5*=e8, c6*=e9, c7*=e10, c8*=e11.  A fifth
    direction E=(0,0,0,0,1,0,0,0,0,0,0,0) kills c2* (c2*.E = 1) but
    none of the others: each added independent direction cuts the
    complement by one.
  * D1/D2 separated further at fifteen channels: the total
    S = V + u1^2 + ... + u14^2 = 90 has seventeen distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop17-v1": accepted only with status
"seventeenth-pass-substeps-extended-d4-complement-dimension-12", the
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
N = 16

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation16():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 120)  # probes: 16 + 120 = 136; antisymmetric dimension 120
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    pool0 = [F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2), F(-2), F(3), F(0), F(1), F(-1), F(2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c] + pool0[3:]
        M = [[pool[(i * 3 + j * 5) % 16] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 120)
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
    ok(len(basis) == 120)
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

def main_insertion16():
    ok(line_inc([F(1)] * 16) == 65535)                # sixteen same-line: 65535, not additive 16
    # full ternary grid on the first ten insertions, the remaining
    # six cycling deterministically with the tuple sum; integer
    # arithmetic (the grid values are exact rationals)
    for w10 in itertools.product((0, 1, -1), repeat=10):
        sm = sum(w10)
        ws = list(w10) + [(sm % 3) - 1, ((sm + 1) % 3) - 1, ((sm + 2) % 3) - 1,
                          (sm % 2) * 2 - 1, ((sm + 1) % 2) * 2 - 1, (sm % 3) - 1]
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
        w16 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1), F(2), F(-2), F(3), F(1)]
        ok(len(w16) == 16)
        ok(line_inc(w16) == sum(elem_syms(w16)))
        ok(elem_syms_poly(w16) == elem_syms(w16))
    ws = [F(-3), F(2), F(-2), F(-4), F(-2), F(1), F(1), F(2), F(4), F(1), F(1), F(1), F(2), F(-3), F(1), F(-2)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-40), F(-16), F(606), F(544), F(-4452), F(-6480), F(15417), F(35008), F(-13500), F(-84736), F(-50320), F(58368), F(94912), F(49152), F(9216)])
    ok(line_inc(ws) == F(103679))                     # yet the increment is 103679
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])


def main_fifteen_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 14,
            (F(3), F(4)) + (z,) * 13,
            (F(1), F(2), F(2), F(4)) + (z,) * 11,
            (z, z, F(3), z, F(4)) + (z,) * 10,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 11,
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,) * 4,
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)) + (z,) * 3,
            (F(1),) * 9 + (F(2),) * 4 + (z,) * 2,
            (F(1),) * 12 + (F(2), F(3)) + (z,),
            (F(3, 5), F(4, 5)) + (F(1),) * 11 + (F(2), F(3)),
            (F(-5),) + (z,) * 14]
    for r in reps:
        ok(len(r) == 15)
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
    ok(all(v.denominator == 1 for v in reps[8]))
    ok(any(v.denominator != 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[9]))
    # the exhaustive multiset scans at fifteen pairs: the
    # fourteen-, thirteen- and eleven-nonzero integer patterns are
    # each unique, and there is NO fifteen- or twelve-nonzero
    # integer pattern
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
    # the arithmetic reasons: over the all-ones baseline the excess
    # at full support fifteen is 25-15 = 10, at support fourteen it
    # is 11 = 3+8 (one 2 and one 3), at support thirteen it is
    # 12 = 3+3+3+3, while the excess at support twelve is 25-12 = 13;
    # of these only 11 and 12 are sums of the increments v^2 - 1
    # in {3,8,15}
    incs = {v * v - 1 for v in (2, 3, 4)}
    ok(incs == {3, 8, 15})
    reachable = {0}
    for _ in range(15):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 13}
    ok(10 not in reachable)
    ok(11 in reachable)
    ok(12 in reachable)
    ok(13 not in reachable)


def main_scheme_complement12():
    A = (1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    B = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    C = (0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    D = (0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1)
    E = (0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0)
    basis = [(1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, -1)]
    for pos in range(4, 11):
        v = [0] * 12; v[pos] = 1; basis.append(tuple(v))
    ok(len(basis) == 8)
    c1, c2, c3, c4, c5, c6, c7, c8 = basis
    T = (5, 1, 4, 2, 3, 6, 7, 8, 9, 10, 11, 11)
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (1 if i == j else 0))
    for cs in basis:
        ok(cs != (0,) * 12)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(12)) == 0)
    vals = (1, 3, 6, 7, 8, 9, 10, 11)
    for cs, v in zip(basis, vals):
        ok(sum(cs[i] * T[i] for i in range(12)) == v)
    for cs in basis:
        v0 = sum(cs[i] * T[i] for i in range(12))
        for X in dirs:
            for sv in (-2, -1, 0, 1, 2):
                shifted = tuple(T[i] + sv * X[i] for i in range(12))
                ok(sum(cs[i] * shifted[i] for i in range(12)) == v0)  # invariant
    # the complement is exactly span(c1..c8), and per-direction
    # invariance is exactly orthogonality, for all five directions:
    # one exhaustive pass over the ternary grid (integer arithmetic)
    for c in itertools.product((-1, 0, 1), repeat=12):
        orth = all(sum(c[i] * X[i] for i in range(12)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[11])
        ok(orth == insp)
        v0 = sum(c[i] * T[i] for i in range(12))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(12))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(12))
            ok((vX == v0) == (dX == 0))
    for t in (-2, -1, 0, 1, 2):
        for free in itertools.product((-1, 0, 2), repeat=7):
            c = (t, t, t, t) + free + (-t,)
            ok(all(sum(c[i] * X[i] for i in range(12)) == 0 for X in dirs))
            for j in range(4):
                c2v = list(c); c2v[j] += 1
                ok(not all(sum(c2v[i] * X[i] for i in range(12)) == 0 for X in dirs))
    # a fifth independent direction E kills c2 but none of the others
    ok(sum(c1[i] * E[i] for i in range(12)) == 0)
    ok(sum(c2[i] * E[i] for i in range(12)) == 1)
    for cs in (c3, c4, c5, c6, c7, c8):
        ok(sum(cs[i] * E[i] for i in range(12)) == 0)
    for idx, cs in enumerate(basis):
        for sv in (-2, -1, 0, 1, 2):
            shifted = tuple(T[i] + sv * E[i] for i in range(12))
            expect = vals[idx] + (sv if idx == 1 else 0)
            ok(sum(cs[i] * shifted[i] for i in range(12)) == expect)


def main_fifteen_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 12,
               (F(9), F(9)) + (z,) * 13,
               (F(25), F(8), F(1)) + (z,) * 12,
               (F(40), F(7), F(1)) + (z,) * 12,
               (F(65), F(5)) + (z,) * 13,
               (F(49), F(6), F(2), F(1)) + (z,) * 11,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 9,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 9,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 8,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 7,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 6,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, F(1)) + (z,) * 3,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, F(1)) + (z,) * 2,
               (F(4), F(9), F(1), F(1), F(1), F(1)) + (z,) * 8 + (F(1),),
               (F(5), F(9), F(1), F(1), F(1)) + (z,) * 9 + (F(1),)]
    for d in decomps:
        ok(len(d) == 15)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 17)
    ok(any(d[14] != 0 for d in decomps))               # a decomposition using u14
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))


STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-16-full-open",
    "D2_cubic_pair": "fifteen-pair-total-separated-full-support-rational-only-support-14-integral-unique-pattern-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-sixteen-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-eight-dimensional-in-dimension-12-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_16": True,
    "antisymmetric_kernel_in_dimension_16_has_dimension_120": True,
    "sixteen_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_sixteen_insertions_does_not_imply_vanishing_increment": True,
    "fifteen_pair_total_25_full_support_is_rational_only_but_support_14_is_integral_unique_pattern": True,
    "four_scheme_directions_in_dimension_12_have_eight_dimensional_joint_orthogonal_complement": True,
    "fifteen_channel_total_90_has_seventeen_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop17-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "seventeenth-pass-substeps-extended-d4-complement-dimension-12"

def honest_records():
    base = {"format": "wst-two-loop17-v1",
            "status": "seventeenth-pass-substeps-extended-d4-complement-dimension-12",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation16()
    main_insertion16()
    main_fifteen_pairs()
    main_scheme_complement12()
    main_fifteen_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop17-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_SEVENTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_seventeenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.55 "
                 f"seventeenth pass over D1-D4: D1 polarisation extended to dimension 16 "
                 f"(136 probes, antisymmetric kernel of dimension 120); D3 composition "
                 f"law extended to sixteen insertions (increment 65535 at all-ones; at "
                 f"(-3,2,-2,-4,-2,1,1,2,4,1,1,1,2,-3,1,-2) the additive part is 0 yet the "
                 f"increment is 103679); D2 separated further at fifteen pairs (total "
                 f"25: full support is RATIONAL-ONLY with zero fifteen-nonzero "
                 f"integer patterns, since the excess 10 is not a sum of the "
                 f"increments 3, 8, 15, while a fifteen-nonzero rational decomposition "
                 f"(3/5,4/5,1,1,1,1,1,1,1,1,1,1,1,2,3) exists; support fourteen stays "
                 f"integral with the unique pattern (1,1,1,1,1,1,1,1,1,1,1,1,2,3), "
                 f"excess 11 = 3+8; support thirteen stays integral with its unique "
                 f"pattern (1,1,1,1,1,1,1,1,1,2,2,2,2); support exactly twelve remains "
                 f"rational-only, excess 13 not a sum of 3, 8, 15); "
                 f"D4's joint orthogonal complement extended to dimension 12 (four "
                 f"independent directions A, B, C, D with eight-dimensional complement "
                 f"spanned by c1*=(1,1,1,1,0,0,0,0,0,0,0,-1), c2*=(0,0,0,0,1,0,0,0,0,0,0,0), "
                 f"c3*=(0,0,0,0,0,1,0,0,0,0,0,0), c4*=(0,0,0,0,0,0,1,0,0,0,0,0), "
                 f"c5*=(0,0,0,0,0,0,0,1,0,0,0,0), c6*=(0,0,0,0,0,0,0,0,1,0,0,0), "
                 f"c7*=(0,0,0,0,0,0,0,0,0,1,0,0) and "
                 f"c8*=(0,0,0,0,0,0,0,0,0,0,1,0); a fifth direction "
                 f"E=(0,0,0,0,1,0,0,0,0,0,0,0) kills c2* but none of the others); "
                 f"D1/D2 separated further jointly at fifteen channels (seventeen "
                 f"decompositions of 90 give the identical function 90 g^2). No full "
                 f"D-step is closed, no physical scheme is named, and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
