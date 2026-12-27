import json, csv, hashlib, os, sys, glob
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, LAB + "/src")
from verifier import verify_program, Invalid
SRC_CSV = sys.argv[1] if len(sys.argv) > 1 else ""

def load_csv(path):
    d = {}
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            d[row["id"]] = json.loads(row["program"])
    return d

inc = load_csv(LAB + "/results/submission_best.csv")
print("INCUMBENT", len(inc), "total", sum(len(p) for p in inc.values()), flush=True)

cand = {}
with open(SRC_CSV, newline="") as f:
    rd = csv.DictReader(f)
    print("CAND_FIELDS", rd.fieldnames, flush=True)
    for row in rd:
        cand[row["id"]] = json.loads(row["program"])
print("CAND_ROWS", len(cand), "cand_total", sum(len(p) for p in cand.values()), flush=True)

puzzles = {}
pj = LAB + "/par_stage/work/puzzles.json"
if os.path.exists(pj):
    raw = json.load(open(pj))
    if isinstance(raw, dict):
        for k, v in raw.items():
            if isinstance(v, dict) and "targets" in v:
                puzzles[k] = v
    elif isinstance(raw, list):
        for v in raw:
            puzzles[v["id"]] = v
if not puzzles:
    for c in glob.glob(LAB + "/**/puzzles.csv", recursive=True):
        with open(c, newline="") as f:
            for row in csv.DictReader(f):
                puzzles[row["id"]] = {"starting_values": json.loads(row["starting_values"]),
                                      "targets": json.loads(row["targets"]),
                                      "value_limit": int(row["value_limit"])}
        if puzzles:
            print("PUZZLES_FROM", c, flush=True)
            break
print("PUZZLES", len(puzzles), flush=True)

rows, failures, skipped = [], [], []
saved = 0
for pid, prog in sorted(cand.items()):
    cur = inc.get(pid)
    if cur is None:
        failures.append({"id": pid, "reason": "id not in incumbent"})
        continue
    if not len(prog) < len(cur):
        skipped.append({"id": pid, "cur_len": len(cur), "new_len": len(prog)})
        continue
    pz = puzzles.get(pid)
    if pz is None:
        failures.append({"id": pid, "reason": "puzzle spec missing"})
        continue
    try:
        r = verify_program(pz["starting_values"], pz["targets"], int(pz["value_limit"]), prog)
        if not r["valid"]:
            failures.append({"id": pid, "reason": "missing targets " + str(r["missing"][:5])})
            continue
    except Invalid as ex:
        failures.append({"id": pid, "reason": str(ex)})
        continue
    except Exception as ex:
        failures.append({"id": pid, "reason": "ERR " + repr(ex)[:120]})
        continue
    rows.append((pid, prog))
    saved += len(cur) - len(prog)

target = LAB + "/workers/import-run613.csv"
rec = {"file": "workers/import-run613.csv", "source_csv": SRC_CSV,
       "cand_rows": len(cand), "rows": len(rows), "saved_vs_current_incumbent": saved,
       "skipped_not_shorter_vs_current": skipped, "failures": failures}
if rows:
    assert not os.path.exists(target), "import-run613 already exists"
    with open(target, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["id", "program"])
        for pid, prog in rows:
            w.writerow([pid, json.dumps(prog, separators=(",", ":"))])
    rec["sha256"] = hashlib.sha256(open(target, "rb").read()).hexdigest()
    rec["instructions"] = sum(len(p) for _, p in rows)
json.dump(rec, open(LAB + "/results/run756_wcasjoint.json", "w"), indent=1)
print("JOINT", json.dumps({k: rec[k] for k in ("rows", "saved_vs_current_incumbent", "sha256") if k in rec}), flush=True)
print("FAILN", len(failures), "SKIPN", len(skipped), flush=True)
print("DONE756_JOINT", flush=True)
