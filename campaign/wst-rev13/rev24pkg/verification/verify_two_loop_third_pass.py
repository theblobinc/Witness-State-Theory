"""Third pass over the two-loop steps D1-D4 (Tier T5.6).

Section 11.6.10 closed the D1/D2 coupling-scaling substep under
INDEPENDENT coupling variation, D1's symmetrisation separation, D2's
sign-blindness, D3's distinct-line additivity and D4's scheme-difference
invariance.  This suite (Section 11.6.13) works those forms a third time:

  * D1 polarisation substep CLOSED (registered two-index model): the
    quadratic form Q_M(x) = x^T M x depends only on sym(M), and
    polarisation recovers sym(M) exactly -- diag from Q(e_i), off-diag
    from (Q(e1+e2) - Q(e1) - Q(e2))/2.  The kernel of M -> Q_M is
    exactly the antisymmetric part: Q vanishes on every x for the
    nonzero antisymmetric family, and a nonzero sym(M) is detected by
    Q on the basis probes.
  * D1/D2 separated further, jointly: the book has ONE coupling, not
    two.  Setting g4 = g^2, g3 = g in the second-pass model gives
    T(g) = g^2 (V + U): the counterpairs (1,0), (0,1), (2,-1) give the
    same total at every g.  The independent-variation closure of
    Section 11.6.10 therefore does not apply to the book's data; what
    is missing is a second, independent variation.
  * D2 separated further: two cubic pairs give the total
    u1^2 + u2^2, which determines only the sum of squares -- (3,4),
    (4,3), (5,0), (0,5) and the sign flips all give 25, while the
    individual magnitudes differ.  Even the pair magnitudes, not only
    their signs (Section 11.6.10), are not pair data.
  * D3 separated further: distinct-line insertions add (closed in
    Section 11.6.10), but two insertions on the SAME line carry the
    cross term c*wa*wb: at c = 1, wa = wb = 1 the increment is 3, not
    the additive 2, and the cross term vanishes iff wa*wb = 0 (at
    c != 0).  D3's remaining content is the same-line interaction.
  * D4 separated further, strengthened: with L = 2 != 0 the individual
    coefficient T_ct + sigma*L attains ANY prescribed value (sigma =
    (target - T_ct)/L; e.g. T_ct = 5 reaches 100 at sigma = 95/2 and
    -3 at sigma = -4).  An individual two-loop coefficient carries no
    scheme-independent content at all in the model; only differences
    (Section 11.6.10) survive.

Record format "wst-two-loop3-v1": accepted only with status
"third-pass-substeps-closed", the step registry exactly as below, and
the factual booleans exactly True.  No two-loop coefficient is
derived; every full D-step remains open.
"""
from fractions import Fraction as F
import copy

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

GRID = [F(n, d) for n in range(-3, 4) for d in (1, 2)]

def sym(M):
    return [[(M[i][j] + M[j][i]) / 2 for j in range(2)] for i in range(2)]

def Q(M, x):
    return sum(x[i] * M[i][j] * x[j] for i in range(2) for j in range(2))

def main_polarisation():
    e1, e2 = (F(1), F(0)), (F(0), F(1))
    probes = [e1, e2, (F(1), F(1))]
    xs = [(a, b) for a in GRID[:5] for b in GRID[:5]]
    for a in GRID:
        for b in GRID:
            for c in GRID:
                for d in GRID:
                    M = [[a, b], [c, d]]
                    S = sym(M)
                    for x in xs:
                        ok(Q(M, x) == Q(S, x))            # form sees only sym
                    ok(S[0][0] == Q(M, e1))               # diag recovered
                    ok(S[1][1] == Q(M, e2))
                    ok(S[0][1] == (Q(M, (F(1), F(1))) - Q(M, e1) - Q(M, e2)) / 2)
                    if S != [[F(0), F(0)], [F(0), F(0)]]:
                        ok(any(Q(M, x) != 0 for x in probes))  # nonzero sym detected
    for t in GRID:
        A = [[F(0), t], [-t, F(0)]]
        ok(A == [[F(0), F(0)], [F(0), F(0)]] or t != 0)
        for x in xs:
            ok(Q(A, x) == 0)                          # kernel: antisymmetric part
    ok(Q([[F(0), F(1)], [F(-1), F(0)]], (F(1), F(1))) == 0)

