import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step137_fixed3.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "List.Sublist" in src and "<+" not in src, "fixed3 payload check failed"
assert "Nat.sub_self" in src, "141c rw proof missing"
open(MATH + "/duo_step137.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step137.py"], capture_output=True, text=True)
print(r.stdout[-2000:])
print(r.stderr[-1000:])
print("STEP137D_RC", r.returncode)
