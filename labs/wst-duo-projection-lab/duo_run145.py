import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step145.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "swapBlocks_pivotStack_one" in src and "wl145_swap_pivotStack_one" in src, "step145 payload check failed"
open(MATH + "/duo_step145.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step145.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP145_RC", r.returncode)
