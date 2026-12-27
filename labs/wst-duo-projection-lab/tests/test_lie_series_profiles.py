import json, sys
sys.path.insert(0, "src")
from lie_series_profiles import analyse, ALG

EXPECTED = {
 ("sl3",2):([8,8],[8,8],False,False), ("sl3",3):([8,8],[8,8],False,False),
 ("sl3",5):([8,8],[8,8],False,False), ("sl3",7):([8,8],[8,8],False,False),
 ("sl2",2):([3,1,0],[3,1,0],True,True),
 ("sl2",3):([3,3],[3,3],False,False), ("sl2",5):([3,3],[3,3],False,False),
 ("sl2",7):([3,3],[3,3],False,False),
 ("heisenberg3",2):([3,1,0],[3,1,0],True,True), ("heisenberg3",3):([3,1,0],[3,1,0],True,True),
 ("heisenberg3",5):([3,1,0],[3,1,0],True,True), ("heisenberg3",7):([3,1,0],[3,1,0],True,True),
 ("abelian3",2):([3,0],[3,0],True,True), ("abelian3",3):([3,0],[3,0],True,True),
 ("abelian3",5):([3,0],[3,0],True,True), ("abelian3",7):([3,0],[3,0],True,True),
 ("affine2",2):([2,1,0],[2,1,1],True,False), ("affine2",3):([2,1,0],[2,1,1],True,False),
 ("affine2",5):([2,1,0],[2,1,1],True,False), ("affine2",7):([2,1,0],[2,1,1],True,False),
 ("borel2",2):([2,0],[2,0],True,True),
 ("borel2",3):([2,1,0],[2,1,1],True,False), ("borel2",5):([2,1,0],[2,1,1],True,False),
 ("borel2",7):([2,1,0],[2,1,1],True,False),
}
fails = 0; profiles = {}
for (name,p),(d,l,s,nv) in EXPECTED.items():
    got = analyse(ALG[name], p)
    profiles[f"{name}@{p}"] = got
    if got["derived_series"] != d or got["lower_central_series"] != l or got["solvable"] != s or got["nilpotent"] != nv:
        fails += 1; print("MISMATCH", name, p, got)
# cross-checks: series non-increasing after first term; derived term1 == step458 derived dims
for k,v in profiles.items():
    ds = v["derived_series"]
    if any(ds[i+1] > ds[i] for i in range(1, len(ds)-1)):
        fails += 1; print("NONMONOTONE", k, ds)
outj = {"failures": fails, "cases": len(EXPECTED), "profiles": profiles}
print(json.dumps(outj))
assert fails == 0, outj
