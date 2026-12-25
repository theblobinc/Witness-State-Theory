"""Sharpening of the two-loop steps D1-D4 (Tier T3.6 / B8).

Section 11.6.3 fenced the two-loop derivation as four open steps:
D1 quartic vertex, D2 cubic pair, D3 one-loop counterterm insertions,
D4 scheme definition.  This suite (Section 11.6.7) works the list: it
closes ONE substep, and separates the rest by exact counterpairs.

  * General-target independence substep CLOSED: on a general target
    the four curvature-squared structures of Proposition 11.6c are
    linearly independent as tensor functions.  In the registered
    diagonal algebraic-curvature model in dimension 4 (curvature
    operator diagonal on 2-forms, eigenvalues lambda_ij), four
    evaluations -- patterns lambda=(1,0,0,0,0,0) and (1,1,0,0,0,0)
    at components (0,0) and (2,2)/(1,1) -- give a 4x4 exact matrix
    with determinant 32 != 0.  Hence no linear relation among the
    four structures holds on all targets: the constant-curvature
    collapse of Section 11.6.3 is a property of that target, not of
    the structures.  This is the finite content a derivation may use
    for free; it computes no diagram.
  * D1/D2 separated: in the registered polynomial diagram model the
    bare two-loop total is T_bare = v + u^2, with v the quartic-vertex
    contribution and u the cubic-vertex amplitude (a pair of cubic
    vertices contributes u^2).  The pairs (v, u) = (1, 0) and (0, 1)
    give the same bare total 1 with opposite decompositions, and on
    the grid the total determines neither v nor u.
  * D3 separated: the total with counterterm insertions is
    T_ct = T_bare + w; varying the insertion coefficient w at fixed
    (v, u) varies T_ct exactly by w, so omitting D3 changes the
    answer whenever w != 0.
  * D4 separated: the scheme-defined coefficient is
    T = T_ct + sigma * L with one-loop coefficient L = 2 != 0 in the
    model; varying the scheme parameter sigma at fixed T_ct varies
    T, so the two-loop coefficient is scheme-relative and D4 is not
    discharged by any bare diagram sum.

Record format "wst-two-loop-sharpen-v1": accepted only with status
"sharpened", the step registry exactly as above, and the factual
booleans exactly True.  No two-loop coefficient is derived; every
full D-step remains open.
"""
from fractions import Fraction as F
import copy, itertools

CHECKS = 0
def ok(cond):
    global CHECKS
    CHECKS += 1
    assert cond, f"check {CHECKS} failed"

PAIRS = [frozenset(p) for p in itertools.combinations(range(4), 2)]

def structures(lams):
    lam = dict(zip(PAIRS, [F(x) for x in lams]))
    def R(a, b, c, d):
        if a == b or c == d:
            return F(0)
        if {a, b} != {c, d}:
            return F(0)
        v = lam[frozenset((a, b))]
        if a == c and b == d:
            return v
        if a == d and b == c:
            return -v
        return F(0)
    n = 4
    Ric = [[sum(R(i, k, j, k) for k in range(n)) for j in range(n)] for i in range(n)]
    Rsc = sum(Ric[i][i] for i in range(n))
    A = [[sum(R(i, k, l, m) * R(j, k, l, m)
              for k in range(n) for l in range(n) for m in range(n))
          for j in range(n)] for i in range(n)]
    B = [[sum(Ric[i][k] * Ric[j][k] for k in range(n)) for j in range(n)] for i in range(n)]
    C = [[Rsc * Ric[i][j] for j in range(n)] for i in range(n)]
    Kret = sum(R(a, b, c, d) ** 2 for a in range(n) for b in range(n)
               for c in range(n) for d in range(n))
    D = [[(Kret if i == j else F(0)) for j in range(n)] for i in range(n)]
    return A, B, C, D

def evaluation(lams, ij):
    A, B, C, D = structures(lams)
    i, j = ij
    return (A[i][j], B[i][j], C[i][j], D[i][j])

def main_independence():
    p1 = (1, 0, 0, 0, 0, 0)
    p2 = (1, 1, 0, 0, 0, 0)
    evals = [(p1, (0, 0)), (p1, (2, 2)), (p2, (0, 0)), (p2, (1, 1))]
    rows = [evaluation(lams, ij) for lams, ij in evals]
    ok(rows[0] == (F(2), F(1), F(2), F(4)))
    ok(rows[1] == (F(0), F(0), F(0), F(4)))
    ok(rows[2] == (F(4), F(4), F(8), F(8)))
    ok(rows[3] == (F(2), F(1), F(4), F(8)))
    # determinant by exact Bareiss-style expansion (sympy-free, Fraction)
    import sympy
    M = sympy.Matrix([[sympy.Rational(x) for x in row] for row in rows])
    ok(M.det() == 32)
    ok(M.det() != 0)
    # sanity: constant-curvature pattern recovers Prop. 11.6c at n=4
    # (all lambda equal K=1: multiples 6, 9, 36, 24 at component (0,0))
    ok(evaluation((1, 1, 1, 1, 1, 1), (0, 0)) == (F(6), F(9), F(36), F(24)))

