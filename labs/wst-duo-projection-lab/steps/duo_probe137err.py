import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
lines = open(LAB + "/results/step137_dim_lean_output.txt", errors="replace").read().splitlines()
for i, l in enumerate(lines):
    if "error" in l.lower():
        for j in range(i, min(i + 16, len(lines))):
            print("ERRCTX", lines[j][:300])
        break
src = open(LAB + "/lean/ProjectionFibres.lean").read().splitlines()
print("TOTAL_LINES", len(src))
