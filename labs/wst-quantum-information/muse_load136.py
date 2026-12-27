import os, subprocess, json
out={}
out["loadavg"]=open("/proc/loadavg").read().split()[:3]
out["nproc"]=os.cpu_count()
try: out["vmstat"]=subprocess.run(["vmstat","1","2"],capture_output=True,text=True,timeout=10).stdout.strip().splitlines()[-1]
except Exception as e: out["vmstat_error"]=str(e)
print(json.dumps(out)[:390])