def main_single_coupling():
    def T(g, V, U):
        return g * g * (V + U)                        # g4 = g^2, g3 = g in the 11.6.10 model
    pairs = [(F(1), F(0)), (F(0), F(1)), (F(2), F(-1)), (F(3), F(-2))]
    for g in GRID:
        vals = [T(g, V, U) for (V, U) in pairs]
        ok(all(v == vals[0] for v in vals))           # same total, all g
        ok(T(g, F(1), F(1)) != vals[0] or g == 0)     # different sum differs (g != 0)
    ok(T(F(2), F(1), F(0)) == 4)

def main_two_pair():
    def tot(u1, u2):
        return u1 * u1 + u2 * u2
    fam = [(F(3), F(4)), (F(4), F(3)), (F(5), F(0)), (F(0), F(5)),
           (F(-3), F(4)), (F(3), F(-4)), (F(-5), F(0))]
    for (u1, u2) in fam:
        ok(tot(u1, u2) == 25)                         # one total, many decompositions
    ok(len({(abs(a), abs(b)) for (a, b) in fam}) > 1)  # magnitudes not determined
    for u1 in GRID:
        for u2 in GRID:
            ok(tot(u1, u2) == tot(-u1, u2) == tot(u1, -u2) == tot(u2, u1))
    ok(tot(F(1), F(2)) == tot(F(2), F(1)) == 5)

def main_same_line():
    def T(bare, wa, wb, c):
        return bare + wa + wb + c * wa * wb
    ok(T(F(0), F(1), F(1), F(1)) == 3)                # cross term: 3, not additive 2
    ok(T(F(0), F(1), F(1), F(0)) == 2)                # c = 0 recovers additivity
    for wa in GRID:
        for wb in GRID:
            ok(T(F(0), wa, wb, F(1)) == T(F(0), wb, wa, F(1)))   # symmetric
            cross = T(F(0), wa, wb, F(1)) - (wa + wb)
            ok((cross == 0) == (wa * wb == 0))                   # vanishes iff a factor does
            ok(T(F(0), wa, wb, F(0)) == wa + wb)                 # distinct-line form

def main_scheme_target():
    L = F(2)
    ok(L != 0)
    for tct in GRID:
        for target in (F(100), F(-3), F(0), F(7, 3)):
            sigma = (target - tct) / L
            ok(tct + sigma * L == target)             # any value is attainable
    ok((F(100) - F(5)) / L == F(95, 2))
    ok((F(-3) - F(5)) / L == F(-4))
    for t1 in GRID[:4]:
        for t2 in GRID[:4]:
            ok((t1 + F(3) * L) - (t2 + F(3) * L) == t1 - t2)  # differences still cancel

STEPS = {
    "D1_quartic_vertex": "polarisation-substep-closed-full-open",
    "D2_cubic_pair": "single-coupling-and-square-sum-separated-full-open",
    "D3_counterterm_insertions": "distinct-line-closed-same-line-cross-term-separated-full-open",
    "D4_scheme_definition": "arbitrary-target-separated-difference-closed-full-open",
}
FACTS = {
    "polarisation_recovers_symmetric_part_exactly": True,
    "quadratic_form_kernel_is_exactly_antisymmetric_part": True,
    "single_coupling_total_determines_only_V_plus_U": True,
    "two_pair_total_determines_only_sum_of_squares": True,
    "same_line_insertions_have_cross_term": True,
    "individual_coefficient_attains_any_value_under_scheme_change": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop3-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "third-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-two-loop3-v1", "status": "third-pass-substeps-closed",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_polarisation()
    main_single_coupling()
    main_two_pair()
    main_same_line()
    main_scheme_target()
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
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop3-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["facts"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_THIRD_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_third_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.13 "
                 f"third pass over D1-D4: D1 polarisation substep closed (the quadratic "
                 f"form determines sym(M) exactly, kernel exactly the antisymmetric part); "
                 f"D1/D2 separated further jointly (single coupling g gives g^2(V+U), only "
                 f"the sum); D2 separated further (two-pair total determines only the sum "
                 f"of squares); D3 separated further (same-line insertions carry the cross "
                 f"term c*wa*wb); D4 separated further (an individual coefficient attains "
                 f"any value under scheme change). No two-loop coefficient is derived; "
                 f"every full D-step remains open.\n")

if __name__ == "__main__":
    main()
