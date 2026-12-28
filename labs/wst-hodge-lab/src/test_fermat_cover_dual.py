import itertools, math, unittest
from fermat_cover_dual import trees,verify,M,WORD
class TestCoverDual(unittest.TestCase):
    def test_chart_count(self):
        self.assertEqual(len(trees(M,WORD)),104)
    def test_dp_against_brute_force(self):
        m=6;T=((1,2,3),(1,1,4))
        for P in [((1,2,3),(1,1,4)),((2,2,2),(2,2,2)),((0,0,6),(0,0,6))]:
            choices=[]
            for t,p in zip(T,P):
                choices.append([(0,0,False)]+[(k*a,k*c,True) for a,c in zip(t,p) for k in range(1,m//math.gcd(m,a)+1)])
            margins=[sum(x[1] for x in row)-math.gcd(m,sum(x[0] for x in row)) for row in itertools.product(*choices) if any(x[2] for x in row)]
            self.assertEqual(verify(m,T,P,1),(min(margins)>=0,min(margins)))
    def test_malformed(self):
        with self.assertRaises(AssertionError):verify(6,((1,2,3),),(),1)
        with self.assertRaises(AssertionError):verify(6,((1,2,3),),((1,2,3),),0)
        with self.assertRaises(AssertionError):verify(6,((1,2,3),),((-1,3,4),),1)
if __name__=='__main__':unittest.main()
