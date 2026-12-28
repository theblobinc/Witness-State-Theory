import unittest
from itertools import product
from kalmar_height_four_sections import root_square,mul,trim,invariants,sieve,run

class HeightFourTests(unittest.TestCase):
    def test_square_root_exhaustive(self):
        p=5
        squares={tuple(trim(mul(b,b,p))) for b in product(range(p),repeat=3)}
        for a in product(range(p),repeat=5):
            r=root_square(a,p)
            self.assertEqual(r is not None,tuple(trim(list(a))) in squares)
            if r is not None:self.assertEqual(trim(mul(r,r,p)),trim(list(a)))
    def test_bad_reduction_rejected(self):
        self.assertIsNone(invariants((2,5),False,5))
        self.assertIsNone(invariants((2,3),True,7))
    def test_nonzero_and_empty(self):
        a=sieve(*invariants((2,3),False,7),7,check=True)
        b=sieve(*invariants((2,5),True,7),7,check=True)
        self.assertEqual(a["section_count"],0)
        self.assertEqual(b["section_count"],4)
    def test_all_pencils(self):
        rows=run()["rows"]
        self.assertEqual(len({(tuple(r["primes"]),r["direction"]) for r in rows if r["section_count"]==0}),18)
        self.assertEqual(len(rows),21)

if __name__=="__main__":unittest.main()
