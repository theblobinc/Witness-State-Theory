import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step149.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "emergent-pivot fix" in src and "Rev 146" in src, "step149 payload check failed"
open(MATH + "/duo_step149.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step149.py"], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-1000:]); print("STEP149_RC", r.returncode)
