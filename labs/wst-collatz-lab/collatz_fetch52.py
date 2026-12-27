import hashlib, re
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("BYTES",len(src),"SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
print("has056","056" in src)
for m in re.finditer(r"\n(def|theorem|lemma) [A-Za-z0-9_']+", src):
    print("DECL", m.group(0).strip())
