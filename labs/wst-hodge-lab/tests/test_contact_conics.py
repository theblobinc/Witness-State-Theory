import unittest
from fractions import Fraction
import numpy as np
import cycle_certificates as cc
import contact_conic_cycles as c
from contact_lattice_profile import profile

class ContactTests(unittest.TestCase):
    def test_contact_identities(self):
        for kind in c.TYPES:
            q,g,s=c.contact(kind,0)
            self.assertEqual(cc.pa(cc.pm(q,g),cc.pp(s,2)),cc.plus(*(cc.pp(cc.x(i),6) for i in range(3))))
    def test_weighted_complement(self):
        a,b,z=map(cc.x,range(3))
        B=cc.pa(cc.ps(cc.pp(b,2),cc.fp(cc.C,2)),cc.pp(z,2))
        q,g,s=c.contact("weighted",0)
        self.assertEqual(q,cc.pa(cc.pp(a,2),B))
        self.assertEqual(g,cc.plus(cc.pp(a,4),cc.neg(cc.pm(cc.pp(a,2),B)),cc.pp(B,2)))
    def test_residues_and_norms(self):
        for k,n,d in zip(c.KINDS,(24,20,16,24,16),c.DEG):
            r=c.residue(k)
            self.assertEqual(len(r),n)
            self.assertEqual(cc.pair(r,r),(Fraction(60 if d==6 else 96),)+(Fraction(0),)*11)
    def test_rectangular_smith(self):
        m=np.array([[1,0,0],[0,9,0],[1,9,0],[0,3,0]])
        r=profile(m,3,5,2)
        self.assertEqual(r["valuation_counts"],{0:1,1:1})
        self.assertEqual(r["index_valuation"],1)

if __name__=="__main__":unittest.main()
