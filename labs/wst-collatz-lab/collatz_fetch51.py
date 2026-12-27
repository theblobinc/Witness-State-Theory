import hashlib, re
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
print("BYTES",len(src),"SHA16",hashlib.sha256(src.encode()).hexdigest()[:16])
print("has055","055" in src and "coprime_collatz_pow055" in src)
for pat in ["coprime_pow_pow034","def blockCorr053","expanding_block_growth052","theorem block","def blockS","S_k","theorem.*034"]:
    for m in re.finditer(pat, src):
        s=max(0,m.start()-200); print("---",pat,"@",m.start()); print(src[s:m.start()+600].replace("\n"," | ")[:800]); break
# all defs containing block or S
for m in re.finditer(r"\ndef [A-Za-z0-9_']+", src):
    print("DEF", m.group(0).strip())
