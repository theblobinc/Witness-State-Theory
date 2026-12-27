import os, hashlib, subprocess, json
base = "/datastore2/xavi-wg/math/wst-quantum-information"
out = {}
live = "/var/www/xavi/live/packages/duo_field_lab/single_pages/projects/math.php"
try:
    data = open(live, "rb").read()
    out["live_sha256"] = hashlib.sha256(data).hexdigest()
    out["live_size"] = len(data)
except Exception as e:
    out["live_error"] = str(e)
out["deploy6_result_exists"] = os.path.exists("/datastore2/xavi-wg/math/wsl_deploy6_result.txt")
out["loadavg"] = [round(x, 2) for x in os.getloadavg()]
out["nproc"] = os.cpu_count()
try:
    out["vmstat"] = subprocess.run(["vmstat", "1", "2"], capture_output=True, text=True, timeout=10).stdout.strip().splitlines()[-1]
except Exception as e:
    out["vmstat_error"] = str(e)
try:
    out["free"] = subprocess.run(["free", "-m"], capture_output=True, text=True, timeout=10).stdout.strip().splitlines()[1]
except Exception as e:
    out["free_error"] = str(e)
for d in ("wsqit", "verification", "formal", "manuscript", "evidence"):
    p = os.path.join(base, d)
    out[f"count_{d}"] = len(os.listdir(p)) if os.path.isdir(p) else -1
try:
    out["du_math"] = int(subprocess.run(["du", "-sb", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=60).stdout.split()[0])
except Exception as e:
    out["du_error"] = str(e)
out["harness_exists"] = os.path.exists(os.path.join(base, "run_harness.py"))
with open(os.path.join(base, "probe166_result.txt"), "w") as f:
    json.dump(out, f, indent=1, sort_keys=True)
print(json.dumps(out)[:380])
