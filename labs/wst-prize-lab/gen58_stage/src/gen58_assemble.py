"""Assemble candidate_gen58.csv from the 4 completed gen58_full shards and
independently verify all 1,000 programs on prod4. No import, no submission."""
import json, csv, sys, hashlib
sys.path.insert(0, "gen58_stage/src")
from verifier import verify_program, Invalid

puz = json.load(open("gen58_full/puzzles.json"))
basis = json.load(open("gen58_full/basis.json"))
merged = {}
for i in range(4):
    d = json.load(open(f"results/gen58_full_s{i}.json"))
    for pid, e in d["results"].items():
        assert pid not in merged, pid
        merged[pid] = e
assert len(merged) == 1000, len(merged)
rows = []
total = 0
bad = []
improved = 0
for pid in sorted(merged):
    e = merged[pid]
    prog = e.get("program") or basis[pid]
    if e.get("program"):
        improved += 1
    if len(prog) != e["result_len"]:
        bad.append([pid, "len_mismatch"])
        continue
    s, t, lim = puz[pid]
    try:
        r = verify_program(s, t, lim, prog)
        ok = bool(r["valid"]) and r["steps"] == len(prog)
    except Invalid:
        ok = False
    if not ok:
        bad.append([pid, "verify_fail"])
        continue
    total += len(prog)
    rows.append((pid, json.dumps(prog, separators=(",", ":"))))
assert len(rows) + len(bad) == 1000
with open("results/candidate_gen58.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["id", "program"])
    w.writerows(rows)
sha = hashlib.sha256(open("results/candidate_gen58.csv", "rb").read()).hexdigest()
rec = {"total": total, "valid": len(rows), "bad": bad[:10], "nbad": len(bad),
       "improved": improved, "sha256": sha, "basis_total": 258789}
json.dump(rec, open("results/run727_assemble_receipt.json", "w"))
print("ASSEMBLE", rec)
print("GEN58_ASSEMBLE_DONE")
