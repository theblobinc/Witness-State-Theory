import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from cycle_certificates import project_support,fp,MU,C,integer
from frontier import census_general
class Cycles(unittest.TestCase):
    def test_field(self):
        self.assertEqual(fp(MU,6),integer(-1));self.assertEqual(fp(C,3),integer(2))
    def test_rank(self):
        r=project_support();self.assertEqual(r["rational_blocks"]["rank"],1751)
        self.assertEqual(r["rational_blocks"]["count"],876)
        self.assertEqual(r["matrix"]["size"],1751)
    def test_frontier(self):
        self.assertEqual(census_general(6,4)["candidate_count"],1751)
        self.assertEqual(census_general(6,2)["candidate_count"],85)
        with self.assertRaises(ValueError):census_general(100,4)
