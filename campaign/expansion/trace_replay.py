#!/usr/bin/env python3
"""
trace_replay.py -- generic trace-replay certificate checker (prototype).

Tier 2, WST Expansion Programme (2026-12-25). Generalizes the Farkas
pattern (Collatz farkas_emitter.py / farkas_checker.py, verified
2026-12-25 run 719 era): a fast kernel (C/Python) emits a compact
TRACE CERTIFICATE; this checker -- written from the format alone,
sharing no code with any emitter -- replays it in exact arithmetic
and accepts or rejects. Computational evidence is never labelled proof.

TRACE CERTIFICATE FORMAT (JSON):
{
  "record_type": "TRACE_CERTIFICATE",
  "claim_id": str, "lab": str, "run_id": int,
  "stamp": {"git_sha": str, "schema_version": "1",
            "monotonic_run_id": int, "input_hash": str},
  "trace_kind": "linear_combination" | "word_trajectory",
  ... kind payload ...
}

Kind "linear_combination" (the Farkas shape, kernel-agnostic):
  "system": {"vars": [...], "rows": [{"coeffs":[int...], "rhs":int,
             "sense":"<="} ...]},
  "multipliers": [int...]  (non-negative, one per row),
  "conclusion": {"coeffs":[int...], "rhs":int, "sense":"<="}
  Valid iff sum_i mult_i*row_i.coeffs == conclusion.coeffs (exact)
  AND sum_i mult_i*row_i.rhs <= conclusion.rhs AND all mult_i >= 0.
  A CONTRADICTION conclusion (all coeffs 0, rhs < 0) is reported as
  status CONTRADICTION_CERTIFIED; any other valid combination is
  COMBINATION_VERIFIED (a derivation, not an infeasibility result).

Kind "word_trajectory" (kernel step replay):
  "word": [a_1..a_k]  (accelerated Collatz exponents),
  "start": int (odd, >= 1), "endpoint": int
  Valid iff replaying step(n) = (3n+1)/2^a with a = v2(3n+1) from
  start, requiring each recorded a_i to equal the true v2 at that
  step, ends exactly at endpoint. Any mismatch = REJECTED with the
  first divergent step named.

Statuses: VERIFIED / CONTRADICTION_CERTIFIED / COMBINATION_VERIFIED /
REJECTED(reason) / UNKNOWN_KIND. Caps: >10,000 rows, >10,000 word
length, or any |coeff| > 10^400 returns UNKNOWN_OVER_CAP, never a
truncated verdict.

Usage: python3 trace_replay.py FILE.json [...] | --self-test
Exit 0 iff every input verifies. MIT, (c) Us / TBI Contracting Inc.
"""
import json
import sys

MAX_ROWS = 10_000
MAX_WORD = 10_000
MAX_COEFF_DIGITS = 400


def _over_cap_int(x):
    return isinstance(x, int) and len(str(abs(x))) > MAX_COEFF_DIGITS


def check_linear_combination(cert):
    system = cert.get("system") or {}
    rows = system.get("rows") or []
    mults = cert.get("multipliers")
    concl = cert.get("conclusion") or {}
    if not isinstance(mults, list) or len(mults) != len(rows):
        return "REJECTED(multiplier/row length mismatch)"
    if len(rows) > MAX_ROWS:
        return "UNKNOWN_OVER_CAP(rows)"
    nvars = len(system.get("vars") or [])
    acc_coeffs = [0] * nvars
    acc_rhs = 0
    for row, m in zip(rows, mults):
        if not isinstance(m, int) or m < 0:
            return "REJECTED(negative or non-integer multiplier)"
        coeffs = row.get("coeffs") or []
        if len(coeffs) != nvars or row.get("sense") != "<=":
            return "REJECTED(row shape/sense)"
        if any(_over_cap_int(c) for c in coeffs) or _over_cap_int(row.get("rhs", 0)):
            return "UNKNOWN_OVER_CAP(coeff)"
        for j, c in enumerate(coeffs):
            acc_coeffs[j] += m * c
        acc_rhs += m * row["rhs"]
    if acc_coeffs != (concl.get("coeffs") or []) or concl.get("sense") != "<=":
        return "REJECTED(combination coeffs != conclusion)"
    if not acc_rhs <= concl.get("rhs", 0):
        return "REJECTED(combination rhs does not imply conclusion)"
    if all(c == 0 for c in acc_coeffs) and concl["rhs"] < 0:
        return "CONTRADICTION_CERTIFIED"
    return "COMBINATION_VERIFIED"


