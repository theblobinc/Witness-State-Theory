import gzip, base64, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
raw = gzip.decompress(base64.b64decode(open(MATH + "/duo_step160.b64").read()))
open(MATH + "/duo_step160.py", "wb").write(raw)
r = subprocess.run([sys.executable, MATH + "/duo_step160.py"], capture_output=True, text=True)
print(r.stdout[-1500:])
print(r.stderr[-500:])
print("STEP157_RC", r.returncode)
