import hashlib, json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
st=open(LAB+"/STATE.md").read()
doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
res={"file_sha16":hashlib.sha256(src.encode()).hexdigest()[:16],"has031":"bounded_mono_stabilizes031" in src,"has032":"single_of_bounded_mono032" in src,"state_031":"Lean 031-032 receipt" in st,"doc_031":"run 31" in doc}
open("/datastore2/xavi-wg/math/collatz_verify32_result.json","w").write(json.dumps(res))
print(res)
