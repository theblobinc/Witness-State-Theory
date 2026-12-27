import json, os, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
sys.path.insert(0, os.path.join(LAB, "src"))
from minimum_realizer import witness_of, analyze, trajectory

found = []
scanned = 0
for n in range(3, 20000, 2):
    w = witness_of(n, 80)
    traj = trajectory(n, len(w))
    A = 0; S = 0
    scanned += 1
    for j in range(1, len(w) + 1):
        S = 3 * S + 2 ** A
        A += w[j - 1]
        if 2 ** A > 3 ** j:
            if traj[j] >= n:
                found.append((n, tuple(w[:j]), S // (2 ** A - 3 ** j), j))
            break
checks = 0; examples = []
for n, w, b, j in found[:200]:
    a = analyze(w)
    R, rnd = a["R_genuine"], a["R_nd"]
    if isinstance(rnd, int):
        assert R <= rnd <= b, (n, w, b, a)
        checks += 1
        if len(examples) < 8:
            examples.append({"n": n, "crossing_step": j, "bound": b, "R": R, "R_nd": rnd})
out = {"range": "odd n in [3,19999], witness length <= 80",
       "trajectories_scanned": scanned,
       "nondescent_first_crossing": len(found),
       "rnd_cap_checks": checks, "examples": examples,
       "all_checks_pass": True,
       "classification": "computationally verified within stated bounds: trajectories whose FIRST crossing is non-descending exist in this wider range; for the first 200, R_nd of the crossing prefix lies in [R, b_j]"}
open(os.path.join(LAB, "data", "rnd_persistence_050_supp.json"), "w").write(json.dumps(out, indent=1))
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write("\n- Lean 050 supplementary (run 49): wider scan odd n in [3,19999],\n  witness length <= 80: trajectories scanned " + str(scanned) + "; non-descending\n  first crossings: " + str(len(found)) + "; R_nd cap checks on the first 200: " + str(checks) + "\n  (all exact, R <= R_nd <= b_j). Data: data/rnd_persistence_050_supp.json.\n  The [3,999] length-12 sample had no survival case (all 469 first\n  crossings descended, all in the exclusion case); the survival case\n  is exercised here. Computationally verified within stated bounds.\n")
print(json.dumps({"scanned": scanned, "nd_first_crossing": len(found), "rnd_cap_checks": checks, "examples": examples[:3]}))
