"""Tenth pass over the two-loop steps D1-D4 (Tier T12.6).

Section 11.6.31 extended D1's polarisation substep to dimension 8,
extended D3's composition law to eight insertions, separated D2 at
seven pairs, separated D1/D2 jointly at seven channels, and closed
D4's dimension-4 question (the scheme group exhausted; full-group
invariance trivial).  This suite (Section 11.6.34) works those forms
a tenth time:

  * D1 polarisation EXTENDED to dimension 9: polarisation recovers
    sym(M) for 9x9 M from the forty-five probes Q(e_i), Q(e_i+e_j);
    the kernel is exactly the antisymmetric part, now a
    36-dimensional space (thirty-six basis antisymmetric matrices).
  * D3's composition law EXTENDED to nine insertions on one line:
    prod(1+w_i) - 1 = e1+...+e9; at all-ones the increment is 511,
    not the additive 9.  Separating counterpoint: at
    (-4,2,-2,-4,-2,1,2,4,3) the additive part e1 is exactly 0 yet
    the increment is 3239, with every insertion nonzero.
  * D2 separated further at eight pairs: the total 25 has the
    decompositions (5,0,0,0,0,0,0,0), (3,4,0,0,0,0,0,0),
    (1,2,2,4,0,0,0,0), (0,0,3,0,4,0,0,0), the rational
    (7/2,7/2,1/2,1/2,0,0,0,0), the eight-nonzero integer
    (3,2,2,2,1,1,1,1) and the eight-nonzero rational
    (7/2,5/2,3/2,1,1,1,1,1/2) -- an eight-pair total determines
    neither the number of nonzero pairs, nor their magnitudes, nor
    their rationality type; the exhaustive multiset scan in the
    suite finds exactly one eight-nonzero integer pattern.
  * D4's requirement MET at registered-model strength in dimension
    5: the four independent directions A=(1,0,0,0,1), B=(0,1,0,0,1),
    C=(0,0,1,0,1), D=(0,0,0,1,1) in a five-coefficient space have
    the nontrivial joint orthogonal complement spanned by
    c*=(1,1,1,1,-1) -- an absolute (full-group-invariant) content
    exists exactly because the directions present are fewer than
    the coefficients.  A fifth direction E=(1,1,1,1,1) would kill
    it (c*.E = 3): the complement is relative to the group present.
  * D1/D2 separated further at eight channels: the total
    S = V + u1^2 + ... + u7^2 = 90 has ten distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop10-v1": accepted only with status
"tenth-pass-substeps-extended-d4-complement-exhibited", the step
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

def sym9(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(9)] for i in range(9)]

def Q9(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(9) for j in range(9))

def main_polarisation9():
    e = [tuple(F(1) if k == i else F(0) for k in range(9)) for i in range(9)]
    pairs = [(i, j) for i in range(9) for j in range(i + 1, 9)]
    ok(len(pairs) == 36)  # probes: 9 + 36 = 45; antisymmetric dimension 36
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(9)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=9)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2), F(3)]
        M = [[pool[(i * 3 + j * 5) % 9] for j in range(9)] for i in range(9)]
        S = sym9(M)
        for i in range(9):
            ok(S[i][i] == Q9(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q9(M, x) - Q9(M, e[i]) - Q9(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q9(M, x) == Q9(S, x))
    # named antisymmetric witness: above-diagonal entries 1..36 pattern
    A = [[F(0)] * 9 for _ in range(9)]
    nxt = 1
    for (i, j) in pairs:
        A[i][j] = F(nxt); A[j][i] = F(-nxt); nxt += 1
    ok(nxt - 1 == 36)
    ok(any(A[i][j] != 0 for i in range(9) for j in range(9)))
    for x in xs:
        ok(Q9(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * 9 for _ in range(9)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q9(B, x) == 0)
    ok(len(basis) == 36)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(9)]
             for i in range(9)]
        for x in xs[:8]:
            ok(Q9(M, x) == 0)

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

def main_insertion9():
    ok(line_inc([F(1)] * 9) == 511)                   # nine same-line: 511, not additive 9
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=9):
        ws = list(ws)
        ok(line_inc(ws) == sum(elem_syms_poly(ws)))
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=6):
        ws = list(ws)
        ok(elem_syms_poly(ws) == elem_syms(ws))
    for ws in itertools.product(SMALL, repeat=4):
        w9 = list(ws) + [F(1), F(-1), F(1, 2), F(2), F(-2)]
        ok(line_inc(w9) == sum(elem_syms(w9)))
        ok(elem_syms_poly(w9) == elem_syms(w9))
    ws = [F(-4), F(2), F(-2), F(-4), F(-2), F(1), F(2), F(4), F(3)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-37), F(-12), F(456), F(288), F(-2128), F(-1728), F(3328), F(3072)])
    ok(line_inc(ws) == F(3239))                       # yet the increment is 3239
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_eight_pairs():
    reps = [(F(5), F(0), F(0), F(0), F(0), F(0), F(0), F(0)),
            (F(3), F(4), F(0), F(0), F(0), F(0), F(0), F(0)),
            (F(1), F(2), F(2), F(4), F(0), F(0), F(0), F(0)),
            (F(0), F(0), F(3), F(0), F(4), F(0), F(0), F(0)),
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2), F(0), F(0), F(0), F(0)),
            (F(7, 2), F(5, 2), F(3, 2), F(1), F(1), F(1), F(1), F(1, 2)),
            (F(3), F(2), F(2), F(2), F(1), F(1), F(1), F(1)),
            (F(-5), F(0), F(0), F(0), F(0), F(0), F(0), F(0))]
    for r in reps:
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 5)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[5] if v != 0]) == 8)      # eight nonzero, rational
    ok(len([v for v in reps[6] if v != 0]) == 8)      # eight nonzero, integer
    ok(all(v.denominator == 1 for v in reps[6]))
    # the exhaustive multiset scan finds exactly one eight-nonzero
    # integer pattern with square-sum 25
    pats = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 8)
            if sum(v * v for v in combo) == 25]
    ok(pats == [(1, 1, 1, 1, 2, 2, 2, 3)])

def main_scheme_complement5():
    A = (F(1), F(0), F(0), F(0), F(1))
    B = (F(0), F(1), F(0), F(0), F(1))
    C = (F(0), F(0), F(1), F(0), F(1))
    D = (F(0), F(0), F(0), F(1), F(1))
    E = (F(1), F(1), F(1), F(1), F(1))
    cstar = (F(1), F(1), F(1), F(1), F(-1))
    T = (F(5), F(1), F(4), F(2), F(3))
    dirs = (A, B, C, D)
    # the four directions are independent: their first four coordinates
    # are the identity minor (determinant 1)
    for i in range(4):
        for j, X in enumerate(dirs):
            ok(X[i] == (F(1) if i == j else F(0)))
    # c* is orthogonal to every direction present: it is a nonzero
    # full-group-invariant combination -- the joint orthogonal
    # complement is nontrivial in dimension 5 with four directions
    ok(cstar != (F(0),) * 5)
    for X in dirs:
        ok(sum(cstar[i] * X[i] for i in range(5)) == 0)
    ok(sum(cstar[i] * T[i] for i in range(5)) == 9)
    for X in dirs:
        for s in GRID:
            shifted = tuple(T[i] + s * X[i] for i in range(5))
            ok(sum(cstar[i] * shifted[i] for i in range(5)) == 9)  # invariant
    # the complement is exactly the span of c*: on the grid, a
    # combination is orthogonal to all four directions iff it is a
    # multiple of c*
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=5):
        orth = all(sum(c[i] * X[i] for i in range(5)) == 0 for X in dirs)
        mult = any(c == tuple(t * v for v in cstar) for t in (F(-1), F(0), F(1), F(2)))
        ok(orth == mult)
    # a fifth independent direction E kills c*: the complement is
    # relative to the group present, not absolute in itself
    ok(sum(cstar[i] * E[i] for i in range(5)) == 3)
    for s in GRID:
        shifted = tuple(T[i] + s * E[i] for i in range(5))
        ok(sum(cstar[i] * shifted[i] for i in range(5)) == 9 + 3 * s)
    # per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=5):
        v0 = sum(c[i] * T[i] for i in range(5))
        for X in (A, B, C, D, E):
            dX = sum(c[i] * X[i] for i in range(5))
            vX = sum(c[i] * (T[i] + X[i]) for i in range(5))
            ok((vX == v0) == (dX == 0))

def main_eight_channels():
    decomps = [(F(0), F(9), F(3), F(0), F(0), F(0), F(0), F(0)),
               (F(9), F(9), F(0), F(0), F(0), F(0), F(0), F(0)),
               (F(25), F(8), F(1), F(0), F(0), F(0), F(0), F(0)),
               (F(40), F(7), F(1), F(0), F(0), F(0), F(0), F(0)),
               (F(65), F(5), F(0), F(0), F(0), F(0), F(0), F(0)),
               (F(49), F(6), F(2), F(1), F(0), F(0), F(0), F(0)),
               (F(14), F(8), F(3), F(1), F(1), F(1), F(0), F(0)),
               (F(5), F(9), F(1), F(1), F(1), F(1), F(0), F(0)),
               (F(29), F(7), F(3), F(1), F(1), F(0), F(1), F(0)),
               (F(5), F(9), F(1), F(1), F(1), F(0), F(0), F(1))]
    for d in decomps:
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 10)
    ok(any(d[7] != 0 for d in decomps))               # a decomposition using u7
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-9-full-open",
    "D2_cubic_pair": "eight-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-nine-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "nontrivial-joint-orthogonal-complement-exhibited-in-dimension-5-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_9": True,
    "antisymmetric_kernel_in_dimension_9_has_dimension_36": True,
    "nine_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_nine_insertions_does_not_imply_vanishing_increment": True,
    "eight_pair_total_25_has_eight_nonzero_integer_and_rational_decompositions": True,
    "four_scheme_directions_in_dimension_5_have_nontrivial_joint_orthogonal_complement_spanned_by_cstar": True,
    "eight_channel_total_90_has_ten_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop10-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "tenth-pass-substeps-extended-d4-complement-exhibited"

def honest_records():
    base = {"format": "wst-two-loop10-v1",
            "status": "tenth-pass-substeps-extended-d4-complement-exhibited",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation9()
    main_insertion9()
    main_eight_pairs()
    main_scheme_complement5()
    main_eight_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop10-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_TENTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_tenth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.34 "
                 f"tenth pass over D1-D4: D1 polarisation extended to dimension 9 "
                 f"(forty-five probes, antisymmetric kernel of dimension 36); D3 composition "
                 f"law extended to nine insertions (increment 511 at all-ones; at "
                 f"(-4,2,-2,-4,-2,1,2,4,3) the additive part is 0 yet the increment is 3239); "
                 f"D2 separated further at eight pairs (total 25 with eight-nonzero "
                 f"integer and rational decompositions; exactly one eight-nonzero integer "
                 f"pattern); D4's nontrivial-complement requirement exhibited in dimension 5 "
                 f"(four independent directions A, B, C, D with joint orthogonal complement "
                 f"spanned by c*=(1,1,1,1,-1); a fifth direction E=(1,1,1,1,1) would kill "
                 f"c*, c*.E=3); D1/D2 separated further jointly at eight channels (ten "
                 f"decompositions of 90 give the identical function 90 g^2). No full D-step "
                 f"is closed and no two-loop coefficient is derived.\n")

if __name__ == "__main__":
    main()
