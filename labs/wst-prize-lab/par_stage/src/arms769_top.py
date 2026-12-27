"""Arms762 gate driver (main-chat arms workstream, Hugh's MORE ARMS directive
Dec 24 2026 ~8:00 AM America/Whitehorse).

Usage: arms768_top.py --arm transform --shard K --nshards 3 [--cap 30]

Fixed evaluation subset: benchmarks/gate_subset.json (20 puzzles, fixed for
all gates). Basis: CURRENT prod4 authoritative incumbent
results/submission_best.csv. Control arm replicates the par_gate control
form exactly: solver5.solve_puzzle5(s, t, lim, time_budget=cap, seed=59).

Transform arm operators (all sound; every candidate full-verified with the
lab exact verifier; strictly-shorter only):
  - canonical register reassignment (bijective renaming, starting regs fixed)
  - dependency-respecting target-order shuffles + DCE
  - dormant-slice relocation (recompute-vs-retain: a single-use chain whose
    registers are untouched between production and use is moved to its use
    point, exposing new windows; length-neutral alone, feeds re-synthesis)
  - window re-synthesis: windows of size 4..8 replaced by a BFS value-set
    synthesis of the window's live-out values from the pre-window state
    when strictly shorter (this recomputes live-outs from pre-state rather
    than retaining window internals -- the recompute trade proper)
Writes results/run767_<arm>_gate.json; the transform arm also writes ONE
diff-only import workers/import-run615.csv when it improves any puzzle.
"""
import argparse, csv, json, os, signal, sys, time
from collections import deque

LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, LAB + "/par_stage/src")
sys.path.insert(0, LAB + "/src")
from verifier import verify_program, Invalid  # noqa: E402

csv.field_size_limit(1 << 24)


def parse_list(s):
    try:
        return json.loads(s)
    except Exception:
        import ast
        return ast.literal_eval(s)


def load_puzzles():
    puz = {}
    with open(LAB + "/data/puzzles.csv", newline="") as fh:
        for row in csv.DictReader(fh):
            puz[row["id"]] = (parse_list(row["starting_values"]),
                              parse_list(row["targets"]),
                              int(row["value_limit"]))
    return puz


def load_incumbent():
    inc = {}
    with open(LAB + "/results/submission_best.csv", newline="") as fh:
        for row in csv.DictReader(fh):
            inc[row["id"]] = json.loads(row["program"])
    return inc


def ok(s, t, lim, prog):
    if prog is None:
        return False
    try:
        r = verify_program(s, t, lim, prog)
        return bool(r["valid"]) and r["steps"] == len(prog)
    except Exception:
        return False


def simulate_states(starting, prog):
    """Return list of register snapshots BEFORE each instruction, or None."""
    regs = [None] * 48
    for i, v in enumerate(starting):
        regs[i] = v
    snaps = []
    for ins in prog:
        snaps.append(list(regs))
        op, a, b, d = ins
        va, vb = regs[a], regs[b]
        if va is None or vb is None:
            return None
        if op == "+":
            r = va + vb
        elif op == "-":
            r = va - vb
        elif op == "*":
            r = va * vb
        else:
            if vb == 0 or va % vb:
                return None
            r = va // vb
        regs[d] = r
    snaps.append(list(regs))
    return snaps


def apply_op(op, x, y, lim):
    if op == "+":
        r = x + y
    elif op == "-":
        r = x - y
    elif op == "*":
        r = x * y
    else:
        if y == 0 or x % y:
            return None
        r = x // y
    if r <= 0 or r > lim:
        return None
    return r


