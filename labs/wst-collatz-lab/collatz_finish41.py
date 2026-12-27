import json, hashlib, os
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
s = json.load(open(os.path.join(LAB, "data", "lean_045_summary.json")))
g = json.load(open(os.path.join(LAB, "data", "stable_045_summary.json")))
assert s.get("promoted") is True and s.get("compile_rc") == 0, s
own = g["own_trajectories"]
total_steps = own["total_steps"]; stable_steps = own["stable_steps"]; strict_steps = own["strict_steps"]
sha = s["lean_file_sha256_16"]; nbytes = s["lean_file_bytes"]; du = s["du_math"]
tail_clean = s["compile_output_tail"][-300:].replace("\n", " | ")
state_add = (
    "\n\n## Lean 045 receipt (2026-12-20, run 44, campaign sections 4/11 + 13 '040 onward')\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=0 version: %s\n"
    "- compile output tail: %s\n"
    "- Stable steps and stable runs (sections 4/11):\n"
    "  stable_step045 (K0), stable_run045 (K1: a run of\n"
    "  q_i = 0 steps leaves R unchanged), step_dichotomy045\n"
    "  (K2: every step is stable or lifts by >= M_k),\n"
    "  stable_forever045 (K3), stable_then_strict045 (K4),\n"
    "  stable_run_empty045 (K5: a stable run does not rescue\n"
    "  an interval that empties during it), ones_never_stable045\n"
    "  (K6). Formally proved.\n"
    "- Computational (data/stable_045_summary.json): step\n"
    "  dichotomy exact on %d own-trajectory prefix steps over\n"
    "  odd n in [3,999] (%d stable, %d strict); stable counts\n"
    "  for 8 periodic families at 4 repetitions; all-ones\n"
    "  q_i = 1 exactly, k=1..16. Computationally verified\n"
    "  within stated bounds.\n"
    "- Honest scope: K1-K5 are conditional on the observed\n"
    "  lift coefficients; they do NOT bound stable-run length\n"
    "  along a non-descending prefix -- that is a form of the\n"
    "  open descent problem. Section 10 tau hard direction,\n"
    "  029 inverse existence, Stage 3 uniform bound remain\n"
    "  open. Not a proof of Collatz.\n"
    "- Note: the run-44 driver (job 20261220T184715Z-35b6c213b0)\n"
    "  compiled and promoted 045 (compile_rc=0) but crashed\n"
    "  formatting this receipt (a missing strict_steps format\n"
    "  argument); this finisher appended the receipt from the\n"
    "  saved summaries without recompiling or re-promoting.\n"
    "- summary data/lean_045_summary.json; block lean/block045.txt;\n"
    "  driver at math root collatz_lean41.py; du_math: %s (limit 50 GB)\n"
    % (sha, nbytes, s["lean_version"][:120], tail_clean, total_steps, stable_steps, strict_steps, du)
)
st_path = os.path.join(LAB, "STATE.md")
st = open(st_path).read()
assert "Lean 045 receipt" not in st, "receipt already present"
with open(st_path, "a") as f:
    f.write(state_add)
doc = os.path.join(LAB, "docs", "MINIMUM_REALIZERS.md")
doc_txt = open(doc).read()
assert "Lean 045" not in doc_txt, "doc already has 045"
with open(doc, "a") as f:
    f.write(
        "\n\n## Update (2026-12-20, run 44): Lean 045, stable steps and runs\n"
        "The complement of Lean 044's growth: steps with\n"
        "lift coefficient q_i = 0. A stable step leaves R\n"
        "unchanged (K0), as does a stable run of any length\n"
        "(K1); every step is either stable or lifts by at\n"
        "least the current modulus (K2, no partial lifts);\n"
        "stability forever makes R constant (K3); a stable\n"
        "run followed by a strict step still gains the full\n"
        "modulus (K4); a stable run does not rescue an\n"
        "interval that empties during it (K5); the all-ones\n"
        "family has no stable step (K6, computationally\n"
        "q_i = 1 exactly). Bounding stable-run length along\n"
        "non-descending prefixes remains open -- it is a\n"
        "form of the descent problem.\n"
    )
src = open(os.path.join(LAB, "lean", "CollatzWitness.lean")).read()
print(json.dumps({"state_045": "Lean 045 receipt" in open(st_path).read(),
                  "doc_045": "Lean 045" in open(doc).read(),
                  "file_sha16": hashlib.sha256(src.encode()).hexdigest()[:16],
                  "steps": total_steps, "stable": stable_steps, "strict": strict_steps, "du": du}))
