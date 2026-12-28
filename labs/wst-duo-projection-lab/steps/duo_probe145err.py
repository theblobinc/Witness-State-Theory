LAB="/datastore2/xavi-wg/math/wst-duo-projection-lab"
txt=open(LAB+"/results/lie_algebra/step145_wl_lean_output.txt").read()
lines=[l for l in txt.splitlines() if "error" in l.lower()]
for l in lines[:12]: print(l[:300])
print("ERRCOUNT", len(lines))
print("PROBE145ERR_DONE")
