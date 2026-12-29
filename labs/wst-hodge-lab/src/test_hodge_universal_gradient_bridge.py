import unittest
from hodge_universal_gradient_bridge import controls,dependencies

class TestBridge(unittest.TestCase):
    def test_tensor_controls(self):
        t=[[0]*5 for _ in range(5)]
        t[0][0]=1;t[1][0]=1;t[0][1]=2
        r=controls(t)
        self.assertEqual(r["positive"]["minor"],"4*w**2")
        self.assertTrue(r["negative"]["jacobi"])
        self.assertEqual(r["negative"]["zariski_closure_dimension"],3)
    def test_not_proof_by_exclusion(self):
        r=dependencies()
        self.assertNotIn("millennium_HC",r["actual_paths"])
        self.assertNotIn("oma_H1_classical",r["actual_paths"])
        self.assertIn("millennium_HC",r["hypothetical_paths_if_detector_proved"])
        self.assertNotIn("oma_H1_kernel",r["hypothetical_paths_if_detector_proved"])
if __name__=="__main__":unittest.main()
