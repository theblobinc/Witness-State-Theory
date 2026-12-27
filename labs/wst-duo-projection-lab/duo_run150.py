import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step150.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "B.4 minimum linear supplementary" in src and "Rev 147" in src, "step150 payload check failed"
open(MATH + "/duo_step150.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step150.py"], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-1000:]); print("STEP150_RC", r.returncode)
