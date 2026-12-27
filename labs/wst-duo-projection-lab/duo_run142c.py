import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step142c.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "stackRank_le_of_eq_strictInc" in src and "wl142_stackRank_le_of_eq_strictInc" in src, "step142 payload check failed"
open(MATH + "/duo_step142.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step142.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP142_RC", r.returncode)
