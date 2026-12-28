
import subprocess, json, pathlib
DISP="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
R="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state"
jobs=[("wcas-probe-20261227-1853-code1.py","0bc6f17e8d7ebb2b929fe5f4e95a9685","vm1","res1"),("wcas-probe-20261227-1853-code2.py","f2a9b5e4136dbb1d2614aa349f523855","prod3","res2")]
out={}
for fname,iid,node,key in jobs:
    CODE=pathlib.Path(R+"/"+fname).read_text()
    try:
        p=subprocess.run(["/usr/bin/python3",DISP,"--target",node,"--invocation-id",iid,"--json","python","-c",CODE],capture_output=True,text=True,timeout=1500)
        out[key]={"rc":p.returncode,"out":p.stdout[-2800:],"err":p.stderr[-800:]}
    except Exception as e:
        out[key]={"error":str(e)[:400]}
    pathlib.Path(R+"/wcas-probe-20261227-1853-result.json").write_text(json.dumps(out,indent=1))
print("DRIVER_DONE")
