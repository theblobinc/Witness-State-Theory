import hashlib, json, os, subprocess
TREE = "/datastore2/xavi-wg/math/wst-quantum-information"
LIVE = "/var/www/xavi/live/packages/duo_field_lab/single_pages/projects/math.php"
out = {}
try:
    data = open(LIVE, "rb").read()
    out["live_sha256"] = hashlib.sha256(data).hexdigest()
    out["live_size"] = len(data)
except Exception as e:
    out["live_error"] = str(e)
out["deploy6_result_exists"] = os.path.exists("/datastore2/xavi-wg/math/wsl_deploy6_result.txt")
out["loadavg"] = open("/proc/loadavg").read().split()[:3]
out["nproc"] = os.cpu_count()
try:
    out["vmstat"] = subprocess.run(["vmstat", "1", "2"], capture_output=True, text=True, timeout=10).stdout.strip().splitlines()[-1]
except Exception as e:
    out["vmstat_error"] = str(e)
try:
    out["free"] = subprocess.run(["free", "-m"], capture_output=True, text=True, timeout=10).stdout.strip().splitlines()[1]
except Exception:
    pass
for d in ("wsqit", "verification", "formal", "manuscript", "evidence"):
    p = os.path.join(TREE, d)
    out[f"count_{d}"] = len(os.listdir(p)) if os.path.isdir(p) else -1
out["harness_exists"] = os.path.exists(os.path.join(TREE, "run_harness.py"))
try:
    out["du_math"] = int(subprocess.run(["du", "-sb", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=120).stdout.split()[0])
except Exception as e:
    out["du_error"] = str(e)
txt = json.dumps(out, sort_keys=True)
open(os.path.join(TREE, "harness_probe131.txt"), "w").write(txt + "\n")
print(txt[:390])
