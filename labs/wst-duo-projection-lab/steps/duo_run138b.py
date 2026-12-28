import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step138_fixed.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "pivotStack_sublist_of_sublist" in src, "step138 payload check failed"
open(MATH + "/duo_step138.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step138.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP138_RC", r.returncode)
