"""Parallel-lines common machinery: value-plan -> register program emitter
plus a greedy pool constructor with per-line proposal/scoring hooks.

A plan is a list of steps (op, a, b) over node indices; nodes 0..k-1 are
the starting values. The emitter assigns registers with last-use freeing
and fails (returns None) if peak liveness would exceed 48 registers.
All candidate programs are re-checked by the lab exact verifier in the
gate driver; nothing here is trusted on its own.
"""
import math

NREG = 48


class Planner:
    def __init__(self, starting, limit):
        self.values = list(starting)
        self.limit = limit
        self.steps = []  # (op, a_node, b_node) -> new node index = len(values) before append

    def add(self, op, a, b):
        va, vb = self.values[a], self.values[b]
        if op == '+':
            r = va + vb
        elif op == '-':
            r = va - vb
        elif op == '*':
            r = va * vb
        elif op == '/':
            if vb == 0 or va % vb != 0:
                return None
            r = va // vb
        else:
            return None
        if r <= 0 or r > self.limit:
            return None
        self.steps.append((op, a, b))
        self.values.append(r)
        return len(self.values) - 1

    def emit(self, target_values):
        """Return program (list of [op,a,b,dest]) or None if >48 live."""
        n = len(self.values)
        last_use = [-1] * n
        for i, (op, a, b) in enumerate(self.steps):
            last_use[a] = i
            last_use[b] = i
        target_nodes = set()
        val2node = {}
        for i, v in enumerate(self.values):
            val2node.setdefault(v, i)
        for t in target_values:
            if t in val2node:
                target_nodes.add(val2node[t])
        # a target node must stay until produced; after its step it is free.
        reg_of = {}
        free = list(range(NREG - 1, -1, -1))
        prog = []
        k = len([1])  # placeholder
        nstart = 0
        # starting nodes occupy regs 0..nstart-1; caller passes starting count via values prefix
        return self._emit_impl(last_use, reg_of, free, prog)

    def _emit_impl(self, last_use, reg_of, free, prog):
        raise NotImplementedError


class Plan:
    """Simpler concrete emitter: nodes are values; steps reference node ids.
    Starting nodes are pre-loaded into registers 0..k-1."""

    def __init__(self, starting, limit):
        self.starting = list(starting)
        self.limit = limit
        self.values = list(starting)
        self.steps = []

    def add(self, op, a, b):
        va, vb = self.values[a], self.values[b]
        if op == '+':
            r = va + vb
        elif op == '-':
            r = va - vb
        elif op == '*':
            r = va * vb
        elif op == '/':
            if vb == 0 or va % vb != 0:
                return None
            r = va // vb
        else:
            return None
        if r <= 0 or r > self.limit:
            return None
        self.steps.append((op, a, b))
        self.values.append(r)
        return len(self.values) - 1

    def emit(self):
        n = len(self.values)
        nstart = len(self.starting)
        last_use = [-1] * n
        for i, (op, a, b) in enumerate(self.steps):
            last_use[a] = i
            last_use[b] = i
        reg_of = {i: i for i in range(nstart)}
        free = list(range(NREG - 1, nstart - 1, -1))
        prog = []
        for i, (op, a, b) in enumerate(self.steps):
            node = nstart + i
            # free operand regs whose last use is this step (after the read)
            if free:
                dest = free.pop()
            else:
                # evict a node with no future use that is not needed later
                victim = None
                for nd, rg in reg_of.items():
                    if nd != a and nd != b and last_use[nd] < i:
                        victim = nd
                        break
                if victim is None:
                    return None
                dest = reg_of.pop(victim)
            prog.append([op, reg_of[a], reg_of[b], dest])
            reg_of[node] = dest
            for nd in (a, b):
                if last_use[nd] == i and nd in reg_of and reg_of[nd] != dest:
                    free.append(reg_of.pop(nd))
            # also free any other dead nodes opportunistically
            for nd in list(reg_of):
                if nd != node and last_use[nd] < i:
                    free.append(reg_of.pop(nd))
        return prog


def apply_ops(va, vb, limit):
    out = []
    r = va + vb
    if r <= limit:
        out.append(('+', r))
    if va > vb:
        out.append(('-', va - vb))
    elif vb > va:
        out.append(('-', vb - va))
    r = va * vb
    if r <= limit:
        out.append(('*', r))
    if vb and va % vb == 0 and va // vb != va:
        out.append(('/', va // vb))
    if va and vb % va == 0 and vb // va != vb:
        out.append(('/', vb // va))
    return out


def dist_to_targets(v, uncovered):
    """Heuristic distance from value v to the nearest uncovered target."""
    best = 1e18
    for t in uncovered:
        if v == t:
            return 0.0
        d = abs(math.log(v / t)) if v > 0 and t > 0 else 1e18
        if t % v == 0 or v % t == 0:
            d *= 0.55
        if d < best:
            best = d
    return best


def greedy_construct(starting, targets, limit, cap_rounds=400,
                     propose=None, score_bonus=None, seed_values=()):
    """Greedy pool construction. propose(pool_values, uncovered) yields
    (op, va, vb, result) candidates; score_bonus(result, uncovered)->float
    (lower is better) adjusts the base distance score. Returns a Plan or
    None. Deterministic."""
    plan = Plan(starting, limit)
    node_of = {}
    for i, v in enumerate(plan.values):
        node_of.setdefault(v, i)
    for v in seed_values:
        if v not in node_of and 0 < v <= limit:
            # seeds must be constructible: only single ops from current pool
            added = False
            for a in list(node_of):
                for b in list(node_of):
                    for op, r in apply_ops(plan.values[a], plan.values[b], limit):
                        if r == v:
                            nd = plan.add(op, a, b)
                            if nd is not None:
                                node_of[v] = nd
                                added = True
                                break
                    if added:
                        break
                if added:
                    break
    uncovered = [t for t in targets if t not in node_of]
    rounds = 0
    while uncovered and rounds < cap_rounds:
        rounds += 1
        pool_vals = list(node_of)
        cands = {}
        if propose is not None:
            for op, va, vb, r in propose(pool_vals, uncovered, node_of, plan):
                # operands must already be pool values (run746 fix: gen20
                # proposed t//va quotients not in node_of -> KeyError)
                if va not in node_of or vb not in node_of:
                    continue
                if r not in node_of and r not in cands:
                    cands[r] = (op, va, vb)
        else:
            # default: pairs among the 26 pool values closest to targets
            pool_vals.sort(key=lambda v: dist_to_targets(v, uncovered))
            win = pool_vals[:26]
            for i, va in enumerate(win):
                for vb in win:
                    for op, r in apply_ops(va, vb, limit):
                        if r not in node_of and r not in cands:
                            cands[r] = (op, va, vb)
        if not cands:
            break
        best_r, best_key = None, None
        for r, (op, va, vb) in cands.items():
            key = dist_to_targets(r, uncovered)
            if score_bonus is not None:
                key += score_bonus(r, uncovered)
            if best_key is None or key < best_key:
                best_key, best_r = key, r
        op, va, vb = cands[best_r]
        nd = plan.add(op, node_of[va], node_of[vb])
        if nd is None:
            break
        node_of[best_r] = nd
        uncovered = [t for t in targets if t not in node_of]
    if uncovered:
        return None
    prog = plan.emit()
    return prog
