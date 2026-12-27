"""Portfolio solver v1: beam search over value sets + register allocation + DCE.
Conventional baseline (config A). WST/DUO variants plug into the same interface later.
Every candidate is verified with verifier.verify_program before acceptance.
"""
import heapq, json, sys
sys.path.insert(0, ".")
from verifier import verify_program, Invalid

def gen_ops(vals, limit):
    out = []
    vs = list(vals)
    for i, a in enumerate(vs):
        for b in vs:
            for op, r in (("+", a + b), ("*", a * b)):
                if 0 < r <= limit:
                    out.append((op, a, b, r))
            if a > b:
                out.append(("-", a, b, a - b))
            if b != 0 and a % b == 0 and a // b != a:
                out.append(("/", a, b, a // b))
            if a != b and b > a:
                out.append(("-", b, a, b - a))
    return out

def beam_solve(starting, targets, limit, beam_width=400, max_steps=60):
    """Search over frozensets of produced values. Returns instruction list in value form
    [(op, va, vb, res)] or None."""
    target_set = set(targets)
    start_set = frozenset(starting)
    if target_set <= start_set:
        return []
    # state: (heuristic, steps, values frozenset, history)
    init_h = len(target_set - start_set)
    beam = [(init_h, 0, start_set, [])]
    seen = {start_set: 0}
    for depth in range(max_steps):
        cand = {}
        for h, steps, vals, hist in beam:
            for op, a, b, r in gen_ops(vals, limit):
                if r in vals:
                    continue
                nv = vals | {r}
                nsteps = steps + 1
                if nv in seen and seen[nv] <= nsteps:
                    continue
                seen[nv] = nsteps
                nh = len(target_set - nv)
                key = nv
                nh_full = (nh, nsteps)
                if key not in cand or nh_full < cand[key][0]:
                    cand[key] = (nh_full, (nh, nsteps, nv, hist + [(op, a, b, r)]))
        if not cand:
            return None
        items = sorted(cand.values(), key=lambda x: x[0])[:beam_width]
        beam = [v for _, v in items]
        for h, steps, vals, hist in beam:
            if target_set <= vals:
                return hist
    return None

def allocate(starting, hist):
    """Map value-history to register instructions. Registers: starting values occupy
    0..k-1. New values get a free register, else evict the value whose next use is
    farthest (or a non-target scratch). Targets are never evicted if avoidable."""
    reg_of = {}
    regs = [None] * 48
    for i, v in enumerate(starting):
        regs[i] = v
        reg_of[v] = i
    # future use counts
    uses = []
    remaining = {}
    for op, a, b, r in hist:
        for v in (a, b):
            remaining[v] = remaining.get(v, 0) + 1
    prog = []
    targets_live = set(r for _, _, _, r in hist)
    for op, a, b, r in hist:
        ra, rb = reg_of[a], reg_of[b]
        for v in (a, b):
            remaining[v] -= 1
        free = [i for i, v in enumerate(regs) if v is None]
        if free:
            d = free[0]
        else:
            # evict: prefer value with no remaining uses and not the result sources
            cands = [i for i, v in enumerate(regs) if v not in (a, b) and remaining.get(v, 0) == 0]
            if not cands:
                cands = [i for i, v in enumerate(regs) if v not in (a, b)]
            d = cands[0]
            if reg_of.get(regs[d]) == d:
                del reg_of[regs[d]]
        prog.append([op, ra, rb, d])
        regs[d] = r
        reg_of[r] = d
    return prog

def dce(starting, targets, limit, prog):
    """Dead-instruction elimination: iterate removing instructions whose removal keeps
    the program valid (verified each time). O(n^2) verifies; fine for short programs."""
    improved = True
    cur = prog
    while improved:
        improved = False
        for i in range(len(cur)):
            trial = cur[:i] + cur[i + 1:]
            try:
                r = verify_program(starting, targets, limit, trial)
            except Invalid:
                continue
            if r["valid"]:
                cur = trial
                improved = True
                break
    return cur

def solve_puzzle(starting, targets, limit, beam_width=400):
    hist = beam_solve(starting, targets, limit, beam_width=beam_width)
    if hist is None:
        return None
    if not hist:
        return []
    prog = allocate(starting, hist)
    try:
        r = verify_program(starting, targets, limit, prog)
    except Invalid:
        return None
    if not r["valid"]:
        return None
    return dce(starting, targets, limit, prog)
