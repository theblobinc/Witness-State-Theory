import sys, os
sys.path.insert(0, "/datastore2/xavi-wg/math/wst-duo-projection-lab/src")
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
txt = open(LAB + "/results/step159_dim_lean_output.txt").read()
errs = [l for l in txt.splitlines() if "error" in l.lower()]
print("ERROR_LINES", len(errs))
for l in errs[:40]: print("ERR:", l[:300])
# context around first error line numbers
import re
for l in errs[:3]:
    m = re.search(r":(\d+):(\d+):", l)
    if m:
        ln = int(m.group(1))
        src = open(LAB + "/lean/ProjectionFibres.lean").read().splitlines()
        print("NOTE current file is restored; line refers to pre-restore numbering")
        break
try:
    import exact_matrix as EM
    print("EM_NAMES", [n for n in dir(EM) if not n.startswith("_")][:60])
    from fractions import Fraction
    M = EM.Mat([[Fraction(1), Fraction(0)], [Fraction(1), Fraction(0)]])
    print("MAT_METHODS", [n for n in dir(M) if not n.startswith("_")])
    for meth in ("rref", "rank", "pivots", "rref_pivots"):
        if hasattr(M, meth):
            v = getattr(M, meth)
            try:
                out = v() if callable(v) else v
                print("CALL", meth, type(out), str(out)[:300])
            except Exception as e:
                print("CALL", meth, "EXC", e)
    if hasattr(EM, "rref_pivots"):
        print("EM_RREF_PIVOTS", EM.rref_pivots([[1,0],[1,0]]))
except Exception as e:
    print("EM_EXC", e)
print("PROBE159ERR_DONE")
