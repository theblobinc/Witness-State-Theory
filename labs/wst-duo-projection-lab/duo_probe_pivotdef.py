LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
src = open(LAB + "/lean/ProjectionFibres.lean").read().splitlines()
for i, l in enumerate(src):
    if any(t in l for t in ("def pivotStack", "def stackRank", "def dUnresolved", "theorem stackRank_zero", "theorem stackRank_succ", "theorem stackRank_mono")):
        print("LINE", i + 1)
        for j in range(i, min(i + 14, len(src))):
            print(j + 1, src[j][:180])
        print("---")
