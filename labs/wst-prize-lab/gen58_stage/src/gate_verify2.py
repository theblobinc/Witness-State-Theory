"""Independent prod4-side re-verification of Gen 58 gate result JSONs.
Uses the lab verifier's verify_program(starting, targets, limit, program).
Gate puzzles.json format: {pid: [starting, targets, limit]}."""
import json, sys, hashlib
sys.path.insert(0, "gen58_stage/src")
from verifier import verify_program, Invalid

puz = json.load(open("gen58_stage/puzzles.json"))
gb = gr = 0
all_ok = True
checked = 0
for tag in ("gen58_a", "gen58_b", "passr_a", "passr_b"):
    path = f"results/gen58_gate_{tag}.json"
    try:
        raw = open(path, "rb").read()
    except FileNotFoundError:
        print(tag, "MISSING"); continue
    d = json.loads(raw)
    tb = sum(e["basis_len"] for e in d["results"].values())
    tr = sum(e["result_len"] for e in d["results"].values())
    print(tag, "sha256", hashlib.sha256(raw).hexdigest(), "basis", tb, "result", tr)
    for pid, e in sorted(d["results"].items()):
        if e.get("program"):
            s, t, lim = puz[pid]
            try:
                r = verify_program(s, t, lim, e["program"])
                ok = bool(r["valid"]) and r["steps"] == e["result_len"] == len(e["program"])
            except Invalid:
                ok = False
            all_ok = all_ok and ok
            checked += 1
            print(" ", pid, e["basis_len"], "->", e["result_len"], "verify_ok", ok)
        else:
            print(" ", pid, e["basis_len"], "->", e["result_len"], "no_program")
    if tag.startswith("gen58"):
        gb += tb; gr += tr
print("GEN58_TOTALS", gb, "->", gr)
print("PROGRAMS_CHECKED", checked)
print("ALL_PROGRAMS_VERIFY", all_ok)
print("GATE_VERIFY2_DONE")
