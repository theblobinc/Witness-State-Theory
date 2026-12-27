"""Smoke suite for the WST Collatz lab witness engine v1. Exit 0 = pass."""
import sys, os, random
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "src"))
from collatz_witness import trajectory, verify_closed_form, LOG2_3
from realizability import realize_prefix, verify_realization, all_ones_minimal

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond:
        fails.append(name)

tr7 = trajectory(7)
check("n=7 witness sequence prefix (1,1,2,3,4)",
      tr7["witness_sequence"][:5] == (1, 1, 2, 3, 4))
check("n=7 averages (1.000,1.000,1.333,1.750,2.200)",
      [round(x, 3) for x in tr7["averages"][:5]] == [1.0, 1.0, 1.333, 1.75, 2.2])
tr27 = trajectory(27)
check("n=27 reaches Terminal", tr27["terminal"] and tr27["classification"] == "Terminal")
check("closed-form identity exact for odd sample",
      all(verify_closed_form(n, 12) for n in range(3, 200, 2)))
random.seed(20261220)
ok = True
for _ in range(40):
    n = random.choice([i for i in range(3, 1000, 2)])
    tr = trajectory(n)
    L = random.randint(1, min(8, tr["steps"]))
    pre = list(tr["witness_sequence"][:L])
    n0, mod = realize_prefix(pre)
    if not verify_realization(pre, n0) or n % mod != n0 % mod or n0 > n:
        ok = False
check("realizability round-trips (40 random prefixes)", ok)
check("all-ones k=1..12 minimal realizer 2^(k+1)-1",
      all(all_ones_minimal(k)[0] == 2 ** (k + 1) - 1 for k in range(1, 13)))
check("all-ones k=1..12 verify by engine",
      all(verify_realization([1] * k, 2 ** (k + 1) - 1) for k in range(1, 13)))
check("log2(3) threshold constant", abs(LOG2_3 - 1.5849625007) < 1e-9)
print("SMOKE_RESULT", "PASS" if not fails else "FAIL", "fails=", fails)
sys.exit(0 if not fails else 1)
