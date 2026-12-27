lines=open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read().splitlines()
for i,l in enumerate(lines):
    if any(s in l for s in ("cumAOf","SsumOf","prefix_dvd","ones_prefix")):
        print(i+1, l)
print("TOTAL", len(lines))
