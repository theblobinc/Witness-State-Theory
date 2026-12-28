import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step148.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "RREF<->rank bridge" in src and "Rev 145" in src, "step148 payload check failed"
open(MATH + "/duo_step148.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step148.py"], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-1000:]); print("STEP148_RC", r.returncode)
