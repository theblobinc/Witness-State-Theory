#!/usr/bin/env python3
import base64, gzip, hashlib, subprocess, sys
MATH="/datastore2/xavi-wg/math"
b64=open(MATH+"/duo_step133.b64").read().strip()
data=gzip.decompress(base64.b64decode(b64))
open(MATH+"/duo_step133.py","wb").write(data)
print("DECODED sha256", hashlib.sha256(data).hexdigest(), "bytes", len(data), flush=True)
r=subprocess.run(["/usr/bin/python3", MATH+"/duo_step133.py"], capture_output=True, text=True, timeout=1500)
print(r.stdout[-4000:]); print(r.stderr[-2000:], file=sys.stderr)
print("STEP133_RC", r.returncode)
