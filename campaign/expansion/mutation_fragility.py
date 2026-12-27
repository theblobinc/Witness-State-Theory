#!/usr/bin/env python3
"""Mutation fragility scoring (Tier 3, structural #3) — exact, bounded.

Generalizes the campaign's gate mutation suites into a per-lemma metric.
A claim is a conjunction of arithmetic comparisons over integer variables,
given as expression trees (JSON-safe):

  {"name": "lemma_x",
   "domain": {"x": [0, 5], "y": [0, 3]},
   "conjuncts": [{"lhs": <expr>, "op": "<=", "rhs": <expr>}, ...]}

  <expr> = {"const": n} | {"var": "x"} |
           {"add": [e, e]} | {"sub": [e, e]} | {"mul": [e, e]} |
           {"neg": e}

Mutations (each applied once, systematically):
  DROP_CONJUNCT i        remove conjunct i
  NEGATE_CONJUNCT i      flip conjunct i's truth value
  FLIP_OP i              <= <-> >=, < <-> >, == <-> !=
  PERTURB_CONST i k d    constant k of conjunct i shifted by d in {+1,-1}
  SWAP_VARS i a b        swap two variables inside conjunct i

A mutant is KILLED when its truth set over the bounded domain differs
from the original's (an exact verifier over the domain would detect
it); it SURVIVES when it is indistinguishable from the original on the
whole bounded domain. Survivors are the finding: a surviving
DROP_CONJUNCT means that conjunct is redundant within the bound; a
surviving PERTURB_CONST means the bound in the claim is not tight
within the domain.

Metric:
  mutants_total, mutants_killed, mutants_survived
  kill_rate       = killed / total          (discriminating power)
  fragility       = survived / total        (1 - kill_rate)
  per-conjunct redundancy flags from DROP survivors.

Discipline:
- Scores are WITHIN_BOUND only: equivalence is decided by exhaustive
  enumeration of the stated domain, never extrapolated beyond it.
  Every record carries bound_scope naming the domain.
- Domain size cap -> UNKNOWN_OVER_CAP, never a partial score.
- A vacuous original (true everywhere) or unsatisfiable original
  (true nowhere) is reported as such (VACUOUS_WITHIN_BOUND /
  UNSAT_WITHIN_BOUND): every mutant of a vacuous claim that stays
  vacuous survives, which is exactly the fragility signal, but the
  status keeps it from being read as a normal score.
- This scores claims, not proofs: a high kill rate says the statement
  is sharp within the bound, not that any proof of it is correct.

MIT, completely free (Hugh's standing rule).
"""
import json, sys
from itertools import product

MAX_DOMAIN = 200_000
MAX_MUTANTS = 5_000
OPS = ("<", "<=", ">", ">=", "==", "!=")
FLIP = {"<": ">", "<=": ">=", ">": "<", ">=": "<=", "==": "!=", "!=": "=="}


def _eval(expr, env):
    if "const" in expr:
        return expr["const"]
    if "var" in expr:
        return env[expr["var"]]
    if "add" in expr:
        return _eval(expr["add"][0], env) + _eval(expr["add"][1], env)
    if "sub" in expr:
        return _eval(expr["sub"][0], env) - _eval(expr["sub"][1], env)
    if "mul" in expr:
        return _eval(expr["mul"][0], env) * _eval(expr["mul"][1], env)
    if "neg" in expr:
        return -_eval(expr["neg"], env)
    raise ValueError(f"bad expr {expr!r}")


def _cmp(op, a, b):
    return {"<": a < b, "<=": a <= b, ">": a > b, ">=": a >= b,
            "==": a == b, "!=": a != b}[op]


def _truth_set(conjuncts, domain):
    names = sorted(domain)
    ranges = [range(domain[n][0], domain[n][1] + 1) for n in names]
    out = set()
    for vals in product(*ranges):
        env = dict(zip(names, vals))
        if all(_cmp(c["op"], _eval(c["lhs"], env), _eval(c["rhs"], env))
               for c in conjuncts):
            out.add(vals)
    return out


def _const_paths(expr, path=()):
    if "const" in expr:
        yield path
    for key in ("add", "sub", "mul"):
        if key in expr:
            yield from _const_paths(expr[key][0], path + (key, 0))
            yield from _const_paths(expr[key][1], path + (key, 1))
    if "neg" in expr:
        yield from _const_paths(expr["neg"], path + ("neg",))


