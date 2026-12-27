"""Run 767 prod3 arms 7+8 FIXED drivers (run on prod3 via ssh from prod4).
Arm 8 fix vs run 766: every operand is explicitly 1-D per column, values are
reduced mod 1,000,003 after each step (no int64 overflow), and each stage is
wrapped separately so a failure names its stage instead of aborting the bench.
Arm 7 fix vs run 766: tiny prompt, options num_predict=32, timeout 45 s,
stream=False; probe only (candidates still need prod4 exact verification).
Prints one JSON summary line."""
import json, time, urllib.request, socket
out = {"host": socket.gethostname()}
try:
    import numpy as np
    rng = np.random.default_rng(767)
    N, L, MOD = 4096, 200, 1000003
    a = rng.integers(1, 10**6, size=(N, L), dtype=np.int64)
    b = rng.integers(1, 10**3, size=(N, L), dtype=np.int64)
    ops = rng.integers(0, 4, size=(N, L), dtype=np.int64)
    def run_np():
        x = a[:, 0].copy()
        for j in range(L):
            o = ops[:, j]; y = b[:, j]
            x = np.where(o == 0, x + y, np.where(o == 1, np.abs(x - y) + 1,
                np.where(o == 2, (x * y) % MOD, np.maximum(x // np.maximum(y, 1), 1)))) % MOD
        return int(x.sum() % MOD)
    t0 = time.time(); r1 = run_np(); t_np = time.time() - t0
    out["cpu_numpy"] = {"s": round(t_np, 3), "programs_per_s": round(N / t_np, 1), "checksum": r1}
    try:
        import torch
        out["torch_cuda"] = bool(torch.cuda.is_available())
        if torch.cuda.is_available():
            A = torch.tensor(a, device="cuda"); B = torch.tensor(b, device="cuda"); O = torch.tensor(ops, device="cuda")
            def run_t():
                x = A[:, 0].clone()
                for j in range(L):
                    o = O[:, j]; y = B[:, j]
                    x = torch.where(o == 0, x + y, torch.where(o == 1, torch.abs(x - y) + 1,
                        torch.where(o == 2, (x * y) % MOD, torch.clamp(x // torch.clamp(y, min=1), min=1)))) % MOD
                return int(x.sum().item() % MOD)
            run_t(); torch.cuda.synchronize(); t0 = time.time(); r2 = run_t(); torch.cuda.synchronize(); t_g = time.time() - t0
            out["gpu_torch"] = {"s": round(t_g, 3), "programs_per_s": round(N / t_g, 1), "checksum_match": r2 == r1}
    except Exception as e:
        out["gpu_error"] = repr(e)[:200]
except Exception as e:
    out["bench_error"] = repr(e)[:200]
probes = []
for pid, starts, targets in [("scored_0774", [3, 5], [54321, 98765]), ("scored_0258", [2, 7], [12345, 67890]), ("scored_0269", [4, 9], [22222, 33333])]:
    prompt = f"Targets {targets} from starts {starts} using + - * /. Reply ONLY a JSON list of up to 5 useful intermediate integers."
    body = json.dumps({"model": "qwen2.5-coder:prod3-cpu-legacy-3b", "prompt": prompt, "stream": False,
                       "options": {"num_predict": 32, "temperature": 0}}).encode()
    t0 = time.time()
    try:
        req = urllib.request.Request("http://localhost:11434/api/generate", data=body, headers={"Content-Type": "application/json"})
        with urllib.request.urlopen(req, timeout=45) as resp:
            d = json.loads(resp.read())
        probes.append({"pid": pid, "s": round(time.time() - t0, 1), "response": str(d.get("response", ""))[:200]})
    except Exception as e:
        probes.append({"pid": pid, "s": round(time.time() - t0, 1), "error": repr(e)[:150]})
out["ml_probes"] = probes
print("PROD3_767", json.dumps(out), flush=True)
print("DONE767_PROD3", flush=True)
