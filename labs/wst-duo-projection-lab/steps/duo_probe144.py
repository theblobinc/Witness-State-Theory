import json
LAB="/datastore2/xavi-wg/math/wst-duo-projection-lab"
r=json.loads(open(LAB+"/results/step144_receipt.json").read())
for k in ("step143_dim147_status_verified","step143_wl143_status_verified","dim148_status","dim_lean_rc","dim_axiom_rc","wl144_status","wl_lean_rc","wl_axiom_rc","math_du_mb"):
    print(k, "=", r.get(k))
print("finite", r.get("finite_checks",{}).get("pass"), "/", r.get("finite_checks",{}).get("total"))
print("dim_err_head", str(r.get("dim_lean_err"))[:300])
print("wl_err_head", str(r.get("wl_lean_err"))[:300])
print("dim_axiom_out", str(r.get("dim_axiom_out"))[:500])
print("PROBE144_DONE")
