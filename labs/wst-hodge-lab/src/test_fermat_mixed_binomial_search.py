import unittest
from fermat_mixed_binomial_search import (mixed_type3_control,type3_support,elimination_filter,SEEDS)

class MixedTests(unittest.TestCase):
    def test_positive_mixed(self):
        r=mixed_type3_control()
        self.assertTrue(r["nonzero_intersection_certificate"])
        self.assertTrue(r["no_complementary_pair_anywhere"])
        self.assertEqual(r["socle_product_mod_p"],103)
    def test_sextic_control(self):
        r=mixed_type3_control(6)
        self.assertTrue(r["nonzero_intersection_certificate"])
    def test_support(self):
        r=type3_support(114)
        self.assertEqual(r["ordered_support"],12544)
        self.assertEqual(r["no_complementary_pair_orbits"],48)
        self.assertTrue(r["all_unit_hodge"])
    def test_seed_obstruction(self):
        for word in SEEDS:
            r=elimination_filter(114,19,word)
            self.assertEqual(r["parameter_patterns_tested"],3860)
            self.assertTrue(r["excluded_for_full_ci"])
    def test_filter_does_not_exclude_positive(self):
        r=elimination_filter(114,19,(112,1,58,108,3,60))
        self.assertTrue(r["mod_prime_congruence_matches"])
        self.assertFalse(r["excluded_for_full_ci"])
if __name__=="__main__":unittest.main()
