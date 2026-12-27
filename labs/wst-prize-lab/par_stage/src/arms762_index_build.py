"""Arms762 arm 2: first-party construction indexing build.

Builds construction documents for the lab's verified winning programs and
subgraph library under LAB/constructions/ (inside the standing corpus
ingest path for lab trees), so retrieval returns Prize CONSTRUCTIONS with
witness features -- not bare instruction text. Baseline gap (A762 probes):
ingest_cycle.py renders winning programs as 45-instruction text chunks
with a thin header (pid/length/op counts/max register; no targets, no
intermediate values), and construction queries rank books hits above them.

Documents:
  prize_construction_<pid>.md  for the top-300 cost concentration + the
    fixed gate subset: full witness features (starting values, ALL target
    values, verified length, op histogram, max register, distinct
    intermediate count, top intermediate values by in-program reuse) and
    the program in headed 45-instruction chunks.
  prize_value_index_<n>.md     intermediate value -> verified programs
    producing it (top values by program count).
  prize_subgraph_library.md    the run-749 subgraph library summarized
    (window signatures by frequency with example locations).
  README.md                    provenance + query guidance.
Receipt: results/run762_index_build.json
"""
import csv, json, os, time
from collections import Counter, defaultdict

LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
OUT = LAB + "/constructions"
csv.field_size_limit(1 << 24)


def parse_list(s):
    try:
        return json.loads(s)
    except Exception:
        import ast
        return ast.literal_eval(s)


