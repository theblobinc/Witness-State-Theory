LAB="/datastore2/xavi-wg/math/wst-duo-projection-lab"
t=open(LAB+"/results/step144_dim_lean_output.txt").read()
lines=t.splitlines()
errs=[l for l in lines if "error" in l.lower()]
print("NERR", len(errs))
for l in errs[:12]: print(l[:400])
print("PROBE144ERR_DONE")
