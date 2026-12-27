"""Run 766 prod3 arms 7+8 probe/benchmark (runs ON prod3 via ssh from prod4).
Arm 8 GPU: batched program-verification throughput, CPU numpy vs GPU torch
(if available), on random instruction batches drawn from a fixed seed.
Arm 7 ML/router: ollama (qwen2.5-coder:prod3-cpu-legacy-3b) is asked, for 3
sample puzzles, to propose intermediate values; outputs recorded verbatim
(candidate-generation probe; any candidate still needs the exact verifier
on prod4 before it counts). Prints one JSON summary line."""
import json, time, urllib.request
out = {"host": None}
import socket; out["host"] = socket.gethostname()
# GPU benchmark
try:
    import numpy as np
    rng = np.random.default_rng(766)
    N, L = 4096, 200
    a = rng.integers(1, 10**6, size=(N, L)); b = rng.integers(1, 10**3, size=(N, L)); ops = rng.integers(0, 4, size=(N, L))
    def run_np():
        x = a.copy()
        for j in range(L):
            o = ops[:, j]; y = b[:, j]
            x = np.where(o == 0, x + y, np.where(o == 1, np.abs(x - y) + 1, np.where(o == 2, x * y, np.maximum(x // np.maximum(y, 1), 1))))
        return int(x.sum() % 1000003)
    t0 = time.time(); r1 = run_np(); t_np = time.time() - t0
    out["cpu_numpy"] = {"s": round(t_np, 3), "programs_per_s": round(N / t_np, 1), "checksum": r1}
    try:
        import torch
        out["torch_cuda"] = bool(torch.cuda.is_available())
        if torch.cuda.is_available():
            A = torch.tensor(a, device="cuda"); B = torch.tensor(b, device="cuda"); O = torch.tensor(ops, device="cuda")
            def run_t():
                x = A.clone()
                for j in range(L):
                    o = O[:, j]; y = B[:, j]
                    x = torch.where(o == 0, x + y, torch.where(o == 1, torch.abs(x - y) + 1, torch.where(o == 2, x * y, torch.clamp(x // torch.clamp(y, min=1), min=1))))
                return int((x % 1000003).sum().item())
            run_t(); torch.cuda.synchronize(); t0 = time.time(); r2 = run_t(); torch.cuda.synchronize(); t_g = time.time() - t0
            out["gpu_torch"] = {"s": round(t_g, 3), "programs_per_s": round(N / t_g, 1), "checksum_match": r2 == r1}
    except Exception as e:
        out["gpu_error"] = repr(e)[:200]
except Exception as e:
    out["bench_error"] = repr(e)[:200]
# ML/router probe
probes = []
for pid, starts, targets in [("scored_0774", [3, 5], [988676940988314130 % 100000, 54321]), ("scored_0258", [2, 7], [12345, 67890]), ("scored_0269", [4, 9], [22222, 33333])]:
    prompt = (f"Elf calculator puzzle {pid}: starting values {starts}, targets {targets}. "
              "Suggest up to 5 intermediate integer values that would help build the targets with + - * / . Reply with only a JSON list of integers.")
    body = json.dumps({"model": "qwen2.5-coder:prod3-cpu-legacy-3b", "prompt": prompt, "stream": False}).encode()
    t0 = time.time()
    try:
        req = urllib.request.Request("http://localhost:11434/api/generate", data=body, headers={"Content-Type": "application/json"})
        with urllib.request.urlopen(req, timeout=120) as resp:
            d = json.loads(resp.read())
        probes.append({"pid": pid, "s": round(time.time() - t0, 1), "response": str(d.get("response", ""))[:300]})
    except Exception as e:
        probes.append({"pid": pid, "s": round(time.time() - t0, 1), "error": repr(e)[:150]})
out["ml_probes"] = probes
print("PROD3_766", json.dumps(out), flush=True)
print("DONE766_PROD3", flush=True)
