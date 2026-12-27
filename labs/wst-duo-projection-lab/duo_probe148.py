import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
try:
    r = json.loads(open(LAB + "/results/step148_receipt.json").read())
    for k in ("engine_before_sha256","engine_after_sha256","test_reference","dimension_repair","cardinality_tests","bridge_tests","bridge_ok","state_rev145","math_du_mb"):
        print(k, "=", r.get(k))
except Exception as e:
    print("RECEIPT_READ_ERROR", e)
print("PROBE148_DONE")
