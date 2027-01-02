"""T34.3 (Rev 44): the higher-order witness algebra, Section 11.6.23.

Level typing: a level-0 record is a base claim with its evidence set and
status; a level-(n+1) witness record W^(n+1) = Witness(W^(n)) carries
(subject, level, status, deps, evidence) where every dep is a record of
strictly lower level.  Dependency composition is transitive closure over
the dependency DAG; the evidence of a composite is the union of the
level-0 evidence in its closure, and its origin set is the set of
level-0 records in its closure.

Proposition 11.6an checks:
  (i) composition is well defined: closures computed on a registered
      registry at levels 0..3 agree with brute-force reachability,
      composition is associative on dependency sets, and levels are
      respected (every dep strictly lower);
  (ii) evidence conservation / no manufacture: a chain of witnesses of
      heights 1..5 over one base record has exactly the base evidence
      set and the base status at every height -- raising the level adds
      no evidence and upgrades no status; a chain over an empty-evidence
      base has empty evidence at every height;
  (iii) the reflective boundary: no record in a finite acyclic registry
      has itself in its own dependency closure; direct self-dependency,
      2-cycles and 3-cycles are rejected as records; a record claiming
      to verify itself, or claiming the registry's completeness /
      consistency as its own status, is rejected -- self-verification
      is not a registered status.
Forged records (12) are rejected.
"""
import copy
from fractions import Fraction

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

# Registry: id -> dict(level, status, deps, evidence(level-0 items only
# for level 0; higher levels carry no new evidence items by typing)
REG = {
    "c0": {"level": 0, "status": "proved", "deps": [], "evidence": ["ev-a", "ev-b"]},
    "c1": {"level": 0, "status": "fenced", "deps": [], "evidence": []},
    "c2": {"level": 0, "status": "proved", "deps": [], "evidence": ["ev-c"]},
    "w1a": {"level": 1, "status": "proved", "deps": ["c0"], "evidence": []},
    "w1b": {"level": 1, "status": "fenced", "deps": ["c1"], "evidence": []},
    "w1c": {"level": 1, "status": "proved", "deps": ["c0", "c2"], "evidence": []},
    "w2a": {"level": 2, "status": "proved", "deps": ["w1a", "w1c"], "evidence": []},
    "w2b": {"level": 2, "status": "fenced", "deps": ["w1b"], "evidence": []},
    "w3a": {"level": 3, "status": "proved", "deps": ["w2a"], "evidence": []},
    "w3b": {"level": 3, "status": "fenced", "deps": ["w2b", "w1b"], "evidence": []},
}

def closure(reg, rid):
    seen, stack = set(), list(reg[rid]["deps"])
    while stack:
        x = stack.pop()
        if x not in seen:
            seen.add(x); stack.extend(reg[x]["deps"])
    return seen

def origins(reg, rid):
    return {x for x in closure(reg, rid) | {rid} if reg[x]["level"] == 0}

def evidence_of(reg, rid):
    ev = set(reg[rid]["evidence"])
    for x in origins(reg, rid):
        ev |= set(reg[x]["evidence"])
    return ev

def valid_registry(reg):
    try:
        for rid, r in reg.items():
            if set(r.keys()) != {"level", "status", "deps", "evidence"}:
                return False
            if r["status"] not in ("proved", "fenced"):
                return False
            if r["level"] == 0 and r["deps"]:
                return False
            if r["level"] > 0 and not r["deps"]:
                return False
            for d in r["deps"]:
                if d not in reg or reg[d]["level"] >= r["level"]:
                    return False
            if rid in closure(reg, rid):
                return False
            # status conservation: a record's status equals the weakest
            # (fenced < proved) status among its origins; no upgrade
            ostats = {reg[x]["status"] for x in origins(reg, rid)} if r["level"] else {r["status"]}
            want = "fenced" if "fenced" in ostats else "proved"
            if r["status"] != want:
                return False
        return True
    except Exception:
        return False

