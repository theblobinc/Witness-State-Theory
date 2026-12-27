import json, sys
sys.path.insert(0, "src")
from lie_der4adj import analyse_der4adj, ALG

EXPECTED = {('sl3', 2): (0, 8, 8, 8, 8, 8, 0, 8, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4, 32), ('sl3', 3): (1, 8, 8, 8, 8, 8, 0, 7, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4, 32), ('sl3', 5): (0, 8, 8, 8, 8, 8, 0, 8, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4, 32), ('sl3', 7): (0, 8, 8, 8, 8, 8, 0, 8, (4, 4, 4, 4, 4, 4, 4, 4), 4, 4, 32), ('sl2', 2): (1, 1, 6, 6, 6, 6, 0, 5, (2, 2, 3, 3, 3, 3), 2, 3, 16), ('sl2', 3): (0, 3, 3, 3, 3, 3, 0, 3, (2, 2, 2), 2, 2, 6), ('sl2', 5): (0, 3, 3, 3, 3, 3, 0, 3, (2, 2, 2), 2, 2, 6), ('sl2', 7): (0, 3, 3, 3, 3, 3, 0, 3, (2, 2, 2), 2, 2, 6), ('heisenberg3', 2): (1, 1, 6, 6, 6, 6, 0, 5, (2, 2, 3, 3, 3, 3), 2, 3, 16), ('heisenberg3', 3): (1, 1, 6, 6, 6, 6, 0, 5, (2, 2, 3, 3, 3, 3), 2, 3, 16), ('heisenberg3', 5): (1, 1, 6, 6, 6, 6, 0, 5, (2, 2, 3, 3, 3, 3), 2, 3, 16), ('heisenberg3', 7): (1, 1, 6, 6, 6, 6, 0, 5, (2, 2, 3, 3, 3, 3), 2, 3, 16), ('abelian3', 2): (3, 0, 9, 9, 9, 9, 1, 8, (0, 4, 4, 4, 4, 4, 4, 4, 4), 0, 4, 32), ('abelian3', 3): (3, 0, 9, 9, 10, 10, 0, 8, (1, 1, 4, 4, 4, 4, 4, 4, 4, 4), 1, 4, 34), ('abelian3', 5): (3, 0, 9, 9, 9, 9, 1, 8, (0, 4, 4, 4, 4, 4, 4, 4, 4), 0, 4, 32), ('abelian3', 7): (3, 0, 9, 9, 9, 9, 1, 8, (0, 4, 4, 4, 4, 4, 4, 4, 4), 0, 4, 32), ('affine2', 2): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1, 2), ('affine2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1, 2), ('affine2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1, 2), ('affine2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1, 2), ('borel2', 2): (2, 0, 4, 7, 10, 10, 0, 8, (2, 2, 2, 2, 2, 4, 4, 4, 4, 5), 2, 5, 31), ('borel2', 3): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1, 2), ('borel2', 5): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1, 2), ('borel2', 7): (0, 1, 2, 2, 2, 2, 0, 1, (1, 1), 1, 1, 2)}
fails = 0; profiles = {}
for (name,p),exp in EXPECTED.items():
    got = analyse_der4adj(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    tup = (got["centre_dim"], got["derived_dim"], got["der_dim"], got["der2_dim"], got["der3_dim"], got["der4_dim"], got["der4_centre_dim"], got["der4_derived_dim"], tuple(got["der4_adj_ranks"]), got["der4_adj_min"], got["der4_adj_max"], got["der4_adj_sum"])
    if tup != exp:
        fails += 1; print("MISMATCH", name, p, tup, exp)
    if got["der4_adj_ranks"].count(0) < got["der4_centre_dim"]:
        fails += 1; print("CENTRE-ZERO FAIL", name, p)
    if got["der4_adj_ranks"] != sorted(got["der4_adj_ranks"]):
        fails += 1; print("SORT FAIL", name, p)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
