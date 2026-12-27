import json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(LAB + "/data/lean_075_summary.json"))
c = json.load(open(LAB + "/data/collatz_counterexample_cap_075_summary.json"))
t = open(LAB + "/STATE.md").read()
print(json.dumps({
 "promoted": d.get("promoted"), "compile_rc": d.get("compile_rc"),
 "candidate_sha256_full": d.get("candidate_sha256_full"),
 "promoted_sha256_full": d.get("promoted_sha256_full"),
 "hash_match": d.get("hash_match"), "axioms_clean": d.get("axioms_clean"),
 "axiom_check_rc": d.get("axiom_check_rc"), "no_sorry_admit": d.get("no_sorry_admit"),
 "du_math": d.get("du_math"), "lean_file_bytes": d.get("lean_file_bytes"),
 "genuine_checked": c.get("genuine_first_crossings_odd_starts_lt_20000"),
 "genuine_counterexamples": c.get("genuine_Rg_counterexamples"),
 "genuine_nec": c.get("genuine_crossings_satisfying_necessary_condition"),
 "genuine_cap_when_nec": c.get("of_those_cap_9D_le_kplus9_P_holds"),
 "state_len": len(t), "head075": "075 first-crossing counterexample cap PROMOTED" in t,
 "tail": t[-450:]}))
