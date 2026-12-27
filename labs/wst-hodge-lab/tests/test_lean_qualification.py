import unittest
import hashlib,json
from pathlib import Path
from qualify_lean import audit_axioms
class AxiomAuditTests(unittest.TestCase):
    def test_accept_known_axioms_and_zero_axioms(self):
        a=audit_axioms("#print axioms first\n#print axioms second\n",
                       "'Ns.first' does not depend on any axioms\n'Ns.second' depends on axioms: [propext, Quot.sound, Classical.choice]\n")
        self.assertTrue(a["passed"]);self.assertEqual(a["printed_count"],2)
    def test_missing_and_unexpected(self):
        a=audit_axioms("#print axioms first\n#print axioms second\n",
                       "'Ns.first' depends on axioms: [sorryAx, Lean.ofReduceBool]\n")
        self.assertFalse(a["passed"]);self.assertEqual(a["missing"],["second"])
        self.assertEqual(a["unexpected_axioms"],["Lean.ofReduceBool","sorryAx"])
    def test_published_source_receipts(self):
        root=Path(__file__).resolve().parents[1]
        read=lambda n:json.loads((root/"witnesses"/n).read_bytes())
        items=[read("lean-divisor-data-receipt.json"),read("lean-cone-geometry-receipt.json")]
        items.extend(read("lean-obligation-suite-receipt.json")["modules"].values())
        self.assertGreaterEqual(len(items),7)
        for r in items:
            with self.subTest(source=r["source"]):
                b=(root/"lean"/r["source"]).read_bytes()
                self.assertEqual(hashlib.sha256(b).hexdigest(),r["source_sha256"])
                self.assertEqual(r["returncode"],0)
                self.assertTrue(r["qualified"])
                self.assertTrue(audit_axioms(b.decode(),r["stdout"])["passed"])
                for dep,h in r.get("dependency_sha256",{}).items():
                    self.assertEqual(hashlib.sha256((root/"lean"/dep).read_bytes()).hexdigest(),h)
    def test_empty_source_never_qualified(self):
        self.assertFalse(audit_axioms("", "")["passed"])
if __name__=="__main__":unittest.main()
