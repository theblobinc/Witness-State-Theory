import os, subprocess, time
base="/datastore2/xavi-wg/math/wst-quantum-information"
out=[]
for i in range(3):
    out.append("loadavg "+open("/proc/loadavg").read().strip()+" nproc="+str(os.cpu_count()))
    time.sleep(2)
try:
    out.append(subprocess.run(["vmstat","1","2"],capture_output=True,text=True,timeout=10).stdout.strip().splitlines()[-1])
except Exception as e: out.append("vmstat_err "+str(e))
for d in ["wsqit","verification","formal","manuscript","evidence"]:
    p=os.path.join(base,d); out.append(d+"="+str(len(os.listdir(p))) if os.path.isdir(p) else d+"=MISSING")
out.append("harness_exists="+str(os.path.exists(os.path.join(base,"run_harness.py"))))
try: out.append("du="+subprocess.run(["du","-sb","/datastore2/xavi-wg/math"],capture_output=True,text=True,timeout=120).stdout.strip())
except Exception as e: out.append("du_err "+str(e))
open("/datastore2/xavi-wg/math/harness_probe67.txt","w").write("\n".join(out)+"\n")
print("PROBE67_DONE")
