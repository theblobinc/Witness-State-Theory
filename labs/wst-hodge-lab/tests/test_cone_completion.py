import unittest
from fractions import Fraction
import numpy as np
from shioda_surface import lattice,line,push,hodge
from surface_curves import periods
from shioda_controls import image_with_line,permute_period
from cone_completion import cone,pairing,support
import cycle_certificates as cc

class ConeTests(unittest.TestCase):
    def test_surface_lattice(self):
        m,s=lattice()
        self.assertEqual(m.shape,(85,216))
        self.assertEqual(s["rank_mod2"],85);self.assertEqual(s["rank_mod3"],85)
    def test_curve_normalization(self):
        for k,n in (("line",Fraction(-25,6)),("aoki",Fraction(-12)),("diagonal",Fraction(-12)),("weighted",Fraction(-12))):
            v=periods(k);self.assertEqual(pairing(v,v,2),n)
    def test_divisor(self):
        m,_=lattice();v=m[53]
        self.assertEqual(len(support(v,2)),30)
        self.assertTrue(set(support(v,2))<=set(hodge(2)))
        self.assertEqual(pairing(v,v,2),-234)
        self.assertEqual(pairing(v,line(),2),-2)
    def test_cone_factor(self):
        m,_=lattice();v=m[53]
        self.assertTrue(np.array_equal(cone(v),-push(v,line())))
        self.assertEqual(np.max(np.abs(cone(v))),6)
    def test_image_equations(self):
        for j in range(4):
            p=list(range(4));p[3],p[j]=p[j],p[3]
            for k in ("line","aoki"):
                dt=image_with_line(k,p)
                ex=Fraction(125,6) if k=="line" else Fraction(60)
                self.assertEqual(cc.pair(dt,dt),(ex,)+(Fraction(0),)*11)

if __name__=="__main__":unittest.main()
