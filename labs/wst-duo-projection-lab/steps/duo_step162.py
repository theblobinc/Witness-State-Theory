import json, hashlib, math, subprocess, sys, os
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"

SRC = '''"""Cross-domain benchmarks A-L (ROADMAP stage 012), synthetic/controlled data only.
Each track is a finite domain with a projection and a supplementary witness;
the generic engine computes max fibre cardinality, the exact fixed-length
witness cost ceil(log2(max fibre)) (set semantics, A.2), and whether the
supplementary witness refines every fibre to a singleton. No live production
policy is touched (directive section 13)."""
import math

def benchmark(domain, proj, supp=None):
    fibres = {}
    for x in domain:
        fibres.setdefault(proj(x), []).append(x)
    maxf = max(len(v) for v in fibres.values())
    bits = 0 if maxf <= 1 else math.ceil(math.log2(maxf))
    wit_singleton = None
    if supp is not None:
        wf = {}
        for x in domain:
            wf.setdefault((proj(x), supp(x)), []).append(x)
        wit_singleton = all(len(v) == 1 for v in wf.values())
    return {"domain_size": len(set(domain)), "max_fibre": maxf,
            "min_bits": bits, "witness_singleton": wit_singleton}

def all_benchmarks():
    B = {}
    d = [(0, "a"), (0, "b"), (0, "c"), (1, "a"), (1, "b")]
    B["A_wst_collapse"] = benchmark(d, lambda x: x[0], lambda x: x[1])
    d = [(x, t) for x in (0, 1) for t in range(4)]
    B["B_string_reference_compact"] = benchmark(d, lambda x: x[0], lambda x: x[1])
    d = [(a, b) for a in (0, 1) for b in (0, 1)]
    B["C_quantum_partial_trace_analogue"] = benchmark(d, lambda x: x[0], lambda x: x[1])
    B["D_wgrnn_hidden_to_output"] = benchmark(d, lambda x: x[0], lambda x: x[1])
    d = [(i,) for i in range(8)]
    B["E_wgfaiss_quantization"] = benchmark(d, lambda x: x[0] // 4, lambda x: x[0] % 4)
    d = [(k, p) for k in (0, 1) for p in range(3)]
    B["F_xavi_memory_retrieval"] = benchmark(d, lambda x: x[0], lambda x: x[1])
    d = [(t, k, m) for t in (0, 1) for k in range(3) for m in (0, 1)]
    B["G_music_feature_projection"] = benchmark(d, lambda x: x[0], lambda x: (x[1], x[2]))
    d = [(x, y, z) for x in (0, 1) for y in (0, 1) for z in (0, 1)]
    B["H_polygonal_projection"] = benchmark(d, lambda x: (x[0], x[1]), lambda x: x[2])
    d = [(n,) for n in range(1, 9)]
    B["I_collatz_residue"] = benchmark(d, lambda x: x[0] % 3, lambda x: x[0] // 3)
    d = [(a, b) for a in range(3) for b in range(3)]
    B["J_prize_calculator_history"] = benchmark(d, lambda x: x[0] + x[1], lambda x: x[0])
    d = [(i,) for i in range(16)]
    B["K_general_compression"] = benchmark(d, lambda x: x[0] // 4, lambda x: x[0] % 4)
    d = [(a, b) for a in (0, 1) for b in (0, 1)]
    single = benchmark(d, lambda x: x[0], lambda x: x[1])
    stack = benchmark(d, lambda x: (x[0], x[1]))
    B["L_temporal_event_reconstruction"] = {
        "single_time": single, "observability_stack_swap": stack,
        "note": "swap dynamics: the 2-step stack observes (x0, x1_after_swap) = both coordinates; scoped ABSTRACT STACK MODEL / A.3 echelon scope (Rev 158)"}
    return B
'''

