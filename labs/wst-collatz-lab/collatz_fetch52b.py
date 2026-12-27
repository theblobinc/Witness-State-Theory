import hashlib, os, json
for p in ["/datastore2/xavi-wg/math/collatz_lean52.py", "/datastore2/xavi-wg/math/collatz_block056.txt"]:
    if os.path.exists(p):
        c = open(p, "rb").read()
        print(p, "EXISTS", len(c), hashlib.sha256(c).hexdigest()[:16])
    else:
        print(p, "ABSENT")
