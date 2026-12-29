import unittest
from hodge_primitive_residual import analyze

class TestResidual(unittest.TestCase):
    def test_cubic(self):
        r=analyze({"signed_pairing":[["8/3"]],"known_cycle_vectors":[[1]],"target":["3/2"]})
        self.assertTrue(r["target_in_known_span"])
        self.assertEqual(r["coefficients"],["3/2"])
    def test_separation(self):
        r=analyze({"signed_pairing":[[2,1],[1,2]],"known_cycle_vectors":[[1,0],[2,0]],"target":[0,1]})
        self.assertEqual(r["known_rank"],1)
        self.assertEqual(r["residual"],["-1/2","1"])
        self.assertEqual(r["separating_functional"],["0","3/2"])
        self.assertEqual(r["residual_norm"],"3/2")
    def test_empty(self):
        r=analyze({"signed_pairing":[[3]],"known_cycle_vectors":[],"target":[1]})
        self.assertEqual(r["residual_norm"],"3")
    def test_indefinite(self):
        with self.assertRaises(ValueError):
            analyze({"signed_pairing":[[1,2],[2,1]],"known_cycle_vectors":[],"target":[1,0]})
    def test_zero_target(self):
        r=analyze({"signed_pairing":[[1]],"known_cycle_vectors":[],"target":[0]})
        self.assertTrue(r["target_in_known_span"])
    def test_float(self):
        with self.assertRaises(ValueError):
            analyze({"signed_pairing":[[1.0]],"known_cycle_vectors":[],"target":[1]})

if __name__=="__main__": unittest.main()

