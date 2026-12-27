#!/usr/bin/env python3
import pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
for n in (378,375,369,372):
    h=sorted((LAB/"lean").glob(f"step{n}_*.lean"))
    txt=h[0].read_text()
    if txt.lstrip().startswith("/*"):
        e=txt.find("*/")
        if e>=0: txt=txt[e+2:]
    (LAB/f"results/step442_seg{n}.txt").write_text(txt)
    print(n, h[0].name, len(txt))
errs=(LAB/"results/step441_errors.txt").read_text()
(LAB/"results/step442_errcount.txt").write_text(str(len(errs))+"\n"+errs[:3000])
print("errs", len(errs))
