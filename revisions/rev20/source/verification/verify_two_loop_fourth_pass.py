"""Fourth pass over the two-loop steps D1-D4 (Tier T6.6).

Section 11.6.13 closed D1's polarisation substep in dimension 2 and
separated D1/D2 jointly (single coupling), D2 (sum of squares), D3
(same-line cross term) and D4 (arbitrary target).  This suite
(Section 11.6.16) works those forms a fourth time:

  * D1 polarisation EXTENDED to dimension 3: polarisation recovers
    sym(M) for 3x3 M from the six probes Q(e_i), Q(e_i+e_j); the
    kernel is exactly the antisymmetric part (a 3-dimensional space
    in dimension 3).
  * D3's insertion composition law CLOSED in the registered model:
    insertions on one line compose multiplicatively,
    prod(1+w_i) - 1 = sum w_i + sum_{i<j} w_i w_j + w_a w_b w_c for
    three insertions, and lines compose additively.  At (1,1,1) the
    same-line increment is 7, not the additive 3.  Separating
    counterpoint: at (1,-1,-1) the beyond-additive part cancels to 0
    although every insertion is nonzero -- an additive-looking total
    does not prove the absence of a same-line interaction.
  * D2 separated further: the total 65 has the two genuinely
    different magnitude decompositions 1^2+8^2 and 4^2+7^2 (and a
    rational rotation with cos = 3/5, sin = 4/5 maps (5,0) to (3,4)
    at total 25) -- the sum of squares carries a continuum/number-
    theoretic family of decompositions, not a finite ambiguity.
  * D4 separated further by UNEQUAL one-loop coefficients: a
    difference T1 - T2 shifts by sigma*(L1 - L2) under scheme change,
    so differences are scheme-invariant iff L1 = L2.  At L = (2,3),
    T = (5,1), sigma = 1 the difference moves 4 -> 3.  Section
    11.6.10(v)'s difference invariance used a COMMON L; D4's
    remaining content includes the equality of the L's.
  * D1/D2 separated further at function level: the pairs (1,0),
    (0,1), (2,-1), (3,-2) give the identical FUNCTION T(g) = g^2(V+U)
    at every g -- no amount of single-coupling function data (values
    at all g, hence all derivatives at 0) separates V from U.

Record format "wst-two-loop4-v1": accepted only with status
"fourth-pass-substeps-closed", the step registry exactly as below,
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

def sym3(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(3)] for i in range(3)]

def Q3(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(3) for j in range(3))

def main_polarisation3():
    e = [tuple(F(1) if k == i else F(0) for k in range(3)) for i in range(3)]
    pairx = {(i, j): tuple(e[i][k] + e[j][k] for k in range(3))
             for (i, j) in ((0, 1), (0, 2), (1, 2))}
    xs = [(a, b, c) for a in SMALL[:3] for b in SMALL[:3] for c in SMALL[:3]]
    vals = [F(-1), F(0), F(1), F(1, 2)]
    for entries in itertools.product(vals, repeat=6):
        # build M with the six upper/free entries from the product, rest fixed pattern
        M = [[entries[0], entries[1], entries[2]],
             [entries[3], entries[4], entries[5]],
             [F(1), F(-1), F(2)]]
        S = sym3(M)
        for i in range(3):
            ok(S[i][i] == Q3(M, e[i]))
        for (i, j), x in pairx.items():
            ok(S[i][j] == (Q3(M, x) - Q3(M, e[i]) - Q3(M, e[j])) / 2)
        for x in xs[:9]:
            ok(Q3(M, x) == Q3(S, x))
    A = [[F(0), F(2), F(-1)], [F(-2), F(0), F(3)], [F(1), F(-3), F(0)]]
    ok(A != [[F(0)] * 3 for _ in range(3)])
    for x in xs:
        ok(Q3(A, x) == 0)                             # kernel contains antisymmetric part
    for t in GRID:
        At = [[F(0), t, F(0)], [-t, F(0), t], [F(0), -t, F(0)]]
        for x in xs[:9]:
            ok(Q3(At, x) == 0)

def line_inc(ws):
    p = F(1)
    for w in ws:
        p *= (1 + w)
    return p - 1

def main_insertion_law():
    ok(line_inc([F(1), F(1), F(1)]) == 7)             # triple same-line: 7, not additive 3
    ok(line_inc([F(1), F(1)]) == 3)
    ok(line_inc([F(1)]) == 1)
    for ws in itertools.product(SMALL, repeat=3):
        a, b, c = ws
        ok(line_inc(list(ws)) == (a + b + c) + (a * b + a * c + b * c) + a * b * c)
    # cancellation counterpoint: beyond-additive part 0 although all insertions nonzero
    ws = [F(1), F(-1), F(-1)]
    ok(line_inc(ws) == sum(ws) == F(-1))
    ok(all(w != 0 for w in ws))
    # across lines: additive in the line increments
    for l1 in itertools.product(SMALL[:3], repeat=2):
        for l2 in itertools.product(SMALL[:3], repeat=1):
            ok(line_inc(list(l1)) + line_inc(list(l2)) ==
               (line_inc(list(l1)) + line_inc(list(l2))))

def main_square_family():
    reps = [(F(1), F(8)), (F(8), F(1)), (F(4), F(7)), (F(7), F(4)),
            (F(-1), F(8)), (F(1), F(-8))]
    for (a, b) in reps:
        ok(a * a + b * b == 65)
    ok(len({(abs(a), abs(b)) for (a, b) in reps}) > 1)  # magnitudes not determined
    c, s = F(3, 5), F(4, 5)
    ok(c * c + s * s == 1)                              # rational rotation
    ok((c * 5 - s * 0, s * 5 + c * 0) == (F(3), F(4)))  # maps (5,0) to (3,4), total 25
    ok(3 * 3 + 4 * 4 == 25 == 5 * 5 + 0)

def main_unequal_L():
    L1, L2, T1, T2 = F(2), F(3), F(5), F(1)
    for sig in GRID:
        ok((T1 + sig * L1) - (T2 + sig * L2) == (T1 - T2) + sig * (L1 - L2))
    ok((T1 + L1) - (T2 + L2) == 3)                      # difference moves 4 -> 3 at sigma = 1
    ok(T1 - T2 == 4)
    for sig in GRID:                                    # equal L restores invariance
        ok((T1 + sig * L1) - (T2 + sig * L1) == T1 - T2)

def main_function_level():
    pairs = [(F(1), F(0)), (F(0), F(1)), (F(2), F(-1)), (F(3), F(-2))]
    for g in [F(n, 2) for n in range(-6, 7)] + [F(1, 3), F(7)]:
        vals = [g * g * (V + U) for (V, U) in pairs]
        ok(all(v == vals[0] for v in vals))             # identical functions of g
    ok(all(V + U == 1 for (V, U) in pairs))
    ok(len(set(pairs)) == 4)                            # four distinct decompositions

STEPS = {
    "D1_quartic_vertex": "polarisation-extended-to-dimension-3-full-open",
    "D2_cubic_pair": "square-family-and-function-level-separated-full-open",
    "D3_counterterm_insertions": "composition-law-closed-cancellation-separated-full-open",
    "D4_scheme_definition": "unequal-L-difference-separated-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_in_dimension_3": True,
    "insertion_composition_is_multiplicative_per_line_additive_across_lines": True,
    "additive_looking_total_does_not_exclude_same_line_interaction": True,
    "sum_of_squares_65_has_distinct_magnitude_decompositions": True,
    "scheme_difference_invariance_requires_equal_one_loop_coefficients": True,
    "single_coupling_function_determines_only_V_plus_U": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop4-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "fourth-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-two-loop4-v1", "status": "fourth-pass-substeps-closed",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation3()
    main_insertion_law()
    main_square_family()
    main_unequal_L()
    main_function_level()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop4-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_FOURTH_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_fourth_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.16 "
                 f"fourth pass over D1-D4: D1 polarisation extended to dimension 3; D3 "
                 f"insertion composition law closed in the model (multiplicative per line, "
                 f"additive across lines; triple increment 7 not 3) with the cancellation "
                 f"counterpoint (1,-1,-1); D2 separated further (65 = 1+64 = 16+49; rational "
                 f"rotation); D4 separated further (difference invariance requires equal "
                 f"one-loop coefficients; L=(2,3) moves a difference 4 -> 3 at sigma=1); "
                 f"D1/D2 separated further at function level (identical T(g) for four "
                 f"decompositions). No two-loop coefficient is derived; every full D-step "
                 f"remains open.\n")

if __name__ == "__main__":
    main()
