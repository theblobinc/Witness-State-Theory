import sys, json, itertools, math
sys.path.insert(0, "src")
from collections import Counter
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)
M = json.load(open("results/lie_algebra/min_witness.json"))
# independent recount for objective A
box = list(itertools.product(range(-2, 3), repeat=3))
cnt = Counter(tuple(v % 2 for v in t) for t in box)
check("A source size 125", M["A_full_source"]["source_size"] == 125 == len(box))
check("A max fibre 27 (independent recount)", max(cnt.values()) == 27 == M["A_full_source"]["max_fibre"])
check("A min bits 5 = ceil(log2 27)", M["A_full_source"]["min_bits_fixed_length"] == 5 == math.ceil(math.log2(27)))
check("B fibre 2, min bits 1", M["B_jacobi_verdict"]["max_fibre"] == 2 and M["B_jacobi_verdict"]["min_bits_fixed_length"] == 1)
check("C fibre 3, min bits 2", M["C_vanishing_classification"]["max_fibre"] == 3 and M["C_vanishing_classification"]["min_bits_fixed_length"] == 2)
check("D fibre 2, min bits 1", M["D_full_derivation"]["max_fibre"] == 2 and M["D_full_derivation"]["min_bits_fixed_length"] == 1)
check("objectives differ (A != B)", M["A_full_source"]["min_bits_fixed_length"] != M["B_jacobi_verdict"]["min_bits_fixed_length"])
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
