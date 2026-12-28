import pathlib
LAB=pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
out=(LAB/"results/lie_algebra/step131_wl_lean_output.txt").read_text()
for ln in out.splitlines():
    if "error" in ln: print("ERR:", ln[:400])
