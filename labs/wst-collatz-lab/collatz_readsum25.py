import json
d = json.load(open("/datastore2/xavi-wg/math/wst-collatz-lab/data/descent_003_summary.json"))
ce = d["cycle_enum"]
print(json.dumps({"stage": d["stage"], "verdict": d["verdict"], "checked": ce["checked"], "denom_pos": ce["denom_positive"], "cands": ce["integer_odd_candidates"], "cycles": ce["cycles_found"], "nontriv": len(ce["nontrivial_cycles"]), "du": d["du_math"]}))
st = open("/datastore2/xavi-wg/math/wst-collatz-lab/STATE.md").read()
print("STATE_HAS_003:", "Descent 003 receipt" in st)