def _v2(x):
    c = 0
    while x % 2 == 0:
        x //= 2
        c += 1
    return c


def check_word_trajectory(cert):
    word = cert.get("word") or []
    if len(word) > MAX_WORD:
        return "UNKNOWN_OVER_CAP(word)"
    n = cert.get("start")
    if not isinstance(n, int) or n < 1 or n % 2 == 0:
        return "REJECTED(start must be a positive odd integer)"
    for i, a in enumerate(word):
        t = 3 * n + 1
        true_a = _v2(t)
        if a != true_a:
            return f"REJECTED(step {i}: recorded a={a}, true v2={true_a})"
        n = t // (2 ** true_a)
    if n != cert.get("endpoint"):
        return f"REJECTED(endpoint {n} != claimed {cert.get('endpoint')})"
    return "VERIFIED"


def check(cert):
    if cert.get("record_type") != "TRACE_CERTIFICATE":
        # Farkas certificates carry no record_type; accept them under
        # the linear_combination kind when the Farkas fields are present.
        if "multipliers" in cert and "system" in cert:
            return check_linear_combination(cert)
        return "REJECTED(not a TRACE_CERTIFICATE)"
    kind = cert.get("trace_kind")
    if kind == "linear_combination":
        return check_linear_combination(cert)
    if kind == "word_trajectory":
        return check_word_trajectory(cert)
    return "UNKNOWN_KIND"


def _self_test():
    base = {"record_type": "TRACE_CERTIFICATE", "claim_id": "t", "lab": "x",
            "run_id": 1, "stamp": {"git_sha": "x", "schema_version": "1",
                                   "monotonic_run_id": 1, "input_hash": "x"}}
    # 1. Farkas-shaped contradiction: rows x<=1, -x<=-3 -> 0 <= -2.
    c1 = dict(base, trace_kind="linear_combination",
              system={"vars": ["x"], "rows": [
                  {"coeffs": [1], "rhs": 1, "sense": "<="},
                  {"coeffs": [-1], "rhs": -3, "sense": "<="}]},
              multipliers=[1, 1],
              conclusion={"coeffs": [0], "rhs": -2, "sense": "<="})
    assert check(c1) == "CONTRADICTION_CERTIFIED", check(c1)
    # 2. Tampered multiplier rejected.
    c2 = json.loads(json.dumps(c1)); c2["multipliers"] = [1, 0]
    assert check(c2).startswith("REJECTED"), check(c2)
    # 3. Negative multiplier rejected.
    c3 = json.loads(json.dumps(c1)); c3["multipliers"] = [1, -1]
    assert check(c3).startswith("REJECTED"), check(c3)
    # 4. Word trajectory: 13 -> 5 -> 1 has word (3,4) under lab convention? verify by replay:
    #    13: 3*13+1=40, v2=3 -> 5; 5: 16, v2=4 -> 1.
    c4 = dict(base, trace_kind="word_trajectory", word=[3, 4], start=13, endpoint=1)
    assert check(c4) == "VERIFIED", check(c4)
    # 5. Wrong exponent rejected at the named step.
    c5 = dict(base, trace_kind="word_trajectory", word=[2, 4], start=13, endpoint=1)
    assert check(c5).startswith("REJECTED(step 0"), check(c5)
    # 6. Real Farkas certificate fixture (Collatz case 1) verifies via the compat path.
    import os
    fx = os.path.expanduser(
        "~/workspace/goals/wst-collatz-lab-typed-witness-arithmetic-and-finite-descent"
        "/hidden_files/farkas_case1_certificate.json")
    if os.path.exists(fx):
        real = json.load(open(fx))
        assert check(real) == "CONTRADICTION_CERTIFIED", check(real)
    print("SELF-TEST PASS: 6/6 (incl. real Farkas case-1 fixture)" if os.path.exists(fx)
          else "SELF-TEST PASS: 5/5 (real fixture absent, skipped)")
    return 0


def main(argv):
    if "--self-test" in argv:
        return _self_test()
    rc = 0
    for path in argv[1:]:
        try:
            cert = json.load(open(path))
            status = check(cert)
        except Exception as e:  # malformed input is a rejection, not a crash
            status = f"REJECTED(unreadable: {e})"
        print(f"{path}: {status}")
        if status.startswith(("REJECTED", "UNKNOWN")):
            rc = 1
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv))
