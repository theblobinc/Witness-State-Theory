import json
import unittest
from pathlib import Path
from hypersurface_jacobian_certificate import analyze

def diagonal(n,d):
    return {"variables":n,"terms":[{"exponents":[d if i==j else 0 for i in range(n)],"coefficient":"1/2"} for j in range(n)]}

class TestHypersurfaces(unittest.TestCase):
    def test_mixed_cubic(self):
        root=Path(__file__).parent.parent
        path=root / "witnesses/mixed-cubic-fourfold-input.json"
        if not path.exists(): path=root / "results/mixed-cubic-fourfold-input.json"
        spec=json.loads(path.read_text())
        r=analyze(spec)
        self.assertTrue(r["smooth_over_C"])
        self.assertEqual(r["primitive_middle_hodge"],{"4,0":0,"3,1":1,"2,2":20,"1,3":1,"0,4":0})
        self.assertEqual(r["plane"]["primitive_square"],"8/3")
        self.assertEqual(r["plane"]["residue_remainder"],"8*x0*x1*x2")
        a,b=r["plane"]["deformations"]
        self.assertTrue(a["infinitesimal_hodge"])
        self.assertFalse(b["infinitesimal_hodge"])
        self.assertEqual(b["ivhs_remainder"],"654*x5**6")
        spec["plane_indices"]=[3,4,5]
        with self.assertRaises(ValueError): analyze(spec)
    def test_quartic(self):
        r=analyze(diagonal(4,4))
        self.assertTrue(r["smooth_over_C"])
        self.assertEqual(r["primitive_middle_hodge"],{"2,0":1,"1,1":19,"0,2":1})
    def test_singular(self):
        r=analyze({"variables":4,"terms":[{"exponents":[2,0,0,0],"coefficient":1}]})
        self.assertFalse(r["smooth_over_C"])
        self.assertNotIn("primitive_middle_hodge",r)
    def test_linear(self):
        r=analyze(diagonal(4,1))
        self.assertTrue(r["smooth_over_C"])
        self.assertEqual(r["primitive_middle_hodge"],{"2,0":0,"1,1":0,"0,2":0})
    def test_invalid(self):
        a=diagonal(4,2)
        a["terms"][0]["coefficient"]=0.5
        with self.assertRaises(ValueError): analyze(a)

if __name__=="__main__": unittest.main()
