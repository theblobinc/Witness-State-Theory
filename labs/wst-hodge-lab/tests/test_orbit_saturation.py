import unittest
import numpy as np
from itertools import product
from orbit_saturation import Rank
from orbit_closure import Action,G,descriptor_after,t_of
from independent_rank import rank_mod2,rank_mod3
import translate_basis as tb
import cubic_pair_cycles as c

class OrbitTests(unittest.TestCase):
    def test_incremental_rank(self):
        rng=np.random.default_rng(201)
        for p,ref in ((2,rank_mod2),(3,rank_mod3)):
            m=rng.integers(-4,5,(30,40));r=Rank(p,40)
            for row in m:r.add(row)
            self.assertEqual(r.rank,ref(m))
            for row in m:self.assertFalse(r.add(row))
    def test_action_orders(self):
        rng=np.random.default_rng(12);r=rng.integers(-2,3,3125);a=Action()
        # Diagonal shifts have order six on the extension representation.
        for gen in G[:5]:
            x=r.copy()
            for _ in range(6):x=a.apply(a.extend(x),gen)
            self.assertTrue(np.array_equal(x,r))
        # Adjacent permutations within the affine coordinates have order 2.
        # The x4/x5 swap requires projective characters with nonzero sixth
        # coordinate: test on a genuine seed period in full replay, not on
        # arbitrary affine rows.
        for gen in G[5:9]:
            x=a.apply(a.extend(r),gen)
            self.assertTrue(np.array_equal(a.apply(a.extend(x),gen),r))
    def test_descriptors(self):
        d=("linear",tuple(range(6)),(1,2,3,4,5))
        for gen in G:
            x=d
            for _ in range(6 if gen[0]=="shift" else 2):x=descriptor_after(x,gen)
            self.assertEqual(x,d)
        self.assertEqual(tb.translate(t_of(d[2])),d[2])
    def test_new_factors(self):
        self.assertEqual(len(c.residue(c.KINDS[0])),30)
        self.assertEqual(len(c.residue(c.KINDS[1])),36)

if __name__=="__main__":unittest.main()
