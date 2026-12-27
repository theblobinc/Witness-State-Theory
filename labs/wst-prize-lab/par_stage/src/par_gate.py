"""Parallel-lines gate/full driver.

Usage: par_gate.py --arm NAME --workdir DIR --out results/xxx.json
       --summary results/xxx_summary.json [--pids a,b,c | --pidfile F]
       [--cap 30] [--topn 300]

Workdir holds puzzles.json {pid:[start,targets,limit]}, basis.json
{pid: program} (the 230,972 candidate), labels.json, valfreq.json.
Every returned program is checked with the lab exact verifier; only
strictly-shorter verified programs are recorded (with the program).
Control arm 'control' runs solver5 with the same per-puzzle budget.
"""
import argparse
import json
import signal
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from verifier import verify_program, Invalid  # noqa: E402
import par_solvers  # noqa: E402


def ok(s, t, lim, prog):
    if prog is None:
        return False
    try:
        r = verify_program(s, t, lim, prog)
        return bool(r["valid"]) and r["steps"] == len(prog)
    except Invalid:
        return False
    except Exception:
        return False


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--arm", required=True)
    ap.add_argument("--workdir", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--summary", required=True)
    ap.add_argument("--pids", default="")
    ap.add_argument("--pidfile", default="")
    ap.add_argument("--cap", type=float, default=30)
    ap.add_argument("--ml-endpoint", default="")
    ap.add_argument("--ml-model", default="llama3.1")
    args = ap.parse_args()

    wd = Path(args.workdir)
    puz = json.loads((wd / "puzzles.json").read_text())
    basis = json.loads((wd / "basis.json").read_text())
    labels = {}
    if (wd / "labels.json").exists():
        labels = json.loads((wd / "labels.json").read_text())
    valfreq = []
    if (wd / "valfreq.json").exists():
        valfreq = json.loads((wd / "valfreq.json").read_text())

    if args.pidfile:
        pids = [x.strip() for x in Path(args.pidfile).read_text().split() if x.strip()]
    elif args.pids:
        pids = [p for p in args.pids.split(",") if p]
    else:
        pids = sorted(puz)

    ctx_base = {"labels": labels, "valfreq": valfreq,
                "ml_endpoint": args.ml_endpoint or None,
                "ml_model": args.ml_model}
    results = {}
    tot_base = tot_res = 0
    improved = 0
    t_start = time.time()
    for pid in pids:
        s, t, lim = puz[pid]
        inc = basis[pid]
        base_len = len(inc)
        entry = {"basis_len": base_len, "result_len": base_len,
                 "status": "ok", "seconds": 0}
        if not ok(s, t, lim, inc):
            entry["status"] = "baseline_mismatch_skipped"
            results[pid] = entry
            continue
        ctx = dict(ctx_base)
        ctx["pid"] = pid
        t0 = time.time()
        prog = None
        # run746 fix: hard per-puzzle wall cap enforced by the harness
        # itself (gen21/tracka ignored cap_s and hung to the 600 s job
        # timeout in run 744). SIGALRM at cap*2+10 s -> arm_error:Timeout.
        def _alarm(sig, frm):
            raise TimeoutError("per-puzzle hard cap")
        old_handler = signal.signal(signal.SIGALRM, _alarm)
        signal.setitimer(signal.ITIMER_REAL, args.cap * 2 + 10)
        try:
            if args.arm == "control":
                from solver5 import solve_puzzle5
                prog = solve_puzzle5(s, t, lim, time_budget=args.cap, seed=59)
            else:
                fn = par_solvers.ARMS[args.arm]
                prog = fn(s, t, lim, inc, args.cap, ctx)
        except Exception as e:
            entry["status"] = "arm_error:" + repr(e)[:100]
        finally:
            signal.setitimer(signal.ITIMER_REAL, 0)
            signal.signal(signal.SIGALRM, old_handler)
        entry["seconds"] = round(time.time() - t0, 2)
        if "ml_status" in ctx:
            entry["ml_status"] = ctx["ml_status"]
        if prog is not None and len(prog) < base_len and ok(s, t, lim, prog):
            entry["result_len"] = len(prog)
            entry["program"] = prog
            improved += 1
        tot_base += base_len
        tot_res += entry["result_len"]
        results[pid] = entry
        print(f"{pid}: {base_len} -> {entry['result_len']} ({entry['status']})", flush=True)
    out = {"arm": args.arm, "cap": args.cap, "n": len(pids),
           "basis_total": tot_base, "result_total": tot_res,
           "improved": improved, "wall_s": round(time.time() - t_start, 1),
           "results": results}
    Path(args.out).parent.mkdir(parents=True, exist_ok=True)
    Path(args.out).write_text(json.dumps(out))
    summ = {"arm": args.arm, "n": len(pids), "basis": tot_base,
            "result": tot_res, "improved": improved,
            "wall_s": out["wall_s"]}
    Path(args.summary).write_text(json.dumps(summ))
    print("GATE_DONE", json.dumps(summ), flush=True)


if __name__ == "__main__":
    main()