def dce(starting, targets, prog):
    """Backward-liveness dead-instruction elimination (register-level +
    target-production aware). Sound; caller re-verifies."""
    snaps = simulate_states(starting, prog)
    if snaps is None:
        return prog
    tset = set(targets)
    n = len(prog)
    results = []
    for i, ins in enumerate(prog):
        results.append(snaps[i + 1][ins[3]])
    needed_reg = set()
    produced_targets = set()
    keep = [False] * n
    for i in range(n - 1, -1, -1):
        op, a, b, d = prog[i]
        v = results[i]
        if d in needed_reg or (v in tset and v not in produced_targets):
            keep[i] = True
            needed_reg.discard(d)
            needed_reg.add(a)
            needed_reg.add(b)
            if v in tset:
                produced_targets.add(v)
    return [prog[i] for i in range(n) if keep[i]]


def reassign(nstart, prog):
    """Canonical bijective register renaming; starting registers fixed."""
    mapping = {r: r for r in range(nstart)}
    nxt = nstart
    for ins in prog:
        for r in (ins[1], ins[2], ins[3]):
            if r not in mapping:
                mapping[r] = nxt
                nxt += 1
    return [[ins[0], mapping[ins[1]], mapping[ins[2]], mapping[ins[3]]]
            for ins in prog]


def deps_of(prog):
    """Per-instruction dependency set (indices) via last-write tracking."""
    last = {}
    deps = []
    for i, ins in enumerate(prog):
        op, a, b, d = ins
        ds = set()
        for r in (a, b):
            if r in last:
                ds.add(last[r])
                ds |= deps[last[r]]
        deps.append(ds)
        last[d] = i
    return deps


def dormant_relocate(starting, targets, prog):
    """Move dormant single-use chains to their use point (reorder only)."""
    snaps = simulate_states(starting, prog)
    if snaps is None:
        return prog
    deps = deps_of(prog)
    n = len(prog)
    # reads-after: for each instr, the set of instructions reading its register
    # before that register is rewritten
    last = {}
    readers = {}
    for i, ins in enumerate(prog):
        op, a, b, d = ins
        for r in (a, b):
            if r in last:
                readers.setdefault(last[r], []).append(i)
        last[d] = i
    prog = list(prog)
    moved = True
    rounds = 0
    while moved and rounds < 3:
        moved = False
        rounds += 1
        deps = deps_of(prog)
        last = {}
        readers = {}
        for i, ins in enumerate(prog):
            op, a, b, d = ins
            for r in (a, b):
                if r in last:
                    readers.setdefault(last[r], []).append(i)
            last[d] = i
        for i in range(n):
            rs = readers.get(i, [])
            if len(rs) != 1:
                continue
            use = rs[0]
            sl = sorted(deps[i] | {i})
            if not (2 <= len(sl) <= 5) or sl[-1] != i or use - i < len(sl) + 1:
                continue
            slice_regs = {prog[j][3] for j in sl}
            dormant = True
            for j in range(sl[0], use):
                if j in sl:
                    continue
                ins = prog[j]
                if ins[3] in slice_regs or ins[1] in slice_regs or ins[2] in slice_regs:
                    dormant = False
                    break
            if not dormant:
                continue
            block = [prog[j] for j in sl]
            rest = [prog[j] for j in range(len(prog)) if j not in set(sl)]
            # insert block just before the use instruction: position in rest
            # = number of non-slice instructions before the use point
            pos = sum(1 for j in range(use) if j not in set(sl))
            newprog = rest[:pos] + block + rest[pos:]
            if len(newprog) == len(prog) and newprog != prog:
                prog = newprog
                moved = True
                break
    return prog


