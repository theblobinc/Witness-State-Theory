"""Twenty-seventh pass over the two-loop steps D1-D4 (Tier T31.7).

Section 11.6.7 (post-audit consolidated form) extended, a twenty-seventh
time, the twenty-sixth-pass forms: D1 polarisation at dimension 25,
D3 composition law at twenty-five insertions, D2 at twenty-four pairs,
D1/D2 jointly at twenty-four channels, D4 complement in dimension 21.
This suite works those forms a twenty-seventh time:

  * D1 polarisation EXTENDED to dimension 26: polarisation recovers
    sym(M) for 26x26 M from the 351 probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 325-dimensional
    space.
  * D3's composition law EXTENDED to twenty-six insertions on one
    line: prod(1+w_i) - 1 = e1+...+e26; at all-ones the increment is
    67108863, not the additive 26.  Separating counterpoint: at
    (-44,-2,-3,2,1,-3,2,-3,-2,3,3,2,-3,2,2,1,-3,4,4,1,1,5,6,7,8,9) the
    additive part e1 is exactly 0 yet the increment is 64712245247999,
    every insertion nonzero.
  * D2 separated further at twenty-five pairs: the total 25 has
    decompositions of support 1, 2, 4, 11, 12 (rational), 13, 14,
    15 (rational), 16, 17, 18 (rational), 19, 20 (rational),
    21 (rational), 22, 23 (rational), 24 (rational) and 25.
    Support twenty-five is INTEGRAL (the all-ones decomposition,
    excess 0); support twenty-four is RATIONAL-ONLY
    ((3/5,4/5)x2, 1x19, 2) (excess 1, not a sum of the increments
    3, 8, 15); support twenty-three stays rational-only (excess 2);
    support twenty-two is INTEGRAL (1x21,2) (excess 3 = 3, a single
    increment); support twenty-one stays rational-only (excess 4);
    support twenty rational-only (excess 5); support nineteen
    integral (1x17,2,2) (excess 6 = 3+3); full support at eighteen
    pairs rational-only (excess 7); support seventeen integral
    (1x16,3) (excess 8); support sixteen integral (1x13,2,2,2)
    (excess 9); support fifteen rational-only (excess 10); support
    fourteen integral (1x12,2,3) (excess 11); support thirteen
    integral (1x9,2,2,2,2) (excess 12); support exactly twelve
    rational-only (excess 13); the eleven-nonzero pattern
    (1x8,2,2,3) remains unique (excess 14).
  * D4's complement EXTENDED to dimension 22: the four independent
    directions A=(1,0,...,0,1), B=(0,1,0,...,0,1), C, D in a
    twenty-two-coefficient space have the eighteen-dimensional joint
    orthogonal complement spanned by c1*=(1,1,1,1,0,...,0,-1),
    c2*=e5, ..., c18*=e21.  A fifth direction E=e5 kills c2*
    (c2*.E = 1) but none of the others.
  * D1/D2 separated further at twenty-five channels: the total
    S = V + u1^2 + ... + u24^2 = 90 has thirty-one distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop27-v1": accepted only with status
"twentyseventh-pass-substeps-extended-d4-complement-dimension-22", the
step registry exactly as below, and the factual booleans exactly
True.  No two-loop coefficient is derived, no physical scheme is
named; every full D-step remains open.
"""
from fractions import Fraction as F
import copy, itertools, math

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

