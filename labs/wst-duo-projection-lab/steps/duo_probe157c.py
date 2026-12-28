import json, os, subprocess
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
try:
    r = json.loads(open(LAB + "/results/step157_receipt.json").read())
    for k in sorted(r.keys()):
        v = r[k]
        print(k, "=", str(v)[:300])
except Exception as e:
    print("RECEIPT_READ_ERROR", e)
p = LAB + "/references/S54-RESOLUTION.md"
print("S54_EXISTS", os.path.exists(p), os.path.getsize(p) if os.path.exists(p) else 0)
if os.path.exists(p):
    txt = open(p).read()
    for line in txt.splitlines()[:12]:
        print("S54>", line[:200])
st = open(LAB + "/STATE.md").read()
print("STATE_HAS_REV154", "Rev 154" in st, "STATE_HAS_STEP157", "step 157" in st)
print("STATE_TAIL", st[-600:].replace("\n", " | ")[:600])
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
print("MATH_DU_MB", du.stdout.split()[0] if du.stdout.split() else "?")
print("PROBE157C_DONE")
