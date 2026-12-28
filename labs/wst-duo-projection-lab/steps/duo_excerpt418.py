import json, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
R = json.loads((LAB/"results/step418_compile_receipt.json").read_text())
out = {"step417_newseg_tail": R.get("step417_newseg_tail",""),
       "candidates": [{"inst": c["inst"], "tail": c["tail"]} for c in R.get("candidate_results",[])],
       "all_errors": R.get("compile_errors",[]),
       "error_segments": R.get("error_segments",[])}
(LAB/"results/step418_excerpt.json").write_text(json.dumps(out, indent=1))
print("OK", len(R.get("compile_errors",[])))
