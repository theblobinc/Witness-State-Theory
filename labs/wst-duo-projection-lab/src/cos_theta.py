
import math, random

MS = [8, 12, 24, 36, 72, 360]

def sign_sin(k, M):
    if k == 0 or k == M // 2:
        return 0
    return 1 if k < M // 2 else -1

def cos_key(k, M):
    return min(k, (-k) % M)

def analyse_grid(M):
    cosfib = {}
    for k in range(M):
        cosfib.setdefault(cos_key(k, M), []).append(k)
    joint = {}
    for k in range(M):
        joint.setdefault((cos_key(k, M), sign_sin(k, M)), []).append(k)
    return {"states": M, "cos_values": len(cosfib),
            "max_cos_fibre": max(len(v) for v in cosfib.values()),
            "singleton_cos": sum(1 for v in cosfib.values() if len(v) == 1),
            "joint_values": len(joint),
            "max_joint_fibre": max(len(v) for v in joint.values())}

def reconstruct(c, s):
    a = math.acos(max(-1.0, min(1.0, c)))
    return a if s >= 0 else 2 * math.pi - a

def float_check(samples=2000, seed=517):
    random.seed(seed); worst = 0.0
    for _ in range(samples):
        th = random.uniform(0, 2 * math.pi)
        sv = math.sin(th)
        s = 1 if sv > 0 else (-1 if sv < 0 else 0)
        rec = reconstruct(math.cos(th), s)
        d = abs((rec - th + math.pi) % (2 * math.pi) - math.pi)
        worst = max(worst, d)
    return worst
