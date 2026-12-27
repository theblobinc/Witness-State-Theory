"""Cross-domain benchmarks A-L (ROADMAP stage 012), synthetic/controlled data only.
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
