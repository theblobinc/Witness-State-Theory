import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
try:
    r = json.loads(open(LAB + "/results/step146_receipt.json").read())
    for k in ("engine_before_sha256", "engine_after_sha256", "baseline_test_reference",
              "repaired_test_reference", "dimension_repair_tests",
              "changed_results_vs_baseline", "repair_ok", "state_rev143", "math_du_mb"):
        print(k, "=", r.get(k))
except Exception as e:
    print("RECEIPT_READ_ERROR", e)
print("PROBE146_DONE")
