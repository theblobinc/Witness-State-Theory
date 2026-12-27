import hashlib, os, subprocess, json
MATH="/datastore2/xavi-wg/math"
TREE=MATH+"/wst-quantum-information"
LIVE="/var/www/xavi/live/packages/duo_field_lab/single_pages/projects/math.php"
out={}
try:
    data=open(LIVE,'rb').read()
    out["live_sha256"]=hashlib.sha256(data).hexdigest(); out["live_bytes"]=len(data)
except Exception as e:
    out["live_error"]=str(e)
out["deploy6_result_exists"]=os.path.exists(MATH+"/wsl_deploy6_result.txt")
if out["deploy6_result_exists"]:
    out["deploy6_result"]=open(MATH+"/wsl_deploy6_result.txt").read()[:500]
out["loadavg"]=[open("/proc/loadavg").read().strip() for _ in range(1)]
try:
    out["vmstat"]=subprocess.run(["vmstat","1","2"],capture_output=True,text=True,timeout=10).stdout.strip().splitlines()[-1]
except Exception as e: out["vmstat_error"]=str(e)
try:
    out["free"]=subprocess.run(["free","-g"],capture_output=True,text=True,timeout=10).stdout.strip().splitlines()[1]
except Exception: pass
out["nproc"]=os.cpu_count()
for d in ["wsqit","verification","formal","manuscript","evidence"]:
    p=os.path.join(TREE,d)
    out["count_"+d]=len(os.listdir(p)) if os.path.isdir(p) else -1
out["harness_exists"]=os.path.exists(os.path.join(TREE,"run_harness.py"))
try:
    out["du_math"]=int(subprocess.run(["du","-sb",MATH],capture_output=True,text=True,timeout=60).stdout.split()[0])
except Exception as e: out["du_error"]=str(e)
txt=json.dumps(out,indent=1)
open(MATH+"/probe147_result.txt","w").write(txt)
print(txt[:350])
