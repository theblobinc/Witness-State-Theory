import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
try:
    r = json.loads(open(LAB + "/results/step150_receipt.json").read())
    for k in ("engine_before_sha256","engine_after_sha256","supplementary","supp_ok","lean_status","state_rev147","math_du_mb"):
        print(k, "=", r.get(k))
except Exception as e:
    print("RECEIPT_READ_ERROR", e)
print("PROBE150_DONE")
