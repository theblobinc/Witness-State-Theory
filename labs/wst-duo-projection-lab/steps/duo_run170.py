import gzip, base64, pathlib, hashlib
LAB = pathlib.Path("/datastore2/xavi-wg/math")
b = (LAB/"duo_step170f.b64").read_text().strip()
data = gzip.decompress(base64.b64decode(b))
print("sha256", hashlib.sha256(data).hexdigest())
(LAB/"duo_step170f.py").write_bytes(data)
import subprocess, sys
r = subprocess.run([sys.executable, str(LAB/"duo_step170f.py")], capture_output=True, text=True)
print(r.stdout[-2000:]); print(r.stderr[-1000:]); print("STEP170f_RC", r.returncode)
