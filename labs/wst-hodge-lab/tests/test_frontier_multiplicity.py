import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1] / 'src'))
from frontier_multiplicity import multiplicity_census
from characters import census


class FrontierMultiplicityTests(unittest.TestCase):
    def test_cross_method_replay(self):
        count = multiplicity_census()
        ordered = census(6)
        self.assertEqual(count['ordered_count'], ordered['hodge_count'])
        sig = count['signature_counts']
        self.assertEqual(sig['TTF'] + sig['TTT'], ordered['counts']['fully_paired'])
        self.assertEqual(sig['FTF'] + sig['FTT'], ordered['counts']['partially_paired'])
        self.assertEqual(sig['FFT'], ordered['counts']['unpaired'])
        self.assertNotIn('FFF', sig)
        self.assertEqual(count['permutation_orbits'], 18)
        self.assertEqual(count['permutation_galois_orbits'], 14)


if __name__ == '__main__':
    unittest.main()
