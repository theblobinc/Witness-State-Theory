import subprocess, sys, os
ROOT="/datastore2/xavi-wg/math/wst-quantum-information"
p=subprocess.run([sys.executable,"verification/verify_jones_polynomial.py"],cwd=ROOT,capture_output=True,text=True,env=dict(os.environ,PYTHONPATH=ROOT))
open(os.path.join(ROOT,"evidence","jones-debug.txt"),"w").write(p.stderr or p.stdout)
print("rc",p.returncode)
print((p.stderr or "")[-1500:])