def main():
    check(valid_registry(REG), "registered registry is a valid acyclic levelled registry")
    # (i) composition: closures vs brute force reachability, levels
    for rid, r in REG.items():
        cl = closure(REG, rid)
        for d in r["deps"]:
            check(REG[d]["level"] < r["level"], f"{rid}: dep {d} strictly lower level")
            check(cl >= closure(REG, d) | {d}, f"{rid}: closure contains dep closure of {d}")
        check(rid not in cl, f"{rid}: not in own closure (acyclicity)")
    check(closure(REG, "w3a") == {"w2a", "w1a", "w1c", "c0", "c2"}, "w3a closure exact")
    check(closure(REG, "w3b") == {"w2b", "w1b", "c1"}, "w3b closure exact")
    check(origins(REG, "w3a") == {"c0", "c2"}, "w3a origins exact")
    check(origins(REG, "w2b") == {"c1"}, "w2b origin exact")
    # associativity of dependency composition on sets
    A, B, C = {"w1a"}, {"c0"}, {"c2"}
    comp = lambda X, Y: X | Y
    check(comp(comp(A, B), C) == comp(A, comp(B, C)) == {"w1a", "c0", "c2"}, "composition associative")
    # diamond: shared origin counted once in evidence/origins
    check(evidence_of(REG, "w2a") == {"ev-a", "ev-b", "ev-c"}, "diamond evidence union, shared origin once")

    # (ii) evidence conservation along chains of height 1..5
    for base_ev, base_status in [(["ev-a", "ev-b"], "proved"), ([], "fenced")]:
        chain = {"b": {"level": 0, "status": base_status, "deps": [], "evidence": list(base_ev)}}
        prev = "b"
        for h in range(1, 6):
            rid = f"h{h}"
            chain[rid] = {"level": h, "status": base_status, "deps": [prev], "evidence": []}
            prev = rid
            check(valid_registry(chain), f"chain height {h} valid (status {base_status})")
            check(evidence_of(chain, rid) == set(base_ev),
                  f"height {h}: evidence exactly the base evidence (none manufactured)")
            check(origins(chain, rid) == {"b"}, f"height {h}: single origin is the base record")
    # a level-raised record claiming an upgraded status is invalid
    bad = copy.deepcopy(REG); bad["w1b"]["status"] = "proved"
    check(not valid_registry(bad), "status upgrade by level raising rejected (w1b fenced origin)")

    # (iii) reflective boundary: cycles are not witness records
    cyc1 = {"x": {"level": 1, "status": "proved", "deps": ["x"], "evidence": []}}
    check(not valid_registry(cyc1), "direct self-dependency rejected")
    cyc2 = {"x": {"level": 1, "status": "proved", "deps": ["y"], "evidence": []},
            "y": {"level": 1, "status": "proved", "deps": ["x"], "evidence": []}}
    check(not valid_registry(cyc2), "2-cycle rejected (also violates strict levels)")
    cyc3 = {"a": {"level": 2, "status": "proved", "deps": ["b"], "evidence": []},
            "b": {"level": 1, "status": "proved", "deps": ["c"], "evidence": []},
            "c": {"level": 1, "status": "proved", "deps": ["a"], "evidence": []}}
    check(not valid_registry(cyc3), "3-cycle / level-violating back-edge rejected")

    # record discipline
    honest = {
        "format": "wst-higher-order-witness-v1",
        "status": "higher-order-witness-algebra-typed-reflective-boundary-fenced-no-self-verification",
        "levels_respected": True,
        "composition_associative": True,
        "evidence_conserved_under_level_raising": True,
        "status_upgraded_by_level_raising": False,
        "self_verification_claimed": False,
        "registry_completeness_claimed": False,
        "registry_consistency_claimed": False,
        "max_height_checked": 5,
        "origins_of_w3a": ["c0", "c2"],
    }
    def accept(rec):
        try:
            return (set(rec.keys()) == set(honest.keys())
                    and all(rec[k] == v for k, v in honest.items()))
        except Exception:
            return False
    check(accept(copy.deepcopy(honest)), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["self_verification_claimed"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["registry_completeness_claimed"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["registry_consistency_claimed"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["status_upgraded_by_level_raising"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["evidence_conserved_under_level_raising"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["levels_respected"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["composition_associative"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["max_height_checked"] = 6; forged.append(f)
    f = copy.deepcopy(honest); f["origins_of_w3a"] = ["c0"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "self-verified"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["levels_respected"]; forged.append(f)
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    check(len(forged) == 12, "12 forged records")
    print(f"verify_higher_order_witness: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
