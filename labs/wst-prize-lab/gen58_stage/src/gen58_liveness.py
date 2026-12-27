"""Gen 58 -- Liveness-Bounded Re-Derivation (2026-12-23).

Design recorded in solver-lineage.md BEFORE build (Gen 58 entry):
run 601's global-DAG form (M1/M2/M3 substitutions over the whole
program DAG) found >=40% algebraic headroom (scored_0774 DAG 774 -> 460
nodes) but every free schedule peaked at 106-129 live values against
the 48-register machine, so the gains were unrealizable as emitted.

Gen 58 moves liveness INSIDE the acceptance rule: substitutions from
the same M1/M2/M3 machinery (wst_recursion_v1) are tentatively applied
to the DAG and kept ONLY if the resulting DAG admits a schedule whose
peak live <= 48 (checked exactly by simulating a liveness-bounded list
scheduler with Sethi-Ullman register-need ordering, plus three other
priority orders) AND the emitted length strictly decreases. A
substitution that breaks schedulability is reverted on the spot and
blocklisted for that puzzle. Emission is the scheduler's program;
acceptance is the lab exact verifier, strict improvement only.

Diff vs run 601 global form (KILL): liveness charge at acceptance,
not a post-hoc emission attempt. Diff vs pass R (the gate control):
the candidate pool is the whole program DAG, not only values live in
registers at each timeline step.
"""
import heapq
import time

import wst_recursion_v1 as W
from verifier import verify_program, Invalid

NREG = 48
Dag = W.Dag


# ------------------------------------------------------------ scheduler --
def _er_numbers(dag):
    """Sethi-Ullman register-need over the live DAG (memoized on the DAG;
    shared children counted once per parent edge -- an ordering heuristic
    only; exactness lives in the allocation simulation)."""
    need = {}
    for u in dag.topo_order(dag.live):
        if dag.op[u] == "start":
            need[u] = 1
        else:
            na, nb = need[dag.a[u]], need[dag.b[u]]
            if dag.a[u] == dag.b[u]:
                need[u] = na
            elif na == nb:
                need[u] = na + 1
            else:
                need[u] = max(na, nb)
    return need


def _anchors(dag):
    """Timeline-skeleton anchor per node: original nodes keep their
    program step (node index - n_start); nodes added by M2 (index >=
    original node count) anchor just before their earliest user.
    Computed in reverse topo order over the live DAG."""
    anchor = {u: u for u in dag.live}
    # original-program nodes are exactly the first dag._orig_n indices;
    # added nodes take min over live users (fallback: own index)
    for u in reversed(dag.topo_order(dag.live)):
        if u >= dag._orig_n and dag.op[u] != "start":
            us = [anchor[w] for w in dag.users[u] if w in dag.live]
            if us:
                anchor[u] = min(us)
    return anchor


