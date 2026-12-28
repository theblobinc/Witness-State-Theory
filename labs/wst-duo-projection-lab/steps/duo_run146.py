import base64, gzip, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = open(MATH + "/duo_step146.b64").read()
src = gzip.decompress(base64.b64decode(raw)).decode()
assert "dimension-preserving exact-matrix repair" in src and "Rev 143" in src, "step146 payload check failed"
open(MATH + "/duo_step146.py", "w").write(src)
r = subprocess.run([sys.executable, MATH + "/duo_step146.py"], capture_output=True, text=True)
print(r.stdout[-2500:])
print(r.stderr[-1000:])
print("STEP146_RC", r.returncode)
