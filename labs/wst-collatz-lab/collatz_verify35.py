import hashlib, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
st=open(LAB+"/STATE.md").read()
doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
summ=json.load(open(LAB+"/data/lean_039_summary.json"))
fam=json.load(open(LAB+"/data/families_039_summary.json"))
res={"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":summ.get("lean_file_sha256_16"),"promoted":summ.get("promoted"),"compile_rc":summ.get("compile_rc"),"has039":"periodic_expanding_excluded039" in src,"has039_ev":"eventually_periodic_expanding039" in src,"fam_match":fam.get("all_match_lean_block039"),"state_039":"Lean 039 receipt" in st,"doc_039":"run 34" in doc,"du":summ.get("du_math")}
open("/datastore2/xavi-wg/math/collatz_verify35_result.json","w").write(json.dumps(res))
print(res)
