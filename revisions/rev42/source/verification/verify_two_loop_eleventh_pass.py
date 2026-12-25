"""Eleventh pass over the two-loop steps D1-D4 (Tier T13.6).

Section 11.6.34 extended D1's polarisation substep to dimension 9,
extended D3's composition law to nine insertions, separated D2 at
eight pairs, separated D1/D2 jointly at eight channels, and exhibited
D4's nontrivial joint orthogonal complement in dimension 5.  This
suite (Section 11.6.37) works those forms an eleventh time:

  * D1 polarisation EXTENDED to dimension 10: polarisation recovers
    sym(M) for 10x10 M from the fifty-five probes Q(e_i), Q(e_i+e_j);
    the kernel is exactly the antisymmetric part, now a
    45-dimensional space (forty-five basis antisymmetric matrices).
  * D3's composition law EXTENDED to ten insertions on one line:
    prod(1+w_i) - 1 = e1+...+e10; at all-ones the increment is 1023,
    not the additive 10.  Separating counterpoint: at
    (-4,2,-2,-4,-2,1,2,4,1,2) the additive part e1 is exactly 0 yet
    the increment is 4859, with every insertion nonzero.
  * D2 separated further at nine pairs: the total 25 has the
    decompositions (5,0,0,0,0,0,0,0,0), (3,4,0,0,0,0,0,0,0),
    (1,2,2,4,0,0,0,0,0), (0,0,3,0,4,0,0,0,0), the rational
    (7/2,7/2,1/2,1/2,0,0,0,0,0), the nine-nonzero integer
    (1,1,1,1,1,1,1,3,3) and the nine-nonzero rational
    (1,1,1,1,2,2,2,9/5,12/5) -- a nine-pair total determines
    neither the number of nonzero pairs, nor their magnitudes, nor
    their rationality type; the exhaustive multiset scan in the
    suite finds exactly one nine-nonzero integer pattern.
  * D4's complement EXTENDED to dimension 6: the four independent
    directions A=(1,0,0,0,0,1), B=(0,1,0,0,0,1), C=(0,0,1,0,0,1),
    D=(0,0,0,1,0,1) in a six-coefficient space have the
    two-dimensional joint orthogonal complement spanned by
    c1*=(1,1,1,1,0,-1) and c2*=(0,0,0,0,1,0).  A fifth direction
    E=(0,0,0,0,1,0) kills c2* (c2*.E = 1) but not c1* (c1*.E = 0):
    each added independent direction cuts the complement by one.
  * D1/D2 separated further at nine channels: the total
    S = V + u1^2 + ... + u8^2 = 90 has eleven distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop11-v1": accepted only with status
"eleventh-pass-substeps-extended-d4-complement-dimension-6", the step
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

def sym10(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(10)] for i in range(10)]

def Q10(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(10) for j in range(10))

def main_polarisation10():
    e = [tuple(F(1) if k == i else F(0) for k in range(10)) for i in range(10)]
    pairs = [(i, j) for i in range(10) for j in range(i + 1, 10)]
    ok(len(pairs) == 45)  # probes: 10 + 45 = 55; antisymmetric dimension 45
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(10)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=10)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2), F(3), F(1, 2)]
        M = [[pool[(i * 3 + j * 5) % 10] for j in range(10)] for i in range(10)]
        S = sym10(M)
        for i in range(10):
            ok(S[i][i] == Q10(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q10(M, x) - Q10(M, e[i]) - Q10(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q10(M, x) == Q10(S, x))
    # named antisymmetric witness: above-diagonal entries 1..45 pattern
    A = [[F(0)] * 10 for _ in range(10)]
    nxt = 1
    for (i, j) in pairs:
        A[i][j] = F(nxt); A[j][i] = F(-nxt); nxt += 1
    ok(nxt - 1 == 45)
    ok(any(A[i][j] != 0 for i in range(10) for j in range(10)))
    for x in xs:
        ok(Q10(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * 10 for _ in range(10)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q10(B, x) == 0)
    ok(len(basis) == 45)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(10)]
             for i in range(10)]
        for x in xs[:8]:
            ok(Q10(M, x) == 0)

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
    # coefficients of prod(1 + w_i x), computed by polynomial multiplication;
    # cross-checked against the combination definition on the grids below
    coeff = [F(1)]
    for w in ws:
        coeff = coeff + [F(0)]
        for k in range(len(coeff) - 1, 0, -1):
            coeff[k] += w * coeff[k - 1]
    return coeff[1:]

def main_insertion10():
    ok(line_inc([F(1)] * 10) == 1023)                 # ten same-line: 1023, not additive 10
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=10):
        ws = list(ws)
        ok(line_inc(ws) == sum(elem_syms_poly(ws)))
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=6):
        ws = list(ws)
        ok(elem_syms_poly(ws) == elem_syms(ws))
    for ws in itertools.product(SMALL, repeat=4):
        w10 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2), F(3)]
        ok(line_inc(w10) == sum(elem_syms(w10)))
        ok(elem_syms_poly(w10) == elem_syms(w10))
    ws = [F(-4), F(2), F(-2), F(-4), F(-2), F(1), F(2), F(4), F(1), F(2)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-35), F(-18), F(400), F(432), F(-1648), F(-2592), F(1664), F(4608), F(2048)])
    ok(line_inc(ws) == F(4859))                       # yet the increment is 4859
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_nine_pairs():
    reps = [(F(5), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
            (F(3), F(4), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
            (F(1), F(2), F(2), F(4), F(0), F(0), F(0), F(0), F(0)),
            (F(0), F(0), F(3), F(0), F(4), F(0), F(0), F(0), F(0)),
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2), F(0), F(0), F(0), F(0), F(0)),
            (F(1), F(1), F(1), F(1), F(2), F(2), F(2), F(9, 5), F(12, 5)),
            (F(1), F(1), F(1), F(1), F(1), F(1), F(1), F(3), F(3)),
            (F(-5), F(0), F(0), F(0), F(0), F(0), F(0), F(0), F(0))]
    for r in reps:
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 5)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[5] if v != 0]) == 9)      # nine nonzero, rational
    ok(len([v for v in reps[6] if v != 0]) == 9)      # nine nonzero, integer
    ok(all(v.denominator == 1 for v in reps[6]))
    ok(any(v.denominator != 1 for v in reps[5]))
    # the exhaustive multiset scan finds exactly one nine-nonzero
    # integer pattern with square-sum 25
    pats = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 9)
            if sum(v * v for v in combo) == 25]
    ok(pats == [(1, 1, 1, 1, 1, 1, 1, 3, 3)])

def main_scheme_complement6():
    A = (F(1), F(0), F(0), F(0), F(0), F(1))
    B = (F(0), F(1), F(0), F(0), F(0), F(1))
    C = (F(0), F(0), F(1), F(0), F(0), F(1))
    D = (F(0), F(0), F(0), F(1), F(0), F(1))
    E = (F(0), F(0), F(0), F(0), F(1), F(0))
    c1 = (F(1), F(1), F(1), F(1), F(0), F(-1))
    c2 = (F(0), F(0), F(0), F(0), F(1), F(0))
    T = (F(5), F(1), F(4), F(2), F(3), F(6))
    dirs = (A, B, C, D)
    # the four directions are independent: their first four coordinates
    # (rows 1-4, columns A-D) are the identity minor (determinant 1)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (F(1) if i == j else F(0)))
    # c1 and c2 are both orthogonal to every direction present and are
    # independent: the joint orthogonal complement is two-dimensional
    ok(c1 != (F(0),) * 6)
    ok(c2 != (F(0),) * 6)
    for cs in (c1, c2):
        for X in dirs:
            ok(sum(cs[i] * X[i] for i in range(6)) == 0)
    ok(sum(c1[i] * T[i] for i in range(6)) == 6)
    ok(sum(c2[i] * T[i] for i in range(6)) == 3)
    for cs in (c1, c2):
        v0 = sum(cs[i] * T[i] for i in range(6))
        for X in dirs:
            for s in GRID:
                shifted = tuple(T[i] + s * X[i] for i in range(6))
                ok(sum(cs[i] * shifted[i] for i in range(6)) == v0)  # invariant
    # the complement is exactly span(c1, c2): on the grid, a combination
    # is orthogonal to all four directions iff it is (t,t,t,t,s,-t)
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=6):
        orth = all(sum(c[i] * X[i] for i in range(6)) == 0 for X in dirs)
        insp = (c[0] == c[1] == c[2] == c[3] == -c[5])
        ok(orth == insp)
    # a fifth independent direction E kills c2 but not c1: each added
    # independent direction cuts the complement by exactly one
    ok(sum(c1[i] * E[i] for i in range(6)) == 0)
    ok(sum(c2[i] * E[i] for i in range(6)) == 1)
    for s in GRID:
        shifted = tuple(T[i] + s * E[i] for i in range(6))
        ok(sum(c1[i] * shifted[i] for i in range(6)) == 6)          # c1 survives
        ok(sum(c2[i] * shifted[i] for i in range(6)) == 3 + s)      # c2 shifts
    # per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=6):
        v0 = sum(c[i] * T[i] for i in range(6))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(6))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(6))
            ok((vX == v0) == (dX == 0))

def main_nine_channels():
    decomps = [(F(0), F(9), F(3), F(0), F(0), F(0), F(0), F(0), F(0)),
               (F(9), F(9), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
               (F(25), F(8), F(1), F(0), F(0), F(0), F(0), F(0), F(0)),
               (F(40), F(7), F(1), F(0), F(0), F(0), F(0), F(0), F(0)),
               (F(65), F(5), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
               (F(49), F(6), F(2), F(1), F(0), F(0), F(0), F(0), F(0)),
               (F(14), F(8), F(3), F(1), F(1), F(1), F(0), F(0), F(0)),
               (F(5), F(9), F(1), F(1), F(1), F(1), F(0), F(0), F(0)),
               (F(29), F(7), F(3), F(1), F(1), F(0), F(1), F(0), F(0)),
               (F(5), F(9), F(1), F(1), F(1), F(0), F(0), F(1), F(0)),
               (F(5), F(9), F(1), F(1), F(1), F(0), F(0), F(0), F(1))]
    for d in decomps:
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 11)
    ok(any(d[8] != 0 for d in decomps))               # a decomposition using u8
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-10-full-open",
    "D2_cubic_pair": "nine-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-ten-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "joint-orthogonal-complement-two-dimensional-in-dimension-6-physical-scheme-unnamed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_10": True,
    "antisymmetric_kernel_in_dimension_10_has_dimension_45": True,
    "ten_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_ten_insertions_does_not_imply_vanishing_increment": True,
    "nine_pair_total_25_has_nine_nonzero_integer_and_rational_decompositions": True,
    "four_scheme_directions_in_dimension_6_have_two_dimensional_joint_orthogonal_complement": True,
    "nine_channel_total_90_has_eleven_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop11-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "eleventh-pass-substeps-extended-d4-complement-dimension-6"

def honest_records():
    base = {"format": "wst-two-loop11-v1",
            "status": "eleventh-pass-substeps-extended-d4-complement-dimension-6",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation10()
    main_insertion10()
    main_nine_pairs()
    main_scheme_complement6()
    main_nine_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop11-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_ELEVENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_eleventh_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.37 "
                 f"eleventh pass over D1-D4: D1 polarisation extended to dimension 10 "
                 f"(fifty-five probes, antisymmetric kernel of dimension 45); D3 composition "
                 f"law extended to ten insertions (increment 1023 at all-ones; at "
                 f"(-4,2,-2,-4,-2,1,2,4,1,2) the additive part is 0 yet the increment is 4859); "
                 f"D2 separated further at nine pairs (total 25 with nine-nonzero "
                 f"integer and rational decompositions; exactly one nine-nonzero integer "
                 f"pattern (1,1,1,1,1,1,1,3,3)); D4's joint orthogonal complement extended "
                 f"to dimension 6 (four independent directions A, B, C, D with two-dimensional "
                 f"complement spanned by c1*=(1,1,1,1,0,-1) and c2*=(0,0,0,0,1,0); a fifth "
                 f"direction E=(0,0,0,0,1,0) kills c2* but not c1*); D1/D2 separated further "
                 f"jointly at nine channels (eleven decompositions of 90 give the identical "
                 f"function 90 g^2). No full D-step is closed, no physical scheme is named, "
                 f"and no two-loop coefficient is derived.\n")

if __name__ == "__main__":
    main()