def _shift_const(expr, path, delta):
    import copy
    e = copy.deepcopy(expr)
    node = e
    i = 0
    while i < len(path):
        step = path[i]
        if step == "neg":
            node = node["neg"]; i += 1
        else:
            node = node[step][path[i + 1]]; i += 2
    node["const"] += delta
    return e


def _swap_vars(expr, a, b):
    import copy
    e = copy.deepcopy(expr)
    def walk(n):
        if "var" in n:
            if n["var"] == a:
                n["var"] = b
            elif n["var"] == b:
                n["var"] = a
        for key in ("add", "sub", "mul"):
            if key in n:
                walk(n[key][0]); walk(n[key][1])
        if "neg" in n:
            walk(n["neg"])
    walk(e)
    return e


def _vars_in(expr):
    out = set()
    if "var" in expr:
        out.add(expr["var"])
    for key in ("add", "sub", "mul"):
        if key in expr:
            out |= _vars_in(expr[key][0]) | _vars_in(expr[key][1])
    if "neg" in expr:
        out |= _vars_in(expr["neg"])
    return out


def _mutants(claim):
    import copy
    conjs = claim["conjuncts"]
    for i in range(len(conjs)):
        yield (f"DROP_CONJUNCT[{i}]",
               [c for j, c in enumerate(conjs) if j != i])
        neg = copy.deepcopy(conjs)
        neg[i] = {"lhs": neg[i]["lhs"], "op": neg[i]["op"],
                  "rhs": neg[i]["rhs"], "_negate": True}
        yield (f"NEGATE_CONJUNCT[{i}]", neg)
        flip = copy.deepcopy(conjs)
        flip[i] = dict(flip[i], op=FLIP[flip[i]["op"]])
        yield (f"FLIP_OP[{i}]", flip)
        for side in ("lhs", "rhs"):
            for path in _const_paths(conjs[i][side]):
                for d in (1, -1):
                    m = copy.deepcopy(conjs)
                    m[i] = dict(m[i])
                    m[i][side] = _shift_const(conjs[i][side], path, d)
                    yield (f"PERTURB_CONST[{i}].{side}{path}{d:+d}", m)
        vs = sorted(_vars_in(conjs[i]["lhs"]) | _vars_in(conjs[i]["rhs"]))
        for x in range(len(vs)):
            for y in range(x + 1, len(vs)):
                m = copy.deepcopy(conjs)
                m[i] = {"lhs": _swap_vars(conjs[i]["lhs"], vs[x], vs[y]),
                        "op": conjs[i]["op"],
                        "rhs": _swap_vars(conjs[i]["rhs"], vs[x], vs[y])}
                yield (f"SWAP_VARS[{i}]({vs[x]},{vs[y]})", m)


def _eval_conjuncts(conjuncts, env):
    for c in conjuncts:
        v = _cmp(c["op"], _eval(c["lhs"], env), _eval(c["rhs"], env))
        if c.get("_negate"):
            v = not v
        if not v:
            return False
    return True


def score(claim):
    domain = claim["domain"]
    size = 1
    for lo, hi in domain.values():
        if hi < lo:
            return {"status": "INVALID_DOMAIN"}
        size *= hi - lo + 1
    if size > MAX_DOMAIN:
        return {"status": "UNKNOWN_OVER_CAP", "domain_size": size}
    for c in claim["conjuncts"]:
        if c["op"] not in OPS:
            return {"status": "INVALID_OP", "op": c["op"]}
    names = sorted(domain)
    ranges = [range(domain[n][0], domain[n][1] + 1) for n in names]
    envs = [dict(zip(names, vals)) for vals in product(*ranges)]
    base = {i for i, e in enumerate(envs)
            if _eval_conjuncts(claim["conjuncts"], e)}
    muts = list(_mutants(claim))
    if len(muts) > MAX_MUTANTS:
        return {"status": "UNKNOWN_OVER_CAP", "mutants": len(muts)}
    killed, survived = 0, []
    for label, mconjs in muts:
        mset = {i for i, e in enumerate(envs) if _eval_conjuncts(mconjs, e)}
        if mset == base:
            survived.append(label)
        else:
            killed += 1
    total = len(muts)
    redundant = [s for s in survived if s.startswith("DROP_CONJUNCT")]
    if not base:
        status = "UNSAT_WITHIN_BOUND"
    elif len(base) == len(envs):
        status = "VACUOUS_WITHIN_BOUND"
    else:
        status = "SCORED_EXACT_WITHIN_BOUND"
    return {"status": status, "claim": claim.get("name"),
            "mutants_total": total, "mutants_killed": killed,
            "mutants_survived": len(survived),
            "kill_rate": (killed / total) if total else None,
            "fragility": (len(survived) / total) if total else None,
            "survivors": survived,
            "redundant_conjuncts_within_bound": redundant,
            "bound_scope": {k: list(v) for k, v in domain.items()},
            "gate": "exhaustive within bound only; no extrapolation"}


