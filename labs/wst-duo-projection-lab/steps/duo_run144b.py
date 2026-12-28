import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step144b.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "swapBlocks_unresolved_eq_zero" in src and "show 2 - stackRank swapBlocks 2 = 0" in src, "step144 fixed payload check failed"
open(MATH + "/duo_step144_fixed.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step144_fixed.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP144FIX_RC", r.returncode)
