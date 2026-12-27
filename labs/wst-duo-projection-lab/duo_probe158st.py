import json, os
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
p = LAB + "/results/step158_receipt.json"
print("RECEIPT_EXISTS", os.path.exists(p))
if os.path.exists(p):
    r = json.loads(open(p).read())
    for k in sorted(r.keys()):
        print(k, "=", str(r[k])[:250])
st = open(LAB + "/STATE.md").read()
print("STATE_HAS_STEP158", "step 158" in st, "STATE_HAS_REV155", "Rev 155" in st)
print("RELEASES", os.listdir(LAB + "/releases")[-6:] if os.path.isdir(LAB + "/releases") else "NO_DIR")
print("PROBE158ST_DONE")
