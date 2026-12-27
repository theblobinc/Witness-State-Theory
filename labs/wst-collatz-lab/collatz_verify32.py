import json, hashlib
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
summ=json.load(open(LAB+"/data/lean_031_summary.json"))
print("FILE_SHA16", hashlib.sha256(src.encode()).hexdigest()[:16])
print("SUMMARY_SHA16", summ.get("lean_file_sha256_16"))
print("PROMOTED", summ.get("promoted"), "COMPILE_RC", summ.get("compile_rc"), "NO_SORRY", summ.get("no_sorry_admit"))
print("HAS_031", "bounded_mono_stabilizes031" in src, "HAS_032", "single_of_bounded_mono032" in src)
st=open(LAB+"/STATE.md").read()
print("STATE_031", "Lean 031-032 receipt" in st)
doc=open(LAB+"/docs/MINIMUM_REALIZERS.md").read()
print("DOC_031", "run 31" in doc)
import subprocess
print("DU", subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.strip())
