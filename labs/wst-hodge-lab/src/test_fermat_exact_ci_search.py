import unittest
import sympy as S
from fermat_exact_ci_search import (verify, template, finite_roots, from_json,
                                    exact_template_support, block_characters, BETA, SEEDS)

class VerifyTests(unittest.TestCase):
    def test_positive_templates(self):
        for kind,a in (("d2",(6,63,102,57)),("d3",(7,45,83,93))):
            x,pairs,params=template(114,kind); p,r=finite_roots(params,114)
            self.assertTrue(verify(114,a,pairs,x,params,p,r)["nonzero_intersection_certificate"])
    def test_support(self):
        self.assertEqual([exact_template_support(114,k)["term_count"]
                          for k in ("line","d2","d3")],[113,112,222])
        for a in (BETA,*SEEDS): self.assertFalse(block_characters(114,a))
    def test_bad_identity(self):
        x,pairs,params=template(114,"d2"); p,r=finite_roots(params,114)
        f,g=pairs[0]; pairs[0]=(f,g+1)
        with self.assertRaises(ValueError): verify(114,(6,63,102,57),pairs,x,params,p,r)
    def test_bad_root(self):
        x,pairs,params=template(114,"d2"); p,r=finite_roots(params,114); r[0]=0
        with self.assertRaises(ValueError): verify(114,(6,63,102,57),pairs,x,params,p,r)
    def test_bad_denominator_even_if_specialized_away(self):
        x,pairs,params=template(114,"d2"); p,r=finite_roots(params,114)
        f,g=pairs[0]; pairs[0]=(f+(params[0][0]-r[0])*x[0]**2/p,g)
        with self.assertRaisesRegex(ValueError,"denominator"): verify(114,(6,63,102,57),pairs,x,params,p,r)
    def test_json(self):
        # Two paired lines on Fermat quartic; t^4=-1, t=2 mod17.
        # f_i=x_i0 - t*x_i1; each g_i=sum_{j=0}^3 x_i0^(3-j)(t*x_i1)^j.
        pairs=[]
        for i in (0,2):
            f=[]; g=[]
            e=[0]*5; e[i]=1; f.append([1,e])
            e=[0]*5; e[i+1]=1; e[4]=1; f.append([-1,e])
            for j in range(4):
                e=[0]*5; e[i]=3-j; e[i+1]=j; e[4]=j; g.append([1,e])
            pairs.append([f,g])
        d={"degree":4,"character":[1,3,1,3],"prime":17,"pairs":pairs,
           "parameters":[{"monic_poly_ascending":[1,0,0,0,1],"root_mod_prime":2}]}
        self.assertTrue(from_json(d)["nonzero_intersection_certificate"])
if __name__=="__main__": unittest.main()
