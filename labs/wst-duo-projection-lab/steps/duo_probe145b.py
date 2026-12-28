import json
LAB="/datastore2/xavi-wg/math/wst-duo-projection-lab"
r=json.loads(open(LAB+"/results/step145b_receipt.json").read())
for k in ("step145_dim149_status_verified","step145_wl145_first_status","wl145_status","wl_lean_rc","wl_axiom_rc","wl_sorry_token","wl_defs_present","math_du_mb"):
    print(k, "=", r.get(k))
print("wl_err_head", str(r.get("wl_lean_err"))[:300])
print("PROBE145B_DONE")
