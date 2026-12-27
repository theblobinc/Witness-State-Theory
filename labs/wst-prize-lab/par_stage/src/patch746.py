"""Run746 patch: apply the three par_solvers fixes on prod4 in place.
Idempotent: each replacement is skipped if its marker is already present.
Mirrors the local fixed par_solvers.py (sha d93efd90d78337fc...)."""
import hashlib

P = "/datastore2/xavi-wg/math/wst-prize-lab/par_stage/src/par_solvers.py"
src = open(P).read()
print("before", len(src), hashlib.sha256(src.encode()).hexdigest()[:16])

# 1. gen21 radix power loop: p += 1 -> exponent tracking
old1 = """        maxpow = 0
        for t in targets:
            p = 1
            while p * b <= t:
                p += 1
                maxpow = max(maxpow, p)"""
new1 = """        maxpow = 0
        for t in targets:
            # run746 fix: was p += 1 (near-infinite loop on large t = the
            # gen21 hang); track the exponent of b instead
            e = 0
            p = b
            while p <= t:
                e += 1
                if p > t // b:
                    break
                p *= b
            maxpow = max(maxpow, e)"""
if old1 in src:
    src = src.replace(old1, new1)
    print("fix1 applied")
else:
    print("fix1 skipped (absent)")

# 2. gen22 frontier: only materialised values as operands
old2 = """    for depth in range(3):
        new = {}
        for va in cur:
            for vb in list(frontier):
                for op, r in apply_ops(va, vb, limit):
                    if r not in depth_cost:
                        new[r] = (op, va, vb)
                        depth_cost[r] = depth + 1
        # materialise the cheapest new values into the plan (cap 120/depth)
        for r, (op, va, vb) in list(new.items())[:120]:
            nd = plan.add(op, node_of[va], node_of[vb])
            if nd is not None:
                node_of[r] = nd
        cur = list(new)"""
new2 = """    for depth in range(3):
        new = {}
        # run746 fix: only materialised values may be used as operands
        # (unmaterialised frontier values had no node_of entry -> KeyError)
        for va in cur:
            if va not in node_of:
                continue
            for vb in list(frontier):
                if vb not in node_of:
                    continue
                for op, r in apply_ops(va, vb, limit):
                    if r not in depth_cost:
                        new[r] = (op, va, vb)
                        depth_cost[r] = depth + 1
        # materialise the cheapest new values into the plan (cap 120/depth)
        for r, (op, va, vb) in list(new.items())[:120]:
            nd = plan.add(op, node_of[va], node_of[vb])
            if nd is not None:
                node_of[r] = nd
        cur = [v for v in new if v in node_of]"""
if old2 in src:
    src = src.replace(old2, new2)
    print("fix2 applied")
else:
    print("fix2 skipped (absent)")

# 3. solver9 arm
if "arm_solver9" not in src:
    arm = '''
# ---------------- Solver 9: WST minimum-realizer admissible bounds ------
# Hugh's Dec 24 ~4:31 AM acceleration line 1 (witness-gate main line):
# R(T,S) branch-and-bound, pruning ONLY by the admissible lower bound
# L(T,S) (solver9.lower_bound_target). Directed re-gate of the run-220
# line on the Gen58p2 basis with incumbent_len pruning passed in.

def arm_solver9(starting, targets, limit, incumbent, cap_s, ctx):
    from solver9 import solve_puzzle9
    return solve_puzzle9(starting, targets, limit, time_budget=cap_s,
                         seed=59, incumbent_len=len(incumbent))


ARMS = {
    'solver9': arm_solver9,'''
    src = src.replace("\nARMS = {", arm, 1)
    print("fix3 applied")
else:
    print("fix3 skipped (present)")

open(P, "w").write(src)
print("after", len(src), hashlib.sha256(src.encode()).hexdigest()[:16])
import py_compile
py_compile.compile(P, doraise=True)
print("compile ok")
