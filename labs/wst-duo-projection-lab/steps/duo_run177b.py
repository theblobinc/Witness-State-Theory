import gzip, base64, subprocess, sys, pathlib, hashlib
T = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
print("PAYLOAD_SHA", hashlib.sha256((T/"duo_step177b.b64").read_bytes()).hexdigest())
raw = (T/"duo_step177b.b64").read_bytes()
(T/"duo_step177b.py").write_bytes(gzip.decompress(base64.b64decode(raw)))
r = subprocess.run([sys.executable, str(T/"duo_step177b.py")], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-800:]); sys.exit(r.returncode)