SMALL = [F(0), F(1), F(2), F(-1), F(1, 2)]
N = 26

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation26():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 325)  # probes: 26 + 325 = 351; antisymmetric dimension 325
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in
          itertools.islice(itertools.product((0, 1), repeat=N), 1024)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    pool0 = [F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2), F(-2), F(3), F(0), F(1), F(-1), F(2), F(1), F(-1), F(3), F(-2), F(-1), F(-3), F(2), F(-2), F(3), F(1)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c] + pool0[3:]
        ok(len(pool) == 26)
        M = [[pool[(i * 3 + j * 5) % 20] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 325)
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
    ok(len(basis) == 325)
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

def main_insertion26():
    ok(line_inc([F(1)] * 26) == 67108863)             # twenty-six same-line: 67108863, not additive 26
    for w10 in itertools.product((0, 1, -1), repeat=10):
        sm = sum(w10)
        ws = list(w10) + [(sm % 3) - 1, ((sm + 1) % 3) - 1, ((sm + 2) % 3) - 1,
                          (sm % 2) * 2 - 1, ((sm + 1) % 2) * 2 - 1, (sm % 3) - 1,
                          ((sm + 2) % 2) * 2 - 1, ((sm + 1) % 3) - 1, (sm % 3),
                          ((sm + 1) % 3) - 1, ((sm + 2) % 3) - 1,
                          ((sm + 2) % 2) * 2 - 1, (sm % 2) * 2 - 1,
                          ((sm + 1) % 2) * 2 - 1, (sm % 3) - 1, ((sm + 1) % 3) - 1]
        ok(len(ws) == 26)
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
        w26 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1), F(2), F(-2), F(3), F(1), F(-1), F(2), F(-3), F(3), F(-1), F(2), F(-2), F(-2), F(1), F(2)]
        ok(len(w26) == 26)
        # the combination definition of the elementary symmetric sums
        # at length 26 enumerates 2^26 subsets per triple; it is
        # cross-checked against the polynomial form on the length-6
        # prefixes here, exhaustively at length 6 in the loop above,
        # and in full at length 26 on the anchor vector below -- the
        # increment identity itself is checked for every triple via
        # the polynomial form (the structured-check pattern recorded
        # in the twenty-second pass)
        ok(elem_syms(w26[:6]) == elem_syms_poly(w26[:6]))
        ok(line_inc(w26) == sum(elem_syms_poly(w26)))
    ws = [F(-44), F(-2), F(-3), F(2), F(1), F(-3), F(2), F(-3), F(-2), F(3), F(3), F(2), F(-3), F(2), F(2), F(1), F(-3), F(4), F(4), F(1), F(1), F(5), F(6), F(7), F(8), F(9)]
    es = [F(sum(math.prod(c) for c in itertools.combinations([int(w) for w in ws], k))) for k in range(1, 27)]
    ok(es == elem_syms_poly(ws))
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-1159), F(-27728), F(-269427), F(-822304), F(6090925), F(60257568), F(105475211), F(-876105296), F(-4537221813), F(-55604560), F(52384957903), F(112626966336), F(-201508680241), F(-1109005421888), F(-695031461160), F(4060954392368), F(8477113351296), F(-1226400826176), F(-23193295519104), F(-26184975287040), F(6230550419712), F(39650828534784), F(38710562328576), F(17052966567936), F(2979773153280)])
    ok(line_inc(ws) == F(64712245247999))              # yet the increment is 64712245247999
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])


