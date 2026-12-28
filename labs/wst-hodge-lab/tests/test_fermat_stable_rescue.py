import unittest
from fermat_stable_rescue import audit_collaborator, rescue, sweep, two_pair, chain_rescue
class Tests(unittest.TestCase):
    def test_collaborator(self):self.assertEqual(audit_collaborator()["checks"],9)
    def test_degree33(self):
        a=(1,4,16,22,25,31)
        self.assertIsNone(two_pair(a,33))
        self.assertEqual(rescue(a,33)["lift"],2)
    def test_degree32(self):self.assertEqual(rescue((1,9,17,20,24,25),32)["lift"],1)
    def test_degree45(self):
        self.assertEqual(rescue((1,10,19,28,37,40),45)["witness"][0],"aoki5")
        self.assertEqual(rescue((1,19,20,28,30,37),45)["S_witness"][0],"aoki5")
    def test_three_step(self):
        r=chain_rescue((1,7,19,36,49,50),54)
        self.assertEqual(len(r["steps"]),3)
        self.assertEqual(r["terminal_witness"][0],"product")
    def test_residual_sweep(self):
        r=sweep([32,33,36,42,45])
        self.assertTrue(all(x["residual"]==0 for x in r["degrees"]))
if __name__=="__main__":unittest.main()
