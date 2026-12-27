import json, hashlib, os, sys, subprocess
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
sys.path.insert(0, LAB + "/src")
from collatz_witness import step
summary = {"stage": "descent_003_cycle_enum_wide", "date": "2026-12-20"}
cycles = []
checked = 0; denom_pos = 0; int_candidates = 0
# DFS over witness lists, lengths 1..8, a_i in 1..8.
# Prefix state: A_j (cum witness), S_j = sum_{t<j} 3^(j-1-t) 2^(A_t); extend: S -> 3*S + 2^A.
for k in range(1, 9):
    pow3k = 3 ** k
    # stack entries: (depth, A, S, L tuple)
    stack = [(0, 0, 0, ())]
    while stack:
        j, A, S, L = stack.pop()
        if j == k:
            checked += 1
            d = (1 << A) - pow3k
            if d <= 0: continue
            denom_pos += 1
            if S % d != 0: continue
            n = S // d
            if n <= 0 or n % 2 == 0: continue
            int_candidates += 1
            cur = n; ok = True
            for a in L:
                cur, aa = step(cur)
                if aa != a: ok = False; break
            if ok and cur == n:
                cycles.append({"L": list(L), "n": n})
            continue
        # prune: even with a=8 for all remaining steps, 2^A_final <= 3^k -> no positive denom
        rem = k - j
        if (1 << (A + 8 * rem)) <= pow3k: continue
        pow2A = 1 << A
        for a in range(8, 0, -1):
            stack.append((j + 1, A + a, 3 * S + pow2A if j > 0 else pow2A, L + (a,)))
        # note j==0: S_1 = 2^(A_0) = 1 = pow2A with A=0, formula 3*0+1 also works; keep uniform below
summary["cycle_enum"] = {"checked": checked, "denom_positive": denom_pos,
                         "integer_odd_candidates": int_candidates, "cycles_found": cycles}
nontriv = [c for c in cycles if not (c["n"] == 1 and all(a == 2 for a in c["L"]))]
summary["cycle_enum"]["nontrivial_cycles"] = nontriv
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
ok = (len(nontriv) == 0 and checked == 19173960)
summary["verdict"] = "PASS" if ok else "FAIL"
json.dump(summary, open(LAB + "/data/descent_003_summary.json", "w"), indent=1)
if ok:
    with open(LAB + "/STATE.md", "a") as f:
        f.write("\n\n## Descent 003 receipt (2026-12-20, run 24, Stage 3)\n"
          "- Wider cycle enumeration (DFS with threshold pruning): all witness lists length 1..8, a_i in 1..8 (%d checked, %d with 2^A>3^k, %d integer odd candidates): the ONLY cycles are n=1 with all-2s lists (trivial cycle + repetitions, %d found). Nontrivial cycles in range: 0. Computational evidence over the stated range, not a proof.\n"
          "- Extends descent_002 (length 1..6, a_i 1..6). Summary data/descent_003_summary.json; driver at math root collatz_descent25.py; du_math: %s (limit 50 GB).\n"
          "- OPEN: Stage 3 uniform bound on non-descending run length for fixed n0 remains unproved.\n"
          % (checked, denom_pos, int_candidates, len(cycles), du))
print(json.dumps({"verdict": summary["verdict"], "checked": checked, "denom_pos": denom_pos,
                  "cands": int_candidates, "cycles": len(cycles), "nontriv": len(nontriv), "du": du}))