def _c(lhs, op, rhs):
    return {"lhs": lhs, "op": op, "rhs": rhs}


def _selftest():
    V = lambda n: {"var": n}
    K = lambda n: {"const": n}
    # 1. Sharp claim 1<=x<=3 on 0..5: dropping either bound or
    #    perturbing 1->0 / 3->4 changes the truth set (killed);
    #    perturbing 1->2 / 3->2 also killed. NEGATE/FLIP killed.
    claim = {"name": "band", "domain": {"x": [0, 5]},
             "conjuncts": [_c(V("x"), ">=", K(1)), _c(V("x"), "<=", K(3))]}
    r = score(claim)
    assert r["status"] == "SCORED_EXACT_WITHIN_BOUND", r
    assert r["redundant_conjuncts_within_bound"] == [], r
    assert r["kill_rate"] >= 0.8, r
    # 2. Redundant conjunct: x>=1 and x>=0 on 0..5 — dropping x>=0
    #    survives; it must be flagged redundant within bound.
    claim2 = {"name": "red", "domain": {"x": [0, 5]},
              "conjuncts": [_c(V("x"), ">=", K(1)), _c(V("x"), ">=", K(0))]}
    r = score(claim2)
    assert "DROP_CONJUNCT[1]" in r["survivors"], r
    assert r["redundant_conjuncts_within_bound"] == ["DROP_CONJUNCT[1]"], r
    # 3. Non-tight bound: x<=5 on 0..5 is vacuous; x<=4 perturbed to
    #    x<=5 within 0..4 domain survives (bound not tight there).
    claim3 = {"name": "vacuous", "domain": {"x": [0, 5]},
              "conjuncts": [_c(V("x"), "<=", K(5))]}
    r = score(claim3)
    assert r["status"] == "VACUOUS_WITHIN_BOUND", r
    claim4 = {"name": "loose", "domain": {"x": [0, 4]},
              "conjuncts": [_c(V("x"), "<=", K(5))]}
    r = score(claim4)
    assert any(s.startswith("PERTURB_CONST") for s in r["survivors"]), r
    # 4. UNSAT claim reported as such.
    claim5 = {"name": "unsat", "domain": {"x": [0, 3]},
              "conjuncts": [_c(V("x"), ">=", K(2)), _c(V("x"), "<=", K(1))]}
    r = score(claim5)
    assert r["status"] == "UNSAT_WITHIN_BOUND", r
    # 5. Two-variable swap: x<=y on 0..2 x 0..2 — swapping gives y<=x,
    #    a different truth set (killed); x+y<=3 swap is symmetric (survives).
    claim6 = {"name": "ord", "domain": {"x": [0, 2], "y": [0, 2]},
              "conjuncts": [_c(V("x"), "<=", V("y"))]}
    r = score(claim6)
    assert "SWAP_VARS[0](x,y)" not in r["survivors"], r
    claim7 = {"name": "sym", "domain": {"x": [0, 2], "y": [0, 2]},
              "conjuncts": [_c({"add": [V("x"), V("y")]}, "<=", K(3))]}
    r = score(claim7)
    assert "SWAP_VARS[0](x,y)" in r["survivors"], r
    # 6. Over-cap domain refused, not partially scored.
    claim8 = {"name": "big", "domain": {"x": [0, 10 ** 6]},
              "conjuncts": [_c(V("x"), ">=", K(1))]}
    r = score(claim8)
    assert r["status"] == "UNKNOWN_OVER_CAP", r
    print("mutation_fragility self-test PASS (6/6)")
    return 0


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "selftest":
        sys.exit(_selftest())
    data = json.load(sys.stdin)
    print(json.dumps(score(data)))