def main_twentyfive_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 24,
            (F(3), F(4)) + (z,) * 23,
            (F(1), F(2), F(2), F(4)) + (z,) * 21,
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,) * 14,
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)) + (z,) * 13,
            (F(1),) * 9 + (F(2),) * 4 + (z,) * 12,
            (F(1),) * 12 + (F(2), F(3)) + (z,) * 11,
            (F(3, 5), F(4, 5)) + (F(1),) * 11 + (F(2), F(3)) + (z,) * 10,
            (F(1),) * 13 + (F(2), F(2), F(2)) + (z,) * 9,
            (F(1),) * 16 + (F(3),) + (z,) * 8,
            (F(3, 5), F(4, 5)) + (F(1),) * 15 + (F(3),) + (z,) * 7,
            (F(1),) * 17 + (F(2), F(2)) + (z,) * 6,
            (F(1, 2),) * 4 + (F(1),) * 15 + (F(3),) + (z,) * 5,
            (F(3, 5), F(4, 5)) * 4 + (F(1),) * 12 + (F(3),) + (z,) * 4,
            (F(1),) * 21 + (F(2),) + (z,) * 3,
            (F(3, 5), F(4, 5)) + (F(1),) * 20 + (F(2),) + (z,) * 2,
            (F(3, 5), F(4, 5)) * 2 + (F(1),) * 19 + (F(2),) + (z,),
            (F(1),) * 25]
    for r in reps:
        ok(len(r) == 25)
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 6)
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[3] if v != 0]) == 11)   # eleven nonzero, integer
    ok(len([v for v in reps[4] if v != 0]) == 12)   # twelve nonzero, rational only
    ok(len([v for v in reps[5] if v != 0]) == 13)   # thirteen nonzero, integer
    ok(len([v for v in reps[6] if v != 0]) == 14)   # fourteen nonzero, integer
    ok(len([v for v in reps[7] if v != 0]) == 15)   # fifteen nonzero, rational only
    ok(len([v for v in reps[8] if v != 0]) == 16)   # sixteen nonzero, integer
    ok(len([v for v in reps[9] if v != 0]) == 17)   # seventeen nonzero, integer
    ok(len([v for v in reps[10] if v != 0]) == 18)  # eighteen nonzero, rational only
    ok(len([v for v in reps[11] if v != 0]) == 19)  # nineteen nonzero, integer
    ok(len([v for v in reps[12] if v != 0]) == 20)  # twenty nonzero, rational only
    ok(len([v for v in reps[13] if v != 0]) == 21)  # twenty-one nonzero, rational only
    ok(len([v for v in reps[14] if v != 0]) == 22)  # twenty-two nonzero, integer
    ok(len([v for v in reps[15] if v != 0]) == 23)  # twenty-three nonzero, rational only
    ok(len([v for v in reps[16] if v != 0]) == 24)  # twenty-four nonzero, rational only
    ok(len([v for v in reps[17] if v != 0]) == 25)  # twenty-five nonzero, integer (all-ones)
    ok(all(v.denominator == 1 for v in reps[17]))
    ok(all(v.denominator == 1 for v in reps[14]))
    ok(all(v.denominator == 1 for v in reps[11]))
    ok(all(v.denominator == 1 for v in reps[8]))
    ok(all(v.denominator == 1 for v in reps[9]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(any(v.denominator != 1 for v in reps[7]))
    ok(any(v.denominator != 1 for v in reps[10]))
    ok(any(v.denominator != 1 for v in reps[12]))
    ok(any(v.denominator != 1 for v in reps[13]))
    ok(any(v.denominator != 1 for v in reps[15]))
    ok(any(v.denominator != 1 for v in reps[16]))
    for s, expect in ((25, [(1,) * 25]), (24, []), (23, []), (22, [(1,) * 21 + (2,)]), (21, []), (20, []),
                      (19, [(1,) * 17 + (2, 2)]),
                      (18, []), (17, [(1,) * 16 + (3,)]),
                      (16, [(1,) * 13 + (2, 2, 2)]), (15, []),
                      (14, [(1,) * 12 + (2, 3)]),
                      (13, [(1,) * 9 + (2, 2, 2, 2)]), (12, []),
                      (11, [(1,) * 8 + (2, 2, 3)])):
        pats = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), s)
                if sum(v * v for v in combo) == 25]
        ok(pats == expect)
    incs = {v * v - 1 for v in (2, 3, 4)}
    ok(incs == {3, 8, 15})
    reachable = {0}
    for _ in range(25):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 14}
    ok(0 in reachable)       # excess at support twenty-five: 25-25 = 0
    ok(1 not in reachable)   # excess at support twenty-four: 25-24 = 1
    ok(2 not in reachable)   # excess at support twenty-three: 25-23 = 2
    ok(3 in reachable)       # excess at support twenty-two: 25-22 = 3
    ok(4 not in reachable)   # excess at support twenty-one: 25-21 = 4
    ok(5 not in reachable)   # excess at support twenty: 25-20 = 5
    ok(6 in reachable)       # excess at support nineteen: 25-19 = 6 = 3+3
    ok(7 not in reachable)   # excess at support eighteen: 25-18 = 7
    ok(8 in reachable)       # excess at support seventeen: 25-17 = 8 = 8
    ok(9 in reachable)       # excess at support sixteen: 25-16 = 9 = 3+3+3
    ok(10 not in reachable)
    ok(11 in reachable)
    ok(12 in reachable)
    ok(13 not in reachable)
    ok(14 in reachable)      # excess at support eleven: 3+3+8