def main():
    t0 = time.time()
    os.makedirs(OUT, exist_ok=True)
    puz = {}
    with open(LAB + "/data/puzzles.csv", newline="") as fh:
        for row in csv.DictReader(fh):
            puz[row["id"]] = (parse_list(row["starting_values"]),
                              parse_list(row["targets"]),
                              int(row["value_limit"]))
    inc = {}
    with open(LAB + "/results/submission_best.csv", newline="") as fh:
        for row in csv.DictReader(fh):
            inc[row["id"]] = json.loads(row["program"])
    basis_total = sum(len(p) for p in inc.values())
    basis_stamp = int(os.path.getmtime(LAB + "/results/submission_best.csv"))

    # one simulation pass over all winning programs
    value_programs = defaultdict(list)   # value -> [pid, ...] (cap stored)
    value_count = Counter()              # value -> #programs producing it
    per_prog = {}
    for pid, prog in inc.items():
        starting = puz[pid][0]
        regs = [None] * 48
        for i, v in enumerate(starting):
            regs[i] = v
        produced = Counter()
        okflag = True
        for ins in prog:
            op, a, b, d = ins
            va, vb = regs[a], regs[b]
            if va is None or vb is None:
                okflag = False
                break
            if op == "+":
                r = va + vb
            elif op == "-":
                r = va - vb
            elif op == "*":
                r = va * vb
            else:
                if vb == 0 or va % vb:
                    okflag = False
                    break
                r = va // vb
            regs[d] = r
            produced[r] += 1
        if not okflag:
            continue
        per_prog[pid] = produced
        for v in produced:
            value_count[v] += 1
            if len(value_programs[v]) < 8:
                value_programs[v].append(pid)

    by_cost = sorted(inc, key=lambda p: -len(inc[p]))
    subset = json.load(open(LAB + "/benchmarks/gate_subset.json"))["ids"]
    doc_pids = list(dict.fromkeys(by_cost[:300] + subset))

    files = []
    for pid in doc_pids:
        prog = inc[pid]
        starting, targets, lim = puz[pid]
        L = len(prog)
        ops = Counter(ins[0] for ins in prog)
        regs = set()
        for ins in prog:
            regs.update(x for x in ins[1:] if isinstance(x, int))
        produced = per_prog.get(pid, Counter())
        top_inter = [v for v, c in produced.most_common(15)
                     if v not in set(targets)]
        op_str = " ".join(f"{k}{ops[k]}" for k in ("+", "-", "*", "/")
                          if ops.get(k))
        lines = [
            f"# Prize construction {pid}",
            f"Verified winning program construction for elf calculator "
            f"puzzle {pid}: verified shortest known program, length {L} "
            f"instructions, operations {op_str}, max register "
            f"{max(regs) if regs else 0}, value limit {lim}.",
            f"Starting values: {starting}.",
            f"Targets ({len(targets)}): {targets}.",
            f"Distinct intermediate values produced: {len(produced)}. "
            f"Most reused intermediate values: {top_inter}.",
            f"Construction for puzzle {pid} (program in 45-instruction "
            f"chunks):",
        ]
        for s in range(0, L, 45):
            part = prog[s:s + 45]
            body = " ".join(f"[{i[0]},{i[1]},{i[2]},{i[3]}]" for i in part)
            lines.append(
                f"puzzle {pid} instructions {s}-{s + len(part) - 1} of "
                f"{L}: {body}")
        path = os.path.join(OUT, f"prize_construction_{pid}.md")
        with open(path, "w") as f:
            f.write("\n".join(lines) + "\n")
        files.append((path, os.path.getsize(path)))

    # intermediate value index (top 400 values by program count)
    top_values = [v for v, c in value_count.most_common(400)]
    for chunk_i in range(0, len(top_values), 100):
        chunk = top_values[chunk_i:chunk_i + 100]
        lines = [
            "# Prize intermediate value index",
            "Intermediate values produced by verified winning elf "
            "calculator programs, with the puzzles whose verified "
            "constructions produce each value. Use: retrieve a verified "
            "construction that already produces a needed intermediate "
            "value before spending search budget.",
        ]
        for v in chunk:
            lines.append(
                f"intermediate value {v}: produced by "
                f"{value_count[v]} verified winning programs; example "
                f"puzzles: {', '.join(value_programs[v])}.")
        path = os.path.join(
            OUT, f"prize_value_index_{chunk_i // 100 + 1}.md")
        with open(path, "w") as f:
            f.write("\n".join(lines) + "\n")
        files.append((path, os.path.getsize(path)))

    # subgraph library summary
    sub_stats = {}
    sub_lines = [
        "# Prize subgraph library",
        "Verified subgraph library extracted from all 1,000 winning elf "
        "calculator programs (run 749): contiguous instruction windows "
        "keyed by operation-sequence signature. Full machine-readable "
        "library: results/run749_subgraph_lib.json in the wst-prize-lab "
        "tree.",
    ]
    try:
        raw = open(LAB + "/results/run749_subgraph_summary.txt").read()
        sub_lines.append("Library summary (run 749):")
        sub_lines.append(raw.strip()[:3000])
        sub_stats["summary_included"] = True
    except Exception as e:
        sub_stats["summary_error"] = repr(e)[:120]
    try:
        lib = json.load(open(LAB + "/results/run749_subgraph_lib.json"))
        sub_stats["lib_type"] = type(lib).__name__
        if isinstance(lib, dict):
            sub_stats["lib_keys"] = len(lib)
            items = []
            for k, v in lib.items():
                if isinstance(v, dict):
                    items.append((v.get("count", 0), k, v))
                elif isinstance(v, (int, float)):
                    items.append((v, k, {}))
            items.sort(key=lambda x: -x[0])
            sub_stats["top_sigs"] = len(items)
            sub_lines.append("Top window signatures by frequency:")
            for cnt, sig, meta in items[:100]:
                ex = meta.get("ex") or meta.get("example") or ""
                sub_lines.append(
                    f"window signature {sig}: {cnt} occurrences. "
                    f"example: {ex}.")
    except Exception as e:
        sub_stats["lib_error"] = repr(e)[:120]
    path = os.path.join(OUT, "prize_subgraph_library.md")
    with open(path, "w") as f:
        f.write("\n".join(sub_lines) + "\n")
    files.append((path, os.path.getsize(path)))

    readme = os.path.join(OUT, "README.md")
    with open(readme, "w") as f:
        f.write(
            "# Prize Lab construction corpus (first-party, verified)\n\n"
            f"Built by arms762_index_build.py from the authoritative "
            f"prod4 store results/submission_best.csv (total "
            f"{basis_total} instructions over 1,000 puzzles, file stamp "
            f"{basis_stamp}). Every program here is a verified winning "
            f"program (exact verifier). Documents carry witness "
            f"features -- targets, starting values, cost, op histogram, "
            f"intermediate values -- so retrieval returns constructions, "
            f"not bare text. Query with query_index.py in "
            f"/datastore2/xavi-wg/math/corpus-index (e.g. a puzzle id, a "
            f"target value, or 'intermediate value').\n")
    files.append((readme, os.path.getsize(readme)))

    receipt = {"docs": len(files), "files": files,
               "doc_puzzles": len(doc_pids),
               "top300_plus_subset": True,
               "value_index_values": len(top_values),
               "distinct_values_total": len(value_count),
               "subgraph": sub_stats, "basis_total": basis_total,
               "basis_stamp": basis_stamp,
               "wall_s": round(time.time() - t0, 1)}
    with open(LAB + "/results/run762_index_build.json", "w") as f:
        json.dump(receipt, f)
    print("INDEX_BUILD_DONE docs", len(files), "puzzles", len(doc_pids),
          "values", len(top_values), "wall", receipt["wall_s"], flush=True)


if __name__ == "__main__":
    main()
