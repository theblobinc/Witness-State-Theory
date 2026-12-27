#!/usr/bin/env python3
"""
farkas_checker.py -- INDEPENDENT checker / replay for Farkas endpoint-
squeeze certificates (Collatz lab queue item (a), Dec 25, 2026).

Written from the Tier 0c format spec alone
(~/workspace/witness-review/rev-campaign/expansion/SPECS-2026-12-25.md):

    Certificate = JSON: {claim_id, lab, run_id, stamp:{...},
      system: {vars:[...], rows:[{coeffs:[int...], rhs:int, sense:"<="}]},
      multipliers:[int...] (non-negative integers, one per row),
      conclusion:{coeffs:[int...], rhs:int, sense:"<="}}
    Validity (exact, no floats): sum_i multipliers[i]*rows[i].coeffs ==
    conclusion.coeffs AND sum_i multipliers[i]*rows[i].rhs <=
    conclusion.rhs, all multipliers >= 0.

This checker shares NO code with farkas_emitter.py: it does not import
it, it contains no multiplier search, and it reconstructs the expected
squeeze system from the case word with its own arithmetic before
accepting a certificate.  A certificate is accepted only if

  1. it is structurally a Tier 0c certificate (fields, senses, lengths);
  2. its system is exactly the canonical endpoint-squeeze system for the
     word recorded in its `case` block (recomputed here from scratch);
  3. the spec validity equations hold in exact integer arithmetic;
  4. the conclusion is a genuine contradiction: all coeffs 0, rhs < 0
     (i.e. the system has no solution, so every realizer of the word
     descends at/before the endpoint or terminates).

Admission records (record_type == "ADMISSION_NOT_A_CERTIFICATE") are
checked differently: the exhibited witness must satisfy the closed form
and the three side conditions in exact arithmetic; a "genuine_realizer"
witness is additionally replayed by direct trajectory simulation.

Usage:
    python3 farkas_checker.py FILE.json [FILE.json ...]
    python3 farkas_checker.py --self-test

Exit code 0 iff every input verifies.  Computational evidence is never
labelled proof.  MIT, (c) Us / TBI Contracting Inc.
"""

import json
import sys
from fractions import Fraction


# --- own arithmetic (independent re-implementation of the lab conventions)

def _v2(x):
    c = 0
    while x % 2 == 0:
        x //= 2
        c += 1
    return c


def _params(word):
    k = len(word)
    A = sum(word)
    S = 0
    run = 1  # 2^(partial A), built incrementally
    for j in range(k):
        S += (3 ** (k - 1 - j)) * run
        run *= 2 ** word[j]
    return k, A, 3 ** k, 2 ** A, S


def _expected_system(P, D, S):
    return {
        "vars": ["r", "m"],
        "rows": [
            {"coeffs": [P, -D], "rhs": -S, "sense": "<="},
            {"coeffs": [-P, D], "rhs": S, "sense": "<="},
            {"coeffs": [1, -1], "rhs": 0, "sense": "<="},
            {"coeffs": [0, -1], "rhs": -3, "sense": "<="},
            {"coeffs": [-1, 0], "rhs": -1, "sense": "<="},
        ],
    }


def _is_int(x):
    return isinstance(x, int) and not isinstance(x, bool)


# --- certificate verification (spec validity + contradiction + provenance)

def check_certificate(cert):
    errors = []
    for field in ("claim_id", "lab", "run_id", "stamp", "system",
                  "multipliers", "conclusion", "case"):
        if field not in cert:
            errors.append(f"missing field {field}")
    if errors:
        return errors
    system = cert["system"]
    rows = system["rows"]
    nvars = len(system["vars"])
    mults = cert["multipliers"]
    concl = cert["conclusion"]

    if len(mults) != len(rows):
        errors.append("multipliers length != rows length")
    for i, mu in enumerate(mults):
        if not _is_int(mu) or mu < 0:
            errors.append(f"multiplier {i} not a non-negative integer")
    for i, row in enumerate(rows):
        if row.get("sense") != "<=":
            errors.append(f"row {i} sense != '<='")
        if len(row["coeffs"]) != nvars or not all(_is_int(c) for c in row["coeffs"]):
            errors.append(f"row {i} coeffs malformed")
        if not _is_int(row["rhs"]):
            errors.append(f"row {i} rhs not an integer")
    if concl.get("sense") != "<=" or len(concl["coeffs"]) != nvars:
        errors.append("conclusion malformed")
    if errors:
        return errors

    # The system must be the canonical squeeze system for the case word,
    # recomputed here from the word alone.
    word = cert["case"]["word"]
    k, A, P, D, S = _params(word)
    if (cert["case"]["P"], cert["case"]["D"], cert["case"]["S"]) != (P, D, S):
        errors.append("case block (P,D,S) disagrees with recomputation")
    if system != _expected_system(P, D, S):
        errors.append("system is not the canonical squeeze system for the word")

    # Spec validity, exact integer arithmetic.
    for j in range(nvars):
        total = sum(mults[i] * rows[i]["coeffs"][j] for i in range(len(rows)))
        if total != concl["coeffs"][j]:
            errors.append(f"validity fails at coeff {j}: {total} != {concl['coeffs'][j]}")
    rhs_total = sum(mults[i] * rows[i]["rhs"] for i in range(len(rows)))
    if rhs_total > concl["rhs"]:
        errors.append(f"validity fails at rhs: combined {rhs_total} > conclusion {concl['rhs']}")

    # The conclusion must actually be a contradiction.
    if any(c != 0 for c in concl["coeffs"]) or concl["rhs"] >= 0:
        errors.append("conclusion is not a contradiction (need coeffs 0, rhs < 0)")
    return errors


