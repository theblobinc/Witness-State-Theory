"""Prod4-side: assemble the synced incumbent from results/sync68_parts/,
verify it with the lab verifier against data/puzzles.csv, install it as
the authoritative submission on prod4, write results/sync_receipt.json.
Prints one receipt line."""
import base64, csv, gzip, hashlib, json, os, sys, time
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, os.path.join(LAB, "src"))
PARTS = os.path.join(LAB, "src")
man = json.load(open(os.path.join(PARTS, "sync68_manifest.json")))
def part_text(i):
    a = os.path.join(PARTS, "sync68_part%03da.txt" % i)
    if os.path.exists(a):
        return open(a).read() + open(os.path.join(PARTS, "sync68_part%03db.txt" % i)).read()
    return open(os.path.join(PARTS, "sync68_part%03d.txt" % i)).read()
b64 = "".join(part_text(i) for i in range(man["parts"]))
raw = gzip.decompress(base64.b64decode(b64))
sha = hashlib.sha256(raw).hexdigest()
assert sha == man["raw_sha256"] and len(raw) == man["raw_bytes"], "sha mismatch"
for d in ("submissions", "workers", "benchmarks", "entry"):
    os.makedirs(os.path.join(LAB, d), exist_ok=True)
stamp = time.strftime("%Y%m%d-%H%M")
dest_main = os.path.join(LAB, "submissions", "submission_best.csv")
dest_hist = os.path.join(LAB, "submissions", "submission_%s.csv" % stamp)
dest_res = os.path.join(LAB, "results", "submission_best.csv")
for dest in (dest_main, dest_hist, dest_res):
    tmp = dest + ".tmp"
    open(tmp, "wb").write(raw)
    os.replace(tmp, dest)
from verifier import verify_submission
puzzles = {}
with open(os.path.join(LAB, "data", "puzzles.csv")) as f:
    for row in csv.DictReader(f):
        puzzles[row["id"]] = (json.loads(row["starting_values"]),
                              json.loads(row["targets"]), int(row["value_limit"]))
rows = {}
with open(dest_main) as f:
    for row in csv.DictReader(f):
        rows[row["id"]] = json.loads(row["program"])
res = verify_submission(puzzles, rows)
assert res["valid"], res.get("reason")
total = res["total_instructions"]
assert total == man["total_instructions"], (total, man["total_instructions"])
receipt = {"verified_on": "prod4", "valid_puzzles": len(rows), "total_instructions": total,
           "raw_sha256": sha, "raw_bytes": len(raw), "source": man.get("source"),
           "installed": [dest_main, dest_hist, dest_res], "stamp": stamp}
with open(os.path.join(LAB, "results", "sync_receipt.json"), "w") as f:
    json.dump(receipt, f, indent=1)
with open(os.path.join(LAB, "results", "incumbent.json"), "w") as f:
    json.dump({"total_instructions": total, "source": "prod4-sync",
               "per_puzzle": {k: len(v) for k, v in rows.items()}}, f)
print("SYNC_OK valid", len(rows), "total", total, "sha", sha[:16])
