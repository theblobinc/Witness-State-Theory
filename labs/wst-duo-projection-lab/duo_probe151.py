import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
try:
    r = json.loads(open(LAB + "/results/step151_receipt.json").read())
    for k in ("engine_before_sha256","engine_after_sha256","task_relative","task_ok","lean_status","state_rev148","math_du_mb"):
        print(k, "=", r.get(k))
except Exception as e:
    print("RECEIPT_READ_ERROR", e)
print("PROBE151_DONE")
