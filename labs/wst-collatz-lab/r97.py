import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD083 %s TAIL083 %s" % (len(st), "083 mixed" in st[:3000], "Lean 083 receipt" in st[-6000:]))
d = json.load(open(os.path.join(LAB, "data", "lean_083_summary.json")))
print("LEAN083", json.dumps({k: d.get(k) for k in ("driver", "compile_rc", "promoted", "candidate_sha256_full", "promoted_sha256_full", "hash_match", "axioms_clean", "du_math")}))
c = json.load(open(os.path.join(LAB, "data", "collatz_mixed_083_summary.json")))
print("COMP083", json.dumps({k: c.get(k) for k in ("chain_nodes_abstract", "mixed_nodes_with_zero_steps_and_jumps", "jump_zero_jump_checks", "crossings_from_chains", "crossing_nondescending_cases", "cap_violations")}))
