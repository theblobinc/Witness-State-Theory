import unittest
from itertools import combinations_with_replacement
from fermat_210_parity_correspondence import *

class TestParity(unittest.TestCase):
    def test_small_exhaustive(self):
        for m in range(3,13):
            for k in (2,3):
                self.assertEqual(set(balanced_words(m,k)),
                    {w for w in combinations_with_replacement(range(1,m),2*k)
                     if balanced(m,w)})
    def test_cancellation(self):
        w=(42,168,70,140,84,126,1,2)
        out,pairs=cancel(w)
        self.assertEqual(out,(1,2)); self.assertEqual(len(pairs),3)
        self.assertEqual(parity(w),parity(out))
    def test_full(self):
        r=run()
        self.assertEqual(r['surface_words'],6125)
        self.assertEqual([len(x['factors']) for x in r['chains']],[9,7])
        self.assertEqual(r['reverse_anchor_chain']['target'],tuple(sorted(M-3*x for x in ANCHOR70)))
        self.assertEqual(r['divisor_level_census'][-1]['odd_words'],48)

if __name__=='__main__':unittest.main()
