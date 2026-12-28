import json, pathlib
r = json.loads(pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step415_compile_receipt.json").read_text())
s = {k: r.get(k) for k in ("segments_found", "missing_steps", "theorems_extracted", "sorry_admit_wordboundary_body", "compile_rc", "axiom_rc", "math_disk_mb")}
s["n_stripped"] = len(r.get("headers_stripped", []))
s["compile_errors"] = r.get("compile_errors", [])[:12]
s["axiom_bad_count"] = len(r.get("axiom_bad_lines", []))
pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step415_summary.json").write_text(json.dumps(s, indent=1))
print("OK", s["compile_rc"], s["axiom_rc"])
