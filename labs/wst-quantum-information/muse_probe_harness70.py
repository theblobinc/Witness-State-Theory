import os, subprocess, time, pathlib
root="/datastore2/xavi-wg/math/wst-quantum-information"
out="/datastore2/xavi-wg/math/harness_probe70.txt"
lines=[]
for i in range(3):
    lines.append("loadavg "+open("/proc/loadavg").read().strip())
    time.sleep(2)
try:
    lines.append("nproc "+subprocess.run(["nproc"],capture_output=True,text=True).stdout.strip())
    lines.append("vmstat "+subprocess.run(["vmstat","1","2"],capture_output=True,text=True).stdout.strip().splitlines()[-1])
    lines.append("free "+subprocess.run(["free","-m"],capture_output=True,text=True).stdout.strip().splitlines()[1])
except Exception as e:
    lines.append("probe_err "+repr(e))
for d in ["wsqit","verification","formal","manuscript","evidence"]:
    p=os.path.join(root,d)
    lines.append(f"count {d} {len(os.listdir(p)) if os.path.isdir(p) else 'NA'}")
lines.append("harness_exists "+str(os.path.exists(os.path.join(root,"run_harness.py"))))
lines.append("du "+subprocess.run(["du","-sb","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.strip())
pathlib.Path(out).write_text("\n".join(lines)+"\n")
print("PROBE70_DONE")
