import json
d = json.load(open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_023_summary.json"))
print(json.dumps({"compile_rc": d["compile_rc"], "promoted": d["promoted"], "base": d["base_sha256_16"], "du": d["du_math"]}))
print("TAIL:", d["compile_output_tail"][-1400:])
