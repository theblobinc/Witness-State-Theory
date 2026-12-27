import copy
import unittest
from fractions import Fraction
import cycle_certificates as cc
from rational_descent import certificate, trace_coefficient, gram_from_vectors, N

class RationalDescentTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.blocks=cc.project_support()["rational_blocks"]["blocks"]
        cls.polys={k:cc.residue(k) for k in ("linear","aoki-shioda","type3")}

    def test_rank(self):
        c=certificate()
        self.assertEqual(c["fourier"]["trace_numerators"],[2,1,-1,-2,-1,1])
        self.assertEqual(c["spanning"]["rank"],1751)
        self.assertEqual(c["spanning"]["full_rational_hodge_rank"],1752)
        self.assertEqual(c["spanning"]["blocks"],876)
        self.assertEqual(c["spanning"]["family_ranks"],{"linear":1001,"aoki-shioda":720,"type3":30})

    def test_rational_coefficients(self):
        self.assertEqual(trace_coefficient((3,)*6,(1,0,0,0,0)),Fraction(-1,N))
        self.assertEqual(trace_coefficient((1,1,1,5,5,5),(1,0,0,0,0)),Fraction(1,N))
        self.assertEqual(trace_coefficient((1,1,1,5,5,5),(0,0,0,0,0)),Fraction(2,N))

    def test_bad_gram_rejected(self):
        b=copy.deepcopy(self.blocks[0])
        b["gram"][0][0]="0"
        with self.assertRaisesRegex(ValueError,"Gram mismatch"):
            gram_from_vectors(b,self.polys)

    def test_bad_translate_rejected(self):
        b=copy.deepcopy(next(b for b in self.blocks if len(b["orbit"])==2))
        b["coordinate_translate"]=5
        with self.assertRaisesRegex(ValueError,"separating translate"):
            gram_from_vectors(b,self.polys)

if __name__=="__main__":
    unittest.main()
