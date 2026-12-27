"""Prod4-side: gzip+base64 results/chunk-pw1/improved_programs.json and split
into <=1200-char part files under results/pw1_parts/ for dev_rpc pull."""
import base64, gzip, hashlib, json, os
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
data = open(os.path.join(LAB, "results/chunk-pw1/improved_programs.json"), "rb").read()
gz = gzip.compress(data, 9)
b64 = base64.b64encode(gz).decode()
out = os.path.join(LAB, "results/pw1_parts")
os.makedirs(out, exist_ok=True)
for f in os.listdir(out):
    os.unlink(os.path.join(out, f))
N = 1200
parts = [b64[i:i + N] for i in range(0, len(b64), N)]
for i, p in enumerate(parts):
    with open(os.path.join(out, "part%03d.txt" % i), "w") as f:
        f.write(p)
manifest = {"raw_bytes": len(data), "raw_sha256": hashlib.sha256(data).hexdigest(),
            "gz_bytes": len(gz), "parts": len(parts), "part_chars": N}
with open(os.path.join(out, "manifest.json"), "w") as f:
    f.write(json.dumps(manifest))
print("PW1_PARTS", json.dumps(manifest))
