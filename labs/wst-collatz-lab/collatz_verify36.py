import hashlib, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
st=open(LAB+"/STATE.md").read()
doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
summ=json.load(open(LAB+"/data/lean_040_summary.json"))
nd=json.load(open(LAB+"/data/nd_040_summary.json"))
res={"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":summ.get("lean_file_sha256_16"),"promoted":summ.get("promoted"),"compile_rc":summ.get("compile_rc"),"has039":"periodic_expanding_excluded039" in src,"has040":"nd_down040" in src,"has040_excl":"nd_empty_excludes040" in src,"nd_checks":nd.get("all_checks_pass"),"state_040":"Lean 040 receipt" in st,"doc_040":"run 38" in doc,"du":summ.get("du_math")}
open("/datastore2/xavi-wg/math/collatz_verify36_result.json","w").write(json.dumps(res))
print(res)
