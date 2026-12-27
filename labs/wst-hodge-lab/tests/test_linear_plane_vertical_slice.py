import json
import sys
import unittest
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/"src"))
from linear_plane_vertical_slice import run,gram,matchings
class LinearPlaneSlice(unittest.TestCase):
    def test_source_bound_replay(self):
        self.assertEqual(json.loads(json.dumps(run())),json.loads((ROOT/"witnesses/linear-plane-vertical-slice.json").read_text()))
    def test_intersection_values(self):
        B=gram()
        self.assertEqual(int(B[0,0]),21)
        self.assertEqual(int(B[0,1]),-4)
        self.assertEqual(int(B[0,7]),1)
        self.assertEqual(int(B[0,43]),0)
        self.assertTrue(np.all(B.sum(axis=1)==36))
    def test_perfect_matchings(self):
        P=list(matchings(tuple(range(6))))
        self.assertEqual(len(P),15)
        self.assertEqual(len(set(P)),15)
        for m in P:self.assertEqual(set(sum(m,())),set(range(6)))
if __name__=="__main__": unittest.main()
