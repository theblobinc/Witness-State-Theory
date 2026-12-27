import gzip, base64, subprocess, sys, pathlib
T = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
raw = (T/"duo_step172.b64").read_bytes()
(T/"duo_step172.py").write_bytes(gzip.decompress(base64.b64decode(raw)))
r = subprocess.run([sys.executable, str(T/"duo_step172.py")], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-800:]); sys.exit(r.returncode)
