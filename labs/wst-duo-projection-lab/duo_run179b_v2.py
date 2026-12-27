import gzip, base64, subprocess, sys, pathlib, hashlib
def dec(b):
    r = base64.b64decode(b)
    return gzip.decompress(r) if r[:2] == b'\x1f\x8b' else r
T = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
print("PAYLOAD_SHA", hashlib.sha256((T/"duo_step179b_v2.b64").read_bytes()).hexdigest())
raw = (T/"duo_step179b_v2.b64").read_bytes()
(T/"duo_step179b.py").write_bytes(dec(raw))
print("SEGMENT_SHA", hashlib.sha256((T/"step179b_segment_v2.b64").read_bytes()).hexdigest())
seg = (T/"step179b_segment_v2.b64").read_bytes()
(T/"results/step179b_segment.lean").write_bytes(dec(seg))
r = subprocess.run([sys.executable, str(T/"duo_step179b.py")], capture_output=True, text=True)
print(r.stdout[-2500:]); print(r.stderr[-800:]); sys.exit(r.returncode)