def shuffles(starting, targets, prog, seed=762):
    """Dependency-respecting order variants (RAW/WAR/WAW on registers)."""
    import random
    n = len(prog)
    preds = [set() for _ in range(n)]
    last_write = {}
    last_read = {}
    for i, ins in enumerate(prog):
        op, a, b, d = ins
        for r in (a, b):
            if r in last_write:
                preds[i].add(last_write[r])
        if d in last_write:
            preds[i].add(last_write[d])
        for r in last_read.get(d, []):
            preds[i].add(r)
        last_read.setdefault(a, []).append(i)
        last_read.setdefault(b, []).append(i)
        last_write[d] = i
    outs = []
    for mode in range(3):
        rng = random.Random(seed + mode)
        succ = [[] for _ in range(n)]
        indeg = [0] * n
        for i in range(n):
            indeg[i] = len(preds[i])
            for p in preds[i]:
                succ[p].append(i)
        ready = [i for i in range(n) if indeg[i] == 0]
        order = []
        while ready:
            if mode == 0:
                k = rng.randrange(len(ready))
            elif mode == 1:
                k = 0
            else:
                k = len(ready) - 1
            i = ready.pop(k)
            order.append(i)
            for s in succ[i]:
                indeg[s] -= 1
                if indeg[s] == 0:
                    ready.append(s)
        if len(order) == n:
            outs.append([prog[i] for i in order])
    return outs


