"""Thirteenth pass over the two-loop steps D1-D4 (Tier T15.6).

Section 11.6.40 extended D1's polarisation substep to dimension 11,
extended D3's composition law to eleven insertions, separated D2 at
ten pairs, separated D1/D2 jointly at ten channels, and extended
D4's joint orthogonal complement to dimension 7 (three-dimensional).
This suite (Section 11.6.43) works those forms a thirteenth time:

  * D1 polarisation EXTENDED to dimension 12: polarisation recovers
    sym(M) for 12x12 M from the seventy-eight probes Q(e_i),
    Q(e_i+e_j); the kernel is exactly the antisymmetric part, now a
    66-dimensional space (sixty-six basis antisymmetric matrices).
  * D3's composition law EXTENDED to twelve insertions on one line:
    prod(1+w_i) - 1 = e1+...+e12; at all-ones the increment is 4095,
    not the additive 12.  Separating counterpoint: at
    (-5,2,-2,-4,-2,1,1,2,4,1,1,1) the additive part e1 is exactly 0
    yet the increment is 17279, with every insertion nonzero.
  * D2 separated further at eleven pairs: the total 25 has the
    decompositions (5,0,...,0), (3,4,0,...,0), (1,2,2,4,0,...,0),
    (0,0,3,0,4,0,...,0), the rational (7/2,7/2,1/2,1/2,0,...,0), the
    eleven-nonzero integers (1,1,1,1,1,1,1,1,2,2,3) and the
    eleven-nonzero rational (1,1,1,1,1,1,1,1,1,12/5,16/5) -- an
    eleven-pair total determines neither the number of nonzero
    pairs, nor their magnitudes, nor their rationality type; the
    exhaustive multiset scan in the suite finds exactly one
    eleven-nonzero integer pattern.
  * D4's complement EXTENDED to dimension 8: the four independent
    directions A=(1,0,0,0,0,0,0,1), B=(0,1,0,0,0,0,0,1),
    C=(0,0,1,0,0,0,0,1), D=(0,0,0,1,0,0,0,1) in an eight-coefficient
    space have the four-dimensional joint orthogonal complement
    spanned by c1*=(1,1,1,1,0,0,0,-1), c2*=(0,0,0,0,1,0,0,0),
    c3*=(0,0,0,0,0,1,0,0) and c4*=(0,0,0,0,0,0,1,0).  A fifth
    direction E=(0,0,0,0,1,0,0,0) kills c2* (c2*.E = 1) but none of
    c1*, c3*, c4*: each added independent direction cuts the
    complement by one.
  * D1/D2 separated further at eleven channels: the total
    S = V + u1^2 + ... + u10^2 = 90 has thirteen distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop13-v1": accepted only with status
"thirteenth-pass-substeps-extended-d4-complement-dimension-8", the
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
N = 12

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation12():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 66)  # probes: 12 + 66 = 78; antisymmetric dimension 66
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3), F(-1, 2)]
        M = [[pool[(i * 3 + j * 5) % 12] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 66)
    ok(any(A[i][j] != 0 for i in range(N) for j in range(N)))
    for x in xs:
        ok(Q(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * N for _ in range(N)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q(B, x) == 0)
    ok(len(basis) == 66)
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

def main_insertion12():
    ok(line_inc([F(1)] * 12) == 4095)                 # twelve same-line: 4095, not additive 12
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=12):
        ws = list(ws)
        ok(line_inc(ws) == sum(elem_syms_poly(ws)))
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=6):
        ws = list(ws)
        ok(elem_syms_poly(ws) == elem_syms(ws))
    for ws in itertools.product(SMALL, repeat=4):
        w12 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3), F(1)]
        ok(line_inc(w12) == sum(elem_syms(w12)))
        ok(elem_syms_poly(w12) == elem_syms(w12))
    ws = [F(-5), F(2), F(-2), F(-4), F(-2), F(1), F(1), F(2), F(4), F(1), F(1), F(1)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-39), F(-40), F(459), F(936), F(-1341), F(-5184), F(-2520), F(6784), F(10800), F(6144), F(1280)])
    ok(line_inc(ws) == F(17279))                      # yet the increment is 17279
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_eleven_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 10,
            (F(3), F(4)) + (z,) * 9,
            (F(1), F(2), F(2), F(4)) + (z,) * 7,
            (z, z, F(3), z, F(4)) + (z,) * 6,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 7,
            (F(1),) * 9 + (F(12, 5), F(16, 5)),
            (F(1),) * 8 + (F(2), F(2), F(3)),
            (F(-5),) + (z,) * 10]
    for r in reps:
        ok(len(r) == 11)
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 6)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    for idx in (5, 6):
        ok(len([v for v in reps[idx] if v != 0]) == 11)   # eleven nonzero
    ok(all(v.denominator == 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[5]))
    # the exhaustive multiset scan finds exactly one eleven-nonzero
    # integer pattern with square-sum 25
    pats = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 11)
            if sum(v * v for v in combo) == 25]
    ok(pats == [(1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 3)])

def main_scheme_complement8():
    A = (F(1), F(0), F(0), F(0), F(0), F(0), F(0), F(1))
    B = (F(0), F(1), F(0), F(0), F(0), F(0), F(0), F(1))
    C = (F(0), F(0), F(1), F(0), F(0), F(0), F(0), F(1))
    D = (F(0), F(0), F(0), F(1), F(0), F(0), F(0), F(1))
    E = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0))
    c1 = (F(1), F(1), F(1), F(1), F(0), F(0), F(0), F(-1))
    c2 = (F(0), F(0), F(0), F(0), F(1), F(0), F(0), F(0))
    c3 = (F(0), F(0), F(0), F(0), F(0), F(1), F(0), F(0))
    c4 = (F(0), F(0), F(0), F(0), F(0), F(0), F(1), F(0))
    T = (F(5), F(1), F(4), F(2), F(3), F(6), F(7), F(8))
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (F(1) if i == j else F(0)))
    for cs in (c1, c2, c3, c4):
        ok(cs != (F(0),) * 8)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(8)) == 0)
    ok(sum(c1[i] * T[i] for i in range(8)) == 4)
    ok(sum(c2[i] * T[i] for i in range(8)) == 3)
    ok(sum(c3[i] * T[i] for i in range(8)) == 6)
    ok(sum(c4[i] * T[i] for i in range(8)) == 7)
    for cs in (c1, c2, c3, c4):
        v0 = sum(cs[i] * T[i] for i in range(8))
        for X in dirs:
            for s in GRID:
                shifted = tuple(T[i] + s * X[i] for i in range(8))
                ok(sum(cs[i] * shifted[i] for i in range(8)) == v0)  # invariant
    # the complement is exactly span(c1, c2, c3, c4): a combination is
    # orthogonal to all four directions iff it is (t,t,t,t,s,r,q,-t)
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=8):
        orth = all(sum(c[i] * X[i] for i in range(8)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[7])
        ok(orth == insp)
    # a fifth independent direction E kills c2 but none of c1, c3, c4
    ok(sum(c1[i] * E[i] for i in range(8)) == 0)
    ok(sum(c2[i] * E[i] for i in range(8)) == 1)
    ok(sum(c3[i] * E[i] for i in range(8)) == 0)
    ok(sum(c4[i] * E[i] for i in range(8)) == 0)
    for s in GRID:
        shifted = tuple(T[i] + s * E[i] for i in range(8))
        ok(sum(c1[i] * shifted[i] for i in range(8)) == 4)          # c1 survives
        ok(sum(c2[i] * shifted[i] for i in range(8)) == 3 + s)      # c2 shifts
        ok(sum(c3[i] * shifted[i] for i in range(8)) == 6)          # c3 survives
        ok(sum(c4[i] * shifted[i] for i in range(8)) == 7)          # c4 survives
    # per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=8):
        v0 = sum(c[i] * T[i] for i in range(8))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(8))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(8))
            ok((vX == v0) == (dX == 0))

def main_eleven_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 8,
               (F(9), F(9)) + (z,) * 9,
               (F(25), F(8), F(1)) + (z,) * 8,
               (F(40), F(7), F(1)) + (z,) * 8,
               (F(65), F(5)) + (z,) * 9,
               (F(49), F(6), F(2), F(1)) + (z,) * 7,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 5,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 5,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 3,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1)) + (z,) * 2,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1)) + (z,),
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, z, F(1))]
    for d in decomps:
        ok(len(d) == 11)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 13)
    ok(any(d[10] != 0 for d in decomps))               # a decomposition using u10
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-12-full-open",
    "D2_cubic_pair": "eleven-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-twelve-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-four-dimensional-in-dimension-8-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_12": True,
    "antisymmetric_kernel_in_dimension_12_has_dimension_66": True,
    "twelve_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_twelve_insertions_does_not_imply_vanishing_increment": True,
    "eleven_pair_total_25_has_eleven_nonzero_integer_and_rational_decompositions": True,
    "four_scheme_directions_in_dimension_8_have_four_dimensional_joint_orthogonal_complement": True,
    "eleven_channel_total_90_has_thirteen_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop13-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "thirteenth-pass-substeps-extended-d4-complement-dimension-8"

def honest_records():
    base = {"format": "wst-two-loop13-v1",
            "status": "thirteenth-pass-substeps-extended-d4-complement-dimension-8",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation12()
    main_insertion12()
    main_eleven_pairs()
    main_scheme_complement8()
    main_eleven_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop13-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_THIRTEENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_thirteenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.43 "
                 f"thirteenth pass over D1-D4: D1 polarisation extended to dimension 12 "
                 f"(seventy-eight probes, antisymmetric kernel of dimension 66); D3 composition "
                 f"law extended to twelve insertions (increment 4095 at all-ones; at "
                 f"(-5,2,-2,-4,-2,1,1,2,4,1,1,1) the additive part is 0 yet the increment is "
                 f"17279); D2 separated further at eleven pairs (total 25 with eleven-nonzero "
                 f"integer and rational decompositions; exactly one eleven-nonzero integer "
                 f"pattern (1,1,1,1,1,1,1,1,2,2,3)); D4's joint orthogonal complement extended "
                 f"to dimension 8 (four independent directions A, B, C, D with four-dimensional "
                 f"complement spanned by c1*=(1,1,1,1,0,0,0,-1), c2*=(0,0,0,0,1,0,0,0), "
                 f"c3*=(0,0,0,0,0,1,0,0) and c4*=(0,0,0,0,0,0,1,0); a fifth direction "
                 f"E=(0,0,0,0,1,0,0,0) kills c2* but none of c1*, c3*, c4*); D1/D2 separated "
                 f"further jointly at eleven channels (thirteen decompositions of 90 give the "
                 f"identical function 90 g^2). No full D-step is closed, no physical scheme is "
                 f"named, and no two-loop coefficient is derived.\n")

if __name__ == "__main__":
    main()
