
import subprocess, json, os
QI=None
for p in ["/ext-tools/corpus-index/query_index.py","/datastore2/xavi-wg/math/Witness-State-Theory/corpus/corpus-index/query_index.py"]:
    if os.path.exists(p): QI=p; break
qs=[("wcas-crosslab","Collatz first-crossing min-A staircase envelope"),
    ("wcas-crosslab","Fermat sextic saturation index Target A primitive"),
    ("lab","Collatz step threshold admissible bound minimum realizer")]
res={"qi":QI,"queries":[]}
for corpus,q in qs:
    try:
        p=subprocess.run(["python3",QI,"--corpus",corpus,"--k","3","--json",q],capture_output=True,text=True,timeout=600)
        res["queries"].append({"corpus":corpus,"q":q,"rc":p.returncode,"out":p.stdout[-1200:],"err":p.stderr[-300:]})
    except Exception as e:
        res["queries"].append({"corpus":corpus,"q":q,"error":str(e)[:300]})
print(json.dumps(res)[-3500:])
