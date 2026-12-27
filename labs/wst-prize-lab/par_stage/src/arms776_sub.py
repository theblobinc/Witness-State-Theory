"""Run 776 arm-1 NEW operator: multi-instruction subgraph substitution.

Design difference (recorded in solver-lineage.md BEFORE gating):
- vs window re-synthesis (arms762/769, saturated run 775): that operator
  SEARCHES (BFS value-set) for a shorter build of a window's live-outs from
  the pre-window state. This operator RETRIEVES: it looks up the window's
  exact input->output value map in a library of verified subgraphs parsed
  from all 1,000 winning programs, and splices a strictly shorter recorded
  construction with the same value map (registers remapped).
- vs motif-v3 (KILL run 754): that COMPOSED cross-puzzle slices into a new
  program and died on register pressure. This operator substitutes ONE
  window inside the incumbent's own register schedule; the rest of the
  program, its registers and its liveness are untouched, so no new live
  set is created beyond the window's own internal registers.
Gate: fixed 20-puzzle gate subset (benchmarks/gate_subset.json), cap 30
s/puzzle, exact verifier, strictly-shorter only. Writes ONE diff-only
import workers/import-run672.csv when it improves any subset puzzle.
"""
import argparse, csv, json, os, sys, time
from collections import defaultdict

LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, LAB + "/par_stage/src")
sys.path.insert(0, LAB + "/src")
from verifier import verify_program  # noqa: E402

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


def window_map(snaps, prog, i, j):
    """Window prog[i:j]. Returns (inputs, outputs, template) or None.
    inputs: tuple of distinct values read in window before being written
    inside it (in first-read order). outputs: tuple of (value) for each
    register written in the window whose value at window end differs from
    window start OR is read after the window (live-out), in dst order of
    last write. template: instructions abstracted to input-slot indices
    and internal slots."""
    pre = snaps[i]
    written = {}
    order = []
    inputs = []
    in_slot = {}
    # abstract registers: ('in', k) for inputs, ('tmp', k) for internals
    absreg = {}
    tmpl = []
    defined = {}
    for r in range(48):
        if pre[r] is not None:
            defined[r] = pre[r]
    post_vals = {}
    for k in range(i, j):
        op, a, b, d = prog[k]
        for src in (a, b):
            if src not in written and pre[src] is not None and pre[src] not in in_slot:
                in_slot[pre[src]] = len(inputs)
                inputs.append(pre[src])
        # value produced
        va, vb = snaps[k][a], snaps[k][b]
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
        written[d] = r
        post_vals[d] = r
        if d not in order:
            order.append(d)
    if not inputs or not post_vals:
        return None
    outputs = tuple(post_vals[d] for d in order)
    key = (tuple(inputs), outputs)
    return key


def build_template(prog, i, j, snaps):
    """Abstract a window into slot instructions. Slots: 0..n_in-1 are the
    input VALUES (by value identity); n_in.. are internal slots in order of
    first destination. Returns (key, tmpl, out_slots) where out_slots maps
    each output position (dst order) to its slot."""
    pre = snaps[i]
    in_slot = {}
    inputs = []
    slot_of_reg = {}
    tmpl = []
    last_slot = {}
    order = []
    for k in range(i, j):
        op, a, b, d = prog[k]
        sa = slot_of_reg.get(a)
        if sa is None:
            v = pre[a]
            if v is None:
                return None
            if v not in in_slot:
                in_slot[v] = len(inputs)
                inputs.append(v)
            sa = in_slot[v]
        sb = slot_of_reg.get(b)
        if sb is None:
            v = pre[b]
            if v is None:
                return None
            if v not in in_slot:
                in_slot[v] = len(inputs)
                inputs.append(v)
            sb = in_slot[v]
        sd = len(inputs) + len([s for s in set(slot_of_reg.values()) if s >= len(inputs)]) if False else None
        # internal slot: reuse slot if this dst already has an internal slot
        cur = slot_of_reg.get(d)
        if cur is not None and cur >= len(inputs):
            sd = cur
        else:
            used = {s for s in slot_of_reg.values() if s >= len(inputs)}
            sd = len(inputs)
            while sd in used:
                sd += 1
        tmpl.append((op, sa, sb, sd))
        slot_of_reg[d] = sd
        last_slot[d] = sd
        if d not in order:
            order.append(d)
    post = snaps[j]
    outputs = []
    out_slots = []
    for d in order:
        if post[d] is not None and last_slot.get(d) is not None:
            outputs.append(post[d])
            out_slots.append(last_slot[d])
    if not outputs:
        return None
    key = (tuple(inputs), tuple(outputs))
    return key, tmpl, out_slots, order


def build_library(inc, puz, wmin=3, wmax=10):
    lib = {}
    total_windows = 0
    for pid, prog in inc.items():
        s, t, lim = puz[pid]
        snaps = simulate_states(s, prog)
        if snaps is None:
            continue
        n = len(prog)
        for i in range(n):
            for w in range(wmin, wmax + 1):
                j = i + w
                if j > n:
                    break
                total_windows += 1
                bt = build_template(prog, i, j, snaps)
                if bt is None:
                    continue
                key, tmpl, out_slots, order = bt
                cur = lib.get(key)
                if cur is None or len(tmpl) < len(cur[0]):
                    lib[key] = (tmpl, out_slots)
    return lib, total_windows


