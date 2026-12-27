#!/usr/bin/env python3
"""SAT backbone extraction (Tier 3, engines #6) — exact, dependency-free.

Backbone of a CNF = literals true in EVERY satisfying assignment.
Method: DPLL (unit propagation + chronological backtracking) finds one
model; each backbone candidate is then tested by solving CNF + negation
of the candidate literal — UNSAT proves the literal is in the backbone.
This is exact: no sampling, no heuristic solver. Z3/CaDiCaL are
permissively licensed (paste accurate) but neither is installed on this
host, so the core is a self-contained exact DPLL kept small enough to
audit; node-side solver integration stays with the owning labs.

Discipline:
- UNSAT input -> status UNSAT_NO_BACKBONE (there is no model at all).
- Caps (vars / clauses / model-search nodes) -> UNKNOWN_OVER_CAP,
  never a partial backbone presented as complete.
- A backbone literal is reported only with its UNSAT proof obligation
  discharged by the solver run recorded in the result.
- Intended consumer: corrected carry-automaton / word constraints
  encoded as CNF (see carry_automaton.py) — which variables are forced
  across all realizers of a constraint set.

MIT, completely free (Hugh's standing rule).
"""
import json, sys

MAX_VARS = 200
MAX_CLAUSES = 2000
MAX_NODES = 200_000


class OverCap(Exception):
    pass


def _propagate(clauses, assign):
    """Unit propagation. assign: dict var->bool. Returns False on conflict."""
    changed = True
    while changed:
        changed = False
        for clause in clauses:
            sat = False
            unassigned = []
            for lit in clause:
                v, val = abs(lit), assign.get(abs(lit))
                if val is None:
                    unassigned.append(lit)
                elif val == (lit > 0):
                    sat = True
                    break
            if sat:
                continue
            if not unassigned:
                return False
            if len(unassigned) == 1:
                lit = unassigned[0]
                assign[abs(lit)] = lit > 0
                changed = True
    return True


def _dpll(clauses, assign, nodes):
    nodes[0] += 1
    if nodes[0] > MAX_NODES:
        raise OverCap("node cap")
    assign = dict(assign)
    if not _propagate(clauses, assign):
        return None
    # all clauses satisfied?
    unassigned_var = None
    all_sat = True
    for clause in clauses:
        csat = False
        for lit in clause:
            val = assign.get(abs(lit))
            if val is not None and val == (lit > 0):
                csat = True
                break
            if val is None and unassigned_var is None:
                unassigned_var = abs(lit)
        if not csat:
            all_sat = False
    if all_sat:
        return assign
    if unassigned_var is None:
        return None
    for val in (True, False):
        branch = dict(assign)
        branch[unassigned_var] = val
        r = _dpll(clauses, branch, nodes)
        if r is not None:
            return r
    return None


def solve(clauses, extra_unit=None):
    cls = [list(c) for c in clauses]
    if extra_unit is not None:
        cls.append([extra_unit])
    return _dpll(cls, {}, [0])


def backbone(clauses, variables=None):
    clauses = [list(c) for c in clauses]
    vars_seen = sorted({abs(l) for c in clauses for l in c})
    if len(vars_seen) > MAX_VARS or len(clauses) > MAX_CLAUSES:
        return {"status": "UNKNOWN_OVER_CAP", "vars": len(vars_seen),
                "clauses": len(clauses)}
    variables = sorted(variables) if variables else vars_seen
    try:
        model = solve(clauses)
        if model is None:
            return {"status": "UNSAT_NO_BACKBONE", "vars": len(vars_seen),
                    "clauses": len(clauses)}
        forced = []
        free = []
        for v in variables:
            val = model.get(v, True)
            lit = v if val else -v
            # backbone iff CNF + (not lit) is UNSAT
            if solve(clauses, extra_unit=-lit) is None:
                forced.append(lit)
            else:
                free.append(v)
    except OverCap:
        return {"status": "UNKNOWN_OVER_CAP", "vars": len(vars_seen),
                "clauses": len(clauses)}
    return {"status": "BACKBONE_EXACT", "backbone": forced,
            "free_vars": free, "vars": len(vars_seen),
            "clauses": len(clauses),
            "gate": "exact DPLL; each backbone literal UNSAT-proved"}


def _selftest():
    # 1. (x1) & (x1|x2) & (~x2|x3): x1 forced True; x3 free? x2 can be
    #    T (then x3 free) or F (then x3 free) -> only x1 in backbone.
    r = backbone([[1], [1, 2], [-2, 3]])
    assert r["status"] == "BACKBONE_EXACT" and r["backbone"] == [1], r
    # 2. UNSAT input.
    r = backbone([[1], [-1]])
    assert r["status"] == "UNSAT_NO_BACKBONE", r
    # 3. Carry-style chain: a->b, b->c, a  => a,b,c all forced.
    r = backbone([[1], [-1, 2], [-2, 3]])
    assert r["backbone"] == [1, 2, 3], r
    # 4. No constraints beyond a tautology: nothing forced.
    r = backbone([[1, -1], [2, -2]])
    assert r["status"] == "BACKBONE_EXACT" and r["backbone"] == [], r
    # 5. Forced False: (~x1) & (x1|x2) => x1=-, x2=+ both forced.
    r = backbone([[-1], [1, 2]])
    assert r["backbone"] == [-1, 2], r
    # 6. XOR pair (x1|x2)&(~x1|~x2): satisfiable, nothing forced.
    r = backbone([[1, 2], [-1, -2]])
    assert r["backbone"] == [] and sorted(r["free_vars"]) == [1, 2], r
    print("sat_backbone self-test PASS (6/6)")
    return 0


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "selftest":
        sys.exit(_selftest())
    data = json.load(sys.stdin)
    print(json.dumps(backbone(data["clauses"], data.get("variables"))))
