import unittest
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from fractions import Fraction as Q
from analytic_witness import (hurwitz_bounds,dyadic_certificate,germs,
    recover_riccati,riccati_recurrence,carleman,matrix_mul,poly_compose)

class AnalyticWitnessTest(unittest.TestCase):
    def test_all_order_cells(self):
        expected=[
            [656514225221589,177603622859984,86813958404375,53900266218349,37997442013414],
            [3813916820274734,484859316206671,148027660734506,64957709378639,34802358822444],
            [22810056951105628,1431370087418638,285606475314604,91864447592584,38461074062710],
            [136805424584389372,4279392317342417,565496605476124,135129570567977,44753940832855]]
        for m,row in enumerate(expected,1):
            for k,ans in enumerate(row,1):
                n,t,l,u=dyadic_certificate(m,Q(k,6))
                self.assertEqual(n,ans)
                self.assertLess(Q(n,2**44),l)
                self.assertLess(u,Q(n+1,2**44))
                self.assertLessEqual(t,512)
    def test_duplicate_intervals(self):
        for m in range(1,9):
            bounds=[hurwitz_bounds(m,Q(k,6),512) for k in (1,2,4,5)]
            (a,A),(b,B),(c,C),(d,D)=bounds
            q=2**(m+1)+1
            self.assertLessEqual(a-D-q*(B-c),0)
            self.assertGreaterEqual(A-d-q*(b-C),0)
    def test_exact_tail_against_finite_partial_and_coarse_integral(self):
        for m in range(1,5):
            a=Q(2,7)
            n=12
            lo,hi=hurwitz_bounds(m,a,n,50)
            # Independent sum+monotone integral comparison at a much later cutoff.
            k=120
            partial=sum((1/(a+j)**(m+1) for j in range(k)),Q(0))
            cl=partial+1/(m*(a+k)**m)
            cu=partial+1/(m*(a+k-1)**m)
            self.assertLessEqual(lo,cu)
            self.assertGreaterEqual(hi,cl)
            self.assertLessEqual(lo,hi)
    def test_invalid(self):
        for m,a,n in [(0,Q(1),1),(1,Q(0),1),(1,Q(1),-1)]:
            with self.assertRaises(ValueError): hurwitz_bounds(m,a,n)
        with self.assertRaises(ArithmeticError): dyadic_certificate(1,Q(1,6),44,1)
    def test_riccati(self):
        g,fs=germs(33)
        expected={"tan_sin":(1,0,1),"tanh_sin":(1,0,-1),
                  "logistic_sin":(0,1,-1),"exp_sin":(0,1,0)}
        for k,f in fs.items():
            abc,held=recover_riccati(f,g)
            self.assertEqual(abc,expected[k])
            self.assertEqual(held,26)
            self.assertEqual(riccati_recurrence(g,abc,f[0],33),f)
    def test_holdout_corruption_and_nonidentifiability(self):
        g,fs=germs(33)
        f=fs["tan_sin"][:]
        f[-1]+=1
        with self.assertRaisesRegex(ArithmeticError,"holdout"): recover_riccati(f,g)
        with self.assertRaisesRegex(ArithmeticError,"nonunique"):
            recover_riccati([Q(1)]*1+[Q(0)]*33,[Q(1)]+[Q(0)]*33)
    def test_carleman_pointed(self):
        g,fs=germs(12)
        f=fs["logistic_sin"][:]
        f[0]-=Q(1,2)
        h=fs["tan_sin"]
        n=12
        self.assertEqual(carleman(poly_compose(f,h,n),n),
                         matrix_mul(carleman(f,n),carleman(h,n)))
        self.assertEqual(carleman(poly_compose(h,f,n),n),
                         matrix_mul(carleman(h,n),carleman(f,n)))
        with self.assertRaises(ValueError): carleman(fs["exp_sin"],n)
        with self.assertRaises(ValueError): poly_compose(h,fs["exp_sin"],n)

if __name__=="__main__":
    unittest.main()
