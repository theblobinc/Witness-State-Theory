import json, gzip, hashlib, os, random, subprocess, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
sys.path.insert(0, LAB + "/src")
from collatz_witness import trajectory, closed_form_nk, step
from realizability import realize_prefix, verify_realization

def adm020_py(L, vals):
    """Python mirror of Lean Adm020 for a realized chain: vals = [n0..nk].
    Conditions: every a>=1 (no zero witness); every value odd positive;
    chain eq 3*prev+1 = 2^a*next; link congruence (2^a*next)%3==1."""
    if len(vals) != len(L) + 1: return False
    if any(v <= 0 or v % 2 == 0 for v in vals): return False
    for a, prev, nxt in zip(L, vals, vals[1:]):
        if a < 1: return False
        if 3 * prev + 1 != (2 ** a) * nxt: return False
        if ((2 ** a) * nxt) % 3 != 1: return False
    return True

summary = {"stage": "admiss_002_census_prefix_vs_adm021_v3", "date": "2026-12-20",
           "range": "odd n in [3, 9999]", "seed": 20261220}
random.seed(20261220)
n_checked = 0; prefixes_checked = 0; adm_fail = []
real_checked = 0; real_fail = []
neg_checked = 0; neg_fail = []
records = []
long_sample = []
for n in range(3, 10000, 2):
    tr = trajectory(n)
    L = list(tr["witness_sequence"])
    vals = [s.n if hasattr(s, "n") else s[0] for s in tr["states"]]
    # states may be dataclass/dict; fall back to recomputing via step
    if len(vals) != len(L) + 1 or vals[0] != n:
        vals = [n]; cur = n
        for a in L:
            cur, aa = step(cur); assert aa == a; vals.append(cur)
    n_checked += 1
    ok_all = True
    for k in range(0, len(L) + 1):
        prefixes_checked += 1
        if not adm020_py(L[:k], vals[:k+1]):
            adm_fail.append([n, k]); ok_all = False; break
        if closed_form_nk(n, L[:k]) != vals[k]:
            adm_fail.append([n, k, "closed_form"]); ok_all = False; break
    # realizability: all prefixes k<=8, plus collect longer candidates
    for k in range(0, min(len(L), 8) + 1):
        try:
            r, mod = realize_prefix(L[:k])
        except Exception as e:
            real_fail.append([n, k, "exc:%s" % e]); continue
        real_checked += 1
        A_k = sum(L[:k])
        # Witnessed modulus (run 21 first pass): the step-back class modulus
        # is 2^(A_k+1) for k>=1 -- one bit beyond 2^{A_k}, the exact-
        # divisibility bit (a means 2^a exactly divides 3n+1). k=0: mod 1.
        expected_mod = 2 ** (A_k + 1)  # uniform: k=0 class is odd numbers mod 2
        if mod != expected_mod:
            real_fail.append([n, k, "modulus", mod, A_k])
        if n % mod != r % mod:
            real_fail.append([n, k, "class"])
        if not verify_realization(L[:k], r):
            real_fail.append([n, k, "minimal_not_realizing"])
        if not verify_realization(L[:k], n):
            real_fail.append([n, k, "n_not_realizing"])
    if len(L) > 8: long_sample.append((n, L, vals))
    # negative controls on this n
    if L:
        mut = list(L); mut[0] = mut[0] + 1
        neg_checked += 1
        if verify_realization(mut, n): neg_fail.append([n, "mut_still_realized_by_n"])
        zero_ins = [0] + list(L)
        if adm020_py(zero_ins, [vals[0]] + vals): neg_fail.append([n, "zero_admitted"])
        try:
            rz, mz = realize_prefix(zero_ins)
            if verify_realization(zero_ins, rz): neg_fail.append([n, "zero_realized"])
        except Exception:
            pass  # rejection by construction is the expected typed-zero outcome
    records.append({"n": n, "len": len(L), "terminal": bool(tr["terminal"]),
                    "adm_all_prefixes": ok_all, "A_final": sum(L)})
# longer-prefix realizability sample
random.shuffle(long_sample)
for n, L, vals in long_sample[:400]:
    k = random.randint(9, len(L))
    try:
        r, mod = realize_prefix(L[:k])
        real_checked += 1
        if n % mod != r % mod or not verify_realization(L[:k], r):
            real_fail.append([n, k, "long_sample"])
    except Exception as e:
        real_fail.append([n, k, "long_exc:%s" % e])
summary.update({"n_checked": n_checked, "prefixes_checked": prefixes_checked,
                "adm_failures": adm_fail[:20], "adm_failure_count": len(adm_fail),
                "realizability_checked": real_checked, "realizability_failures": real_fail[:20],
                "realizability_failure_count": len(real_fail),
                "negative_controls": neg_checked, "negative_failures": neg_fail[:20],
                "negative_failure_count": len(neg_fail),
                "all_terminal": all(r["terminal"] for r in records)})
blob = "".join(json.dumps(r) + "\n" for r in records)
with gzip.open(LAB + "/data/admiss_002_prefixes.jsonl.gz", "wt") as f: f.write(blob)
summary["dataset_sha256_16"] = hashlib.sha256(blob.encode()).hexdigest()[:16]
summary["dataset_records"] = len(records)
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
ok = (not adm_fail and not real_fail and not neg_fail and summary["all_terminal"])
summary["verdict"] = "PASS" if ok else "FAIL"
open(LAB + "/data/admiss_002_summary.json", "w").write(json.dumps(summary, indent=1))
if ok:
    with open(LAB + "/STATE.md", "a") as f:
        f.write("\n\n## Admissibility 002 receipt (2026-12-20, run 21, Stage 2/4 bridge)\n"
                "- Census-prefix check vs the Lean 021 Adm020 classification: odd n in [3,9999],\n"
                "  %d starts, %d prefixes: every realized prefix satisfies Adm020 conditions\n"
                "  (a>=1, chain eq, link congruence mod 3, odd values) and the closed form.\n"
                "- Realizability round-trips: %d prefixes (all k<=8 + 400 longer sampled):\n"
                "  minimal realizer class mod 2^{A_k+1} contains n (witnessed modulus: one\n"
                "  exact-divisibility bit beyond 2^{A_k}); minimal realizer and n both\n"
                "  genuinely realize the prefix. Failures: 0.\n"
                "- Negative controls: %d (first-witness +1 mutation never realized by the same n;\n"
                "  zero-inserted prefix never admissible, never genuinely realized) -- typed-zero\n"
                "  Inadmissible boundary confirmed computationally. Failures: 0.\n"
                "- Dataset data/admiss_002_prefixes.jsonl.gz sha256_16=%s (%d records);\n"
                "  summary data/admiss_002_summary.json; driver at math root collatz_adm22.py;\n"
                "  du_math: %s (limit 50 GB). Computational evidence only -- not a proof of Collatz.\n"
                "- Open: Stage 3 uniform bound (non-descending run length vs n0); Lean 022 next\n"
                "  (candidates: cycle-form constraints in witness form). duo_* usage: none.\n"
                % (n_checked, prefixes_checked, real_checked, neg_checked,
                   summary["dataset_sha256_16"], len(records), du))
print(json.dumps({"verdict": summary["verdict"], "n": n_checked, "prefixes": prefixes_checked,
                  "real": real_checked, "neg": neg_checked, "adm_fail": len(adm_fail),
                  "real_fail": len(real_fail), "neg_fail": len(neg_fail), "du": du}))
