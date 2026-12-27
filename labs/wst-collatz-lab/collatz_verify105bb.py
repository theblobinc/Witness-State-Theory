import os, json, hashlib
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN %d HEAD090 %s TAIL090 %s COUNT090 %d" % (len(st), "090 tiny-gap regime" in st[:3000], "Lean 090 receipt" in st[-7000:], st.count("Lean 090 receipt")))
d = json.load(open(os.path.join(LAB, "data", "lean_090_summary.json")))
print("LEAN090SUMMARY", json.dumps({k: d.get(k) for k in ("promoted", "candidate_sha256_full", "promoted_sha256_full", "hash_match", "compile_rc", "axioms_clean", "no_sorry_admit_substring", "du_math")}))
cw = os.path.join(LAB, "lean", "CollatzWitness.lean")
data = open(cw, "rb").read()
print("CW sha", hashlib.sha256(data).hexdigest(), "bytes", len(data), "has090pkg", b"tiny_gap_regime_package090" in data, "has090A", b"bound_of_prefix_gap_slack090" in data)
