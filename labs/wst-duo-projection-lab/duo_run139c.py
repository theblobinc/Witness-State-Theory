import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step139_fixed2.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "stackRank_le_of_sublist_range" in src and "clear hm" in src, "step139 fixed2 payload check failed"
open(MATH + "/duo_step139.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step139.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP139B_RC", r.returncode)