def schedule(dag, mode, need=None, anchor=None):
    """List-schedule the live DAG under one priority order, simulating
    register allocation exactly (dest prefers a dying operand's
    register; free-list reuse; fresh registers up to NREG).
    Returns (program, peak_live) or (None, peak_at_failure)."""
    live = dag.live
    nodes = [i for i in live if dag.op[i] != "start"]
    indeg = {}
    users_in = {}
    for u in nodes:
        d = 0
        for c in (dag.a[u], dag.b[u]):
            if c in live and dag.op[c] != "start":
                d += 1
        indeg[u] = d
        for c in (dag.a[u], dag.b[u]):
            users_in.setdefault(c, []).append(u)
    if mode == "anchor":
        prio = lambda u: (anchor[u], -need[u], u)
    elif mode == "su_desc":
        prio = lambda u: (-need[u], u)
    elif mode == "su_asc":
        prio = lambda u: (need[u], u)
    elif mode == "users":
        prio = lambda u: (-len(dag.users[u]), u)
    else:  # "index"
        prio = lambda u: (u,)
    heap = [(prio(u), u) for u in nodes if indeg[u] == 0]
    heapq.heapify(heap)
    topo = []
    while heap:
        _, u = heapq.heappop(heap)
        topo.append(u)
        for w in users_in.get(u, ()):
            indeg[w] -= 1
            if indeg[w] == 0:
                heapq.heappush(heap, (prio(w), w))
    if len(topo) != len(nodes):
        return None, 10 ** 9  # cycle (moves are cycle-checked; defensive)
    pos = {u: t for t, u in enumerate(topo)}
    last_use = {i: -1 for i in live}
    for u in nodes:
        for c in (dag.a[u], dag.b[u]):
            if pos[u] > last_use[c]:
                last_use[c] = pos[u]
    reg = {}
    occupied = set()
    free = []
    for i in range(dag.n_start):
        if i in live:
            reg[i] = i
            occupied.add(i)
    next_fresh = dag.n_start
    peak = len(occupied)
    # start registers never read again are free before step 0
    for i in range(dag.n_start):
        if i in live and last_use[i] == -1 and i in reg:
            free.append(reg[i])
            occupied.discard(reg[i])
    program = []
    for t, u in enumerate(topo):
        ca, cb = dag.a[u], dag.b[u]
        ra, rb = reg[ca], reg[cb]
        dest = None
        for c, rc in ((ca, ra), (cb, rb)):
            if last_use[c] == t and rc != dest:
                dest = rc
                break
        if dest is None:
            if free:
                dest = free.pop()
            elif next_fresh < NREG:
                dest = next_fresh
                next_fresh += 1
            else:
                return None, peak
            occupied.add(dest)
        if len(occupied) > peak:
            peak = len(occupied)
        if peak > NREG:
            return None, peak
        program.append([dag.op[u], ra, rb, dest])
        reg[u] = dest
        for c, rc in ((ca, ra), (cb, rb)):
            if last_use[c] == t and rc != dest and rc not in free:
                free.append(rc)
                occupied.discard(rc)
        # a computed value never read again (e.g. a target root: targets
        # stay credited after production) frees its register at once
        if last_use[u] == -1 and dest not in free:
            free.append(dest)
            occupied.discard(dest)
    return program, peak


def schedule_best(dag):
    """Best (min-peak) feasible schedule over the priority orders.
    Returns (program, peak) or (None, best_peak_seen)."""
    if not hasattr(dag, "_orig_n"):
        dag._orig_n = dag.n
    need = _er_numbers(dag)
    anchor = _anchors(dag)
    best = None
    best_peak = 10 ** 9
    for mode in ("anchor", "su_desc", "users", "index", "su_asc"):
        prog, peak = schedule(dag, mode, need, anchor)
        if peak < best_peak:
            best_peak = peak
        if prog is not None and (best is None or peak < best[1]):
            best = (prog, peak)
            if peak <= dag.n_start:
                break
    if best is None:
        return None, best_peak
    return best


# ------------------------------------------------------- gated sweeps ----
class Gate:
    """Per-puzzle liveness gate state: current emitted length, the
    blocklist of reverted substitutions, and accept/revert counters."""
    def __init__(self, dag):
        self.cur_live = dag.live_count()
        self.blocked = set()
        self.reverts = 0
        self.peak = None

    def check(self, dag):
        """Gate a tentatively-applied substitution set on `dag`.
        Returns the scheduled program if it may be kept, else None."""
        if dag.live_count() >= self.cur_live:
            return None
        prog, peak = schedule_best(dag)
        if prog is None:
            return None
        self.cur_live = dag.live_count()
        self.peak = peak
        return prog


def m1_gated(dag, stats, gate, deadline):
    accepted = 0
    order = sorted((i for i in dag.live if dag.op[i] != "start"),
                   key=lambda i: (-dag.anc[i], i))
    live_sorted = sorted(dag.live)
    for n in order:
        if time.time() > deadline:
            break
        if n not in dag.live:
            continue
        v = dag.val[n]
        old = (dag.a[n], dag.b[n])
        best = None
        for x in live_sorted:
            if x == n or not dag.safe_dep(n, x):
                continue
            vx = dag.val[x]
            for yv, op, swapped in W.cand_y(v, vx, dag.limit):
                y = dag.vidx.get(yv)
                if y is None or not dag.safe_dep(n, y):
                    continue
                xx, yy = (y, x) if swapped else (x, y)
                if W.check_op(op, dag.val[xx], dag.val[yy]) != v:
                    continue
                if (xx, yy) == old or (n, op, xx, yy) in gate.blocked:
                    continue
                gain = dag.deaths(n, old, (xx, yy))
                if gain > 0 and (best is None or gain > best[0]):
                    best = (gain, op, xx, yy)
        if best:
            _, op, xx, yy = best
            oldop = dag.op[n]
            dag.op[n], dag.a[n], dag.b[n] = op, xx, yy
            dag.recompute()
            if gate.check(dag) is not None:
                accepted += 1
                stats["M1"] += 1
                live_sorted = sorted(dag.live)
            else:
                dag.op[n], dag.a[n], dag.b[n] = oldop, old[0], old[1]
                dag.recompute()
                gate.blocked.add((n, op, xx, yy))
                gate.reverts += 1
    return accepted


