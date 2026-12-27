import unittest
from plane_cross_matching import (BASE,MATCHINGS,consistent_components,
  residue_intersection,run)
class PlaneCrossMatching(unittest.TestCase):
    def test_same_matching(self):
        for k in range(4):
            b=(0,)*k+(1,)*(3-k)
            self.assertEqual(consistent_components(BASE,(0,0,0),BASE,b),k)
            self.assertEqual(residue_intersection(BASE,(0,0,0),BASE,b),(1-(-5)**k)//6)
    def test_distinct_matching(self):
        for m in MATCHINGS[1:]:
            for a in ((0,0,0),(1,2,3)):
                k=consistent_components(BASE,(0,0,0),m,a)
                self.assertEqual(residue_intersection(BASE,(0,0,0),m,a),(1-(-5)**k)//6)
                self.assertEqual(residue_intersection(m,a,BASE,(0,0,0)),(1-(-5)**k)//6)
    def test_full_replay(self):
        r=run()
        self.assertEqual(r["relative_pairings_checked"],3240)
        self.assertEqual(r["ordered_pairings_covered_by_symmetry"],10497600)
        self.assertEqual(sum(r["intersection_counts"].values()),3240)
        self.assertEqual(r["intersection_counts"][21],1)