# --- admission verification (witness replay)

def check_admission(rec):
    errors = []
    word = rec["case"]["word"]
    k, A, P, D, S = _params(word)
    if (rec["case"]["P"], rec["case"]["D"], rec["case"]["S"]) != (P, D, S):
        errors.append("case block (P,D,S) disagrees with recomputation")
    if rec["system"] != _expected_system(P, D, S):
        errors.append("system is not the canonical squeeze system for the word")
    # The squeeze must genuinely not fire for this word.
    if D > P and S < 3 * (D - P):
        errors.append("admission claimed but the squeeze condition FIRES")
    w = rec["witness"]
    kind = w["kind"]
    if kind == "none":
        errors.append("admission record exhibits no witness")
        return errors
    m = w["m"]
    r = Fraction(w["r"]) if kind == "rational" else w["r"]
    if P * r + S != D * m:
        errors.append("witness violates the closed form P*r + S = D*m")
    if not (r >= 1 and m >= r and m >= 3):
        errors.append("witness violates r >= 1, m >= r, or m >= 3")
    if kind == "genuine_realizer":
        # Replay the trajectory from r: word and endpoint must match.
        n = w["r"]
        got = []
        for _ in range(len(word)):
            x = 3 * n + 1
            a = _v2(x)
            n = x // (2 ** a)
            got.append(a)
        if got != list(word) or n != m:
            errors.append("genuine_realizer replay mismatch (word or endpoint)")
    return errors


def check_file(path):
    with open(path) as f:
        rec = json.load(f)
    if rec.get("record_type") == "ADMISSION_NOT_A_CERTIFICATE":
        return "admission", check_admission(rec)
    return "certificate", check_certificate(rec)


# --- self-test: valid inputs pass; tampered inputs are rejected

def _self_test():
    import copy
    import subprocess
    import tempfile
    import os
    here = os.path.dirname(os.path.abspath(__file__))
    tmp = tempfile.mkdtemp()
    out = subprocess.run(
        [sys.executable, os.path.join(here, "farkas_emitter.py"), here,
         os.path.join(tmp, "st_case")],
        capture_output=True, text=True)
    if out.returncode != 0:
        print("SELF-TEST FAIL: emitter run failed\n", out.stdout, out.stderr)
        return 1
    files = sorted(os.path.join(tmp, f) for f in os.listdir(tmp)
                   if f.endswith(".json"))
    if len(files) != 4:
        print(f"SELF-TEST FAIL: expected 4 case files, got {len(files)}")
        return 1
    for path in files:
        kind, errors = check_file(path)
        if errors:
            print(f"SELF-TEST FAIL: {path} ({kind}): {errors}")
            return 1
    # Tamper with the first certificate: bump one multiplier, flip the
    # conclusion rhs sign, corrupt a system coefficient.  All must fail.
    certs = [p for p in files if "certificate" in p]
    if not certs:
        print("SELF-TEST FAIL: no certificate among the cases")
        return 1
    with open(certs[0]) as f:
        good = json.load(f)
    tampers = []
    t = copy.deepcopy(good); t["multipliers"][2] += 1; tampers.append(("multiplier", t))
    t = copy.deepcopy(good); t["conclusion"]["rhs"] = -t["conclusion"]["rhs"]; tampers.append(("conclusion rhs", t))
    t = copy.deepcopy(good); t["system"]["rows"][0]["coeffs"][0] += 1; tampers.append(("system coeff", t))
    t = copy.deepcopy(good); t["case"]["word"] = t["case"]["word"][:-1]; tampers.append(("word", t))
    for name, t in tampers:
        if not check_certificate(t):
            print(f"SELF-TEST FAIL: tampered certificate ({name}) was ACCEPTED")
            return 1
    print(f"SELF-TEST PASS: {len(files)} case files verify; "
          f"{len(tampers)} tamper variants rejected")
    return 0


def main(argv):
    if len(argv) > 1 and argv[1] == "--self-test":
        return _self_test()
    if len(argv) < 2:
        print(__doc__)
        return 2
    rc = 0
    for path in argv[1:]:
        kind, errors = check_file(path)
        if errors:
            rc = 1
            print(f"{path}: {kind}: REJECTED: {errors}")
        else:
            print(f"{path}: {kind}: VERIFIED")
    return rc


if __name__ == "__main__":
    sys.exit(main(sys.argv))
