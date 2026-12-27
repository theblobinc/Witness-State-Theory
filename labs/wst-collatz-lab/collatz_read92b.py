import os, json, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
L = []
summ = os.path.join(LAB, "data", "lean_078_summary.json")
L.append("summary_exists %s size %s" % (os.path.exists(summ), os.path.getsize(summ) if os.path.exists(summ) else None))
if os.path.exists(summ):
    d = json.load(open(summ))
    L.append(json.dumps({k: d.get(k) for k in ("promoted", "compile_rc", "candidate_sha256_full", "promoted_sha256_full", "hash_match", "axioms_clean", "axiom_check_rc", "du_math", "lean_version")}))
    L.append("COMPILE_TAIL " + (d.get("compile_output_tail") or "")[-1200:])
    L.append("AXIOM_TAIL " + (d.get("axiom_output") or "")[-500:])
st = open(os.path.join(LAB, "STATE.md")).read()
L.append("STATE LEN %d HEAD078 %s TAIL078 %s" % (len(st), "078 P1/P2 core" in st[:3000], "Lean 078 receipt" in st[-6000:]))
L.append("DU " + subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip())
open("/datastore2/xavi-wg/math/collatz_read92_out.txt", "w").write("\n".join(L))
print("\n".join(L)[:1500])
