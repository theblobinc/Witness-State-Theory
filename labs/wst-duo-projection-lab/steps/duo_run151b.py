import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step151_fixed.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "task-relative minimum witnesses" in src and "Rev 148" in src and "Nat.le_trans" in src, "step151 fixed payload check failed"
open(MATH + "/duo_step151_fixed.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step151_fixed.py"], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-1000:]); print("STEP151B_RC", r.returncode)