def m3_gated(dag, stats, gate, deadline):
    accepted = 0
    order = sorted((i for i in dag.live if dag.op[i] == "*"),
                   key=lambda i: (-dag.anc[i], i))
    for n in order:
        if time.time() > deadline:
            break
        if n not in dag.live or dag.op[n] != "*":
            continue
        for xside, kside in ((dag.a[n], dag.b[n]), (dag.b[n], dag.a[n])):
            k = dag.val[kside]
            if k < 2 or k > (1 << 22):
                continue
            steps = W.naf_chain(k)
            if steps is None:
                continue
            chain_len = len(steps)
            d = dag.deaths(n, (kside,), ())
            if chain_len - 1 >= d + 1:
                continue
            before = dag.live_count()
            base_n = dag.n
            oldop, olda, oldb = dag.op[n], dag.a[n], dag.b[n]
            node_of_mult = {1: xside}
            top = xside
            for (mv, op, m1, m2) in steps:
                idx = dag.n
                dag.op.append(op)
                dag.a.append(node_of_mult[m1])
                dag.b.append(node_of_mult[m2])
                dag.val.append(mv * dag.val[xside])
                dag.n += 1
                node_of_mult[mv] = idx
                top = idx
            dag.op[n], dag.a[n], dag.b[n] = dag.op[top], dag.a[top], dag.b[top]
            dag.recompute()
            profitable = dag.live_count() < before
            if profitable and gate.check(dag) is not None:
                accepted += 1
                stats["M3"] += 1
                break
            dag.op[n], dag.a[n], dag.b[n] = oldop, olda, oldb
            dag.op = dag.op[:base_n]
            dag.a = dag.a[:base_n]
            dag.b = dag.b[:base_n]
            dag.val = dag.val[:base_n]
            dag.n = base_n
            dag.recompute()
            if profitable:
                gate.reverts += 1
    return accepted


