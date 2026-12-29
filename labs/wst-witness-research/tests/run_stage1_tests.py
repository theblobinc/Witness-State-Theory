#!/usr/bin/env python3
"""Stage-1 conformance test runner (WR-M8 subset: B, C, D, F).

Runs tests/test_stage1_conformance.py, prints one CONFORMANCE_<letter>
line per letter, and writes a JSON receipt to the path given as argv[1]
(default: <lab>/results/stage1-test-run-20261228.json). Exit code 0 iff
every stage-1 test passes.
"""
from __future__ import annotations

import io
import json
import platform
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT / "tests"))


def main() -> int:
    out_path = (
        Path(sys.argv[1])
        if len(sys.argv) > 1
        else ROOT / "results" / "stage1-test-run-20261228.json"
    )
    import test_stage1_conformance as tests_module
    from wr_schema import engine_name

    suite = unittest.TestLoader().loadTestsFromModule(tests_module)

    def flatten(node):
        if isinstance(node, unittest.TestSuite):
            for child in node:
                yield from flatten(child)
        else:
            yield node

    all_tests = list(flatten(suite))
    buffer = io.StringIO()
    runner = unittest.TextTestRunner(stream=buffer, verbosity=2)
    result = runner.run(suite)

    def letter_of(test):
        return test.id().split(".")[-1].split("_")[1][0]  # test_B1_... -> B

    per_letter: dict = {}
    for test in all_tests:
        entry = per_letter.setdefault(letter_of(test), {"tests": 0, "failed": []})
        entry["tests"] += 1
    failed_ids = {t.id() for t, _ in result.failures} | {t.id() for t, _ in result.errors}
    for test in all_tests:
        if test.id() in failed_ids:
            per_letter[letter_of(test)]["failed"].append(test.id())

    for letter in sorted(per_letter):
        status = "PASS" if not per_letter[letter]["failed"] else "FAIL"
        per_letter[letter]["status"] = status
        print(f"CONFORMANCE_{letter} {status} ({per_letter[letter]['tests']} tests)")

    receipt = {
        "record_kind": "stage1_test_run",
        "suite": "conformance subset B/C/D/F (stage 1: WR-M2, WR-M3, WR-M5, WR-M7)",
        "node": platform.node(),
        "python": platform.python_version(),
        "validation_engine": engine_name(),
        "tests_run": result.testsRun,
        "failures": len(result.failures),
        "errors": len(result.errors),
        "per_letter": per_letter,
        "unittest_output": buffer.getvalue(),
        "exit_code": 0 if result.wasSuccessful() else 1,
    }
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(json.dumps(receipt, indent=2, sort_keys=True), encoding="utf-8")
    print(f"STAGE1_TESTS {'PASS' if result.wasSuccessful() else 'FAIL'} "
          f"run={result.testsRun} failures={len(result.failures)} errors={len(result.errors)}")
    print(f"RECEIPT {out_path}")
    return receipt["exit_code"]


if __name__ == "__main__":
    sys.exit(main())
