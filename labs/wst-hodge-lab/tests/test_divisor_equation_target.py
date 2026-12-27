import json
from pathlib import Path
import unittest
from divisor_equation_target import run
from export_divisor_lean import run as export
from divisor_quadric_screen import screen
W=Path(__file__).resolve().parents[1]
def read(n):return json.loads((W/"witnesses"/n).read_bytes())
class DivisorEquationTests(unittest.TestCase):
    def test_exact_effective_target(self):
        r=run(read("divisor-small-shift.json"))
        self.assertEqual(r,read("divisor-equation-target.json"))
        self.assertEqual((r["degree"],r["square"],r["arithmetic_genus"],r["euler_characteristic"]),(6,-6,4,2))
        self.assertEqual(len(r["intersection_controls"]),324)
        for x in r["intersection_controls"]:
            self.assertEqual(x["intersection_plus"]+x["intersection_minus"],2*x["curve_degree"])
    def test_modular_quadric_screen(self):
        r=screen(read("divisor-equation-target.json")); self.assertEqual(json.loads(json.dumps(r)),read("divisor-quadric-screen.json"))
        for v in r["results"].values():self.assertEqual((v["projective_diagonal_quadrics"],len(v["survivors"])),(2380,4))
    def test_lean_export_reproducible(self):
        s=export(read("divisor-small-shift.json"),read("divisor-compact-relation.json"))
        self.assertEqual(s,(W/"lean/HodgeDivisorData.lean").read_text())
        self.assertNotIn(":= by native_decide",s)
        self.assertNotIn("sorry",s)
if __name__=="__main__":unittest.main()
