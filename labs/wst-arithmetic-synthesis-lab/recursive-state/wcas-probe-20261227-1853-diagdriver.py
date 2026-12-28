
import subprocess, json, pathlib
DISP="/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
p=subprocess.run(["/usr/bin/python3",DISP,"--target","vm1","--invocation-id","75377a0e87b25817ac230ec532873029","--json","python","-c","print(42)"],capture_output=True,text=True,timeout=900)
pathlib.Path("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state/wcas-probe-20261227-1853-diag.json").write_text(json.dumps({"rc":p.returncode,"out":p.stdout[-2000:],"err":p.stderr[-1200:]},indent=1))
print("DIAG_DONE")
