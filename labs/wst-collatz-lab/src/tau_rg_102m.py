"""Run 81 (server-side on prod4): R_g > U at first crossing, extended to
odd n0 <= 102,399,999, sharded with multiprocessing so session/service
restarts on the Muse side cannot kill it (runs 77-80 lost this extension
three times as a local session child).
Exact-integer test per start: at first crossing k*, R_g*(D-P) > S where
R_g is the least genuine (>1) residue of n0 mod 2^(A+k*).
Merges counts + 20 smallest R_g/U ratios. Writes
data/tau_rg_102m_summary.json in the lab tree and appends a STATE.md note.
Classification: computationally verified within stated bounds only."""
import json, os
from fractions import Fraction
from multiprocessing import Pool

LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
LIMIT = 102399999

def v2(m):
    return (m & -m).bit_length() - 1

def shard(rng):
    lo, hi = rng
    checked = 0; bad = 0; self_min = 0; worst = []
    for n0 in range(lo, hi + 1, 2):
        n = n0; A = 0; pow3 = 1; prefix = []; k = 0
        while True:
            k += 1
            a = v2(3 * n + 1)
            prefix.append(a); A += a; pow3 *= 3
            n = (3 * n + 1) >> a
            if (1 << A) > pow3:
                break
        D = 1 << A; P = pow3; S = 0; Aj = 0
        for j, aj in enumerate(prefix):
            S += (3 ** (k - 1 - j)) * (1 << Aj); Aj += aj
        assert (P * n0 + S) % D == 0 and (P * n0 + S) // D == n
        mod = 1 << (A + k)
        R = n0 % mod or mod
        Rg = R if R > 1 else R + mod
        checked += 1
        if Rg == n0: self_min += 1
        if not (Rg * (D - P) > S): bad += 1
        ratio = Fraction(Rg * (D - P), S)
        if len(worst) < 20 or ratio < worst[-1][0]:
            worst.append((ratio, n0, k, Rg)); worst.sort(key=lambda t: t[0]); worst = worst[:20]
    return checked, bad, self_min, [(str(r), float(r), n0, k, Rg) for r, n0, k, Rg in worst]

if __name__ == "__main__":
    nshards = 32
    total_odds = (LIMIT - 3) // 2 + 1
    per = (total_odds + nshards - 1) // nshards
    ranges = []
    for i in range(nshards):
        lo = 3 + 2 * i * per
        hi = min(LIMIT, 3 + 2 * ((i + 1) * per - 1))
        if lo <= LIMIT: ranges.append((lo, hi))
    with Pool(processes=min(8, os.cpu_count() or 4)) as pool:
        parts = pool.map(shard, ranges)
    checked = sum(p[0] for p in parts); bad = sum(p[1] for p in parts)
    self_min = sum(p[2] for p in parts)
    worst = []
    for p in parts: worst.extend(p[3])
    worst.sort(key=lambda t: Fraction(t[0])); worst = worst[:20]
    out = {"limit": LIMIT, "checked": checked, "Rg<=U_counterexamples": bad,
           "n0_is_own_minimal_genuine_realizer_count": self_min, "worst20": worst,
           "classification": "computationally verified within stated bounds only: R_g > U at the first crossing for all odd starts 3..102399999; NOT a proof"}
    open(os.path.join(LAB, "data", "tau_rg_102m_summary.json"), "w").write(json.dumps(out, indent=1))
    with open(os.path.join(LAB, "STATE.md"), "a") as f:
        f.write("\n## Tau dual-bound extension (2026-12-21, run 81, server-side sharded on prod4)\n")
        f.write("- data/tau_rg_102m_summary.json: odd starts 3..%d checked=%d, R_g<=U counterexamples=%d, n0 own minimal genuine realizer in %d cases. Worst (smallest) R_g/U ratio %s.\n" % (LIMIT, checked, bad, self_min, worst[0][0] if worst else "n/a"))
        f.write("- Server-side orchestrated (multiprocessing shards on prod4) after three local-session losses (runs 77-80). Computationally verified within stated bounds only; NOT a proof. tau hard direction remains open.\n")
    print(json.dumps({"checked": checked, "bad": bad, "self_min": self_min, "worst0": worst[0] if worst else None}))
