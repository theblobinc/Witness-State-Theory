import sys, json
sys.path.insert(0, "src")
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)
S = json.load(open("results/lie_algebra/structural_scan.json"))
for p, inv in S["sl2"].items():
    pi = int(p)
    check(f"sl2 p={p} centre dim {'1' if pi==2 else '0'}",
          inv["centre_dim"] == (1 if pi == 2 else 0))
    check(f"sl2 p={p} derived dim {'1' if pi==2 else '3'}",
          inv["derived_dim"] == (1 if pi == 2 else 3))
    check(f"sl2 p={p} killing rank {'0' if pi==2 else '3'}",
          inv["killing_rank"] == (0 if pi == 2 else 3))
for p, inv in S["heisenberg"].items():
    check(f"heisenberg p={p} centre 1 derived 1 killing 0",
          inv["centre_dim"] == 1 and inv["derived_dim"] == 1
          and inv["killing_rank"] == 0)
for p, inv in S["sl3"].items():
    pi = int(p)
    check(f"sl3 p={p} centre dim {'1' if pi==3 else '0'} (scalar centre at p=3)",
          inv["centre_dim"] == (1 if pi == 3 else 0))
    check(f"sl3 p={p} derived dim 8", inv["derived_dim"] == 8)
for p, inv in S["abelian3"].items():
    check(f"abelian3 p={p} centre 3 derived 0",
          inv["centre_dim"] == 3 and inv["derived_dim"] == 0)
for p, inv in S["nonab2"].items():
    check(f"nonab2 p={p} centre 0 derived 1",
          inv["centre_dim"] == 0 and inv["derived_dim"] == 1)
check("sl2 p=2 reduction fibres: box 5^3, max fibre 27, min bits 5",
      S["sl2"]["2"]["reduction_fibres"]["max_fibre"] == 27
      and S["sl2"]["2"]["reduction_fibres"]["min_bits_fixed_length"] == 5)
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