def try_substitute(s, t, lim, prog, lib, deadline):
    """One pass: find any window with a strictly shorter library template
    whose splice verifies; apply the best (largest saving) single splice."""
    snaps = simulate_states(s, prog)
    if snaps is None:
        return prog, 0
    n = len(prog)
    best = None  # (saving, newprog)
    for i in range(n):
        if time.time() > deadline:
            break
        for w in range(4, 13):
            j = i + w
            if j > n:
                break
            bt = build_template(prog, i, j, snaps)
            if bt is None:
                continue
            key, tmpl0, out_slots0, order0 = bt
            hit = lib.get(key)
            if hit is None:
                continue
            tmpl, out_slots = hit
            if len(tmpl) >= w:
                continue
            # Splice: map input slots to registers holding those values at i
            pre = snaps[i]
            reg_for_value = {}
            for r in range(48):
                if pre[r] is not None and pre[r] not in reg_for_value:
                    reg_for_value[pre[r]] = r
            inputs = key[0]
            slot_reg = {}
            okmap = True
            for k, v in enumerate(inputs):
                if v not in reg_for_value:
                    okmap = False
                    break
                slot_reg[k] = reg_for_value[v]
            if not okmap:
                continue
            # internal slots -> the window's own internal dst registers
            internal_regs = []
            for k in range(i, j):
                d = prog[k][3]
                if d not in internal_regs:
                    internal_regs.append(d)
            n_in = len(inputs)
            max_slot = max([x[3] for x in tmpl] + out_slots)
            for sl in range(n_in, max_slot + 1):
                idx = sl - n_in
                if idx >= len(internal_regs):
                    okmap = False
                    break
                slot_reg[sl] = internal_regs[idx]
            if not okmap:
                continue
            # output slots must land on the original dst registers (order)
            new_win = []
            for (op, sa, sb, sd) in tmpl:
                new_win.append([op, slot_reg[sa], slot_reg[sb], slot_reg[sd]])
            # remap final outputs: the template's out_slots produce outputs
            # on slot_reg[slot]; the original window produced them on
            # order[k]. If they differ, append copy instructions ONLY if
            # the total still saves; a copy costs 1 per moved output using
            # (+0) is illegal (no zero) -- use value-preserving copy via
            # the register itself is impossible; skip mismatched splices.
            outs_ok = True
            for k, os_ in enumerate(out_slots):
                if slot_reg[os_] != order0[k]:
                    outs_ok = False
                    break
            if not outs_ok:
                continue
            cand = prog[:i] + new_win + prog[j:]
            if len(cand) >= len(prog):
                continue
            if ok(s, t, lim, cand):
                saving = len(prog) - len(cand)
                if best is None or saving > best[0]:
                    best = (saving, cand)
    if best is not None:
        return best[1], best[0]
    return prog, 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cap", type=float, default=30.0)
    ap.add_argument("--tag", default="run776")
    ap.add_argument("--importname", default="import-run672.csv")
    args = ap.parse_args()
    puz = load_puzzles()
    inc = load_incumbent()
    subset = json.load(open(LAB + "/benchmarks/gate_subset.json"))
    ids = subset["ids"] if isinstance(subset, dict) else subset
    t0 = time.time()
    lib, total_windows = build_library(inc, puz)
    lib_time = time.time() - t0
    print(f"LIB keys={len(lib)} windows_scanned={total_windows} build_s={lib_time:.1f}", flush=True)
    results = {}
    improved_rows = []
    basis = 0
    result_total = 0
    for pid in ids:
        s, t, lim = puz[pid]
        prog = [list(x) for x in inc[pid]]
        basis += len(prog)
        deadline = time.time() + args.cap
        cur = prog
        saved = 0
        while time.time() < deadline:
            nxt, sv = try_substitute(s, t, lim, cur, lib, deadline)
            if sv <= 0:
                break
            cur = nxt
            saved += sv
        results[pid] = {"basis": len(prog), "result": len(cur), "saved": saved}
        result_total += len(cur)
        print(f"ROW {pid} {len(prog)} {len(cur)} ok", flush=True)
        if len(cur) < len(prog):
            improved_rows.append((pid, cur))
    out = {"arm": "subgraph_substitution", "subset_basis": basis,
           "subset_result": result_total,
           "improved_count": len(improved_rows),
           "saved": basis - result_total, "lib_keys": len(lib),
           "windows_scanned": total_windows, "wall_s": round(time.time() - t0, 1),
           "per_puzzle": results}
    with open(f"{LAB}/results/{args.tag}_sub_gate.json", "w") as fh:
        json.dump(out, fh)
    print(f"GATE_DONE sub basis {basis} result {result_total} improved {len(improved_rows)} wall {out['wall_s']}", flush=True)
    if improved_rows:
        with open(f"{LAB}/workers/{args.importname}", "w", newline="") as fh:
            w = csv.writer(fh)
            w.writerow(["id", "program"])
            for pid, cur in improved_rows:
                w.writerow([pid, json.dumps(cur)])
        print(f"IMPORT_WRITTEN {LAB}/workers/{args.importname} {len(improved_rows)}", flush=True)


if __name__ == "__main__":
    main()