def main_diagrams():
    def t_bare(v, u):
        return F(v) + F(u) ** 2
    ok(t_bare(1, 0) == t_bare(0, 1) == 1)
    ok(t_bare(5, 0) == t_bare(1, 2) == 5)
    seen = {}
    for v in range(-2, 5):
        for u in range(-2, 3):
            seen.setdefault(t_bare(v, u), set()).add((v, u))
    ok(any(len(s) > 1 for s in seen.values()))  # total fixes neither v nor u
    # D3: counterterm insertion
    for v in range(-2, 3):
        for u in range(-2, 3):
            base = t_bare(v, u)
            vals = [base + F(w) for w in (-2, -1, 0, 1, 2)]
            ok(len(set(vals)) == 5)
            ok(vals[2] == base)                # w = 0 is the omission case
    # D4: scheme shift with one-loop coefficient L = 2
    L = F(2)
    ok(L != 0)
    for tct in (F(0), F(1), F(-3, 2)):
        vals = [tct + F(s) * L for s in (-1, 0, 1, 2)]
        ok(len(set(vals)) == 4)
    ok(F(1) + F(1) * L != F(1) + F(0) * L)    # same bare+ct, different scheme

STEPS = {
    "D1_quartic_vertex": "open-sharpened",
    "D2_cubic_pair": "open-sharpened",
    "D3_counterterm_insertions": "open-sharpened",
    "D4_scheme_definition": "open-sharpened",
}
FACTS = {
    "four_structures_independent_on_general_target": True,
    "constant_curvature_collapse_is_target_specific": True,
    "bare_total_determines_neither_quartic_nor_cubic": True,
    "counterterm_insertion_changes_total": True,
    "two_loop_coefficient_is_scheme_relative": True,
}

def check_record(rec):
    if set(rec) != {"format", "status", "steps", "facts"}:
        return False
    if rec["format"] != "wst-two-loop-sharpen-v1":
        return False
    if rec["steps"] != STEPS:
        return False
    if rec["facts"] != FACTS:
        return False
    return rec["status"] == "sharpened"

def honest_records():
    base = {"format": "wst-two-loop-sharpen-v1", "status": "sharpened",
            "steps": dict(STEPS), "facts": dict(FACTS)}
    return [copy.deepcopy(base) for _ in range(4)]

def main():
    main_independence()
    main_diagrams()
    recs = honest_records()
    for r in recs:
        ok(check_record(r))
    forged = []
    r = copy.deepcopy(recs[0]); r["status"] = "coefficient-derived"; forged.append(r)
    for step in STEPS:
        r = copy.deepcopy(recs[0]); r["steps"][step] = "closed"; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["four_structures_independent_on_general_target"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["facts"]["two_loop_coefficient_is_scheme_relative"] = False; forged.append(r)
    r = copy.deepcopy(recs[0]); r["extra"] = 1; forged.append(r)
    r = copy.deepcopy(recs[0]); r["format"] = "wst-two-loop-sharpen-v2"; forged.append(r)
    r = copy.deepcopy(recs[0]); del r["status"]; forged.append(r)
    for r in forged:
        ok(not check_record(r))
    print(f"TWO_LOOP_SHARPEN_OK checks={CHECKS} records={len(recs)} "
          f"forged_rejected={len(forged)}")
    with open(__file__.replace(".py", ".exit"), "w") as fh:
        fh.write("0\n")
    with open(__file__.replace(".py", ".log"), "w") as fh:
        fh.write(f"verify_two_loop_sharpen: {CHECKS} checks passed; {len(recs)} honest "
                 f"two-loop records accepted, {len(forged)} forged records rejected. "
                 f"Section 11.6.7 sharpens D1-D4: the general-target independence "
                 f"substep is closed (four evaluations, determinant 32); D1/D2 are "
                 f"separated by the polynomial diagram model T_bare = v + u^2 "
                 f"((1,0) and (0,1) give the same total 1); D3 by the insertion "
                 f"term w; D4 by the scheme shift sigma*L with L = 2. No two-loop "
                 f"coefficient is derived; every full D-step remains open.\n")

if __name__ == "__main__":
    main()
