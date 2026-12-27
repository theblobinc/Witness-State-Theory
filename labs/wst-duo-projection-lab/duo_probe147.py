import json
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
try:
    r = json.loads(open(LAB + "/results/step147_receipt.json").read())
    for k in ("engine_before_sha256", "engine_after_sha256", "dup_bits_before", "dup_bits_after",
              "test_reference", "dimension_repair", "cardinality_tests",
              "changed_results_vs_baseline", "repair_ok", "state_rev144", "math_du_mb"):
        print(k, "=", r.get(k))
except Exception as e:
    print("RECEIPT_READ_ERROR", e)
print("PROBE147_DONE")
