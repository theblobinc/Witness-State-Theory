#!/usr/bin/env python3
"""W4 candidate-bound attack sweeps (Collatz lab, work_id collatz-lts-w4-candidate-bound-20261231).

Exact integer arithmetic throughout. For a first-crossing word w = (a_1..a_k):
  A_j = a_1+..+a_j, D = 2^{A_k}, P = 3^k, E = D - P,
  S = sum_{j=0}^{k-1} 3^{k-1-j} 2^{A_j}   (so D*m = P*n + S for a realizer n with endpoint m)
  Rg = least genuine realizer (> 1) of w, via the residue form ((D - S) * P^{-1}) mod 2D,
       advanced by 2D if the residue is 1 (dual doc P2_ENDPOINT_DISPLACEMENT_DUAL.md).
  N = Rg*E - S  (candidate bound: N >= E),  drop = Rg - m,  N = D*drop must hold.
  t0 = S*(2D)^{-1} mod E in [0, E),  h = gcd(S, E),  H = floor((k-1)/6).
  Gates (proved in the W4 doc): descent at Rg is forced if t0 > H, or if H < h < E.
  Residual = neither gate fires. Core (E > H branch): residual and 3 <= n(t0) <= 2D+1,
  where n(t0) = (S - 2*D*t0)/E is the realizer at displacement t0.
Modes: words KMAX OVERSHOOT OUT | starts LO HI WORKERS OUT | tail KMAX SAMPLES SEED OUT
"""
import sys, json, random
from fractions import Fraction
from math import gcd
from multiprocessing import Pool


def v2(x):
    return (x & -x).bit_length() - 1


def orbit_word(n):
    """Simulate the accelerated orbit of odd n to its first crossing.
    Returns (word list, endpoint m, A_k, S_k)."""
    x = n
    A = 0
    S = 0
    P = 1
    word = []
    while True:
        y = 3 * x + 1
        a = v2(y)
        S = 3 * S + (1 << A)
        A += a
        P *= 3
        x = y >> a
        word.append(a)
        if (1 << A) > P:
            return word, x, A, S


def word_params(word):
    A = 0
    S = 0
    for a in word:
        S = 3 * S + (1 << A)
        A += a
    k = len(word)
    return A, S, 1 << A, 3 ** k


def least_realizer(D, P, S):
    """Least genuine realizer (>1) of the word with parameters (D, P, S),
    via the residue ((D - S) * P^{-1}) mod 2D, advanced past 1."""
    mod = 2 * D
    invP = pow(P % mod, -1, mod)
    r0 = ((D - S) * invP) % mod
    if r0 <= 1:
        r0 += mod
    return r0


def word_stats(word, verify=True):
    k = len(word)
    A, S, D, P = word_params(word)
    E = D - P
    assert E > 0, "not a crossing word"
    Rg = least_realizer(D, P, S)
    m = (P * Rg + S) // D
    assert (P * Rg + S) % D == 0
    drop = Rg - m
    N = Rg * E - S
    assert N == D * drop, "factorization failed"
    if verify:
        w2, m2, A2, S2 = orbit_word(Rg)
        assert w2 == word and m2 == m and A2 == A and S2 == S, "realizer orbit mismatch"
    if E == 1:
        t0 = 0
    else:
        t0 = (S * pow(2 * D, -1, E)) % E
    h = gcd(S, E)
    H = (k - 1) // 6
    gate_t0 = t0 > H
    gate_h = (H < h < E)
    residual = not (gate_t0 or gate_h)
    n_t0 = (S - 2 * D * t0) // E
    core = bool(residual and E > H and 3 <= n_t0 <= 2 * D + 1)
    core_smallE = bool(residual and E <= H)
    # prefix least realizer (word without last step), ratio rp*E/S vs 1
    prefix_ratio = None
    if k >= 2:
        pw = word[:-1]
        pA, pS, pD, pP = word_params(pw)
        rp = least_realizer(pD, pP, pS)
        prefix_ratio = Fraction(rp * E, S)
    return {
        "word": word, "k": k, "A": A, "E": E, "S": S, "Rg": Rg, "m": m,
        "drop": drop, "N": N, "v2N": v2(N) if N != 0 else -1,
        "ratioNE": Fraction(N, E), "margin": Fraction(Rg * E, S),
        "t0": t0, "h": h, "H": H, "gate_t0": gate_t0, "gate_h": gate_h,
        "residual": residual, "core": core, "core_smallE": core_smallE,
        "n_t0": n_t0, "prefix_ratio": prefix_ratio,
        "EoverP": Fraction(E, P),
    }


