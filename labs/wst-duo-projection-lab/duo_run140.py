import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step140.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "stackRank_le_of_nodup_subset" in src and "List.Nodup.length_le_of_subset" in src, "step140 payload check failed"
open(MATH + "/duo_step140.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step140.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP140_RC", r.returncode)
