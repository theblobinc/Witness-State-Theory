import hashlib, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
st=open(LAB+"/STATE.md").read()
doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
summ=json.load(open(LAB+"/data/lean_036_summary.json"))
res={"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":summ.get("lean_file_sha256_16"),"promoted":summ.get("promoted"),"compile_rc":summ.get("compile_rc"),"has036":"nondescent_ineq036" in src,"has037":"combined_upper037" in src,"has038":"dual_bound_excludes038" in src,"state_036":"Lean 036-038 receipt" in st,"doc_036":"run 33" in doc,"du":summ.get("du_math")}
open("/datastore2/xavi-wg/math/collatz_verify34_result.json","w").write(json.dumps(res))
print(res)
