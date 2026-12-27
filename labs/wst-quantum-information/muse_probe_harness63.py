import os, subprocess, time, json
ROOT="/datastore2/xavi-wg/math/wst-quantum-information"
OUT="/datastore2/xavi-wg/math/harness_probe63.txt"
lines=[]
def sh(cmd):
    try:
        return subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=120).stdout.strip()
    except Exception as e:
        return f"ERR {e}"
lines.append("loadavg_samples:")
for i in range(3):
    with open("/proc/loadavg") as f: lines.append(f.read().strip())
    if i<2: time.sleep(5)
lines.append("nproc="+sh("nproc"))
lines.append("vmstat="+sh("vmstat 1 3 | tail -1"))
lines.append("free="+sh("free -m | head -2 | tail -1"))
lines.append("harness_exists="+str(os.path.exists(os.path.join(ROOT,"run_harness.py"))))
hp=os.path.join(ROOT,"run_harness.py")
if os.path.exists(hp): lines.append("harness_size="+str(os.path.getsize(hp)))
for d in ["wsqit","verification","formal","manuscript","evidence"]:
    p=os.path.join(ROOT,d)
    lines.append(f"count_{d}="+str(len(os.listdir(p))) if os.path.isdir(p) else f"count_{d}=MISSING")
lines.append("du_math_bytes="+sh("du -sb /datastore2/xavi-wg/math | cut -f1"))
lines.append("df="+sh("df -h /datastore2 | tail -1"))
with open(OUT,"w") as f: f.write("\n".join(lines)+"\n")
print("PROBE63_DONE")
