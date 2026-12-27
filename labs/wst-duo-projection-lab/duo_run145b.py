import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step145b.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "wl145_swap_pivotStack_one" in src and "Rev 142 correction" in src, "step145b payload check failed"
open(MATH + "/duo_step145b.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step145b.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP145B_RC", r.returncode)
