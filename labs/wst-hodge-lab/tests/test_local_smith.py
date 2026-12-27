import sys,unittest
from pathlib import Path
import numpy as np
from sympy import Matrix,ZZ
from sympy.matrices.normalforms import smith_normal_form
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from local_smith import local_profile
from independent_rank import rank_mod2,rank_mod3
from vanishing_periods import gamma27, weight, SQRT3, ROOTS
import cycle_certificates as cc
import translate_basis as tb

class LocalSmithTests(unittest.TestCase):
    def test_against_exact_symbolic_smith(self):
        rng=np.random.default_rng(206)
        cases=[[[2,0],[0,27]],[[4,6,8],[3,9,15]],[[0,0],[0,0]],[[0,8],[81,0]]]
        cases += [rng.integers(-40,41,size=(4,6)).tolist() for _ in range(8)]
        for a in cases:
            s=smith_normal_form(Matrix(a),domain=ZZ)
            diag=[abs(int(s[i,i])) for i in range(min(s.shape))]
            for p in (2,3):
                expected=[]
                for d in diag:
                    if not d:continue
                    v=0
                    while d%p==0:d//=p;v+=1
                    expected.append(v)
                r=local_profile(a,p,12)
                self.assertEqual(r["valuations"],expected)
                self.assertEqual(r["unresolved"],diag.count(0))
    def test_independent_bit_rank(self):
        rng=np.random.default_rng(88)
        for _ in range(10):
            a=rng.integers(-5,6,size=(10,12))
            for p,f in [(2,rank_mod2),(3,rank_mod3)]:
                r=local_profile(a,p,5)
                self.assertEqual(f(a),r["valuations"].count(0))
    def test_precision_exhaustion_is_visible(self):
        self.assertEqual(local_profile([[1,0],[0,2**20]],2,12)["unresolved"],1)
    def test_gamma_factor_identity(self):
        self.assertEqual(cc.fm(SQRT3,SQRT3),cc.integer(3))
        # Reflection: for complementary characters, Gamma(a/6)*Gamma(1-a/6)
        # /pi^6 = product 1/sin(pi*a/6).
        # sin(a*pi/6) is 1/2, sqrt3/2, 1, sqrt3/2, 1/2.
        for a in tb.TARGET:
            b=tuple(6-x for x in a)
            v=cc.fm(gamma27(a),gamma27(b))
            s=cc.ONE
            for x in a:
                s=cc.fm(s,cc.integer(2) if x==3 else SQRT3 if x in (2,4) else cc.ONE)
            self.assertEqual(cc.fm(v,s),cc.integer(27**2*2**6))
    def test_linear_plane_period_normalization(self):
        poly=cc.residue("linear")
        for e,v in poly.items():
            a=tuple(x+1 for x in e)
            self.assertEqual(poly[tuple(4-x for x in e)],cc.scale(cc.fp(cc.MU,sum(a[::2])),216))
        # Equation (2.20) fixes the residue sign; using the opposite sign
        # for every vanishing-cycle generator does not change the inclusion.
        self.assertEqual(cc.fp(cc.MU,2),ROOTS[1])
    def test_invalid_character(self):
        with self.assertRaises(ValueError):gamma27((1,1,1,1,1,1))

if __name__=="__main__":
    unittest.main()
