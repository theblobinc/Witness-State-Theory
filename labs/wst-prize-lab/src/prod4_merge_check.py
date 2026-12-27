"""Run ON prod4: compare results/opt3/improved_programs.json against the
local incumbent lengths (results/local_lengths.json, deployed alongside),
verify any beating candidates, write results/opt3-merge/improved_vs_local.json
with ONLY the verified beating programs, and print a compact summary.
Also prints opt1 status lines. Small stdout by design.
"""
import json, os, sys
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, os.path.join(LAB, "src"))
from verifier import verify_program, Invalid
import csv

def main():
    res = os.path.join(LAB, "results")
    # opt1 status
    for name in ("opt1.log",):
        p = os.path.join(res, name)
        print(name, "size", os.path.getsize(p) if os.path.exists(p) else "ABSENT")
    rep1 = os.path.join(res, "opt1", "optimized_report.json")
    print("opt1_report", open(rep1).read()[:300] if os.path.exists(rep1) else "ABSENT")
    with open(os.path.join(LAB, "data", "puzzles.csv")) as f:
        puzzles = {r["id"]: (json.loads(r["starting_values"]), json.loads(r["targets"]), int(r["value_limit"])) for r in csv.DictReader(f)}
    with open(os.path.join(res, "local_lengths.json")) as f:
        local_len = json.load(f)
    with open(os.path.join(res, "opt3", "improved_programs.json")) as f:
        imp = json.load(f)
    beating = {}
    for pid, prog in imp.items():
        if pid in local_len and len(prog) < local_len[pid]:
            s, t, lim = puzzles[pid]
            try:
                r = verify_program(s, t, lim, prog)
            except Invalid:
                continue
            if r["valid"]:
                beating[pid] = prog
    outdir = os.path.join(res, "opt3-merge"); os.makedirs(outdir, exist_ok=True)
    with open(os.path.join(outdir, "improved_vs_local.json"), "w") as f:
        json.dump(beating, f)
    saved = sum(local_len[p] - len(pr) for p, pr in beating.items())
    print("OPT3_BEATING", len(beating), "saved", saved)
    for pid in sorted(beating):
        print("BEAT", pid, local_len[pid], "->", len(beating[pid]))
    import subprocess
    print("MATH_MB", subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.split()[0])

if __name__ == "__main__":
    main()
