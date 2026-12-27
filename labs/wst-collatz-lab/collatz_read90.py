import hashlib, json
out = {}
for name, path in [("driver", "/datastore2/xavi-wg/math/collatz_lean76.py"), ("block", "/datastore2/xavi-wg/math/collatz_block076.txt")]:
    try:
        data = open(path, "rb").read()
        out[name] = {"sha256": hashlib.sha256(data).hexdigest(), "bytes": len(data), "maxd16": b"MAXD = 16" in data}
    except Exception as e:
        out[name] = {"error": str(e)}
print(json.dumps(out))
