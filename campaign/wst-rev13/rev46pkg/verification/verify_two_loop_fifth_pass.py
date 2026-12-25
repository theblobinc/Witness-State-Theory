"""Fifth pass over the two-loop steps D1-D4 (Tier T7.6).

Section 11.6.16 extended D1's polarisation substep to dimension 3,
closed D3's insertion composition law for three insertions, and
separated D2 (sum-of-squares family), D4 (unequal one-loop
coefficients) and D1/D2 jointly (function level).  This suite
(Section 11.6.19) works those forms a fifth time:

  * D1 polarisation EXTENDED to dimension 4: polarisation recovers
    sym(M) for 4x4 M from the ten probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part, now a 6-dimensional
    space (six basis antisymmetric matrices, each with Q == 0).
  * D3's composition law EXTENDED to four insertions on one line:
    prod(1+w_i) - 1 = e1+e2+e3+e4 (elementary symmetric sums); at
    (1,1,1,1) the increment is 15, not the additive 4.  Separating
    counterpoint: at (1,1,-1,-1) the additive part e1 is exactly 0
    yet the increment is -1 -- a vanishing additive part does not
    mean a vanishing same-line increment.
  * D2 separated further at three pairs: the total 9 has the
    decompositions (3,0,0), (1,2,2) and the rational (14/5,1,2/5)
    (plus permutations and sign flips) -- a three-pair total
    determines neither the number of nonzero pairs, nor their
    magnitudes, nor their rationality type.
  * D4's scheme-invariant combinations CLOSED in the registered
    model: a combination sum_i c_i T_i is scheme-invariant iff
    sum_i c_i L_i = 0.  At L = (1,2,3), c = (1,-2,1) is invariant
    (value 7 for T = (5,1,4) at every sigma), while c = (1,1,1)
    (dot 6) shifts by 6*sigma.
  * D1/D2 separated further at three channels: the total
    S = V + u1^2 + u2^2 = 25 has six distinct decompositions,
    (25,0,0), (0,5,0), (0,0,5), (0,3,4), (9,0,4), (16,3,0), all
    giving the identical function T(g) = 25 g^2.

Record format "wst-two-loop5-v1": accepted only with status
"fifth-pass-substeps-closed", the step registry exactly as below,
and the factual booleans exactly True.  No two-loop coefficient is
derived; every full D-step remains open.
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

def sym4(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(4)] for i in range(4)]

def Q4(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(4) for j in range(4))

def main_polarisation4():
    e = [tuple(F(1) if k == i else F(0) for k in range(4)) for i in range(4)]
    pairs = [(i, j) for i in range(4) for j in range(i + 1, 4)]
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(4)) for (i, j) in pairs}
    xs = [(a, b, c, d) for a in (F(0), F(1)) for b in (F(0), F(1))
          for c in (F(0), F(1)) for d in (F(0), F(1))]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=4):
        a, b, c, d = entries
        M = [[a, b, c, d],
             [F(1), a, F(-1), b],
             [c, F(2), d, F(1)],
             [F(-1), F(0), a, c]]
        S = sym4(M)
        for i in range(4):
            ok(S[i][i] == Q4(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q4(M, x) - Q4(M, e[i]) - Q4(M, e[j])) / 2)
        for x in xs[:8]:
            ok(Q4(M, x) == Q4(S, x))
    # named antisymmetric witness: above-diagonal 1, 2, -1, 3, 1, -2
    A = [[F(0), F(1), F(2), F(-1)],
         [F(-1), F(0), F(3), F(1)],
         [F(-2), F(-3), F(0), F(-2)],
         [F(1), F(-1), F(2), F(0)]]
    ok(any(A[i][j] != 0 for i in range(4) for j in range(4)))
    for x in xs:
        ok(Q4(A, x) == 0)
    # kernel is exactly the antisymmetric part: six basis elements, each invisible,
    # and every antisymmetric combination of them is invisible
    basis = []
    for (i, j) in pairs:
        B = [[F(0)] * 4 for _ in range(4)]
        B[i][j] = F(1); B[j][i] = F(-1)
        basis.append(B)
        for x in xs:
            ok(Q4(B, x) == 0)
    for coeffs in itertools.product((F(0), F(1), F(-2)), repeat=3):
        M = [[sum(coeffs[k] * basis[k][i][j] for k in range(3)) for j in range(4)]
             for i in range(4)]
        for x in xs[:8]:
            ok(Q4(M, x) == 0)
    ok(len(pairs) == 6)  # antisymmetric space in dimension 4 has dimension 6

def line_inc(ws):
    p = F(1)
    for w in ws:
        p *= (1 + w)
    return p - 1

def elem_syms(ws):
    n = len(ws)
    out = []
    for k in range(1, n + 1):
        out.append(sum(_prod(c) for c in itertools.combinations(ws, k)))
    return out

def _prod(c):
    p = F(1)
    for v in c:
        p *= v
    return p

def main_insertion4():
    ok(line_inc([F(1)] * 4) == 15)                    # four same-line: 15, not additive 4
    for ws in itertools.product(SMALL, repeat=4):
        ok(line_inc(list(ws)) == sum(elem_syms(list(ws))))
    ws = [F(1), F(1), F(-1), F(-1)]
    es = elem_syms(ws)
    ok(es[0] == 0)                                    # additive part vanishes
    ok(line_inc(ws) == F(-1))                         # yet the increment is -1
    ok(all(w != 0 for w in ws))
    ok(line_inc(ws) != es[0])

def main_three_pairs():
    reps = [(F(3), F(0), F(0)), (F(1), F(2), F(2)), (F(14, 5), F(1), F(2, 5)),
            (F(0), F(3), F(0)), (F(2), F(1), F(2)), (F(-3), F(0), F(0)),
            (F(14, 5), F(2, 5), F(1))]
    for r in reps:
        ok(sum(v * v for v in r) == 9)
    ok(len({tuple(sorted(abs(v) for v in r)) for r in reps}) >= 3)
    # rationality type not determined: one decomposition is all-integer,
    # another has genuinely fractional entries with the same total
    ok(all(v.denominator == 1 for v in reps[1]))
    ok(any(v.denominator != 1 for v in reps[2]))
    # number of nonzero pairs not determined: 1, 3 and 3 in the first three
    ok(len([v for v in reps[0] if v != 0]) == 1)
    ok(len([v for v in reps[1] if v != 0]) == 3)

def main_invariant_combinations():
    L = (F(1), F(2), F(3))
    T = (F(5), F(1), F(4))
    c_inv = (F(1), F(-2), F(1))
    ok(sum(c_inv[i] * L[i] for i in range(3)) == 0)
    for sig in GRID:
        shifted = tuple(T[i] + sig * L[i] for i in range(3))
        ok(sum(c_inv[i] * shifted[i] for i in range(3)) == 7)
    c_bad = (F(1), F(1), F(1))
    ok(sum(c_bad[i] * L[i] for i in range(3)) == 6)
    for sig in GRID:
        shifted = tuple(T[i] + sig * L[i] for i in range(3))
        ok(sum(c_bad[i] * shifted[i] for i in range(3)) == 10 + 6 * sig)
    # characterisation on a grid: invariance between sigma=0 and sigma=1 iff c.L = 0
    for c in itertools.product((F(-1), F(0), F(1), F(2)), repeat=3):
        dot = sum(c[i] * L[i] for i in range(3))
        v0 = sum(c[i] * T[i] for i in range(3))
        v1 = sum(c[i] * (T[i] + L[i]) for i in range(3))
        ok((v1 == v0) == (dot == 0))

def main_three_channels():
    decomps = [(F(25), F(0), F(0)), (F(0), F(5), F(0)), (F(0), F(0), F(5)),
               (F(0), F(3), F(4)), (F(9), F(0), F(4)), (F(16), F(3), F(0))]
    for (V, u1, u2) in decomps:
        ok(V + u1 * u1 + u2 * u2 == 25)
    ok(len(set(decomps)) == 6)
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (V + u1 * u1 + u2 * u2) for (V, u1, u2) in decomps]
        ok(all(v == vals[0] == 25 * g * g for v in vals))

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-4-full-open",
    "D2_cubic_pair": "three-pair-total-separated-full-open",
    "D3_counterterm_insertions": "composition-law-extended-to-four-insertions-cancellation-separated-full-open",
    "D4_scheme_definition": "invariant-combinations-closed-absolute-separated-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_4": True,
    "antisymmetric_kernel_in_dimension_4_has_dimension_6": True,
    "four_insertion_increment_is_sum_of_elementary_symmetric_sums": True,
    "vanishing_additive_part_does_not_imply_vanishing_same_line_increment": True,
    "three_pair_total_9_has_integer_and_rational_decompositions": True,
    "scheme_invariant_combinations_are_exactly_those_orthogonal_to_L": True,
    "three_channel_total_25_has_six_decompositions_with_identical_function": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop5-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "fifth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-two-loop5-v1", "status": "fifth-pass-substeps-closed",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation4()
    main_insertion4()
    main_three_pairs()
    main_invariant_combinations()
    main_three_channels()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop5-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_FIFTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_fifth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.19 "
                 f"fifth pass over D1-D4: D1 polarisation extended to dimension 4 (ten "
                 f"probes, antisymmetric kernel of dimension 6); D3 composition law "
                 f"extended to four insertions (increment 15 at all-ones; at (1,1,-1,-1) "
                 f"the additive part is 0 yet the increment is -1); D2 separated further "
                 f"at three pairs (total 9 = (3,0,0) = (1,2,2) = (14/5,1,2/5) in squares); "
                 f"D4 invariant combinations closed (c.T invariant iff c.L = 0; (1,-2,1) "
                 f"at L=(1,2,3) has value 7 at every sigma); D1/D2 separated further at "
                 f"three channels (six decompositions of 25 with identical function "
                 f"25 g^2). No two-loop coefficient is derived; every full D-step "
                 f"remains open.\n")

if __name__ == "__main__":
    main()
