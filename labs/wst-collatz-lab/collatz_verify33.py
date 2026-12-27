import hashlib, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
st=open(LAB+"/STATE.md").read()
doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
summ=json.load(open(LAB+"/data/lean_033_summary.json"))
res={"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"summary_sha":summ.get("lean_file_sha256_16"),"promoted":summ.get("promoted"),"compile_rc":summ.get("compile_rc"),"has033":"blockIter_formula033" in src,"has034":"expanding_block_excluded034" in src,"has035":"fixed_point_eq035" in src,"state_033":"Lean 033-035 receipt" in st,"doc_033":"run 32" in doc,"du":summ.get("du_math")}
open("/datastore2/xavi-wg/math/collatz_verify33_result.json","w").write(json.dumps(res))
print(res)
