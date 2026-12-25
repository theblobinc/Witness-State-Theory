"""Ninth pass over the two-loop steps D1-D4 (Tier T11.6).

Section 11.6.28 extended D1's polarisation substep to dimension 7,
extended D3's composition law to seven insertions, separated D4 by a
fourth scheme direction, and separated D2 (six pairs) and D1/D2
jointly (six channels).  This suite (Section 11.6.31) works those
forms a ninth time:

  * D1 polarisation EXTENDED to dimension 8: polarisation recovers
    sym(M) for 8x8 M from the thirty-six probes Q(e_i), Q(e_i+e_j);
    the kernel is exactly the antisymmetric part, now a
    28-dimensional space (twenty-eight basis antisymmetric matrices).
  * D3's composition law EXTENDED to eight insertions on one line:
    prod(1+w_i) - 1 = e1+...+e8; at all-ones the increment is 255,
    not the additive 8.  Separating counterpoint: at
    (-4,2,-2,-4,-2,3,4,3) the additive part e1 is exactly 0 yet the
    increment is 2159, with every insertion nonzero.
  * D2 separated further at seven pairs: the total 25 has the
    decompositions (5,0,0,0,0,0,0), (3,4,0,0,0,0,0),
    (1,2,2,4,0,0,0), (0,0,3,0,4,0,0), the rational
    (7/2,7/2,1/2,1/2,0,0,0), the seven-nonzero integer
    (4,2,1,1,1,1,1) and the seven-nonzero rational
    (3,5/2,2,3/2,3/2,1,1/2) -- a seven-pair total determines neither
    the number of nonzero pairs, nor their magnitudes, nor their
    rationality type; the exhaustive multiset scan in the suite
    finds exactly two seven-nonzero integer patterns.
  * D4's scheme group EXHAUSTED in dimension 4: L, M, N, P are a
    basis of Q^4 (determinant -8), so every fifth direction is a
    combination -- e.g. R = (1,0,0,1) = L/4 + M/4 + N/2 - P, under
    which c1 and c2 both shift by +sigma5.  A combination invariant
    under all four basis directions is orthogonal to a basis, hence
    zero: no nonzero combination of the four coefficients is
    invariant under the full scheme group.  Invariance content is
    exactly the joint orthogonal complement, and in dimension 4
    that complement is trivial once four independent directions
    are present.
  * D1/D2 separated further at seven channels: the total
    S = V + u1^2 + ... + u6^2 = 90 has nine distinct
    decompositions, all giving the identical function T(g) = 90 g^2.

Record format "wst-two-loop9-v1": accepted only with status
"ninth-pass-substeps-extended", the step registry exactly as
below, and the factual booleans exactly True.  No two-loop
coefficient is derived; every full D-step remains open.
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

def sym8(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(8)] for i in range(8)]

def Q8(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(8) for j in range(8))

def main_polarisation8():
    e = [tuple(F(1) if k == i else F(0) for k in range(8)) for i in range(8)]
    pairs = [(i, j) for i in range(8) for j in range(i + 1, 8)]
    ok(len(pairs) == 28)  # probes: 8 + 28 = 36; antisymmetric dimension 28
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(8)) for (i, j) in pairs}
    xs = [tuple(F(v) for v in bits) for bits in itertools.product((0, 1), repeat=8)]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=3):
        a, b, c = entries
        pool = [a, b, c, F(1), F(0), F(2), F(-1), F(-2)]
        M = [[pool[(i * 3 + j * 5) % 8] for j in range(8)] for i in range(8)]
        S = sym8(M)
        for i in range(8):
            ok(S[i][i] == Q8(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q8(M, x) - Q8(M, e[i]) - Q8(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q8(M, x) == Q8(S, x))
    # named antisymmetric witness: above-diagonal entries 1..28 pattern
    A = [[F(0)] * 8 for _ in range(8)]
    nxt = 1
    for (i, j) in pairs:
        A[i][j] = F(nxt); A[j][i] = F(-nxt); nxt += 1
    ok(nxt - 1 == 28)
    ok(any(A[i][j] != 0 for i in range(8) for j in range(8)))
    for x in xs:
        ok(Q8(A, x) == 0)
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * 8 for _ in range(8)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q8(B, x) == 0)
    ok(len(basis) == 28)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(8)]
             for i in range(8)]
        for x in xs[:8]:
            ok(Q8(M, x) == 0)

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

def main_insertion8():
    ok(line_inc([F(1)] * 8) == 255)                   # eight same-line: 255, not additive 8
    for ws in itertools.product((F(0), F(1), F(-1)), repeat=8):
        ws = list(ws)
        ok(elem_syms_poly(ws) == elem_syms(ws))
        ok(line_inc(ws) == sum(elem_syms_poly(ws)))
    for ws in itertools.product(SMALL, repeat=4):
        w8 = list(ws) + [F(1), F(-1), F(1, 2), F(2)]
        ok(line_inc(w8) == sum(elem_syms(w8)))
    ws = [F(-4), F(2), F(-2), F(-4), F(-2), F(3), F(4), F(3)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(es == [F(0), F(-39), F(-6), F(516), F(120), F(-2656), F(-384), F(4608)])
    ok(line_inc(ws) == F(2159))                       # yet the increment is 2159
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_seven_pairs():
    reps = [(F(5), F(0), F(0), F(0), F(0), F(0), F(0)),
            (F(3), F(4), F(0), F(0), F(0), F(0), F(0)),
            (F(1), F(2), F(2), F(4), F(0), F(0), F(0)),
            (F(0), F(0), F(3), F(0), F(4), F(0), F(0)),
            (F(7, 2), F(7, 2), F(1, 2), F(1, 2), F(0), F(0), F(0)),
            (F(3), F(5, 2), F(2), F(3, 2), F(3, 2), F(1), F(1, 2)),
            (F(4), F(2), F(1), F(1), F(1), F(1), F(1)),
            (F(-5), F(0), F(0), F(0), F(0), F(0), F(0))]
    for r in reps:
        ok(sum(v * v for v in r) == 25)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 5)
    ok(all(v.denominator == 1 for v in reps[2]))
    ok(any(v.denominator != 1 for v in reps[4]))
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 2)
    ok(len([v for v in reps[2] if v != 0]) == 4)
    ok(len([v for v in reps[5] if v != 0]) == 7)      # seven nonzero, rational
    ok(len([v for v in reps[6] if v != 0]) == 7)      # seven nonzero, integer
    ok(all(v.denominator == 1 for v in reps[6]))
    # the exhaustive multiset scan finds exactly two seven-nonzero
    # integer patterns with square-sum 25
    pats = [combo for combo in itertools.combinations_with_replacement((1, 2, 3, 4), 7)
            if sum(v * v for v in combo) == 25]
    ok(pats == [(1, 1, 1, 1, 1, 2, 4), (1, 2, 2, 2, 2, 2, 2)])

def det4(rows):
    total = F(0)
    for perm in itertools.permutations(range(4)):
        inv = sum(1 for i in range(4) for j in range(i + 1, 4) if perm[i] > perm[j])
        term = F(1)
        for i in range(4):
            term *= rows[i][perm[i]]
        total += term if inv % 2 == 0 else -term
    return total

def main_scheme_exhaustion():
    L = (F(1), F(2), F(3), F(4))
    M = (F(1), F(0), F(1), F(0))
    N = (F(1), F(1), F(0), F(0))
    P = (F(0), F(1), F(1), F(0))
    R = (F(1), F(0), F(0), F(1))
    T = (F(5), F(1), F(4), F(2))
    c1 = (F(1), F(-2), F(1), F(0))
    c2 = (F(2), F(1), F(0), F(-1))
    # L, M, N, P form a basis of Q^4: the determinant of the direction
    # matrix (columns L, M, N, P) is -8, nonzero
    cols = [[L[i], M[i], N[i], P[i]] for i in range(4)]
    ok(det4(cols) == -8)
    # the fifth direction R is a combination: R = L/4 + M/4 + N/2 - P
    combo = tuple(F(1, 4) * L[i] + F(1, 4) * M[i] + F(1, 2) * N[i] - P[i]
                  for i in range(4))
    ok(combo == R)
    ok(sum(c1[i] * L[i] for i in range(4)) == 0)
    ok(sum(c2[i] * L[i] for i in range(4)) == 0)
    ok(sum(c1[i] * T[i] for i in range(4)) == 7)
    ok(sum(c2[i] * T[i] for i in range(4)) == 9)
    ok(sum(c1[i] * M[i] for i in range(4)) == 2)
    ok(sum(c2[i] * M[i] for i in range(4)) == 2)
    ok(sum(c1[i] * N[i] for i in range(4)) == -1)
    ok(sum(c2[i] * N[i] for i in range(4)) == 3)
    ok(sum(c1[i] * P[i] for i in range(4)) == -1)
    ok(sum(c2[i] * P[i] for i in range(4)) == 1)
    ok(sum(c1[i] * R[i] for i in range(4)) == 1)
    ok(sum(c2[i] * R[i] for i in range(4)) == 1)
    for s1 in GRID:
        shifted = tuple(T[i] + s1 * L[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7)   # L-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9)
    for s5 in GRID:
        shifted = tuple(T[i] + s5 * R[i] for i in range(4))
        ok(sum(c1[i] * shifted[i] for i in range(4)) == 7 + s5)  # not R-invariant
        ok(sum(c2[i] * shifted[i] for i in range(4)) == 9 + s5)
    # full-group invariance forces the trivial combination: on the grid,
    # a combination is invariant under all of L, M, N, P iff it is zero
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=4):
        allinv = all(sum(c[i] * D[i] for i in range(4)) == 0 for D in (L, M, N, P))
        ok(allinv == (c == (F(0), F(0), F(0), F(0))))
    # and per-direction invariance is exactly orthogonality, for all five
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=4):
        v0 = sum(c[i] * T[i] for i in range(4))
        for D in (L, M, N, P, R):
            dD = sum(c[i] * D[i] for i in range(4))
            vD = sum(c[i] * (T[i] + D[i]) for i in range(4))
            ok((vD == v0) == (dD == 0))

def main_seven_channels():
    decomps = [(F(0), F(9), F(3), F(0), F(0), F(0), F(0)),
               (F(9), F(9), F(0), F(0), F(0), F(0), F(0)),
               (F(25), F(8), F(1), F(0), F(0), F(0), F(0)),
               (F(40), F(7), F(1), F(0), F(0), F(0), F(0)),
               (F(65), F(5), F(0), F(0), F(0), F(0), F(0)),
               (F(49), F(6), F(2), F(1), F(0), F(0), F(0)),
               (F(14), F(8), F(3), F(1), F(1), F(1), F(0)),
               (F(5), F(9), F(1), F(1), F(1), F(1), F(0)),
               (F(29), F(7), F(3), F(1), F(1), F(0), F(1))]
    for d in decomps:
        V, us = d[0], d[1:]
        ok(V + sum(u * u for u in us) == 90)
    ok(len(set(decomps)) == 9)
    ok(any(d[6] != 0 for d in decomps))               # a decomposition using u6
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (d[0] + sum(u * u for u in d[1:])) for d in decomps]
        ok(all(v == vals[0] == 90 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-8-full-open",
    "D2_cubic_pair": "seven-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-eight-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "scheme-group-exhausted-in-dimension-4-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_8": True,
    "antisymmetric_kernel_in_dimension_8_has_dimension_28": True,
    "eight_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_at_eight_insertions_does_not_imply_vanishing_increment": True,
    "seven_pair_total_25_has_seven_nonzero_integer_and_rational_decompositions": True,
    "four_independent_scheme_directions_exhaust_dimension_4_and_full_invariance_forces_the_trivial_combination": True,
    "seven_channel_total_90_has_nine_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop9-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "ninth-pass-substeps-extended"

def honest_records():
    base = {"format": "wst-two-loop9-v1", "status": "ninth-pass-substeps-extended",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation8()
    main_insertion8()
    main_seven_pairs()
    main_scheme_exhaustion()
    main_seven_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop9-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_NINTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_ninth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.31 "
                 f"ninth pass over D1-D4: D1 polarisation extended to dimension 8 "
                 f"(thirty-six probes, antisymmetric kernel of dimension 28); D3 composition "
                 f"law extended to eight insertions (increment 255 at all-ones; at "
                 f"(-4,2,-2,-4,-2,3,4,3) the additive part is 0 yet the increment is 2159); "
                 f"D2 separated further at seven pairs (total 25 with seven-nonzero "
                 f"integer and rational decompositions); D4's scheme "
                 f"group exhausted in dimension 4 (L, M, N, P a basis, determinant -8; the "
                 f"fifth direction R=(1,0,0,1) = L/4+M/4+N/2-P shifts c1 and c2 by +sigma5; "
                 f"full-group invariance forces the trivial combination); D1/D2 separated "
                 f"further jointly at seven channels (nine decompositions of 90 give the "
                 f"identical function 90 g^2). No full D-step is closed and no two-loop "
                 f"coefficient is derived.\n")

if __name__ == "__main__":
    main()
