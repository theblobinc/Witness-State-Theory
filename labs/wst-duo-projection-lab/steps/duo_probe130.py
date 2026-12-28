import subprocess
for f in ["/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step130_dim_lean_output.txt","/datastore2/xavi-wg/math/wst-duo-projection-lab/results/lie_algebra/step130_wl_lean_output.txt"]:
    txt=open(f).read()
    errs=[l for l in txt.splitlines() if "error" in l.lower()]
    print(f, "ERRORS", len(errs))
    for l in errs[:20]: print(l[:400])