TESTS = '''import sys
sys.path.insert(0, "src")
from cross_domain import all_benchmarks
B = all_benchmarks()
exp = {"A_wst_collapse": (3, 2), "B_string_reference_compact": (4, 2),
 "C_quantum_partial_trace_analogue": (2, 1), "D_wgrnn_hidden_to_output": (2, 1),
 "E_wgfaiss_quantization": (4, 2), "F_xavi_memory_retrieval": (3, 2),
 "G_music_feature_projection": (6, 3), "H_polygonal_projection": (2, 1),
 "I_collatz_residue": (3, 2), "J_prize_calculator_history": (3, 2),
 "K_general_compression": (4, 2)}
fails = 0
for k, (mf, bits) in exp.items():
    r = B[k]
    ok = r["max_fibre"] == mf and r["min_bits"] == bits and r["witness_singleton"] is True
    print(("PASS " if ok else "FAIL ") + k, r)
    fails += 0 if ok else 1
L = B["L_temporal_event_reconstruction"]
ok = L["single_time"]["max_fibre"] == 2 and L["observability_stack_swap"]["max_fibre"] == 1 and L["observability_stack_swap"]["min_bits"] == 0
print(("PASS " if ok else "FAIL ") + "L_temporal_event_reconstruction", L)
fails += 0 if ok else 1
print(f"TOTAL {12-fails} PASS / {fails} FAIL")
sys.exit(1 if fails else 0)
'''

os.makedirs(LAB + "/src", exist_ok=True)
os.makedirs(LAB + "/tests", exist_ok=True)
os.makedirs(LAB + "/results", exist_ok=True)
open(LAB + "/src/cross_domain.py", "w").write(SRC)
open(LAB + "/tests/test_cross_domain.py", "w").write(TESTS)
sys.path.insert(0, LAB + "/src")
import importlib.util
spec = importlib.util.spec_from_file_location("cross_domain", LAB + "/src/cross_domain.py")
mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod)
B = mod.all_benchmarks()
json.dump(B, open(LAB + "/results/cross_domain_benchmarks.json", "w"), indent=1)
r = subprocess.run([sys.executable, LAB + "/tests/test_cross_domain.py"],
                   cwd=LAB, capture_output=True, text=True)
ok = r.returncode == 0 and "12 PASS / 0 FAIL" in r.stdout
receipt = {"step": 162, "directive_item": "ROADMAP stage 012 cross-domain benchmarks A-L (synthetic/controlled only)",
           "tests_rc": r.returncode, "benchmarks_ok": ok,
           "src_sha256": hashlib.sha256(SRC.encode()).hexdigest(),
           "tracks": sorted(B.keys())}
sp = LAB + "/STATE.md"; st = open(sp).read()
entry = ("\n## Rev 161 - 2026-12-21 (step 162, ROADMAP stage 012 cross-domain benchmarks A-L)\n"
 "- src/cross_domain.py + tests/test_cross_domain.py (12 PASS / 0 FAIL on prod4): synthetic finite benchmarks for all twelve tracks A-L (WST collapse, string-reference compact, quantum partial-trace analogue (classical bit model, labelled analogue only), WG-RNN hidden->output, WG-FAISS quantization, Xavi Memory retrieval, music features, polygonal projection, Collatz residue, Prize calculator-history, general compression, temporal event reconstruction). Each reports domain size, max fibre, exact min_bits = ceil(log2(max fibre)) under set semantics (A.2), and supplementary-witness singleton refinement (all True). Temporal track L scoped ABSTRACT STACK MODEL / A.3 echelon scope (Rev 158). No live production policy touched.\n"
 "- Verdict: EXTENDING - benchmarks instantiate the already-proved finite bound across domains; no hypothesis discharged, no gap closed. Core question served: M(P,X,C) finite-domain bound, portability across domains (Q10 framing kept distinct per track). Classification: computationally verified within stated bounds. S54.1 still provisional (NOT-FOUND-IN-TREE, Rev 154). Next: stage 013 Lean formalization consolidation / Gaussian elimination open target; stage 014 release packaging (B.11 items: manuscript build-log check, STATE head); WL mirror of RREF bridge queued.\n")
if "## Rev 161" not in st:
    open(sp, "w").write(st + entry)
receipt["state_rev161"] = "## Rev 161" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step162_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("benchmarks_ok", "tests_rc", "state_rev161")}))
print(r.stdout[-500:])
