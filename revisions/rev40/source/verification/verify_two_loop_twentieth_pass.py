"""Twentieth pass over the two-loop steps D1-D4 (Tier T22.6).

Section 11.6.61 extended D1's polarisation substep to dimension 18,
extended D3's composition law to eighteen insertions, separated D2 at
seventeen pairs (full support integral), separated D1/D2 jointly
at seventeen channels, and extended D4's joint orthogonal complement
to dimension 14 (ten-dimensional).  This suite (Section 11.6.64)
works those forms a twentieth time:

  * D1 polarisation EXTENDED to dimension 19: polarisation recovers
    sym(M) for 19x19 M from the 190 probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 171-dimensional
    space (one hundred seventy-one basis antisymmetric matrices).
  * D3's composition law EXTENDED to nineteen insertions on one
    line: prod(1+w_i) - 1 = e1+...+e19; at all-ones the increment is
    524287, not the additive 19.  Separating counterpoint: at
    (-8,-2,-3,2,1,-3,2,-3,-2,3,3,2,-3,2,2,1,-3,4,5) the additive part
    e1 is exactly 0 yet the increment is 104509439, every insertion
    nonzero.
  * D2 separated further at eighteen pairs: the total 25 has
    decompositions of support 1, 2, 4, 11, 12 (rational), 13, 14,
    15 (rational), 16, 17 and 18 (rational).  Full support at
    eighteen pairs is RATIONAL-ONLY (excess 7 not a sum of the
    increments 3, 8, 15; zero eighteen-nonzero integer patterns);
    support seventeen stays integral with its unique pattern
    (1x16,3) (excess 8); support sixteen integral (1x13,2,2,2)
    (excess 9 = 3+3+3); support fifteen rational-only (excess 10);
    support fourteen integral (1x12,2,3) (excess 11 = 3+8);
    support thirteen integral (1x9,2,2,2,2) (excess 12);
    support exactly twelve rational-only (excess 13); the
    eleven-nonzero pattern (1x8,2,2,3) remains unique (excess 14).
  * D4's complement EXTENDED to dimension 15: the four independent
    directions A=(1,0,...,0,1), B=(0,1,0,...,0,1), C, D in a
    fifteen-coefficient space have the eleven-dimensional joint
    orthogonal complement spanned by c1*=(1,1,1,1,0,...,0,-1),
    c2*=e5, ..., c11*=e14.  A fifth direction E=e5 kills c2*
    (c2*.E = 1) but none of the others.
  * D1/D2 separated further at eighteen channels: the total
    S = V + u1^2 + ... + u17^2 = 90 has twenty distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop20-v1": accepted only with status
"twentieth-pass-substeps-extended-d4-complement-dimension-15", the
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
N = 19

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation19():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 171)  # probes: 19 + 171 = 190; antisymmetric dimension 171
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    # only the first 1024 binary tuples are ever used below (xs[:8],
    # xs[:32], xs[:1024]); generating all 2^19 tuples of Fractions
    # exhausts memory without changing any check
    xs = [tuple(F(v) for v in bits) for bits in
          itertools.islice(itertools.product((0, 1), repeat=N), 1024)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    pool0 = [F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2), F(-2), F(3), F(0), F(1), F(-1), F(2), F(1), F(-1), F(3)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c] + pool0[3:]
        M = [[pool[(i * 3 + j * 5) % 19] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 171)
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
    ok(len(basis) == 171)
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

def main_insertion19():
    ok(line_inc([F(1)] * 19) == 524287)               # nineteen same-line: 524287, not additive 19
    for w10 in itertools.product((0, 1, -1), repeat=10):
        sm = sum(w10)
        ws = list(w10) + [(sm % 3) - 1, ((sm + 1) % 3) - 1, ((sm + 2) % 3) - 1,
                          (sm % 2) * 2 - 1, ((sm + 1) % 2) * 2 - 1, (sm % 3) - 1,
                          ((sm + 2) % 2) * 2 - 1, ((sm + 1) % 3) - 1, (sm % 3)]
        ok(len(ws) == 19)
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
        w19 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1), F(2), F(-2), F(3), F(1), F(-1), F(2), F(-3)]
        ok(len(w19) == 19)
        ok(line_inc(w19) == sum(elem_syms(w19)))
        ok(elem_syms_poly(w19) == elem_syms(w19))
    ws = [F(-8), F(-2), F(-3), F(2), F(1), F(-3), F(2), F(-3), F(-2), F(3), F(3), F(2), F(-3), F(2), F(2), F(1), F(-3), F(4), F(5)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-99), F(-126), F(3486), F(6624), F(-61646), F(-147060), F(604629), F(1778184), F(-3206271), F(-12554334), F(6762028), F(51091848), F(13124304), F(-107390880), F(-91502784), F(74680704), F(126531072), F(44789760)])
    ok(line_inc(ws) == F(104509439))                  # yet the increment is 104509439
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])


def main_eighteen_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 17,
            (F(3), F(4)) + (z,) * 16,
            (F(1), F(2), F(2), F(4)) + (z,) * 14,
            (z, z, F(3), z, F(4)) + (z,) * 13,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 14,
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,) * 7,
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)) + (z,) * 6,
            (F(1),) * 9 + (F(2),) * 4 + (z,) * 5,
            (F(1),) * 12 + (F(2), F(3)) + (z,) * 4,
            (F(3, 5), F(4, 5)) + (F(1),) * 11 + (F(2), F(3)) + (z,) * 3,
            (F(1),) * 13 + (F(2), F(2), F(2)) + (z,) * 2,
            (F(1),) * 16 + (F(3),) + (z,),
            (F(1),) * 15 + (F(3, 5), F(4, 5), F(3)),
            (F(-5),) + (z,) * 17]
    for r in reps:
        ok(len(r) == 18)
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
    ok(len([v for v in reps[12] if v != 0]) == 18)  # eighteen nonzero, rational only
    ok(all(v.denominator == 1 for v in reps[10]))
    ok(all(v.denominator == 1 for v in reps[11]))
    ok(any(v.denominator != 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[9]))
    ok(any(v.denominator != 1 for v in reps[12]))
    pats18 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 18)
              if sum(v * v for v in combo) == 25]
    ok(pats18 == [])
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
    for _ in range(18):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 14}
    ok(7 not in reachable)   # excess at support eighteen: 25-18 = 7
    ok(8 in reachable)       # excess at support seventeen: 25-17 = 8 = 8
    ok(9 in reachable)       # excess at support sixteen: 25-16 = 9 = 3+3+3
    ok(10 not in reachable)
    ok(11 in reachable)
    ok(12 in reachable)
    ok(13 not in reachable)
    ok(14 in reachable)      # excess at support eleven: 3+3+8


def main_scheme_complement15():
    A = (1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    B = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    C = (0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    D = (0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    E = (0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
    basis = [(1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1)]
    for pos in range(4, 14):
        v = [0] * 15; v[pos] = 1; basis.append(tuple(v))
    ok(len(basis) == 11)
    c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11 = basis
    T = (5, 1, 4, 2, 3, 6, 7, 8, 9, 10, 11, 12, 13, 14, 11)
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (1 if i == j else 0))
    for cs in basis:
        ok(cs != (0,) * 15)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(15)) == 0)
    vals = (1, 3, 6, 7, 8, 9, 10, 11, 12, 13, 14)
    for cs, v in zip(basis, vals):
        ok(sum(cs[i] * T[i] for i in range(15)) == v)
    for cs in basis:
        v0 = sum(cs[i] * T[i] for i in range(15))
        for X in dirs:
            for sv in (-2, -1, 0, 1, 2):
                shifted = tuple(T[i] + sv * X[i] for i in range(15))
                ok(sum(cs[i] * shifted[i] for i in range(15)) == v0)
    # the complement is exactly span(c1..c11): orthogonality to
    # A, B, C, D is the four scalar conditions c_i + c_14 = 0,
    # i = 0..3, which involve only the five coordinates
    # (c0, c1, c2, c3, c14); the characterisation is checked
    # exhaustively on those five coordinates over the ternary grid
    # (243 cases), with the ten free middle coordinates enumerated
    # separately in the span check below
    for q5 in itertools.product((-1, 0, 1), repeat=5):
        orth = all(q5[i] + q5[4] == 0 for i in range(4))
        insp = (q5[0] == q5[1] == q5[2] == q5[3] == -q5[4])
        ok(orth == insp)
    for tt in (-2, -1, 0, 1, 2):
        for free in itertools.product((-1, 0, 2), repeat=10):
            c = (tt, tt, tt, tt) + free + (-tt,)
            ok(len(c) == 15)
            ok(all(sum(c[i] * X[i] for i in range(15)) == 0 for X in dirs))
            for j in range(4):
                c2v = list(c); c2v[j] += 1
                ok(not all(sum(c2v[i] * X[i] for i in range(15)) == 0 for X in dirs))
    ok(sum(c1[i] * E[i] for i in range(15)) == 0)
    ok(sum(c2[i] * E[i] for i in range(15)) == 1)
    for cs in (c3, c4, c5, c6, c7, c8, c9, c10, c11):
        ok(sum(cs[i] * E[i] for i in range(15)) == 0)
    for idx, cs in enumerate(basis):
        for sv in (-2, -1, 0, 1, 2):
            shifted = tuple(T[i] + sv * E[i] for i in range(15))
            expect = vals[idx] + (sv if idx == 1 else 0)
            ok(sum(cs[i] * shifted[i] for i in range(15)) == expect)


def main_eighteen_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 15,
               (F(9), F(9)) + (z,) * 16,
               (F(25), F(8), F(1)) + (z,) * 15,
               (F(40), F(7), F(1)) + (z,) * 15,
               (F(65), F(5)) + (z,) * 16,
               (F(49), F(6), F(2), F(1)) + (z,) * 14,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 12,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 12,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 11,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 10,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 9,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,) * 8,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1)) + (z,) * 7,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, F(1)) + (z,) * 6,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, z, z, F(1)) + (z,) * 4,
               (F(4), F(9), F(1), F(1), F(1), F(1)) + (z,) * 11 + (F(1),),
               (F(5), F(9), F(1), F(1), F(1)) + (z,) * 12 + (F(1),),
               (F(3), F(9), F(1), F(1), F(1), F(1)) + (z,) * 10 + (F(1), F(1)),
               (F(3), F(9), F(1), F(1), F(1), F(1), F(1)) + (z,) * 10 + (F(1),)]
    for d in decomps:
        ok(len(d) == 18)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 20)
    ok(any(d[17] != 0 for d in decomps))               # a decomposition using u17
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))


STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-19-full-open",
    "D2_cubic_pair": "eighteen-pair-total-separated-full-support-rational-only-supports-17-16-14-13-11-integral-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-nineteen-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-eleven-dimensional-in-dimension-15-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_19": True,
    "antisymmetric_kernel_in_dimension_19_has_dimension_171": True,
    "nineteen_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_nineteen_insertions_does_not_imply_vanishing_increment": True,
    "eighteen_pair_total_25_full_support_is_rational_only_but_supports_17_16_14_13_and_11_are_integral": True,
    "four_scheme_directions_in_dimension_15_have_eleven_dimensional_joint_orthogonal_complement": True,
    "eighteen_channel_total_90_has_twenty_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop20-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twentieth-pass-substeps-extended-d4-complement-dimension-15"

def honest_records():
    base = {"format": "wst-two-loop20-v1",
            "status": "twentieth-pass-substeps-extended-d4-complement-dimension-15",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation19()
    main_insertion19()
    main_eighteen_pairs()
    main_scheme_complement15()
    main_eighteen_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop20-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_TWENTIETH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_twentieth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.64 "
                 f"twentieth pass over D1-D4: D1 polarisation extended to dimension 19 "
                 f"(190 probes, antisymmetric kernel of dimension 171); D3 composition "
                 f"law extended to nineteen insertions (increment 524287 at all-ones; at "
                 f"(-8,-2,-3,2,1,-3,2,-3,-2,3,3,2,-3,2,2,1,-3,4,5) the additive part is 0 yet the "
                 f"increment is 104509439); D2 separated further at eighteen pairs (total "
                 f"25: full support is RATIONAL-ONLY, zero eighteen-nonzero integer "
                 f"patterns, excess 7 not a sum of 3, 8, 15; support seventeen stays "
                 f"integral with the unique pattern (1x16,3), excess 8; support sixteen "
                 f"integral (1x13,2,2,2), excess 9 = 3+3+3; support fifteen rational-only, "
                 f"excess 10; support fourteen integral (1x12,2,3), excess 11 = 3+8; "
                 f"support thirteen integral (1x9,2,2,2,2), excess 12; support exactly "
                 f"twelve rational-only, excess 13; support eleven integral (1x8,2,2,3), "
                 f"excess 14 = 3+3+8); D4's joint orthogonal complement extended "
                 f"to dimension 15 (four independent directions A, B, C, D with "
                 f"eleven-dimensional complement spanned by "
                 f"c1*=(1,1,1,1,0,0,0,0,0,0,0,0,0,0,-1), c2*=e5, ..., c11*=e14; a fifth direction "
                 f"E=e5 kills c2* but none of the others); "
                 f"D1/D2 separated further jointly at eighteen channels (twenty "
                 f"decompositions of 90 give the identical function 90 g^2). No full "
                 f"D-step is closed, no physical scheme is named, and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
