"""Build workers/import-run609.csv = rows where candidate_gen58 differs from
results/basis_gen58.csv (the basis prod4 already holds). Diff-only per Hugh's
Dec 22 amendment. Collector merges per-puzzle, strictly-shorter only."""
import csv, json, hashlib
basis = {}
with open("results/basis_gen58.csv") as f:
    for row in csv.DictReader(f):
        basis[row["id"]] = row["program"]
rows = []
with open("results/candidate_gen58.csv") as f:
    for row in csv.DictReader(f):
        if basis.get(row["id"]) != row["program"]:
            rows.append((row["id"], row["program"]))
with open("workers/import-run609.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["id", "program"])
    w.writerows(rows)
tot = sum(len(json.loads(p)) for _, p in rows)
sha = hashlib.sha256(open("workers/import-run609.csv", "rb").read()).hexdigest()
rec = {"file": "workers/import-run609.csv", "rows": len(rows), "cand_instr_in_rows": tot, "sha256": sha}
json.dump(rec, open("results/run727_import609_receipt.json", "w"))
print("IMPORT609", rec)
