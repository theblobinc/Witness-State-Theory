#!/usr/bin/env python3
import json, os
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
for n in (19, 25):
    d = json.load(open(f"{LAB}/results/step{n}_receipt.json"))
    for k in ("wl_lean_err", "dim_lean_err"):
        if d.get(k): print(f"step{n} {k}:", d[k][:700].replace("\n", " | "))
src = open(f"{LAB}/lean/ProjectionFibres.lean").read()
import re
for name in ("duo_interp_comp", "duo_interp_comp_eq", "rot_quarter", "staged_witnessed_coarsens", "id_stage"):
    idx = src.find(name)
    print(name, "at", idx, repr(src[max(0,idx-120):idx+40]) if idx >= 0 else "")
print("namespaces:", src.count("namespace"), "ends:", src.count("end DuoProj"))
lie = open(f"{LAB}/lean/WitnessedLie/Foundations.lean").read()
for name in ("wl020_bit_bound_27", "wl026_quotient_add_welldef", "wl017_residue_mul_welldef"):
    print(name, "in lie file:", name in lie)
