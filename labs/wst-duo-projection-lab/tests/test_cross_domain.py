import sys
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
