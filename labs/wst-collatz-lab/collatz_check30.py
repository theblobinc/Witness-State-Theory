import os, hashlib, json
MATH = "/datastore2/xavi-wg/math"
LAB = MATH + "/wst-collatz-lab"
def info(p):
    if os.path.exists(p):
        b = open(p, "rb").read()
        return {"exists": True, "bytes": len(b), "sha16": hashlib.sha256(b).hexdigest()[:16]}
    return {"exists": False}
print(json.dumps({
 "math_engine": info(MATH + "/collatz_minimum_realizer.py"),
 "lab_engine": info(LAB + "/src/minimum_realizer.py"),
 "math_doc": info(MATH + "/collatz_MINIMUM_REALIZERS.md"),
 "lab_doc": info(LAB + "/docs/MINIMUM_REALIZERS.md"),
 "census_keys": sorted(json.load(open(LAB + "/data/census_002_summary.json")).keys()),
}))
