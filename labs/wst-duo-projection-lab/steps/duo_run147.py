import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step147.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "finite-domain cardinality semantics" in src and "Rev 144" in src, "step147 payload check failed"
open(MATH + "/duo_step147.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step147.py"], capture_output=True, text=True)
print(r.stdout[-2500:])
print(r.stderr[-1000:])
print("STEP147_RC", r.returncode)
