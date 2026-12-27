import unittest,sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from characters import census,full_pair,hodge
from geometry import plane,projector
from run import task
class LabTest(unittest.TestCase):
    def test_sextic(self):
        x=census();self.assertEqual(x["hodge_count"],1751);self.assertEqual(len(x["non_full_orbits"]),4)
    def test_domain(self):
        self.assertFalse(hodge((0,6,1,5,1,5),6))
        self.assertFalse(full_pair((1,1,4,4,4,4),6))
        with self.assertRaises(ValueError): census(9)
    def test_plane(self): self.assertEqual(plane()["lambda_sixth_power"],[-1,0,0,0])
    def test_rational_orbits(self):
        self.assertEqual(len(projector((3,)*6)["orbit"]),1)
        self.assertEqual(len(projector((1,5)*3)["orbit"]),2)
        with self.assertRaises(ValueError): projector((1,)*5+(2,))
    def test_qcr(self): self.assertTrue(task("analytic-qcr")["all_three_anchor_families_match"])
if __name__=="__main__":unittest.main()