def main_scheme_complement22():
    A = (1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    B = (0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    C = (0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    D = (0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)
    E = (0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
    basis = [(1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1)]
    for pos in range(4, 21):
        v = [0] * 22; v[pos] = 1; basis.append(tuple(v))
    ok(len(basis) == 18)
    c1, c2 = basis[0], basis[1]
    rest = basis[2:]
    T = (5, 1, 4, 2, 3, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 11)
    ok(len(T) == 22)
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (1 if i == j else 0))
    for cs in basis:
        ok(cs != (0,) * 22)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(22)) == 0)
    vals = (1, 3, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21)
    ok(len(vals) == 18)
    for cs, v in zip(basis, vals):
        ok(sum(cs[i] * T[i] for i in range(22)) == v)
    for cs in basis:
        v0 = sum(cs[i] * T[i] for i in range(22))
        for X in dirs:
            for sv in (-2, -1, 0, 1, 2):
                shifted = tuple(T[i] + sv * X[i] for i in range(22))
                ok(sum(cs[i] * shifted[i] for i in range(22)) == v0)
    # the complement is exactly span(c1..c18): orthogonality to
    # A, B, C, D is the four scalar conditions c_i + c_21 = 0,
    # i = 0..3, which involve only the five coordinates
    # (c0, c1, c2, c3, c21); the characterisation is checked
    # exhaustively on those five coordinates over the ternary grid
    # (243 cases), with the seventeen free middle coordinates checked
    # structurally in the span check below
    for q5 in itertools.product((-1, 0, 1), repeat=5):
        orth = all(q5[i] + q5[4] == 0 for i in range(4))
        insp = (q5[0] == q5[1] == q5[2] == q5[3] == -q5[4])
        ok(orth == insp)
    # the seventeen free middle coordinates do not enter the four
    # orthogonality conditions (the directions vanish there), so the
    # span check enumerates them structurally: the zero vector, the
    # two constant vectors, every one- and two-nonzero pattern over
    # (-1, 2), and 200 deterministic LCG samples per tt (the full
    # 3^17 grid at five tt values adds no information beyond these
    # cases, by linearity in the free block -- the structured-check
    # pattern recorded in the twenty-second pass)
    def free_vectors():
        yield (0,) * 17
        yield (2,) * 17
        yield (-1,) * 17
        for a in range(17):
            for v in (-1, 2):
                f = [0] * 17; f[a] = v; yield tuple(f)
        for a in range(17):
            for b in range(a + 1, 17):
                for v in (-1, 2):
                    for w in (-1, 2):
                        f = [0] * 17; f[a] = v; f[b] = w; yield tuple(f)
        seed = 123456789
        for _ in range(200):
            f = []
            for _ in range(17):
                seed = (1103515245 * seed + 12345) % (2 ** 31)
                f.append((-1, 0, 2)[seed % 3])
            yield tuple(f)
    frees = list(free_vectors())
    for tt in (-2, -1, 0, 1, 2):
        for free in frees:
            c = (tt, tt, tt, tt) + free + (-tt,)
            ok(len(c) == 22)
            ok(all(sum(c[i] * X[i] for i in range(22)) == 0 for X in dirs))
            for j in range(4):
                c2v = list(c); c2v[j] += 1
                ok(not all(sum(c2v[i] * X[i] for i in range(22)) == 0 for X in dirs))
    ok(sum(c1[i] * E[i] for i in range(22)) == 0)
    ok(sum(c2[i] * E[i] for i in range(22)) == 1)
    for cs in rest:
        ok(sum(cs[i] * E[i] for i in range(22)) == 0)
    for idx, cs in enumerate(basis):
        for sv in (-2, -1, 0, 1, 2):
            shifted = tuple(T[i] + sv * E[i] for i in range(22))
            expect = vals[idx] + (sv if idx == 1 else 0)
            ok(sum(cs[i] * shifted[i] for i in range(22)) == expect)

def main_twentyfive_channels():
    z = F(0)
    decomps = []
    for head in ((F(0), F(9), F(3)), (F(9), F(9)), (F(25), F(8), F(1)),
                 (F(40), F(7), F(1)), (F(65), F(5)), (F(49), F(6), F(2), F(1))):
        decomps.append(head + (z,) * (25 - len(head)))
    for pos in range(5, 25):                     # (5,9,1,1,1) + one extra 1
        d = [F(5), F(9), F(1), F(1), F(1)] + [z] * 20
        d[pos] = F(1)
        decomps.append(tuple(d))
    for pos in (6, 7, 8, 9, 10):                 # (4,9,1,1,1,1) + one extra 1
        d = [F(4), F(9), F(1), F(1), F(1), F(1)] + [z] * 19
        d[pos] = F(1)
        decomps.append(tuple(d))
    ok(len(decomps) == 31)
    for d in decomps:
        ok(len(d) == 25)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 31)
    ok(any(d[24] != 0 for d in decomps))               # a decomposition using u24
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-26-full-open",
    "D2_cubic_pair": "twentyfive-pair-total-separated-support-25-integral-support-24-rational-only-support-23-rational-only-support-22-integral-supports-21-20-18-15-12-rational-only-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-twentysix-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-eighteen-dimensional-in-dimension-22-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_26": True,
    "antisymmetric_kernel_in_dimension_26_has_dimension_325": True,
    "twentysix_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_twentysix_insertions_does_not_imply_vanishing_increment": True,
    "twentyfive_pair_total_25_support_25_is_integral_support_24_is_rational_only_support_23_is_rational_only_support_22_is_integral_and_supports_21_20_18_15_and_12_are_rational_only": True,
    "four_scheme_directions_in_dimension_22_have_eighteen_dimensional_joint_orthogonal_complement": True,
    "twentyfive_channel_total_90_has_thirtyone_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop27-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twentyseventh-pass-substeps-extended-d4-complement-dimension-22"

