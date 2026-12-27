#!/usr/bin/env python3
"""
farkas_emitter.py -- Farkas certificate emitter for the n_k >= 3 endpoint
squeeze (Collatz lab queue item (a), Dec 25, 2026).

Owned by: WST Collatz lab (goal_52d9d3c98728), queue item (a) of
hidden_files/baker-farkas-addendum-2026-12-25.md, serving lever 1 of
hidden_files/hyperbolic-typing-adjudication-2026-12-25.md.
Certificate format: Tier 0c of
~/workspace/witness-review/rev-campaign/expansion/SPECS-2026-12-25.md.

THE SQUEEZE.  A word W = (a_1, ..., a_k) of accelerated Collatz steps has
affine data (lab convention, cf. staging717/workexact717.py `params`):

    P = 3^k,  D = 2^A  (A = sum a_i),
    S = sum_{j=0..k-1} 3^(k-1-j) * 2^(A_j),   A_j = a_1 + ... + a_j,

and closed form  P * r + S = D * m  for a realizer r = n_0 with endpoint
m = n_k.  The endpoint-squeeze feasibility question is whether the system

    P * r + S = D * m,   m >= r  (non-descent),   m >= 3  (non-terminal),
    r >= 1

has any solution at all.  Written as a "<=" system over vars [r, m]:

    row0  closed form >= :  [ P, -D] . (r,m) <= -S
    row1  closed form <= :  [-P,  D] . (r,m) <=  S
    row2  non-descent     :  [ 1, -1] . (r,m) <=  0
    row3  non-terminal    :  [ 0, -1] . (r,m) <= -3
    row4  positive start  :  [-1,  0] . (r,m) <= -1

FARKAS DERIVATION (exact, by hand, mechanized here).  Take multipliers
[0, 1, P, D-P, 0] (non-negative iff D >= P).  The combination gives
coeffs (0, 0) and right-hand side  S - 3*(D - P).  Hence when

    D > P   and   S < 3*(D - P)

the combination is  0 <= S - 3*(D-P) < 0,  a contradiction: no (r, m)
satisfies the system, i.e. EVERY realizer of W either descends at or
before step k (m < r) or terminates (m = 1; m is odd so m >= 3 is the
only alternative).  The emitted certificate is exactly this multiplier
vector in the Tier 0c format; validity is checkable by integer
arithmetic alone (see farkas_checker.py, an independent implementation).

When the squeeze condition fails, no certificate is emitted.  The
emitter instead produces an ADMISSION record (explicitly NOT a
certificate) exhibiting a witness: a genuine realizer when one is
supplied, else an exact integer search over the feasible endpoint
interval (finite when D > P), else a rational witness via
fractions.Fraction.  All arithmetic is exact (int / Fraction); no floats
appear in any emitted payload.

BINDING CAVEAT (baker-farkas-addendum-2026-12-25.md): no external
irrationality-measure constant (Salikhov / Rhin / LMN) enters any
certificate produced here.  The squeeze uses only the word's own affine
data.  Computational evidence is never labelled proof.

MIT, (c) Us / TBI Contracting Inc.
"""

import hashlib
import json
import sys
from datetime import datetime, timezone
from fractions import Fraction

LAB = "wst-collatz-lab"
SCHEMA_VERSION = "1"
# Prototype-local run ids, far above the lab's own run numbering (~718);
# the lab re-stamps under its own ledger if it adopts the emitter.
RUN_ID_BASE = 900000


# --------------------------------------------------------------------------
# Lab-convention word arithmetic (exact integers).
# Conventions copied from the lab's own kernels (staging717/workexact717.py):
# step(n) = ((3n+1) / 2^a, a) with a = v2(3n+1); S as in `params` there.
# --------------------------------------------------------------------------

def step(n):
    x = 3 * n + 1
    a = 0
    while x % 2 == 0:
        x //= 2
        a += 1
    return x, a


def word_params(word):
    """Return (k, A, P, D, S) for a word (list of a_i), exact integers."""
    k = len(word)
    A = sum(word)
    P = 3 ** k
    D = 1 << A
    S = 0
    Aj = 0
    for j, a in enumerate(word):
        S += (3 ** (k - 1 - j)) * (2 ** Aj)
        Aj += a
    return k, A, P, D, S


def trajectory(n0, length):
    """First `length` accelerated steps from n0: (word, endpoint)."""
    n = n0
    word = []
    for _ in range(length):
        n, a = step(n)
        word.append(a)
    return word, n


# --------------------------------------------------------------------------
# The squeeze system and the Farkas derivation.
# --------------------------------------------------------------------------

