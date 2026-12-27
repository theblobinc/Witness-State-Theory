import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step154.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "observability_tv" in src and "Rev 151" in src, "step154 payload check failed"
open(MATH + "/duo_step154.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step154.py"], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-1000:]); print("STEP154_RC", r.returncode)
