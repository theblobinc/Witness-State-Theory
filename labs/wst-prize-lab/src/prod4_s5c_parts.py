"""Prod4-side: gzip+base64 results/s5c_beating.json and split into
<=4500-char part files under results/s5c_parts/ for dev_rpc pull
(dev_rpc responses truncate ~6000 chars). Prints a one-line manifest."""
import base64, gzip, hashlib, json, os
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
data = open(os.path.join(LAB, "results/s5c_beating.json"), "rb").read()
gz = gzip.compress(data, 9)
b64 = base64.b64encode(gz).decode()
out = os.path.join(LAB, "results/s5c_parts")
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
print("S5C_PARTS", json.dumps(manifest))
