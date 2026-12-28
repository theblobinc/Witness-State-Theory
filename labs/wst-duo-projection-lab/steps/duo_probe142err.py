p="/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step142_dim_lean_output.txt"
for i,l in enumerate(open(p),1):
    if "error" in l: print(i, l.rstrip()[:400], flush=True)
p2="/datastore2/xavi-wg/math/wst-duo-projection-lab/results/lie_algebra/step142_wl_lean_output.txt"
try:
    for i,l in enumerate(open(p2),1):
        if "error" in l: print("WL", i, l.rstrip()[:400], flush=True)
except Exception as e: print("WL read err", e)
print("ERRPROBE_DONE")
