import json
LAB="/datastore2/xavi-wg/math/wst-duo-projection-lab"
r=json.loads(open(LAB+"/results/step145_receipt.json").read())
for k in ("step144_dim148_status_verified","step144_wl144_status_verified","dim149_status","dim_lean_rc","dim_axiom_rc","dim_sorry_token","wl145_status","wl_lean_rc","wl_axiom_rc","wl_sorry_token","wl_defs_present","math_du_mb"):
    print(k, "=", r.get(k))
print("finite", r.get("finite_checks",{}).get("pass"), "/", r.get("finite_checks",{}).get("total"))
print("dim_err_head", str(r.get("dim_lean_err"))[:400])
print("wl_err_head", str(r.get("wl_lean_err"))[:400])
print("PROBE145_DONE")
