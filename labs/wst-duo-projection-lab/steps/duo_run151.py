import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step151.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "task-relative minimum witnesses" in src and "Rev 148" in src, "step151 payload check failed"
open(MATH + "/duo_step151.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step151.py"], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-1000:]); print("STEP151_RC", r.returncode)
