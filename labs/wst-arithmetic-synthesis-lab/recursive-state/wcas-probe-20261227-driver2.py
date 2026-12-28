import subprocess, json
DISP="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
import pathlib
CODE=pathlib.Path("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state/wcas-probe-20261227-code.py").read_text()
ID="f089a64e72a30012cffec5240466d199"
p=subprocess.run(["/usr/bin/python3",DISP,"--target","vm1","--invocation-id",ID,"--json","python","-c",CODE],capture_output=True,text=True,timeout=900)
open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state/wcas-probe-20261227-result2.json","w").write(json.dumps({"rc":p.returncode,"out":p.stdout[-2500:],"err":p.stderr[-1500:]},indent=1))