def m2_gated(dag, stats, gate, prod_index, deadline):
    accepted = 0
    order = sorted((i for i in dag.live if dag.op[i] != "start"),
                   key=lambda i: (-dag.anc[i], i))
    live_sorted = sorted(dag.live)
    for n in order:
        if time.time() > deadline:
            break
        if n not in dag.live:
            continue
        v = dag.val[n]
        oldop, olda, oldb = dag.op[n], dag.a[n], dag.b[n]
        old = (olda, oldb)
        best = None

        def consider(wv, wop, wx, wy, op2, z, swapped2):
            nonlocal best
            if wv <= 0 or wv > dag.limit or wv == v:
                return
            if not (dag.safe_dep(n, wx) and dag.safe_dep(n, wy) and dag.safe_dep(n, z)):
                return
            if W.check_op(wop, dag.val[wx], dag.val[wy]) != wv:
                return
            zz = dag.val[z]
            res = W.check_op(op2, zz, wv) if swapped2 else W.check_op(op2, wv, zz)
            if res != v:
                return
            gain = dag.deaths(n, old, (z, z)) - 1
            if gain > 0 and (best is None or gain > best[0]):
                best = (gain, wv, wop, wx, wy, op2, z, swapped2)

        for z in live_sorted:
            if not dag.safe_dep(n, z):
                continue
            vz = dag.val[z]
            for wv, op2, sw2 in ((v - vz, "+", False), (v + vz, "-", False),
                                 (vz - v, "-", True)):
                if wv <= 0 or wv > dag.limit:
                    continue
                hit = prod_index.get(wv)
                if hit is not None:
                    consider(wv, "*", hit[0], hit[1], op2, z, sw2)
        for x in live_sorted:
            if not dag.safe_dep(n, x):
                continue
            vx = dag.val[x]
            if not vx or v % vx != 0:
                continue
            wv = v // vx
            if wv <= 1 or wv == v:
                continue
            for z in live_sorted:
                if not dag.safe_dep(n, z):
                    continue
                vz = dag.val[z]
                for yv, wop, wsw in ((wv - vz, "+", False), (wv + vz, "-", False),
                                     (vz - wv, "-", True)):
                    if yv <= 0:
                        continue
                    y = dag.vidx.get(yv)
                    if y is not None and dag.safe_dep(n, y):
                        wx, wy = (z, y) if wsw else (y, z)
                        if W.check_op(wop, dag.val[wx], dag.val[wy]) == wv:
                            consider(wv, wop, wx, wy, "*", x, False)
        if best:
            _, wv, wop, wx, wy, op2, z, sw2 = best
            before = dag.live_count()
            base_n = dag.n
            widx = dag.n
            dag.op.append(wop)
            dag.a.append(wx)
            dag.b.append(wy)
            dag.val.append(wv)
            dag.n += 1
            if sw2:
                dag.op[n], dag.a[n], dag.b[n] = op2, z, widx
            else:
                dag.op[n], dag.a[n], dag.b[n] = op2, widx, z
            dag.recompute()
            profitable = dag.live_count() < before
            if profitable and gate.check(dag) is not None:
                accepted += 1
                stats["M2"] += 1
                live_sorted = sorted(dag.live)
            else:
                dag.op[n], dag.a[n], dag.b[n] = oldop, olda, oldb
                dag.op = dag.op[:base_n]
                dag.a = dag.a[:base_n]
                dag.b = dag.b[:base_n]
                dag.val = dag.val[:base_n]
                dag.n = base_n
                dag.recompute()
                live_sorted = sorted(dag.live)
                if profitable:
                    gate.reverts += 1
    return accepted


# ------------------------------------------------------------- solver ----
def gen58_puzzle(starting, targets, limit, program, cap_s=150):
    """One Gen 58 application. Returns (program_or_None, info dict).
    The returned program is a re-linearized emission of the gated DAG,
    exact-verifier checked, strictly shorter than the input."""
    t0 = time.time()
    deadline = t0 + cap_s
    dag = Dag(starting, targets, limit, program)
    base_live = dag.live_count()
    info = {"base_live": base_live, "incumbent_len": len(program),
            "M1": 0, "M2": 0, "M3": 0, "reverts": 0, "peak": None,
            "baseline_infeasible": False}
    prog0, peak0 = schedule_best(dag)
    if prog0 is None:
        info["baseline_infeasible"] = True
        info["baseline_peak"] = peak0
        return None, info
    info["baseline_peak"] = peak0
    gate = Gate(dag)
    stats = {"M1": 0, "M2": 0, "M3": 0}
    # fixpoint structure mirrors run 601: M1 to dry, then M2, M3, M1 again
    for _ in range(6):
        if time.time() > deadline:
            break
        if m1_gated(dag, stats, gate, deadline) == 0:
            break
    if time.time() <= deadline:
        m2_gated(dag, stats, gate, W.build_prod_index(dag), deadline)
    if time.time() <= deadline:
        m3_gated(dag, stats, gate, deadline)
        for _ in range(3):
            if time.time() > deadline:
                break
            if m1_gated(dag, stats, gate, deadline) == 0:
                break
    info.update(stats)
    info["reverts"] = gate.reverts
    info["final_live"] = dag.live_count()
    info["seconds"] = round(time.time() - t0, 2)
    if dag.live_count() >= base_live:
        return None, info
    prog, peak = schedule_best(dag)
    if prog is None:
        info["final_infeasible"] = True
        return None, info
    info["peak"] = peak
    try:
        r = verify_program(starting, targets, limit, prog)
    except Invalid as e:
        info["verify_error"] = str(e)
        return None, info
    if r["valid"] and len(prog) < len(program):
        return prog, info
    info["verify_valid"] = r["valid"]
    return None, info
