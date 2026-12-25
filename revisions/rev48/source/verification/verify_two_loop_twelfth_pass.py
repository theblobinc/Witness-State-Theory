"""Twelfth pass over the two-loop steps D1-D4 (Tier T14.6).

Section 11.6.37 extended D1's polarisation substep to dimension 10,
extended D3's composition law to ten insertions, separated D2 at nine
pairs, separated D1/D2 jointly at nine channels, and extended D4's
joint orthogonal complement to dimension 6 (two-dimensional).  This
suite (Section 11.6.40) works those forms a twelfth time:

  * D1 polarisation EXTENDED to dimension 11: polarisation recovers
    sym(M) for 11x11 M from the sixty-six probes Q(e_i), Q(e_i+e_j);
    the kernel is exactly the antisymmetric part, now a
    55-dimensional space (fifty-five basis antisymmetric matrices).
  * D3's composition law EXTENDED to eleven insertions on one line:
    prod(1+w_i) - 1 = e1+...+e11; at all-ones the increment is 2047,
    not the additive 11.  Separating counterpoint: at
    (-4,2,-2,-4,-2,1,1,2,4,1,1) the additive part e1 is exactly 0 yet
    the increment is 6479, with every insertion nonzero.
  * D2 separated further at ten pairs: the total 25 has the
    decompositions (5,0,...,0), (3,4,0,...,0), (1,2,2,4,0,...,0),
    (0,0,3,0,4,0,...,0), the rational (7/2,7/2,1/2,1/2,0,...,0), the
    ten-nonzero integers (1,1,1,1,1,1,1,1,1,4) and
    (1,1,1,1,1,2,2,2,2,2) and the ten-nonzero rational
    (1,1,1,1,1,1,1,1,13/5,16/5) -- a ten-pair total determines
    neither the number of nonzero pairs, nor their magnitudes, nor
    their rationality type; the exhaustive multiset scan in the
    suite finds exactly two ten-nonzero integer patterns.
  * D4's complement EXTENDED to dimension 7: the four independent
    directions A=(1,0,0,0,0,0,1), B=(0,1,0,0,0,0,1),
    C=(0,0,1,0,0,0,1), D=(0,0,0,1,0,0,1) in a seven-coefficient
    space have the three-dimensional joint orthogonal complement
    spanned by c1*=(1,1,1,1,0,0,-1), c2*=(0,0,0,0,1,0,0) and
    c3*=(0,0,0,0,0,1,0).  A fifth direction E=(0,0,0,0,1,0,0)
    kills c2* (c2*.E = 1) but neither c1* nor c3*: each added
    independent direction cuts the complement by one.
  * D1/D2 separated further at ten channels: the total
    S = V + u1^2 + ... + u9^2 = 90 has twelve distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop12-v1": accepted only with status
"twelfth-pass-substeps-extended-d4-complement-dimension-7", the step
registry exactly as below, and the factual booleans exactly True.
No two-loop coefficient is derived; every full D-step remains open.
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
N = 11

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(N)] for i in range(N)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(N) for j in range(N))

def main_polarisation11():
    e = [tuple(F(1) if k == i else F(0) for k in range(N)) for i in range(N)]
    pairs = [(i, j) for i in range(N) for j in range(i + 1, N)]
    ok(len(pairs) == 55)  # probes: 11 + 55 = 66; antisymmetric dimension 55
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(N)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=N)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2), F(-3)]
        M = [[pool[(i * 3 + j * 5) % 11] for j in range(N)] for i in range(N)]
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
    ok(nxt - 1 == 55)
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
    ok(len(basis) == 55)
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

def main_insertion11():
    ok(line_inc([F(1)] * 11) == 2047)                 # eleven same-line: 2047, not additive 11
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=11):
        ws = list(ws)
        ok(line_inc(ws) == sum(elem_syms_poly(ws)))
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=6):
        ws = list(ws)
        ok(elem_syms_poly(ws) == elem_syms(ws))
    for ws in itertools.product(SMALL, repeat=4):
        w11 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3), F(-3)]
        ok(line_inc(w11) == sum(elem_syms(w11)))
        ok(elem_syms_poly(w11) == elem_syms(w11))
    ws = [F(-4), F(2), F(-2), F(-4), F(-2), F(1), F(1), F(2), F(4), F(1), F(1)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-34), F(-20), F(369), F(476), F(-1336), F(-2784), F(400), F(4544), F(3840), F(1024)])
    ok(line_inc(ws) == F(6479))                       # yet the increment is 6479
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_ten_pairs():
    z = F(0)
    reps = [(F(5),) + (z,) * 9,
            (F(3), F(4)) + (z,) * 8,
            (F(1), F(2), F(2), F(4)) + (z,) * 6,
            (z, z, F(3), z, F(4)) + (z,) * 5,
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2)) + (z,) * 6,
            (F(1),) * 8 + (F(13, 5), F(16, 5)),
            (F(1),) * 9 + (F(4),),
            (F(1),) * 5 + (F(2),) * 5,
            (F(-5),) + (z,) * 9]
    for r in reps:
        ok(len(r) == 10)
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 6)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    for idx in (5, 6, 7):
        ok(len([v for v in reps[idx] if v != 0]) == 10)   # ten nonzero
    ok(all(v.denominator == 1 for v in reps[6]))
    ok(all(v.denominator == 1 for v in reps[7]))
    ok(any(v.denominator != 1 for v in reps[5]))
    # the exhaustive multiset scan finds exactly two ten-nonzero
    # integer patterns with square-sum 25
    pats = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 10)
            if sum(v * v for v in combo) == 25]
    ok(pats == [(1, 1, 1, 1, 1, 1, 1, 1, 1, 4), (1, 1, 1, 1, 1, 2, 2, 2, 2, 2)])

def main_scheme_complement7():
    A = (F(1), F(0), F(0), F(0), F(0), F(0), F(1))
    B = (F(0), F(1), F(0), F(0), F(0), F(0), F(1))
    C = (F(0), F(0), F(1), F(0), F(0), F(0), F(1))
    D = (F(0), F(0), F(0), F(1), F(0), F(0), F(1))
    E = (F(0), F(0), F(0), F(0), F(1), F(0), F(0))
    c1 = (F(1), F(1), F(1), F(1), F(0), F(0), F(-1))
    c2 = (F(0), F(0), F(0), F(0), F(1), F(0), F(0))
    c3 = (F(0), F(0), F(0), F(0), F(0), F(1), F(0))
    T = (F(5), F(1), F(4), F(2), F(3), F(6), F(7))
    dirs = (A, B, C, D)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (F(1) if i == j else F(0)))
    for cs in (c1, c2, c3):
        ok(cs != (F(0),) * 7)
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(7)) == 0)
    ok(sum(c1[i] * T[i] for i in range(7)) == 5)
    ok(sum(c2[i] * T[i] for i in range(7)) == 3)
    ok(sum(c3[i] * T[i] for i in range(7)) == 6)
    for cs in (c1, c2, c3):
        v0 = sum(cs[i] * T[i] for i in range(7))
        for X in dirs:
            for s in GRID:
                shifted = tuple(T[i] + s * X[i] for i in range(7))
                ok(sum(cs[i] * shifted[i] for i in range(7)) == v0)  # invariant
    # the complement is exactly span(c1, c2, c3): a combination is
    # orthogonal to all four directions iff it is (t,t,t,t,s,r,-t)
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=7):
        orth = all(sum(c[i] * X[i] for i in range(7)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[6])
        ok(orth == insp)
    # a fifth independent direction E kills c2 but neither c1 nor c3
    ok(sum(c1[i] * E[i] for i in range(7)) == 0)
    ok(sum(c2[i] * E[i] for i in range(7)) == 1)
    ok(sum(c3[i] * E[i] for i in range(7)) == 0)
    for s in GRID:
        shifted = tuple(T[i] + s * E[i] for i in range(7))
        ok(sum(c1[i] * shifted[i] for i in range(7)) == 5)          # c1 survives
        ok(sum(c2[i] * shifted[i] for i in range(7)) == 3 + s)      # c2 shifts
        ok(sum(c3[i] * shifted[i] for i in range(7)) == 6)          # c3 survives
    # per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=7):
        v0 = sum(c[i] * T[i] for i in range(7))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(7))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(7))
            ok((vX == v0) == (dX == 0))

def main_ten_channels():
    z = F(0)
    decomps = [(F(0), F(9), F(3)) + (z,) * 7,
               (F(9), F(9)) + (z,) * 8,
               (F(25), F(8), F(1)) + (z,) * 7,
               (F(40), F(7), F(1)) + (z,) * 7,
               (F(65), F(5)) + (z,) * 8,
               (F(49), F(6), F(2), F(1)) + (z,) * 6,
               (F(14), F(8), F(3), F(1), F(1), F(1)) + (z,) * 4,
               (F(5), F(9), F(1), F(1), F(1), F(1)) + (z,) * 4,
               (F(29), F(7), F(3), F(1), F(1), z, F(1)) + (z,) * 3,
               (F(5), F(9), F(1), F(1), F(1), z, z, F(1)) + (z,) * 2,
               (F(5), F(9), F(1), F(1), F(1), z, z, z, F(1), z),
               (F(5), F(9), F(1), F(1), F(1), z, z, z, z, F(1))]
    for d in decomps:
        ok(len(d) == 10)
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 12)
    ok(any(d[9] != 0 for d in decomps))               # a decomposition using u9
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-11-full-open",
    "D2_cubic_pair": "ten-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-eleven-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-three-dimensional-in-dimension-7-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_11": True,
    "antisymmetric_kernel_in_dimension_11_has_dimension_55": True,
    "eleven_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_eleven_insertions_does_not_imply_vanishing_increment": True,
    "ten_pair_total_25_has_ten_nonzero_integer_and_rational_decompositions": True,
    "four_scheme_directions_in_dimension_7_have_three_dimensional_joint_orthogonal_complement": True,
    "ten_channel_total_90_has_twelve_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop12-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "twelfth-pass-substeps-extended-d4-complement-dimension-7"

def honest_records():
    base = {"format": "wst-two-loop12-v1",
            "status": "twelfth-pass-substeps-extended-d4-complement-dimension-7",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation11()
    main_insertion11()
    main_ten_pairs()
    main_scheme_complement7()
    main_ten_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop12-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_TWELFTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_twelfth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.40 "
                 f"twelfth pass over D1-D4: D1 polarisation extended to dimension 11 "
                 f"(sixty-six probes, antisymmetric kernel of dimension 55); D3 composition "
                 f"law extended to eleven insertions (increment 2047 at all-ones; at "
                 f"(-4,2,-2,-4,-2,1,1,2,4,1,1) the additive part is 0 yet the increment is 6479); "
                 f"D2 separated further at ten pairs (total 25 with ten-nonzero "
                 f"integer and rational decompositions; exactly two ten-nonzero integer "
                 f"patterns (1,1,1,1,1,1,1,1,1,4) and (1,1,1,1,1,2,2,2,2,2)); D4's joint "
                 f"orthogonal complement extended to dimension 7 (four independent directions "
                 f"A, B, C, D with three-dimensional complement spanned by c1*=(1,1,1,1,0,0,-1), "
                 f"c2*=(0,0,0,0,1,0,0) and c3*=(0,0,0,0,0,1,0); a fifth direction "
                 f"E=(0,0,0,0,1,0,0) kills c2* but neither c1* nor c3*); D1/D2 separated further "
                 f"jointly at ten channels (twelve decompositions of 90 give the identical "
                 f"function 90 g^2). No full D-step is closed, no physical scheme is named, "
                 f"and no two-loop coefficient is derived.\n")

if __name__ == "__main__":
    main()