def honest_records():
    base = {"format": "wst-two-loop27-v1",
            "status": "twentyseventh-pass-substeps-extended-d4-complement-dimension-22",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation26()
    main_insertion26()
    main_twentyfive_pairs()
    main_scheme_complement22()
    main_twentyfive_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop27-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_TWENTYSEVENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_twentyseventh_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.7 "
                 f"twenty-seventh pass over D1-D4: D1 polarisation extended to dimension 26 "
                 f"(351 probes, antisymmetric kernel of dimension 325); D3 composition "
                 f"law extended to twenty-six insertions (increment 67108863 at all-ones; at "
                 f"(-44,-2,-3,2,1,-3,2,-3,-2,3,3,2,-3,2,2,1,-3,4,4,1,1,5,6,7,8,9) the additive part is 0 yet the "
                 f"increment is 64712245247999); D2 separated further at twenty-five pairs (total "
                 f"25: support twenty-five INTEGRAL (all-ones), excess 0; "
                 f"support twenty-four RATIONAL-ONLY ((3/5,4/5)x2,1x19,2), excess 1; "
                 f"support twenty-three RATIONAL-ONLY ((3/5,4/5),1x20,2), excess 2; "
                 f"support twenty-two INTEGRAL (1x21,2), excess 3 = 3; support twenty-one rational-only, "
                 f"excess 4; support twenty rational-only, "
                 f"excess 5; support nineteen integral (1x17,2,2), "
                 f"excess 6 = 3+3; full support at eighteen pairs RATIONAL-ONLY, excess 7; "
                 f"support seventeen integral (1x16,3), excess 8; support sixteen "
                 f"integral (1x13,2,2,2), excess 9 = 3+3+3; support fifteen rational-only, "
                 f"excess 10; support fourteen integral (1x12,2,3), excess 11 = 3+8; "
                 f"support thirteen integral (1x9,2,2,2,2), excess 12; support exactly "
                 f"twelve rational-only, excess 13; support eleven integral (1x8,2,2,3), "
                 f"excess 14 = 3+3+8); D4's joint orthogonal complement extended "
                 f"to dimension 22 (four independent directions A, B, C, D with "
                 f"eighteen-dimensional complement spanned by "
                 f"c1*=(1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1), c2*=e5, ..., c18*=e21; a fifth direction "
                 f"E=e5 kills c2* but none of the others); "
                 f"D1/D2 separated further jointly at twenty-five channels (thirty-one "
                 f"decompositions of 90 give the identical function 90 g^2). No full "
                 f"D-step is closed, no physical scheme is named, and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
