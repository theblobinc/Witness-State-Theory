import json, sys
sys.path.insert(0, "src")
from lie_snf import analyse_snf, int_struct, bracket_map, adjoint_map, ALG, rank, centre_basis, derived_basis, struct

EXPECTED = {'sl3:bracket': {'diag': [1, 1, 1, 1, 1, 1, 1, 1], 'rank': 8, 'exceptional': []}, 'sl3:adjoint': {'diag': [1, 1, 1, 1, 1, 1, 1, 3], 'rank': 8, 'exceptional': [3]}, 'sl2:bracket': {'diag': [1, 2, 2], 'rank': 3, 'exceptional': [2]}, 'sl2:adjoint': {'diag': [1, 1, 2], 'rank': 3, 'exceptional': [2]}, 'heisenberg3:bracket': {'diag': [1, 0, 0], 'rank': 1, 'exceptional': []}, 'heisenberg3:adjoint': {'diag': [1, 1, 0], 'rank': 2, 'exceptional': []}, 'abelian3:bracket': {'diag': [0, 0, 0], 'rank': 0, 'exceptional': []}, 'abelian3:adjoint': {'diag': [0, 0, 0], 'rank': 0, 'exceptional': []}, 'affine2:bracket': {'diag': [1], 'rank': 1, 'exceptional': []}, 'affine2:adjoint': {'diag': [1, 1], 'rank': 2, 'exceptional': []}, 'borel2:bracket': {'diag': [2], 'rank': 1, 'exceptional': [2]}, 'borel2:adjoint': {'diag': [2, 2], 'rank': 2, 'exceptional': [2]}}
PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]
fails = 0; profiles = {}
for name in ALG:
    got = analyse_snf(name)
    C = int_struct(name)
    for kind, M in (("bracket", bracket_map(C)), ("adjoint", adjoint_map(C))):
        key = f"{name}:{kind}"; exp = EXPECTED[key]; g = got[kind]
        profiles[key] = g["diag"]
        if g["diag"] != exp["diag"] or g["rank"] != exp["rank"] or g["exceptional"] != exp["exceptional"]:
            fails += 1; print("MISMATCH", key, g, exp)
        if not (g["umv_ok"] and g["unimodular"] and g["divisibility"]):
            fails += 1; print("CERT FAIL", key, g)
        nz = [d for d in g["diag"] if d != 0]
        for p in PRIMES:
            pred = sum(1 for d in nz if d % p != 0)
            if rank([list(r) for r in M], p) != pred:
                fails += 1; print("RANK PRED FAIL", key, p)
    # mod-p structural cross-checks against the engine at p in {2,3,5}
    for p in (2, 3, 5):
        Cp = struct(ALG[name], p)
        if len(derived_basis(Cp, p)) != rank([list(r) for r in bracket_map(C)], p):
            fails += 1; print("DERIVED != BRACKET RANK", name, p)
        if len(centre_basis(Cp, p)) != len(C) - rank([list(r) for r in adjoint_map(C)], p):
            fails += 1; print("CENTRE != ADJOINT NULLITY", name, p)
outj = {"failures": fails, "maps": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
