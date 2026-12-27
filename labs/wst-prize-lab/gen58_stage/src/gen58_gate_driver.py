"""Gen 58 gate driver: one arm (gen58 | passr) over a puzzle shard.

Reads from --workdir: puzzles.json {pid: [starting, targets, limit]},
basis.json {pid: program}. Writes --out JSON with per-puzzle results
(improved program included only when strictly shorter and verified).
Every accepted program is checked with the lab exact verifier.
Budget: --cap is the per-puzzle wall-clock budget offered to the arm;
pass R's fixpoint terminates well inside it by design (seconds are
recorded for both arms).
"""
import argparse
import json
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import wst_recursion_v1 as W  # noqa: E402
from verifier import verify_program, Invalid  # noqa: E402
import gen58_liveness as G  # noqa: E402


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--arm", choices=["gen58", "passr"], required=True)
    ap.add_argument("--puzzles", required=True)
    ap.add_argument("--workdir", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--cap", type=float, default=150)
    args = ap.parse_args()

    wd = Path(args.workdir)
    puz = json.loads((wd / "puzzles.json").read_text())
    basis = json.loads((wd / "basis.json").read_text())
    pids = [p for p in args.puzzles.split(",") if p]
    results = {}
    for pid in pids:
        s, t, lim = puz[pid]
        prog = basis[pid]
        entry = {"basis_len": len(prog), "result_len": len(prog),
                 "status": "ok", "seconds": 0}
        try:
            r0 = verify_program(s, t, lim, prog)
            base_ok = r0["valid"] and r0["steps"] == len(prog)
        except Invalid:
            base_ok = False
        if not base_ok:
            entry["status"] = "baseline_mismatch_skipped"
            results[pid] = entry
            print(f"{pid}: BASELINE MISMATCH", flush=True)
            continue
        t0 = time.time()
        newprog, info = None, {}
        try:
            if args.arm == "gen58":
                newprog, info = G.gen58_puzzle(s, t, lim, prog, cap_s=args.cap)
            else:
                out, stats = W.live_rederive(s, t, lim, prog)
                info = {"R": stats.get("R", 0)}
                if out is not None:
                    try:
                        r = verify_program(s, t, lim, out)
                        if r["valid"] and len(out) < len(prog):
                            newprog = out
                    except Invalid:
                        pass
        except Exception as e:
            entry["status"] = f"error: {type(e).__name__}: {e}"
        entry["seconds"] = round(time.time() - t0, 2)
        entry["info"] = info
        if newprog is not None:
            entry["result_len"] = len(newprog)
            entry["program"] = newprog
        results[pid] = entry
        print(f"{pid}: {entry['basis_len']} -> {entry['result_len']} "
              f"({entry['seconds']}s, {info})", flush=True)
    Path(args.out).write_text(json.dumps(
        {"arm": args.arm, "cap": args.cap, "results": results}))
    tot_b = sum(e["basis_len"] for e in results.values())
    tot_r = sum(e["result_len"] for e in results.values())
    print(f"SHARD_DONE arm={args.arm} basis={tot_b} result={tot_r}", flush=True)


if __name__ == "__main__":
    main()
