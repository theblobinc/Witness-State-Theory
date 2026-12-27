import hashlib, os
MATH = "/datastore2/xavi-wg/math"
for f in ("duo_step158.b64", "duo_run158.py", "duo_step158.py"):
    p = MATH + "/" + f
    if os.path.exists(p):
        print(f, os.path.getsize(p), hashlib.sha256(open(p, "rb").read()).hexdigest())
    else:
        print(f, "ABSENT")
print("PROBE158UP_DONE")
