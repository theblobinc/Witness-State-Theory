"""Fourteenth pass over the two-loop steps D1-D4 (Tier T16.6).

Section 11.6.43 extended D1's polarisation substep to dimension 12,
extended D3's composition law to twelve insertions, separated D2 at
eleven pairs, separated D1/D2 jointly at eleven channels, and extended
D4's joint orthogonal complement to dimension 8 (four-dimensional).
This suite (Section 11.6.46) works those forms a fourteenth time:

  * D1 polarisation EXTENDED to dimension 13: polarisation recovers
    sym(M) for 13x13 M from the ninety-one probes Q(e_i), Q(e_i+e_j);
    the kernel is exactly the antisymmetric part, now a
    78-dimensional space (seventy-eight basis antisymmetric matrices).
  * D3's composition law EXTENDED to thirteen insertions on one line:
    prod(1+w_i) - 1 = e1+...+e13; at all-ones the increment is 8191,
    not the additive 13.  Separating counterpoint: at
    (-6,2,-2,-4,-2,1,1,2,4,1,1,1,1) the additive part e1 is exactly 0
    yet the increment is 43199, with every insertion nonzero.
  * D2 separated further at twelve pairs: the total 25 has the
    decompositions (5,0,...,0), (3,4,0,...,0), (1,2,2,4,0,...,0),
    (0,0,3,0,4,0,...,0), the rational (7/2,7/2,1/2,1/2,0,...,0), the
    eleven-nonzero integers (1,1,1,1,1,1,1,1,2,2,3,0) and the
    eleven-nonzero rational (1,1,1,1,1,1,1,1,1,12/5,16/5,0), and a
    twelve-nonzero RATIONAL decomposition
    (3/5,4/5,1,1,1,1,1,1,1,2,2,3) -- but NO twelve-nonzero integer
    decomposition: the exhaustive multiset scan finds exactly zero
    twelve-nonzero integer patterns (the excess 25-12=13 over the
    all-ones baseline is not a sum of the increments 3, 8, 15, ...),
    while the eleven-nonzero integer pattern remains unique.  Full
    support at twelve pairs is a rational-only phenomenon.
  * D4's complement EXTENDED to dimension 9: the four independent
    directions A=(1,0,0,0,0,0,0,0,1), B=(0,1,0,0,0,0,0,0,1),
    C=(0,0,1,0,0,0,0,0,1), D=(0,0,0,1,0,0,0,0,1) in a
    nine-coefficient space have the five-dimensional joint orthogonal
    complement spanned by c1*=(1,1,1,1,0,0,0,0,-1),
    c2*=(0,0,0,0,1,0,0,0,0), c3*=(0,0,0,0,0,1,0,0,0),
    c4*=(0,0,0,0,0,0,1,0,0) and c5*=(0,0,0,0,0,0,0,1,0).  A fifth
    direction E=(0,0,0,0,1,0,0,0,0) kills c2* (c2*.E = 1) but none of
    c1*, c3*, c4*, c5*: each added independent direction cuts the
    complement by one.
  * D1/D2 separated further at twelve channels: the total
    S = V + u1^2 + ... + u11^2 = 90 has fourteen distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop14-v1": accepted only with status
"fourteenth-pass-substeps-extended-d4-complement-dimension-9", the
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
N = 13

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation13():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 78)  # probes: 13 + 78 = 91; antisymmetric dimension 78
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2), F(2)]
        M = [[pool[(i * 3 + j * 5) % 13] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 78)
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
    ok(len(basis) == 78)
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

def main_insertion13():
    ok(line_inc([F(1)] * 13) == 8191)                 # thirteen same-line: 8191, not additive 13
    # full ternary grid on the first twelve insertions, the thirteenth
    # cycling deterministically through (-1, 0, 1) with the tuple sum;
    # integer arithmetic (the grid values are exact rationals)
    for w12 in itertools.product((0, 1, -1), repeat=12):
        w13 = (sum(w12) % 3) - 1
        ws = list(w12) + [w13]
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
        w13 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1), F(-1)]
        ok(len(w13) == 13)
        ok(line_inc(w13) == sum(elem_syms(w13)))
        ok(elem_syms_poly(w13) == elem_syms(w13))
    ws = [F(-6), F(2), F(-2), F(-4), F(-2), F(1), F(1), F(2), F(4), F(1), F(1), F(1), F(1)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-45), F(-70), F(543), F(1596), F(-795), F(-8070), F(-8904), F(5968), F(21840), F(20640), F(8960), F(1536)])
    ok(line_inc(ws) == F(43199))                      # yet the increment is 43199
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_twelve_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 11,
            (F(3), F(4)) + (z,) * 10,
            (F(1), F(2), F(2), F(4)) + (z,) * 8,
            (z, z, F(3), z, F(4)) + (z,) * 7,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 8,
            (F(1),) * 9 + (F(12, 5), F(16, 5)) + (z,),
            (F(1),) * 8 + (F(2), F(2), F(3)) + (z,),
            (F(3, 5), F(4, 5)) + (F(1),) * 7 + (F(2), F(2), F(3)),
            (F(-5),) + (z,) * 11]
    for r in reps:
        ok(len(r) == 12)
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 6)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[5] if v != 0]) == 11)   # eleven nonzero, rational
    ok(len([v for v in reps[6] if v != 0]) == 11)   # eleven nonzero, integer
    ok(len([v for v in reps[7] if v != 0]) == 12)   # twelve nonzero, rational only
    ok(all(v.denominator == 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[5]))
    ok(any(v.denominator != 1 for v in reps[7]))
    # (3/5)^2 + (4/5)^2 = 1: the twelfth pair is bought by splitting
    # one unit pair of the eleven-nonzero integer pattern
    ok(F(3, 5) ** 2 + F(4, 5) ** 2 == 1)
    # the exhaustive multiset scans: exactly one eleven-nonzero
    # integer pattern, and NO twelve-nonzero integer pattern
    pats11 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 11)
              if sum(v * v for v in combo) == 25]
    ok(pats11 == [(1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3)])
    pats12 = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 12)
              if sum(v * v for v in combo) == 25]
    ok(pats12 == [])
    # the arithmetic reason: over the all-ones baseline (square-sum
    # 12) the excess 13 is not a sum of increments v^2 - 1 in {3,8,15}
    incs = {v * v - 1 for v in (2, 3, 4)}
    ok(incs == {3, 8, 15})
    reachable = {0}
    for _ in range(12):
        reachable |= {r + i for r in list(reachable) for i in incs if r + i <= 13}
    ok(13 not in reachable)

def main_scheme_complement9():
    A = (F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    B = (F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    C = (F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(1))
    D = (F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(1))
    E = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0))
    c1 = (F(1), F(1), F(1), F(1), F(0), F(0), F(0), F(0), F(-1))
    c2 = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(0))
    c3 = (F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0))
    c4 = (F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0))
    c5 = (F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0))
    T = (F(5), F(1), F(4), F(2), F(3), F(6), F(7), F(8), F(9))
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (F(1) if i == j else F(0)))
    for cs in (c1, c2, c3, c4, c5):
        ok(cs != (F(0),) * 9)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(9)) == 0)
    ok(sum(c1[i] * T[i] for i in range(9)) == 3)
    ok(sum(c2[i] * T[i] for i in range(9)) == 3)
    ok(sum(c3[i] * T[i] for i in range(9)) == 6)
    ok(sum(c4[i] * T[i] for i in range(9)) == 7)
    ok(sum(c5[i] * T[i] for i in range(9)) == 8)
    for cs in (c1, c2, c3, c4, c5):
        v0 = sum(cs[i] * T[i] for i in range(9))
        for X in dirs:
            for s in GRID:
                shifted = tuple(T[i] + s * X[i] for i in range(9))
                ok(sum(cs[i] * shifted[i] for i in range(9)) == v0)  # invariant
    # the complement is exactly span(c1..c5): a combination is
    # orthogonal to all four directions iff it is (t,t,t,t,s,r,q,p,-t)
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=9):
        orth = all(sum(c[i] * X[i] for i in range(9)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[8])
        ok(orth == insp)
    # a fifth independent direction E kills c2 but none of c1, c3, c4, c5
    ok(sum(c1[i] * E[i] for i in range(9)) == 0)
    ok(sum(c2[i] * E[i] for i in range(9)) == 1)
    ok(sum(c3[i] * E[i] for i in range(9)) == 0)
    ok(sum(c4[i] * E[i] for i in range(9)) == 0)
    ok(sum(c5[i] * E[i] for i in range(9)) == 0)
    for s in GRID:
        shifted = tuple(T[i] + s * E[i] for i in range(9))
        ok(sum(c1[i] * shifted[i] for i in range(9)) == 3)          # c1 survives
        ok(sum(c2[i] * shifted[i] for i in range(9)) == 3 + s)      # c2 shifts
        ok(sum(c3[i] * shifted[i] for i in range(9)) == 6)          # c3 survives
        ok(sum(c4[i] * shifted[i] for i in range(9)) == 7)          # c4 survives
        ok(sum(c5[i] * shifted[i] for i in range(9)) == 8)          # c5 survives
    # per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1)), repeat=9):
        v0 = sum(c[i] * T[i] for i in range(9))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(9))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(9))
            ok((vX == v0) == (dX == 0))

def main_twelve_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 9,
               (F(9), F(9)) + (z,) * 10,
               (F(25), F(8), F(1)) + (z,) * 9,
               (F(40), F(7), F(1)) + (z,) * 9,
               (F(65), F(5)) + (z,) * 10,
               (F(49), F(6), F(2), F(1)) + (z,) * 8,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 6,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 6,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 3,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,) * 2,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1)) + (z,),
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, z, F(1))]
    for d in decomps:
        ok(len(d) == 12)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 14)
    ok(any(d[11] != 0 for d in decomps))               # a decomposition using u11
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-13-full-open",
    "D2_cubic_pair": "twelve-pair-total-separated-full-support-rational-only-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-thirteen-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-five-dimensional-in-dimension-9-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_13": True,
    "antisymmetric_kernel_in_dimension_13_has_dimension_78": True,
    "thirteen_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_thirteen_insertions_does_not_imply_vanishing_increment": True,
    "twelve_pair_total_25_has_twelve_nonzero_rational_but_no_twelve_nonzero_integer_decomposition": True,
    "four_scheme_directions_in_dimension_9_have_five_dimensional_joint_orthogonal_complement": True,
    "twelve_channel_total_90_has_fourteen_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop14-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "fourteenth-pass-substeps-extended-d4-complement-dimension-9"

def honest_records():
    base = {"format": "wst-two-loop14-v1",
            "status": "fourteenth-pass-substeps-extended-d4-complement-dimension-9",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation13()
    main_insertion13()
    main_twelve_pairs()
    main_scheme_complement9()
    main_twelve_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop14-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_FOURTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_fourteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.46 "
                 f"fourteenth pass over D1-D4: D1 polarisation extended to dimension 13 "
                 f"(ninety-one probes, antisymmetric kernel of dimension 78); D3 composition "
                 f"law extended to thirteen insertions (increment 8191 at all-ones; at "
                 f"(-6,2,-2,-4,-2,1,1,2,4,1,1,1,1) the additive part is 0 yet the increment "
                 f"is 43199); D2 separated further at twelve pairs (total 25 with a "
                 f"twelve-nonzero rational decomposition (3/5,4/5,1,1,1,1,1,1,1,2,2,3) but "
                 f"NO twelve-nonzero integer decomposition -- the exhaustive multiset scan "
                 f"finds zero patterns, since the excess 13 over the all-ones baseline is "
                 f"not a sum of the increments 3, 8, 15; the eleven-nonzero integer pattern "
                 f"(1,1,1,1,1,1,1,1,2,2,3) remains unique); D4's joint orthogonal complement "
                 f"extended to dimension 9 (four independent directions A, B, C, D with "
                 f"five-dimensional complement spanned by c1*=(1,1,1,1,0,0,0,0,-1), "
                 f"c2*=(0,0,0,0,1,0,0,0,0), c3*=(0,0,0,0,0,1,0,0,0), "
                 f"c4*=(0,0,0,0,0,0,1,0,0) and c5*=(0,0,0,0,0,0,0,1,0); a fifth direction "
                 f"E=(0,0,0,0,1,0,0,0,0) kills c2* but none of c1*, c3*, c4*, c5*); D1/D2 "
                 f"separated further jointly at twelve channels (fourteen decompositions "
                 f"of 90 give the identical function 90 g^2). No full D-step is closed, no "
                 f"physical scheme is named, and no two-loop coefficient is derived.\n")

if __name__ == "__main__":
    main()
