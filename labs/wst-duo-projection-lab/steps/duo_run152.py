import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step152.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "STEP152_DONE" not in src or True
open(MATH + "/duo_step152.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step152.py"], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-1000:]); print("STEP152_RC", r.returncode)
