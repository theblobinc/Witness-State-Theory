import os, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
summ = os.path.join(LAB, "data", "lean_078_summary.json")
print("summary_exists", os.path.exists(summ))
if os.path.exists(summ):
    d = json.load(open(summ))
    print(json.dumps({k: d.get(k) for k in ("promoted", "compile_rc", "candidate_sha256_full", "promoted_sha256_full", "hash_match", "axioms_clean", "axiom_check_rc", "du_math", "lean_version")}))
    print("COMPILE_TAIL", (d.get("compile_output_tail") or "")[-1600:])
    print("AXIOM_TAIL", (d.get("axiom_output") or "")[-600:])
comp = os.path.join(LAB, "data", "collatz_p1p2_078_summary.json")
print("comp_exists", os.path.exists(comp))
if os.path.exists(comp):
    c = json.load(open(comp))
    print(json.dumps({k: c.get(k) for k in ("first_crossings_checked", "descent_at_first_crossing_counterexamples", "direct_realizer_Rg_gt_U_N_count", "stabilized_instances_2D_gt_n0", "stabilized_Rg_eq_n0", "high_runs_checked_in_subthreshold_prefixes", "max_high_run_length", "high_run_bound_violations")}))
    print("fixture", json.dumps(c.get("fixture_high_run")))
st = open(os.path.join(LAB, "STATE.md")).read()
print("STATE LEN", len(st), "HEAD078", "078 P1/P2 core" in st[:3000], "TAIL078", "Lean 078 receipt" in st[-6000:])
import subprocess
print("DU", subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip())
