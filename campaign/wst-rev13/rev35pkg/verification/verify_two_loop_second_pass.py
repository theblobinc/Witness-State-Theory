"""Second pass over the two-loop steps D1-D4 (Tier T4.6).

Section 11.6.7 closed the general-target independence substep and
separated D1-D4 in the polynomial diagram model T_bare = v + u^2.
This suite (Section 11.6.10) works the separated forms a second time:

  * D1/D2 coupling-scaling substep CLOSED (registered model): with
    independent coupling scalings the total is T(g4,g3) = g4*V + g3^2*U,
    so V = T(1,0) and U = T(0,1) exactly, and T(2,3) = 2V + 9U.
    The separation map is the identity bijection on (V,U).  The book
    supplies no such independent variation, which is exactly why the
    full D1/D2 steps remain open.
  * D1 separated further: a quartic vertex sees only the symmetrised
    tensor.  In the two-index model sym(M)_ij = (M_ij+M_ji)/2, the
    nonzero antisymmetric A = [[0,1],[-1,0]] has sym(A) = 0 = sym(0),
    and sym is idempotent.  Vertex data cannot recover the
    unsymmetrised tensor.
  * D2 separated further: the cubic-pair total u^2 is sign-blind:
    u and -u give the same total for every u, distinct for u != 0.
    The pair total determines u^2, not u.
  * D3 additivity substep CLOSED (registered model): insertions on
    distinct lines contribute additively, T = T_bare + wa + wb,
    symmetric in (wa,wb), with finite difference exactly 1 in each
    insertion coefficient.
  * D4 scheme-difference substep CLOSED (registered model): with
    L = 2 != 0, (T1 + sigma*L) - (T2 + sigma*L) = T1 - T2 for every
    sigma -- the scheme choice cancels in differences of coefficients
    computed in a common scheme, while (Section 11.6.7) it does not
    cancel in an individual coefficient.

Record format "wst-two-loop2-v1": accepted only with status
"second-pass-substeps-closed", the step registry exactly as below,
and the factual booleans exactly True.  No two-loop coefficient is
derived; every full D-step remains open.
"""
from fractions import Fraction as F
import copy

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

GRID = [F(n, d) for n in range(-3, 4) for d in (1, 2, 3)]

def main_scaling():
    def T(g4, g3, V, U):
        return F(g4) * V + F(g3) ** 2 * U
    for V in GRID:
        for U in GRID:
            ok(T(1, 0, V, U) == V)          # quartic scaling isolates V
            ok(T(0, 1, V, U) == U)          # cubic scaling isolates U
            ok(T(2, 3, V, U) == 2 * V + 9 * U)
            ok(T(1, 1, V, U) == V + U)
            ok(T(1, -1, V, U) == V + U)     # cubic sign is invisible here too

def main_symmetrisation():
    def sym(M):
        return [[(M[i][j] + M[j][i]) / 2 for j in range(2)] for i in range(2)]
    zero = [[F(0), F(0)], [F(0), F(0)]]
    A = [[F(0), F(1)], [F(-1), F(0)]]
    ok(A != zero)
    ok(sym(A) == zero)                      # nonzero tensor, zero vertex
    ok(sym(zero) == zero)
    for a in GRID[:7]:
        for b in GRID[:7]:
            for c in GRID[:7]:
                for d in GRID[:7]:
                    M = [[a, b], [c, d]]
                    S = sym(M)
                    ok(S[0][1] == S[1][0])  # symmetrised is symmetric
                    ok(sym(S) == S)         # idempotent
                    ok(S[0][0] == a and S[1][1] == d)

def main_cubic_sign():
    for u in GRID:
        ok(u * u == (-u) * (-u))            # pair total is sign-blind
        if u != 0:
            ok(u != -u)                     # amplitudes are distinct
    ok(F(3) ** 2 == F(-3) ** 2 == 9)

def main_insertion_additivity():
    for bare in GRID:
        for wa in GRID:
            for wb in GRID:
                t = bare + wa + wb
                ok(t == bare + wb + wa)                 # lines commute
                ok((t + 1) - t == 1)                    # unit finite difference
                ok(bare + 2 * wa != t or wa == wb)      # double-count differs generally
    ok(F(5) + F(1) + F(2) == 8)

def main_scheme_difference():
    L = F(2)
    ok(L != 0)
    for t1 in GRID:
        for t2 in GRID:
            for sigma in (F(-1), F(0), F(1), F(2), F(3, 2), F(-7, 3)):
                ok((t1 + sigma * L) - (t2 + sigma * L) == t1 - t2)
            ok(t1 + L != t1)                # individual coefficient does move

STEPS = {
    "D1_quartic_vertex": "scaling-and-symmetrisation-substeps-closed-full-open",
    "D2_cubic_pair": "scaling-substep-closed-sign-separated-full-open",
    "D3_counterterm_insertions": "additivity-substep-closed-full-open",
    "D4_scheme_definition": "scheme-difference-substep-closed-full-open",
}
FACTS = {
    "coupling_scaling_recovers_quartic_and_cubic_separately": True,
    "quartic_vertex_sees_only_symmetrised_tensor": True,
    "cubic_pair_total_is_sign_blind": True,
    "distinct_line_insertions_add": True,
    "scheme_choice_cancels_in_coefficient_differences": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop2-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "second-pass-substeps-closed"

def honest_records():
    base = {"format": "wst-two-loop2-v1", "status": "second-pass-substeps-closed",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_scaling()
    main_symmetrisation()
    main_cubic_sign()
    main_insertion_additivity()
    main_scheme_difference()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "coefficient-derived"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["coupling_scaling_recovers_quartic_and_cubic_separately"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["scheme_choice_cancels_in_coefficient_differences"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop2-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_SECOND_PASS_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_second_pass: {CHECKS} checks passed; {len(recs)} honest "
                 f"records accepted, {len(forged)} forged records rejected. Section 11.6.10 "
                 f"second pass over D1-D4: coupling-scaling substep closed (V = T(1,0), "
                 f"U = T(0,1), T(2,3) = 2V + 9U), D3 additivity and D4 scheme-difference "
                 f"substeps closed; D1 separated further (vertex sees only the symmetrised "
                 f"tensor; nonzero antisymmetric tensor has zero vertex) and D2 separated "
                 f"further (pair total u^2 is sign-blind). No two-loop coefficient is "
                 f"derived; every full D-step remains open.\n")

if __name__ == "__main__":
    main()
