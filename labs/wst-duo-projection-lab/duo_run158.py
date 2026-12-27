import gzip, base64, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = gzip.decompress(base64.b64decode(open(MATH + "/duo_step158.b64").read()))
open(MATH + "/duo_step158.py", "wb").write(raw)
r = subprocess.run([sys.executable, MATH + "/duo_step158.py"], capture_output=True, text=True)
print(r.stdout[-1500:])
print(r.stderr[-500:])
print("STEP158_RC", r.returncode)
