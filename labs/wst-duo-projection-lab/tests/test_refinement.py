import sys, random
sys.path.insert(0, "src")
from exact_matrix import (joint_projection, refinement_profile,
                          greedy_next_projection, greedy_refine, task_relative_bits)

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

X = [(a, b, c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
task = lambda x: x
Pa, Pb, Pc = (lambda x: x[0]), (lambda x: x[1]), (lambda x: x[2])
check("profile [Pa,Pb,Pc] for identity task = [3,2,1,0]",
      refinement_profile(X, [Pa, Pb, Pc], task) == [3, 2, 1, 0])
check("profile [Pa] for second-bit task = [1,1]",
      refinement_profile(X, [Pa], lambda x: x[1]) == [1, 1])
useless = lambda x: 0
check("greedy skips useless candidate",
      greedy_next_projection(X, [], [useless, Pb], task)[0] == 1)
chosen, prof = greedy_refine(X, [useless, Pa, Pb, Pc], task)
check("greedy reaches 0 and profile antitone",
      prof[-1] == 0 and all(prof[i] >= prof[i + 1] for i in range(len(prof) - 1)))
check("greedy never picks the useless candidate first", chosen[0] != 0)
rng = random.Random(20261222); bad = 0
for _ in range(200):
    d = rng.randint(2, 4)
    dom = [tuple(rng.randint(0, 1) for _ in range(d)) for _ in range(rng.randint(1, 10))]
    projs = [(lambda j: (lambda x: x[j]))(j) for j in range(d)]
    p = refinement_profile(dom, projs, lambda x: x)
    if any(p[i] < p[i + 1] for i in range(len(p) - 1)): bad += 1
    if p[-1] != 0 and len(set(dom)) > 1 and p[-1] > 0: pass
check(f"random profiles antitone (bad={bad})", bad == 0)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
