import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from qualify_row_trace import audits,STANDARD

class QualificationAudit(unittest.TestCase):
    def test_standard_and_axiom_free(self):
        a=audits("'X.a' depends on axioms: [propext, Quot.sound]\n'X.b' does not depend on any axioms\n")
        self.assertEqual(a,{"X.a":["Quot.sound","propext"],"X.b":[]})
        self.assertTrue(all(set(v)<=STANDARD for v in a.values()))
    def test_nonstandard_rejected(self):
        a=audits("'X.a' depends on axioms: [sorryAx, propext]\n")
        self.assertFalse(all(set(v)<=STANDARD for v in a.values()))
