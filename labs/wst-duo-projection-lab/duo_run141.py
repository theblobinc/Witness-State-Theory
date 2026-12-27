import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step141.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "stackRank_le_of_eq_nodup" in src and "wl141_stackRank_le_of_eq_nodup" in src, "step141 payload check failed"
open(MATH + "/duo_step141.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step141.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP141_RC", r.returncode)
