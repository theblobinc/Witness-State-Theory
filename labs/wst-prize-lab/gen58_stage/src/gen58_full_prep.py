"""Build gen58_full/ stage on prod4: full puzzles.json + basis.json
from data/puzzles.csv and results/basis_gen58.csv. Receipt to
results/gen58_full_prep_receipt.json."""
import csv, json, sys
sys.path.insert(0, "gen58_stage/src")
from verifier import verify_program, Invalid

puz = {}
with open("data/puzzles.csv") as f:
    for row in csv.DictReader(f):
        puz[row["id"]] = [json.loads(row["starting_values"]),
                          json.loads(row["targets"]),
                          int(row["value_limit"])]
basis = {}
total = 0
with open("results/basis_gen58.csv") as f:
    for row in csv.DictReader(f):
        prog = json.loads(row["program"])
        basis[row["id"]] = prog
        total += len(prog)
assert set(puz) == set(basis), (len(puz), len(basis))
bad = 0
for pid, prog in basis.items():
    s, t, lim = puz[pid]
    try:
        r = verify_program(s, t, lim, prog)
        if not r["valid"] or r["steps"] != len(prog):
            bad += 1
    except Invalid:
        bad += 1
import os
os.makedirs("gen58_full", exist_ok=True)
json.dump(puz, open("gen58_full/puzzles.json", "w"))
json.dump(basis, open("gen58_full/basis.json", "w"))
rec = {"puzzles": len(puz), "basis_total": total, "verify_bad": bad}
json.dump(rec, open("results/gen58_full_prep_receipt.json", "w"))
print("PREP", rec)
print("GEN58_FULL_PREP_DONE")