def build_system(P, D, S):
    """The endpoint-squeeze '<=' system over vars [r, m] (Tier 0c shape)."""
    return {
        "vars": ["r", "m"],
        "rows": [
            {"coeffs": [P, -D], "rhs": -S, "sense": "<="},   # closed form, >= half
            {"coeffs": [-P, D], "rhs": S, "sense": "<="},    # closed form, <= half
            {"coeffs": [1, -1], "rhs": 0, "sense": "<="},    # non-descent: m >= r
            {"coeffs": [0, -1], "rhs": -3, "sense": "<="},   # non-terminal: m >= 3
            {"coeffs": [-1, 0], "rhs": -1, "sense": "<="},   # positive start: r >= 1
        ],
    }


def squeeze_multipliers(P, D, S):
    """Return (multipliers, conclusion_rhs) if the squeeze excludes the
    word, else None.  Derivation in the module docstring."""
    if D > P and S < 3 * (D - P):
        return [0, 1, P, D - P, 0], S - 3 * (D - P)
    return None


# --------------------------------------------------------------------------
# Admission witnesses (used only when NO certificate is emitted).
# --------------------------------------------------------------------------

def _ceil_div(a, b):
    return -(-a // b)


def find_witness(P, D, S, realizer=None):
    """Exhibit a solution of  P r + S = D m,  m >= r,  m >= 3,  r >= 1.

    Preference order: a supplied genuine realizer (verified exactly),
    then an exact integer search, then a rational (Fraction) witness.
    Returns a dict describing the witness and its kind.
    """
    if realizer is not None:
        r, m = realizer
        if P * r + S == D * m and m >= r and m >= 3 and r >= 1:
            return {"kind": "genuine_realizer", "r": r, "m": m}
        raise ValueError("supplied realizer does not satisfy the system")

    if D > P:
        # Feasible endpoints form a finite interval:
        #   m >= ceil((S+P)/D)  (from r >= 1)  and  m <= S/(D-P)  (from r <= m).
        m_lo = max(3, _ceil_div(S + P, D))
        m_hi = S // (D - P)
        for m in range(m_lo, m_hi + 1):
            num = D * m - S
            if num % P == 0:
                r = num // P
                if r >= 1 and m >= r:
                    return {"kind": "integer_search", "r": r, "m": m,
                            "search_interval": [m_lo, m_hi]}
        if m_lo <= m_hi:
            # Rational witness at the smallest feasible endpoint.
            m = m_lo
            r = Fraction(D * m - S, P)
            if r >= 1 and m >= r:
                return {"kind": "rational", "r": str(r), "m": m,
                        "search_interval": [m_lo, m_hi],
                        "integer_witness_in_interval": False}
        return {"kind": "none", "search_interval": [m_lo, m_hi]}

    # D <= P: an integer witness always exists (D, P coprime); construct
    # the endpoint from the congruence D*m = S (mod P) and lift it above
    # the r >= 1 bound.  r <= m is automatic since m*(D-P) <= 0 <= S.
    m = (S * pow(D, -1, P)) % P
    bound = max(3, _ceil_div(S + P, D))
    while m < bound:
        m += P
    r = (D * m - S) // P
    return {"kind": "integer_constructed", "r": r, "m": m}


# --------------------------------------------------------------------------
# Stamps (Tier 0a fields) and emission.
# --------------------------------------------------------------------------

def make_stamp(case_payload, seq):
    canonical = json.dumps(case_payload, sort_keys=True).encode()
    return {
        "git_sha": hashlib.sha256(open(__file__, "rb").read()).hexdigest(),
        "schema_version": SCHEMA_VERSION,
        "monotonic_run_id": RUN_ID_BASE + seq,
        "input_hash": hashlib.sha256(canonical).hexdigest(),
        "timestamp_utc": datetime.now(timezone.utc).strftime(
            "%Y-%m-%dT%H:%M:%S.") + f"{datetime.now(timezone.utc).microsecond // 1000:03d}Z",
        "lab": LAB,
    }


def emit_case(seq, claim_id, word, provenance, realizer=None):
    """Run the squeeze on one word.  Returns a certificate dict (Tier 0c
    format) when the squeeze excludes the word, else an admission record
    (labelled NOT a certificate) with an exhibited witness."""
    k, A, P, D, S = word_params(word)
    case = {
        "word": list(word),
        "k": k, "A": A, "P": P, "D": D, "S": S,
        "provenance": provenance,
    }
    stamp = make_stamp(case, seq)
    found = squeeze_multipliers(P, D, S)
    if found is not None:
        multipliers, concl_rhs = found
        return {
            "claim_id": claim_id,
            "lab": LAB,
            "run_id": RUN_ID_BASE + seq,
            "stamp": stamp,
            "system": build_system(P, D, S),
            "multipliers": multipliers,
            "conclusion": {"coeffs": [0, 0], "rhs": concl_rhs, "sense": "<="},
            "case": case,
        }
    witness = find_witness(P, D, S, realizer=realizer)
    return {
        "record_type": "ADMISSION_NOT_A_CERTIFICATE",
        "claim_id": claim_id,
        "lab": LAB,
        "run_id": RUN_ID_BASE + seq,
        "stamp": stamp,
        "system": build_system(P, D, S),
        "squeeze_condition": {
            "D_gt_P": D > P,
            "S": S,
            "three_D_minus_P": 3 * (D - P),
            "fires": False,
        },
        "witness": witness,
        "case": case,
    }


def is_certificate(record):
    return "multipliers" in record and "conclusion" in record


# --------------------------------------------------------------------------
# Built-in case set: real words drawn from the lab's data / named classes.
# --------------------------------------------------------------------------

def load_cases(hidden_dir):
    cases = []

    # Case 1 -- full trajectory word of n0 = 13: 13 -> 5 -> 1, word (3, 4).
    word, endpoint = trajectory(13, 2)
    assert word == [3, 4] and endpoint == 1
    cases.append({
        "claim_id": "farkas-squeeze-word-13-full",
        "word": word,
        "provenance": "Full accelerated trajectory word of n0=13 (13->5->1), "
                      "recomputed with the lab's step/params conventions "
                      "(staging717/workexact717.py).",
        "expect": "certificate",
    })

    # Case 2 -- length-5 prefix (2,1,1,2,3) of n0 = 9's trajectory
    # (9 -> 7 -> 11 -> 17 -> 13 -> 5): descent first at step 5.
    word, endpoint = trajectory(9, 5)
    assert word == [2, 1, 1, 2, 3] and endpoint == 5
    cases.append({
        "claim_id": "farkas-squeeze-prefix-9-len5",
        "word": word,
        "provenance": "Length-5 trajectory prefix of n0=9 (endpoint n_5=5 < 9), "
                      "recomputed with the lab's step/params conventions.",
        "expect": "certificate",
    })

    # Case 3 -- the binding class (63, 34, 54) of the hyperbolic-typing
    # adjudication: full 34-step word of n0=63.  The adjudication's hand
    # check says the hyperbolic/squeeze bound does NOT separate this class;
    # the emitter must agree (admission, no certificate).
    word, endpoint = trajectory(63, 34)
    k, A, P, D, S = word_params(word)
    assert (k, A) == (34, 54), (k, A)
    cases.append({
        "claim_id": "farkas-squeeze-binding-63-34-54",
        "word": word,
        "provenance": "Binding class (n0,k,A)=(63,34,54) named in "
                      "hyperbolic-typing-adjudication-2026-12-25.md; word "
                      "recomputed from n0=63, A=54 cross-checked.",
        "expect": "admission",
    })

    # Case 4 -- a length-18 SURVIVOR prefix of the a1=1 residual ladder,
    # taken from the lab's own data file local_run715_prefix18.json
    # (S cross-checked against recomputation; witness = the genuine
    # survivor start, found by the lab's own scan domain odd n0 <= 100001).
    data = json.load(open(hidden_dir + "/staging715/local_run715_prefix18.json"))
    hist = data["residual_prefix18_hist"]
    s_map = data["S18_by_prefix18"]
    word = list(eval(sorted(hist.keys())[0]))  # deterministic: first survivor
    assert s_map[str(tuple(word))] == word_params(word)[4]
    realizer = None
    for n0 in range(3, 100002, 2):
        w, m = trajectory(n0, 18)
        if w == word:
            realizer = (n0, m)
            break
    assert realizer is not None and realizer[1] >= realizer[0]
    cases.append({
        "claim_id": "farkas-squeeze-ladder-survivor-18",
        "word": word,
        "provenance": "Length-18 survivor prefix of the a1=1 residual ladder, "
                      "from staging715/local_run715_prefix18.json "
                      "(residual_prefix18_hist; S18 cross-checked). Witness is "
                      "the genuine survivor start in the lab's scan domain.",
        "realizer": realizer,
        "expect": "admission",
    })
    return cases


def main(argv):
    hidden_dir = argv[1] if len(argv) > 1 else "."
    out_prefix = argv[2] if len(argv) > 2 else "farkas_case"
    cases = load_cases(hidden_dir)
    results = []
    for i, c in enumerate(cases, start=1):
        rec = emit_case(i, c["claim_id"], c["word"], c["provenance"],
                        realizer=c.get("realizer"))
        kind = "certificate" if is_certificate(rec) else "admission"
        path = f"{out_prefix}{i}_{kind}.json"
        with open(path, "w") as f:
            json.dump(rec, f, indent=1)
        status = "OK" if kind == c["expect"] else "MISMATCH"
        results.append((c["claim_id"], kind, c["expect"], status, path))
        print(f"case {i}: {c['claim_id']}: emitted {kind} "
              f"(expected {c['expect']}) [{status}] -> {path}")
        if kind == "certificate":
            print(f"         multipliers={rec['multipliers']} "
                  f"conclusion_rhs={rec['conclusion']['rhs']}")
        else:
            print(f"         witness={rec['witness']}")
    bad = [r for r in results if r[3] != "OK"]
    print("EMITTER_DONE", "FAIL" if bad else "ALL_EXPECTED")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