class Agg:
    def __init__(self):
        self.count = 0
        self.violations = []
        self.min_ratioNE = None
        self.min_margin = None
        self.min_prefix = None
        self.min_v2_k1 = None
        self.min_v2_kge2 = None
        self.min_drop = None
        self.gate_t0_count = 0
        self.gate_h_only = 0
        self.residual_count = 0
        self.core_count = 0
        self.core_smallE_count = 0
        self.residual_min_margin = None
        self.core_words = []
        self.min_EoverP = None
        self.by_k = {}

    def add(self, st):
        self.count += 1
        self.by_k[st["k"]] = self.by_k.get(st["k"], 0) + 1
        if st["drop"] <= 0 or st["N"] < st["E"]:
            if len(self.violations) < 50:
                self.violations.append({"word": st["word"], "Rg": st["Rg"],
                                        "drop": st["drop"], "N": st["N"], "E": st["E"]})
        def upd(cur, val, st):
            if cur is None or val < cur[0]:
                return (val, {"word": st["word"], "k": st["k"], "A": st["A"],
                              "Rg": st["Rg"], "E": st["E"]})
            return cur
        self.min_ratioNE = upd(self.min_ratioNE, st["ratioNE"], st)
        self.min_margin = upd(self.min_margin, st["margin"], st)
        if st["prefix_ratio"] is not None:
            self.min_prefix = upd(self.min_prefix, st["prefix_ratio"], st)
        self.min_EoverP = upd(self.min_EoverP, st["EoverP"], st)
        if st["k"] == 1:
            if self.min_v2_k1 is None or st["v2N"] < self.min_v2_k1[0]:
                self.min_v2_k1 = (st["v2N"], {"word": st["word"], "Rg": st["Rg"], "N": st["N"]})
        else:
            if self.min_v2_kge2 is None or st["v2N"] < self.min_v2_kge2[0]:
                self.min_v2_kge2 = (st["v2N"], {"word": st["word"], "Rg": st["Rg"], "N": st["N"]})
        if self.min_drop is None or st["drop"] < self.min_drop[0]:
            self.min_drop = (st["drop"], {"word": st["word"], "Rg": st["Rg"]})
        if st["gate_t0"]:
            self.gate_t0_count += 1
        elif st["gate_h"]:
            self.gate_h_only += 1
        if st["residual"]:
            self.residual_count += 1
            self.residual_min_margin = upd(self.residual_min_margin, st["margin"], st)
        if st["core"]:
            self.core_count += 1
            if len(self.core_words) < 100:
                self.core_words.append({"word": st["word"], "k": st["k"], "A": st["A"],
                                        "Rg": st["Rg"], "E": st["E"], "t0": st["t0"],
                                        "h": st["h"], "n_t0": st["n_t0"],
                                        "margin": str(st["margin"])})
        if st["core_smallE"]:
            self.core_smallE_count += 1

    def summary(self):
        def ser(x):
            if x is None:
                return None
            v, info = x
            return {"value": str(v), "float": float(v), "at": info}
        return {
            "count": self.count, "by_k": self.by_k,
            "violations": self.violations,
            "min_ratioNE": ser(self.min_ratioNE),
            "min_margin_RgE_over_S": ser(self.min_margin),
            "min_prefix_ratio": ser(self.min_prefix),
            "min_EoverP": ser(self.min_EoverP),
            "min_v2N_k1": self.min_v2_k1, "min_v2N_kge2": self.min_v2_kge2,
            "min_drop": self.min_drop,
            "gate_t0_count": self.gate_t0_count, "gate_h_only_count": self.gate_h_only,
            "residual_count": self.residual_count, "core_count": self.core_count,
            "core_smallE_count": self.core_smallE_count,
            "residual_min_margin": ser(self.residual_min_margin),
            "core_words": self.core_words,
        }


