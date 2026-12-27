import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(os.path.join(LAB, "data", "lean_084_summary.json")))
print("SUMMARY", json.dumps({k: d.get(k) for k in ("compile_rc","promoted","hash_match","axioms_clean","axiom_check_rc","no_sorry_admit_substring","du_math","lean_version")}))
print("TAIL", (d.get("compile_output_tail") or "")[-1800:])
print("AXIOM", (d.get("axiom_output") or "")[-600:])
