import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from pham_chain_words import alternating_chain, face_boundary, norm_relation, verify


class PhamChainWords(unittest.TestCase):
    def test_sextic_fourfold(self):
        r = verify()
        self.assertEqual(r["chain_terms"], 32)
        self.assertEqual(r["face_zero"], [True]*5)
        self.assertEqual(r["norm_zero"], [True]*5)

    def test_arbitrary_small_dimensions_degrees(self):
        for n in range(6):
            for d in range(2, 10):
                self.assertEqual(verify(n, d)["chain_terms"], 2**(n+1))

    def test_reject_corrupted_signed_chain(self):
        c = alternating_chain()
        c[(0,)*5] += 1
        for i in range(5):
            self.assertTrue(face_boundary(c, i))
            self.assertTrue(norm_relation(c, i))