def gen_words(kmax, overshoot):
    """All abstract first-crossing words of length <= kmax whose final A exceeds
    the minimal crossing A_min(k) = bit_length(3^k) by at most `overshoot`."""
    out = []

    def dfs(prefix, A, j):
        # crossing extensions to length j+1
        if j + 1 <= kmax:
            Amin_next = (3 ** (j + 1)).bit_length()
            lo = max(1, Amin_next - A)
            for a in range(lo, lo + overshoot + 1):
                out.append(prefix + [a])
        # non-crossing extensions
        if j + 1 < kmax:
            cap = (3 ** (j + 1)).bit_length() - 1
            for a in range(1, cap - A + 1):
                dfs(prefix + [a], A + a, j + 1)

    dfs([], 0, 0)
    return out


def mode_words(kmax, overshoot, outpath):
    words = gen_words(kmax, overshoot)
    agg = Agg()
    for w in words:
        agg.add(word_stats(w))
    s = agg.summary()
    s["mode"] = "words"
    s["kmax"] = kmax
    s["overshoot"] = overshoot
    with open(outpath, "w") as f:
        json.dump(s, f)
    print(json.dumps({"count": s["count"], "violations": len(s["violations"]),
                      "residual": s["residual_count"], "core": s["core_count"]}))


def gen_words_from(root, kmax, overshoot):
    """First-crossing words of length <= kmax properly extending the non-crossing
    prefix `root` (root itself must satisfy 2^{A_j} <= 3^j at every prefix)."""
    out = []
    A0 = sum(root)

    def dfs(prefix, A, j):
        if j + 1 <= kmax:
            Amin_next = (3 ** (j + 1)).bit_length()
            lo = max(1, Amin_next - A)
            for a in range(lo, lo + overshoot + 1):
                out.append(prefix + [a])
        if j + 1 < kmax:
            cap = (3 ** (j + 1)).bit_length() - 1
            for a in range(1, cap - A + 1):
                dfs(prefix + [a], A + a, j + 1)

    dfs(list(root), A0, len(root))
    return out


def mode_wordsx(rootcsv, kmax, overshoot, outpath):
    root = [int(x) for x in rootcsv.split(",")] if rootcsv else []
    words = gen_words_from(root, kmax, overshoot)
    agg = Agg()
    for w in words:
        agg.add(word_stats(w))
    s = agg.summary()
    s["mode"] = "wordsx"
    s["root"] = root
    s["kmax"] = kmax
    s["overshoot"] = overshoot
    with open(outpath, "w") as f:
        json.dump(s, f)
    print(json.dumps({"root": root, "count": s["count"],
                      "violations": len(s["violations"]),
                      "residual": s["residual_count"], "core": s["core_count"]}))


def _fracmin(x, y, key):
    if x is None:
        return y
    if y is None:
        return x
    return x if Fraction(x["value"]) <= Fraction(y["value"]) else y


def mode_merge(outpath, inpaths):
    tot = None
    for p in inpaths:
        s = json.load(open(p))
        if tot is None:
            tot = s
            continue
        tot["count"] += s["count"]
        for k, v in s["by_k"].items():
            tot["by_k"][k] = tot["by_k"].get(k, 0) + v
        tot["violations"] = (tot["violations"] + s["violations"])[:50]
        for key in ("min_ratioNE", "min_margin_RgE_over_S", "min_prefix_ratio",
                    "min_EoverP", "residual_min_margin"):
            tot[key] = _fracmin(tot[key], s[key], key)
        for key in ("min_v2N_k1", "min_v2N_kge2", "min_drop"):
            a, b = tot[key], s[key]
            if a is None or (b is not None and b[0] < a[0]):
                tot[key] = b
        for key in ("gate_t0_count", "gate_h_only_count", "residual_count",
                    "core_count", "core_smallE_count"):
            tot[key] += s[key]
        tot["core_words"] = (tot["core_words"] + s["core_words"])[:100]
    tot["mode"] = "merged"
    with open(outpath, "w") as f:
        json.dump(tot, f)
    print(json.dumps({"count": tot["count"], "violations": len(tot["violations"]),
                      "residual": tot["residual_count"], "core": tot["core_count"]}))


def scan_chunk(args):
    lo, hi = args
    best = {}
    for n in range(lo, hi, 2):
        if n == 1:
            continue  # the trivial realizer is not genuine; Rg excludes it
        w, m, A, S = orbit_word(n)
        t = tuple(w)
        if t not in best:
            best[t] = (n, m, A, S)
    return best


