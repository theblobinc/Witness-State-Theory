#!/usr/bin/env python3
"""Validation driver for the WCAS compiled kernels — runs on prod3.
Builds both kernels with gcc -O3, runs every validation gate against the
Python references, benchmarks, and writes validation_results.json beside
itself. Prints a compact summary."""
import json, os, subprocess, sys, time

D = os.path.dirname(os.path.abspath(__file__))

def run(argv, timeout=1200):
    t0 = time.time()
    p = subprocess.run(argv, capture_output=True, text=True, timeout=timeout)
    return p.stdout.strip(), p.stderr.strip(), p.returncode, time.time() - t0

def jrun(argv, timeout=1200):
    out, err, rc, dt = run(argv, timeout)
    if rc != 0:
        raise RuntimeError("cmd failed %s rc=%d err=%s" % (argv, rc, err[:300]))
    return json.loads(out), dt

res = {"host": os.uname().nodename, "dir": D}
# build into a node-local dir: the recurrence share is mounted noexec.
BD = "/tmp/wcas-kernels-build"
os.makedirs(BD, exist_ok=True)
for name, src in (("collatz_kernel", "collatz_kernel.c"), ("cartan_kernel", "cartan_kernel.c")):
    out, err, rc, dt = run(["gcc", "-O3", "-o", os.path.join(BD, name), os.path.join(D, src), "-lm"])
    res["build_" + name] = {"rc": rc, "err": err[:300]}
    if rc != 0:
        print(json.dumps(res, indent=1)); sys.exit(1)

CK = os.path.join(BD, "collatz_kernel"); TK = os.path.join(BD, "cartan_kernel")

# --- Collatz gate 1: the Python-verified segment ---
c1, _ = jrun([CK, "73800003", "74000001"])
p1, pdt1 = jrun(["python3", os.path.join(D, "ref_collatz.py"), "73800003", "74000001"])
def collatz_match(c, p):
    return (c["N"] == p["N"] and c["a_prev_eq1"] == p["a_prev_eq1"] and
            c["a_prev_gt1"]["count"] == p["a_prev_gt1"]["count"] and
            c["a_prev_gt1"]["smin"] == p["a_prev_gt1"]["smin"])
res["collatz_gate_segment"] = {"C": c1, "python": p1, "match": collatz_match(c1, p1),
                              "gate_values_ok": (c1["a_prev_eq1"]["count"] == 30461 and
                                                 c1["a_prev_eq1"]["smin"] == 3 and
                                                 c1["a_prev_eq1"]["counterexamples_s_le2"] == 0 and
                                                 c1["N"] == 100000)}
# --- Collatz gate 2: fresh segment ---
c2, _ = jrun([CK, "74000003", "74040001"])
p2, _ = jrun(["python3", os.path.join(D, "ref_collatz.py"), "74000003", "74040001"])
res["collatz_fresh_segment"] = {"C": c2, "python": p2, "match": collatz_match(c2, p2)}
# --- Collatz bench: 2,000,000 starts ---
cb, _ = jrun([CK, "74000003", str(74000003 + 2 * (2000000 - 1))])
res["collatz_bench_2M"] = cb
res["collatz_python_rate_seg1"] = p1.get("starts_per_sec")

# --- Cartan gates ---
pref, pcdt = jrun(["python3", os.path.join(D, "ref_cartan.py")], timeout=1800)
res["cartan_python_ref"] = pref
res["cartan_python_seconds_total"] = round(pcdt, 2)
def det(mode_args):
    v, _ = jrun([TK] + mode_args)
    return v
A412 = det(["det", "A", "412"]); D413 = det(["det", "D", "413"])
A411 = det(["det", "A", "411"]); D412 = det(["det", "D", "412"])
mA412 = det(["minor", "A", "412", "0", "411"]); mD413 = det(["minor", "D", "413", "0", "412"])
mA411 = det(["minor", "A", "411", "0", "410"])
pr1 = det(["principal", "D", "413", "412"]); pr0 = det(["principal", "D", "413", "0"])
from math import gcd
C = {"A412_det": A412["det"], "A412_gf2_rank": A412["gf2_rank"], "A412_seconds": A412["seconds"],
     "D413_det": D413["det"], "D413_gf2_rank": D413["gf2_rank"], "D413_seconds": D413["seconds"],
     "A412_minor_0_411": mA412["value"], "D413_minor_0_412": mD413["value"],
     "D413_principal_del412": pr1["value"], "D413_principal_del0": pr0["value"],
     "D413_cofactor_gcd": gcd(pr1["value"], pr0["value"]),
     "A411_det": A411["det"], "A411_minor_0_410": mA411["value"],
     "D412_det": D412["det"], "D412_gf2_rank": D412["gf2_rank"]}
res["cartan_C"] = C
keys = ["A412_det", "A412_minor_0_411", "D413_det", "D413_minor_0_412", "D413_principal_del412",
        "D413_principal_del0", "D413_cofactor_gcd", "D413_gf2_rank", "A411_det", "A411_minor_0_410",
        "D412_det", "D412_gf2_rank"]
res["cartan_match_all"] = all(C[k] == pref[k] for k in keys)
res["cartan_gate_values_ok"] = (C["A412_det"] == 413 and C["D413_det"] == 4 and C["D413_gf2_rank"] == 412 and
                                C["A411_det"] == 412 and C["D412_det"] == 4 and C["D412_gf2_rank"] == 410)
res["verdict"] = ("BOTH_KERNELS_VALIDATED" if (res["collatz_gate_segment"]["match"] and
                    res["collatz_gate_segment"]["gate_values_ok"] and res["collatz_fresh_segment"]["match"] and
                    res["cartan_match_all"] and res["cartan_gate_values_ok"]) else "VALIDATION_FAILURE")
open(os.path.join(D, "validation_results.json"), "w").write(json.dumps(res, indent=1))
print(json.dumps({"verdict": res["verdict"],
                  "collatz_gate_match": res["collatz_gate_segment"]["match"],
                  "collatz_fresh_match": res["collatz_fresh_segment"]["match"],
                  "collatz_C_rate": c1["starts_per_sec"], "collatz_py_rate": p1.get("starts_per_sec"),
                  "cartan_match_all": res["cartan_match_all"],
                  "cartan_C_A412_seconds": C["A412_seconds"], "cartan_py_total_seconds": res["cartan_python_seconds_total"]}))
