import json, pathlib
r = json.loads(pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step415_compile_receipt.json").read_text())
print(json.dumps({k: r.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted", "sorry_admit_wordboundary_body", "compile_rc", "axiom_rc", "math_disk_mb")}))
print("STRIPPED", len(r.get("headers_stripped", [])), r.get("headers_stripped"))
print("ERRORS", json.dumps(r.get("compile_errors", []))[:1800])
print("AXIOM_BAD", json.dumps(r.get("axiom_bad_lines", []))[:600])
