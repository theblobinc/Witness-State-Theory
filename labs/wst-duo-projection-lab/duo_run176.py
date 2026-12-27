import gzip, base64, subprocess, sys, pathlib
T = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
raw = (T/"duo_step176.b64").read_bytes()
(T/"duo_step176.py").write_bytes(gzip.decompress(base64.b64decode(raw)))
seg = (T/"step176_segment.b64").read_bytes()
(T/"results/step176_segment.lean").write_bytes(gzip.decompress(base64.b64decode(seg)))
r = subprocess.run([sys.executable, str(T/"duo_step176.py")], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-800:]); sys.exit(r.returncode)
