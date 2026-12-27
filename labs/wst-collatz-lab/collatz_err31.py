import json
LOG="/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_028_compile.log"
lines=open(LOG).read().splitlines()
errs=[(i+1,l) for i,l in enumerate(lines) if "error" in l]
print(json.dumps({"n_errors":len(errs),"errors":errs[:20]}))
for i,l in errs[:6]:
    print("CTX", i)
    for j in range(max(0,i-1), min(len(lines), i+6)):
        print(j+1, lines[j][:300])
