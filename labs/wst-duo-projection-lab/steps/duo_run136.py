import base64, gzip, hashlib, subprocess, sys
MATH = "/datastore2/xavi-wg/math"
b64 = open(MATH + "/duo_step136.b64").read()
data = gzip.decompress(base64.b64decode(b64))
open(MATH + "/duo_step136.py", "wb").write(data)
print("DECODED sha256", hashlib.sha256(data).hexdigest(), len(data), flush=True)
r = subprocess.run([sys.executable, MATH + "/duo_step136.py"], capture_output=True, text=True)
print(r.stdout[-2500:])
print(r.stderr[-800:])
print("STEP136_RC", r.returncode)
