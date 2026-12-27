"""Independent finite census and source extraction check (not a Lean receipt)."""
import ast
from collections import Counter
from itertools import product
import json
from pathlib import Path
import re
import unittest

LAB = Path(__file__).resolve().parents[1]


class TameCharacterCensusTests(unittest.TestCase):
    def test_manifest_and_census_draft(self):
        w = json.loads((LAB / "witnesses/tame-block-rank.json").read_text())
        m = json.loads((LAB / "witnesses/tame-block-lean-manifest.json").read_text())
        draft_path = LAB / "lean/drafts/HodgeTameCharacterCensus.lean"
        if not draft_path.exists():
            draft_path = LAB / "lean/HodgeTameCharacterCensus.lean"
        draft = draft_path.read_text()
        # Distinct from possibleSums in Lean: enumerate all six exponents.
        tuples = [a for a in product(range(1, 6), repeat=6) if sum(a) == 18]
        self.assertEqual(len(tuples), 1751)
        modules = {(v["prime"], v["component"]): v for v in m["modules"]}
        self.assertEqual(len(modules), 154)
        self.assertEqual(len(modules), len(m["modules"]))
        for p, expected_records, expected_fixed, expected_pairs in (
            (2, 122, 1, 121), (3, 32, 32, 0)
        ):
            with self.subTest(prime=p):
                q = 6 // p
                expected = Counter(tuple(x % q for x in a[:5]) for a in tuples)
                labels = list(product(range(q), repeat=5))
                covered = []
                records = w["primes"][str(p)]["components"]
                self.assertEqual(len(records), expected_records)
                actual = []
                for i, r in enumerate(records):
                    a = tuple(r["character"])
                    orbit = [tuple(x) for x in r["orbit"]]
                    expected_orbit = sorted({a, tuple(2*x % q for x in a)}) if p == 2 else [a]
                    self.assertEqual(orbit, expected_orbit)
                    self.assertEqual(a, orbit[0])
                    self.assertEqual(r["rank"], expected[a])
                    for b in orbit:
                        self.assertEqual(r["rank"], expected[b])
                    self.assertEqual(r["ground_dimension"], r["rank"] * len(orbit))
                    mrec = modules[p, i]
                    self.assertEqual(mrec["dimension"], r["ground_dimension"])
                    self.assertEqual(mrec["ground_sha256"], r["ground_matrix_sha256"])
                    covered.extend(orbit)
                    actual.append([i, r["character"], r["orbit"], r["rank"], r["ground_dimension"]])
                self.assertEqual(sorted(covered), labels)
                self.assertEqual(sum(len(r["orbit"]) == 1 for r in records), expected_fixed)
                self.assertEqual(sum(len(r["orbit"]) == 2 for r in records), expected_pairs)
                self.assertEqual(sum(r["rank"] * len(r["orbit"]) for r in records), 1751)
                self.assertEqual(sum(r["ground_dimension"] for r in records), 1751)
                # Compare all literal records (ordinals, labels, orbits, ranks,
                # dimensions) in the unqualified Lean source against the JSON.
                match = re.search(rf"def published{p} : List Entry := \[(.*?)\n\]", draft, re.S)
                self.assertIsNotNone(match)
                literal = [ast.literal_eval("[" + x + "]")
                           for x in re.findall(r"⟨(.*?)⟩", match.group(1), re.S)]
                self.assertEqual(literal, actual)


if __name__ == "__main__":
    unittest.main()
