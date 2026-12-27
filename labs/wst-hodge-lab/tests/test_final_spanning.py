import json,unittest
from pathlib import Path
from explicit_equation_review import run as review
from explicit_spanning_replay import run as span
from complete_intersection_audit import run as purity
from period_normalization_audit import run as norm
from fermat_septic_rank import run as septic
W=Path(__file__).resolve().parents[1]/'witnesses'
def get(n):return json.loads((W/(n+'.json')).read_bytes())
class FinalSpanningTests(unittest.TestCase):
    def test_independent_equation_review(self):
        self.assertEqual(review(W),get('explicit-equation-review'))
    def test_complete_intersection_hypotheses(self):
        self.assertEqual(purity(),get('complete-intersection-audit'))
    def test_gamma_and_linear_normalization(self):
        self.assertEqual(norm(),get('period-normalization-audit'))
    def test_explicit_full_spanning(self):
        r=span(W);self.assertEqual(r,get('explicit-spanning-replay'))
        self.assertEqual([r['results'][k]['rank'] for k in ['precone_mod2','precone_mod3','explicit_mod2','explicit_mod3']],[1752,1707,1752,1752])
    def test_septic_rank(self):
        self.assertEqual(septic(),get('fermat-septic-rank'))
if __name__=='__main__':unittest.main()
