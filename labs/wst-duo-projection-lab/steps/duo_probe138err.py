import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
r = json.load(open(LAB + "/results/step138_receipt.json"))
for k in ("dim142_status","dim_lean_rc","wl138_status","wl_pivot_def_present","wl_lean_rc"):
    print(k, "=", r.get(k))
lines = open(LAB + "/results/step138_dim_lean_output.txt", errors="replace").read().splitlines()
for i, l in enumerate(lines):
    if "error" in l.lower():
        for j in range(i, min(i + 10, len(lines))):
            print("ERRCTX", lines[j][:280])
        break