def synth_window(pre_regs, required, lim, max_steps, node_cap, deadline):
    """BFS over value sets from pre-state values; goal: all required values
    available. Returns list of (op, va, vb, result) steps or None."""
    start_vals = []
    seen = set()
    for v in pre_regs:
        if v is not None and v not in seen:
            seen.add(v)
            start_vals.append(v)
    req = set(required)
    if req <= seen:
        return []
    useful = set(req)
    for r in req:
        for v in list(seen):
            if v and r % v == 0:
                useful.add(r // v)
            if r + v <= lim:
                useful.add(r + v)
            if v < r:
                useful.add(r - v)
    start = frozenset(seen)
    q = deque()
    q.append((start, []))
    visited = {start}
    nodes = 0
    while q:
        if nodes > node_cap or time.time() > deadline:
            return None
        vals, steps = q.popleft()
        if len(steps) >= max_steps:
            continue
        vlist = sorted(vals)
        for x in vlist:
            for y in vlist:
                for op in ("+", "-", "*", "/"):
                    nodes += 1
                    r = apply_op(op, x, y, lim)
                    if r is None or r in vals or r not in useful:
                        continue
                    nsteps = steps + [(op, x, y, r)]
                    if req <= (vals | {r}):
                        return nsteps
                    nv = vals | {r}
                    if nv not in visited:
                        visited.add(nv)
                        q.append((nv, nsteps))
    return None


def allocate_steps(pre_regs, steps, required_regs, prog_len_hint):
    """Turn value steps into register instructions. required_regs: dict
    value -> register that must hold it at the end. Scratch registers:
    registers undefined in pre-state or in required_regs' register set.
    Returns instruction list or None."""
    holder = {}
    for r, v in enumerate(pre_regs):
        if v is not None and v not in holder:
            holder[v] = r
    req_regs = set(required_regs.values())
    scratch_pool = [r for r in range(48)
                    if pre_regs[r] is None or r in req_regs]
    # last production index per value; operand needs per suffix
    last_prod = {}
    for i, st in enumerate(steps):
        last_prod[st[3]] = i
    needs_after = [set() for _ in range(len(steps) + 1)]
    for i in range(len(steps) - 1, -1, -1):
        needs_after[i] = needs_after[i + 1] | {steps[i][1], steps[i][2]}
    inv_holder = {}
    for v, reg in holder.items():
        inv_holder.setdefault(reg, v)
    out = []
    used_scratch = []
    for i, (op, x, y, r) in enumerate(steps):
        if x not in holder or y not in holder:
            return None
        a, b = holder[x], holder[y]
        if r in required_regs and last_prod[r] == i:
            d = required_regs[r]
        else:
            d = None
            for cand in scratch_pool:
                if cand in used_scratch or cand in (a, b):
                    continue
                held = inv_holder.get(cand)
                if held is not None and held in needs_after[i + 1] \
                        and last_prod.get(held, -1) <= i:
                    continue  # would clobber a value still needed later
                d = cand
                break
            if d is None:
                for cand in scratch_pool:
                    if cand not in (a, b):
                        d = cand
                        break
            if d is None:
                return None
            if d not in used_scratch:
                used_scratch.append(d)
        out.append([op, a, b, d])
        old_v = inv_holder.get(d)
        if old_v is not None and holder.get(old_v) == d:
            del holder[old_v]
        holder[r] = d
        inv_holder[d] = r
    # final check: every required value sits in its required register
    for v, reg in required_regs.items():
        if holder.get(v) != reg:
            return None
    return out


def window_pass(starting, targets, lim, prog, deadline):
    """One sweep of window re-synthesis; returns (prog, n_replaced)."""
    tset = set(targets)
    snaps = simulate_states(starting, prog)
    if snaps is None:
        return prog, 0
    n = len(prog)
    replaced = 0
    i = 0
    while i < n:
        if time.time() > deadline:
            break
        done_here = False
        for w in (12, 11, 10, 9, 8, 7, 6, 5, 4):
            if i + w > n:
                continue
            win = prog[i:i + w]
            pre = snaps[i]
            post = snaps[i + w]
            written = {}
            for k, ins in enumerate(win):
                written[ins[3]] = snaps[i + k + 1][ins[3]]
            # suffix live-in registers: read after window before rewrite
            live_regs = set()
            seen_write = set()
            for j in range(i + w, n):
                op, a, b, d = prog[j]
                for r in (a, b):
                    if r not in seen_write:
                        live_regs.add(r)
                seen_write.add(d)
            required_regs = {}
            feasible = True
            for r, v in written.items():
                if r in live_regs:
                    if v in required_regs and required_regs[v] != r:
                        feasible = False
                        break
                    required_regs[v] = r
            if not feasible:
                continue
            win_targets = set()
            for k, ins in enumerate(win):
                v = snaps[i + k + 1][ins[3]]
                if v in tset:
                    win_targets.add(v)
            required_vals = set(required_regs) | win_targets
            if not required_vals or len(required_vals) > 5:
                continue
            steps = synth_window(pre, required_vals, lim, w - 1, 120000, deadline)
            if steps is None or len(steps) >= w:
                continue
            newins = allocate_steps(pre, steps, required_regs, w)
            if newins is None or len(newins) >= w:
                continue
            cand = prog[:i] + newins + prog[i + w:]
            prog = cand
            n = len(prog)
            snaps = simulate_states(starting, prog)
            if snaps is None:
                return cand, replaced + 1
            replaced += 1
            done_here = True
            break
        if not done_here:
            i += 1
    return prog, replaced


def transform(s, t, lim, inc, cap):
    deadline = time.time() + cap
    best = inc
    variants = []
    variants.append(inc)
    variants.append(reassign(len(s), inc))
    variants.append(dormant_relocate(s, t, inc))
    for sh in shuffles(s, t, inc):
        variants.append(sh)
    cands = []
    for v in variants:
        if time.time() > deadline:
            break
        c = dce(s, t, v)
        cands.append(c)
    cands.append(inc)
    for c in cands:
        if time.time() > deadline:
            break
        if len(c) < len(best) and ok(s, t, lim, c):
            best = c
    # window re-synthesis sweeps on the best-so-far
    cur = best
    for _ in range(2):
        if time.time() > deadline:
            break
        c2, nrep = window_pass(s, t, lim, cur, deadline)
        if nrep and len(c2) < len(cur) and ok(s, t, lim, c2):
            cur = c2
        else:
            break
    if len(cur) < len(best) and ok(s, t, lim, cur):
        best = cur
    return best


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--arm", required=True, choices=["transform", "control"])
    ap.add_argument("--cap", type=float, default=30)
    ap.add_argument("--shard", type=int, default=0)
    ap.add_argument("--nshards", type=int, default=1)
    ap.add_argument("--topn", type=int, default=300)
    ap.add_argument("--tag", default="run768")
    ap.add_argument("--importname", default="import-run616")
    ap.add_argument("--skip", type=int, default=0)
    ap.add_argument("--idsfile", default="")
    args = ap.parse_args()
    puz = load_puzzles()
    inc = load_incumbent()
    if args.idsfile:
        want = [l.strip() for l in open(args.idsfile) if l.strip()]
        subset = [pid for i,pid in enumerate(want) if i % args.nshards == args.shard and pid in inc]
    elif args.topn:
        ranked = sorted(inc, key=lambda pid: -len(inc[pid]))
        subset_all = ranked[args.skip:args.topn]
        subset = [pid for i,pid in enumerate(subset_all) if i % args.nshards == args.shard]
    else:
        subset = json.load(open(LAB + "/benchmarks/gate_subset.json"))["ids"]
    full_total = sum(len(p) for p in inc.values())
    per = {}
    improved = {}
    tot_basis = tot_result = 0
    t_start = time.time()
    for pid in subset:
        s, t, lim = puz[pid]
        base = inc[pid]
        base_len = len(base)
        entry = {"basis_len": base_len, "result_len": base_len,
                 "status": "ok", "seconds": 0}
        if not ok(s, t, lim, base):
            entry["status"] = "baseline_mismatch_skipped"
            per[pid] = entry
            continue

        def _alarm(sig, frm):
            raise TimeoutError("per-puzzle hard cap")
        old = signal.signal(signal.SIGALRM, _alarm)
        signal.setitimer(signal.ITIMER_REAL, args.cap + 25)
        t0 = time.time()
        prog = None
        try:
            if args.arm == "control":
                from solver5 import solve_puzzle5
                prog = solve_puzzle5(s, t, lim, time_budget=args.cap, seed=59)
            else:
                prog = transform(s, t, lim, base, args.cap)
        except Exception as e:
            entry["status"] = "arm_error:" + repr(e)[:120]
        finally:
            signal.setitimer(signal.ITIMER_REAL, 0)
            signal.signal(signal.SIGALRM, old)
        entry["seconds"] = round(time.time() - t0, 2)
        if prog is not None and ok(s, t, lim, prog) and len(prog) < base_len:
            entry["result_len"] = len(prog)
            improved[pid] = {"basis_len": base_len, "new_len": len(prog),
                             "program": prog}
        tot_basis += base_len
        tot_result += entry["result_len"]
        per[pid] = entry
        print("ROW", pid, base_len, entry["result_len"], entry["status"],
              entry["seconds"], flush=True)
    out = {"arm": args.arm, "cap_s": args.cap, "subset": subset,
           "full_basis_total": full_total, "subset_basis": tot_basis,
           "subset_result": tot_result,
           "improved_count": len(improved),
           "saved": tot_basis - tot_result,
           "extrapolation": round(tot_result / tot_basis * full_total)
           if tot_basis else None,
           "wall_s": round(time.time() - t_start, 1),
           "per_puzzle": per, "improved": improved}
    path = LAB + "/results/" + args.tag + "_" + args.arm + "_s" + str(args.shard) + ".json"
    with open(path, "w") as f:
        json.dump(out, f)
    print("GATE_DONE", args.arm, "basis", tot_basis, "result", tot_result,
          "improved", len(improved), "wall", out["wall_s"], flush=True)
    if args.arm == "transform" and improved:
        imp_path = LAB + "/workers/" + args.importname + ".csv"
        if os.path.exists(imp_path):
            imp_path = LAB + "/workers/" + args.importname + "b.csv"
        with open(imp_path, "w", newline="") as f:
            w = csv.writer(f)
            w.writerow(["id", "program"])
            for pid in sorted(improved):
                w.writerow([pid, json.dumps(improved[pid]["program"])])
        print("IMPORT_WRITTEN", imp_path, len(improved), flush=True)


if __name__ == "__main__":
    main()
