import sys, random
sys.path.insert(0, "src")
from exact_matrix import task_fibre_table, task_relative_bits, task_relative_cost

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

# Reviewer-style 8-state pattern: states (a,b,c) in {0,1}^3, P observes a.
X = [(a, b, c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
P = lambda x: x[0]
check("full task (identity): b_min = 2 (fibre size 4)", task_relative_bits(X, P, lambda x: x) == 2)
check("task = second bit: b_min = 1", task_relative_bits(X, P, lambda x: x[1]) == 1)
check("task = observed bit: b_min = 0", task_relative_bits(X, P, lambda x: x[0]) == 0)
check("task constant: b_min = 0", task_relative_bits(X, P, lambda x: 0) == 0)
check("cost record: worst fibre task values for identity = 4",
      task_relative_cost(X, P, lambda x: x)["worst_fibre_task_values"] == 4)
# A.2 set semantics inherited: duplicates cost nothing.
check("duplicated domain [(1,),(1,)] under constant P, identity task: 0 bits",
      task_relative_bits([(1,), (1,)], lambda x: 0, lambda x: x) == 0)
# Empty domain: 0 by definition (recorded, not hidden).
check("empty domain: 0 bits", task_relative_bits([], P, lambda x: x) == 0)
# Seeded random: b_min(P,f) <= b_min(P,id); constant task 0; id = full bound.
rng = random.Random(20261222); bad = 0
for _ in range(300):
    n = rng.randint(1, 12); d = rng.randint(1, 3)
    dom = [tuple(rng.randint(0, 2) for _ in range(d)) for _ in range(n)]
    pr = lambda x: x[0]; tk = lambda x: x[-1]
    if task_relative_bits(dom, pr, tk) > task_relative_bits(dom, pr, lambda x: x): bad += 1
    if task_relative_bits(dom, pr, lambda x: 0) != 0: bad += 1
check(f"random monotonicity + constant-task (bad={bad})", bad == 0)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