def mode_starts(lo, hi, workers, outpath):
    chunk = 200000
    ranges = []
    x = lo
    while x < hi:
        ranges.append((x, min(x + chunk, hi)))
        x += chunk
    merged = {}
    with Pool(workers) as pool:
        for best in pool.imap(scan_chunk, ranges):
            for t, rec in best.items():
                if t not in merged:
                    merged[t] = rec
    agg = Agg()
    checked = 0
    for t, (n, m, A, S) in merged.items():
        st = word_stats(list(t))
        assert st["Rg"] == n and st["m"] == m and st["A"] == A and st["S"] == S, \
            f"sweep/residue mismatch at {t}"
        checked += 1
        agg.add(st)
    s = agg.summary()
    s["mode"] = "starts"
    s["range"] = [lo, hi]
    s["distinct_words"] = checked
    with open(outpath, "w") as f:
        json.dump(s, f)
    print(json.dumps({"distinct": checked, "violations": len(s["violations"]),
                      "residual": s["residual_count"], "core": s["core_count"]}))


def prefix_ok(parts):
    A = 0
    for j, a in enumerate(parts, start=1):
        A += a
        if A > (3 ** j).bit_length() - 1:
            return False
    return True


def random_prefix(rng, k, Atarget):
    """Random non-crossing prefix of length k with total Atarget, parts in
    {1, 2} (enough when Atarget <= 2k), built greedily with restarts."""
    if Atarget < k or Atarget > 2 * k:
        return None
    caps = [(3 ** j).bit_length() - 1 for j in range(k + 1)]
    for _ in range(2000):
        parts = []
        A = 0
        ok = True
        for j in range(1, k + 1):
            rem = k - j  # steps after this one
            need = Atarget - A  # still to place, including this step
            choices = []
            for a in (1, 2):
                if A + a > caps[j]:
                    continue
                left = need - a
                if rem <= left <= 2 * rem:
                    choices.append(a)
            if not choices:
                ok = False
                break
            a = rng.choice(choices)
            parts.append(a)
            A += a
        if ok and A == Atarget:
            return parts
    return None


def mode_tail(kmax, samples, seed, outpath):
    rng = random.Random(seed)
    agg = Agg()
    per_k = {}
    for k in range(2, kmax + 1):
        Amin = (3 ** k).bit_length()
        E = (1 << Amin) - 3 ** k
        if Fraction(E, 3 ** k) >= Fraction(6, 100):
            continue
        cap_prev = (3 ** (k - 1)).bit_length() - 1
        results = []
        for a_k in (1, 2, 3):
            Atarget = Amin - a_k
            if Atarget > cap_prev or Atarget < k - 1:
                continue
            seen = set()
            # deterministic shapes: extra 2s pushed late / early / spread
            base = [1] * (k - 1)
            extra = Atarget - (k - 1)
            shapes = []
            s1 = base[:]
            for i in range(extra):
                s1[k - 2 - i] += 1
            shapes.append(s1)
            s2 = base[:]
            for i in range(extra):
                s2[i] += 1
            shapes.append(s2)
            cand = shapes[:]
            tries = 0
            while len(cand) < samples and tries < samples * 3:
                tries += 1
                p = random_prefix(rng, k - 1, Atarget)
                if p is not None:
                    cand.append(p)
            for pref in cand:
                if not prefix_ok(pref):
                    continue
                w = tuple(pref + [a_k])
                if w in seen:
                    continue
                seen.add(w)
                st = word_stats(list(w))
                results.append(st)
                agg.add(st)
        if results:
            mm = min(r["margin"] for r in results)
            per_k[str(k)] = {"Amin": Amin, "EoverP": str(Fraction(E, 3 ** k)),
                             "sampled_words": len(results),
                             "min_margin": str(mm), "min_margin_float": float(mm)}
    s = agg.summary()
    s["mode"] = "tail"
    s["per_k"] = per_k
    with open(outpath, "w") as f:
        json.dump(s, f)
    print(json.dumps({"count": s["count"], "violations": len(s["violations"]),
                      "per_k": list(per_k.keys())}))


if __name__ == "__main__":
    mode = sys.argv[1]
    if mode == "words":
        mode_words(int(sys.argv[2]), int(sys.argv[3]), sys.argv[4])
    elif mode == "wordsx":
        mode_wordsx(sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), sys.argv[5])
    elif mode == "merge":
        mode_merge(sys.argv[2], sys.argv[3:])
    elif mode == "starts":
        mode_starts(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5])
    elif mode == "tail":
        mode_tail(int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4]), sys.argv[5])
    else:
        raise SystemExit("unknown mode")
