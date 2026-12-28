import unittest
from delsarte_cover import certificate, chain, loop
class Tests(unittest.TestCase):
    def test_diagonal(self):
        for d in range(2,13):
            c=certificate([[d*int(i==j) for j in range(6)] for i in range(6)])
            self.assertEqual((c["fermat_degree"],c["torus_degree"]),(d,1))
    def test_chain(self):
        for d in range(3,13):
            c=certificate(chain(d))
            self.assertEqual(c["fermat_degree"],d*(d-1))
            self.assertEqual(c["torus_degree"],d*(d-1)**4)
    def test_loop(self):
        for d in range(3,13):
            c=certificate(loop(d))
            self.assertGreater(c["torus_degree"],0)
    def test_bad(self):
        for a in ([[2,0,0],[2,0,0],[0,0,2]], [[2,0,0],[0,3,0],[0,0,2]], [[2,0,0],[0,-2,4],[0,0,2]]):
            with self.assertRaises(ValueError): certificate(a)
if __name__=="__main__": unittest.main()
