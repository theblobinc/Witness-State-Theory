import base64, gzip, hashlib, subprocess, sys
M = "/datastore2/xavi-wg/math"
b = open(M + "/duo_step135.b64", "rb").read()
data = gzip.decompress(base64.b64decode(b))
print("DECODED", hashlib.sha256(data).hexdigest(), len(data), flush=True)
open(M + "/duo_step135.py", "wb").write(data)
r = subprocess.run([sys.executable, M + "/duo_step135.py"], capture_output=True, text=True)
print("STEP135_RC", r.returncode, flush=True)
print((r.stdout + r.stderr)[-1200:], flush=True)
