"""Arms762 arm 2 verification: run one ingest cycle (lock-safe: the
standing loop's .cycle.lock makes a concurrent manual run a no-op), then
run real query_index.py queries and record whether Prize constructions
come back. Receipt: results/run762_index_verify.json
"""
import glob, json, os, subprocess, time

LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
CI = "/datastore2/xavi-wg/math/corpus-index"


def run_query(q, k=5):
    try:
        out = subprocess.run(
            ["python3", "query_index.py", "--k", str(k), "--json", q],
            cwd=CI, capture_output=True, text=True, timeout=150)
        txt = out.stdout.strip()
        try:
            data = json.loads(txt)
            hits = data if isinstance(data, list) else data.get("hits", data)
            slim = []
            if isinstance(hits, list):
                for h in hits[:k]:
                    if isinstance(h, dict):
                        slim.append({kk: h.get(kk) for kk in
                                     ("corpus", "kind", "score", "title",
                                      "source_path") if kk in h})
                    else:
                        slim.append(str(h)[:120])
            return {"query": q, "hits": slim, "raw_head": txt[:300]}
        except Exception:
            return {"query": q, "hits": [], "raw_head": txt[:600],
                    "stderr": out.stderr[-200:]}
    except Exception as e:
        return {"query": q, "error": repr(e)[:200]}


def main():
    t0 = time.time()
    reps_before = set(glob.glob(CI + "/reports/cycle-*.json"))
    ingest = {"ran": False}
    try:
        out = subprocess.run(["python3", "ingest_cycle.py"], cwd=CI,
                             capture_output=True, text=True, timeout=1100)
        ingest = {"ran": True, "rc": out.returncode,
                  "tail": (out.stdout + out.stderr)[-800:]}
    except subprocess.TimeoutExpired:
        ingest = {"ran": True, "timeout": 1100}
    except Exception as e:
        ingest = {"ran": False, "error": repr(e)[:200]}
    reps_after = set(glob.glob(CI + "/reports/cycle-*.json"))
    new_reps = sorted(reps_after - reps_before)
    cycle_info = {}
    if new_reps:
        try:
            d = json.load(open(new_reps[-1]))
            cycle_info = {k: d.get(k) for k in
                          ("cycle", "elapsed_s", "new_chunks", "chunks",
                           "embedded", "neural_embedded", "skipped")
                          if k in d}
            cycle_info["keys"] = sorted(d.keys())[:30]
            cycle_info["file"] = os.path.basename(new_reps[-1])
        except Exception as e:
            cycle_info = {"error": repr(e)[:150]}

    # a large target of the most expensive puzzle, for a value query
    import csv
    csv.field_size_limit(1 << 24)
    puz = {}
    with open(LAB + "/data/puzzles.csv", newline="") as fh:
        for row in csv.DictReader(fh):
            puz[row["id"]] = json.loads(row["targets"])
    big_target = max(puz["scored_0774"])
    queries = [
        "prize winning program construction puzzle scored_0774",
        "elf calculator construction scored_0774 targets verified "
        "program length instructions",
        f"construction producing value {big_target}",
        "intermediate value produced by verified winning programs",
    ]
    results = [run_query(q) for q in queries]
    receipt = {"ingest": ingest, "cycle": cycle_info,
               "queries": results,
               "wall_s": round(time.time() - t0, 1)}
    with open(LAB + "/results/run762_index_verify.json", "w") as f:
        json.dump(receipt, f, indent=1)
    print("INGEST", json.dumps(ingest)[:300], flush=True)
    print("CYCLE", json.dumps(cycle_info)[:400], flush=True)
    for r in results:
        tops = [(h.get("corpus"), h.get("kind"),
                 round(h["score"], 3) if isinstance(h.get("score"),
                 (int, float)) else h.get("score")) for h in r["hits"][:3]
                if isinstance(h, dict)]
        print("QUERY", r["query"][:60], "->", tops, flush=True)
    print("INDEX_VERIFY_DONE wall", receipt["wall_s"], flush=True)


if __name__ == "__main__":
    main()
