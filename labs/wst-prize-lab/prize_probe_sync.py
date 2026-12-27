import json, os
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
out = {}
sp = os.path.join(LAB, "results", "sync_parts")
out["sync_parts_exists"] = os.path.isdir(sp)
if out["sync_parts_exists"]:
    ents = sorted(os.listdir(sp))
    out["n_entries"] = len(ents)
    out["entries"] = [(e, os.path.getsize(os.path.join(sp, e))) for e in ents]
out["assemble_exists"] = os.path.exists(os.path.join(LAB, "src", "prod4_sync_assemble.py"))
out["worker_launch_exists"] = os.path.exists(os.path.join(LAB, "src", "prod4_worker_launch.py"))
res = os.path.join(LAB, "results")
out["results_entries"] = sorted(os.listdir(res))[:40] if os.path.isdir(res) else None
out["receipt_exists"] = os.path.exists(os.path.join(res, "sync_receipt.json"))
with open("/datastore2/xavi-wg/math/prize_probe_sync_out.json", "w") as f:
    json.dump(out, f, indent=1)
print("PROBE_DONE", out["sync_parts_exists"], out.get("n_entries"))
