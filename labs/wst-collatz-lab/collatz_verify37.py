import hashlib, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
st=open(LAB+"/STATE.md").read()
doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
summ=json.load(open(LAB+"/data/lean_041_summary.json"))
irr=json.load(open(LAB+"/data/irregular_041_summary.json"))
res={"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":summ.get("lean_file_sha256_16"),"promoted":summ.get("promoted"),"compile_rc":summ.get("compile_rc"),"has040":"nd_down040" in src,"has041":"irr_down041" in src,"has041_dich":"irr_unbounded_or_single041" in src,"irr_checks":irr.get("all_checks_pass"),"irr_prefixes":irr.get("prefixes_checked"),"state_041":"Lean 041 receipt" in st,"doc_041":"run 40" in doc,"du":summ.get("du_math")}
open("/datastore2/xavi-wg/math/collatz_verify37_result.json","w").write(json.dumps(res))
print(res)
