import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step144.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "swapBlocks_stackRank_le_two" in src and "wl144_le_of_eq_01" in src, "step144 payload check failed"
open(MATH + "/duo_step144.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step144.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP144_RC", r.returncode)
