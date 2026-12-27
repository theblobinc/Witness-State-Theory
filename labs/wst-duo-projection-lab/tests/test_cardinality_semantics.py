import sys
sys.path.insert(0, "src")
from exact_matrix import Mat, fibre_finite, fibre_finite_multiset, min_witness_bits_finite

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

CONST = Mat([[0], [0]])  # not used for 1-dim domain below
Pconst = Mat.zero(1, 1)  # constant (zero) projection R^1 -> R^1
Pid = Mat.eye(1)
dom_dup = [(1,), (1,)]
check("[(1,),(1,)] under constant projection costs 0 bits",
      min_witness_bits_finite(Pconst, dom_dup) == 0)
check("[(1,),(1,)] under identity costs 0 bits",
      min_witness_bits_finite(Pid, dom_dup) == 0)
check("fibre_finite dedupes: one fibre, one state",
      fibre_finite(Pconst, dom_dup) == {(0,): [(1,)]})
check("distinct states still counted: [(1,),(2,)] const costs 1 bit",
      min_witness_bits_finite(Pconst, [(1,), (2,)]) == 1)
check("multiset variant keeps duplicates (explicit typing)",
      len(fibre_finite_multiset(Pconst, dom_dup)[(0,)]) == 2)
check("duplicates do not inflate larger fibres",
      min_witness_bits_finite(Pconst, [(1,), (1,), (2,), (2,)]) == 1)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
