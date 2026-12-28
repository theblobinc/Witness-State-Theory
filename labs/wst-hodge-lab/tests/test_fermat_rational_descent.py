import unittest
from delsarte_cover import certificate,chain
from fermat_rational_descent import full, invariant, independent_full, independent_invariant, units, balanced, classification

class Tests(unittest.TestCase):
    def test_sextic(self):
        self.assertEqual(full(6)["counts"],{"cone":1721,"product":30})
    def test_degree12(self):
        r=full(12)
        self.assertEqual(r["counts"],{"cone":49421,"product":3570})
        self.assertEqual(independent_full(12),r["counts"])
    def test_quartic_invariant(self):
        c=certificate(chain(4));r=invariant(c)
        self.assertEqual((r["annihilator_size"],r["primitive_invariant"],r["hodge_invariant"]),(768,162,102))
        self.assertEqual(r["counts"],{"cone":102})
        self.assertEqual(independent_invariant(c),r["counts"])
    def test_chain_sextic(self):
        self.assertEqual(invariant(certificate(chain(6)))["counts"],{"cone":948,"product":32})
    def test_degree33_frontier(self):
        a=(1,4,16,22,25,31)
        self.assertTrue(balanced(a,33,units(33)))
        self.assertEqual(classification(a,33,units(33)),("unresolved",))
        b=tuple(2*x for x in a)
        self.assertEqual(classification(b,66,units(66)),("unresolved",))
    def test_curve_product(self):
        r=full(36)
        self.assertEqual(r["counts"]["curve_product"],8640)
        self.assertEqual(r["counts"]["unresolved"],60480)
if __name__=="__main__":unittest.main()
