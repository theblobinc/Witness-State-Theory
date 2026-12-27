import hashlib
for p in ("/datastore2/xavi-wg/math/collatz_block081.txt", "/datastore2/xavi-wg/math/collatz_lean81.py"):
    try:
        d = open(p, "rb").read()
        print(p, len(d), hashlib.sha256(d).hexdigest())
    except Exception as e:
        print(p, "ERR", e)
