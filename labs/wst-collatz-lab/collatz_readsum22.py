import json
d = json.load(open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_022_summary.json"))
print(json.dumps({k: d.get(k) for k in ("stage", "compile_rc", "promoted", "lean_file_sha256_16", "lean_file_bytes", "du_math")}))
print("TAIL:", d.get("compile_output_tail", "")[-400:].replace("\n", " | "))
st = open("/datastore2/xavi-wg/math/wst-collatz-lab/STATE.md").read()
print("STATE_HAS_022:", "Lean 022 receipt" in st)
