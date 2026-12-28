import itertools
import unittest
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / 'src'))
from oriented_top_chain import certify_top_chain


class OrientationTests(unittest.TestCase):
    def test_boundaries_of_simplices(self):
        for n in range(1, 8):
            with self.subTest(dimension=n):
                tops = list(itertools.combinations(range(n + 2), n + 1))
                c = certify_top_chain(reversed(tops))
                self.assertEqual(c.dimension, n)
                self.assertEqual(c.facet_count, (n + 2) * (n + 1) // 2)
                self.assertEqual(c.coefficients, tuple((-1)**i for i in range(n + 2)))
                neg = certify_top_chain(tops, -1)
                self.assertEqual(neg.coefficients, tuple(-x for x in c.coefficients))

    def test_point(self):
        self.assertEqual(certify_top_chain([(0,)]).coefficients, (1,))

    def test_boundary(self):
        with self.assertRaisesRegex(ValueError, "incidences"):
            certify_top_chain([(0, 1, 2)])

    def test_disconnected(self):
        tops = [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3)]
        with self.assertRaisesRegex(ValueError, "disconnected"):
            certify_top_chain(tops)

    def test_duplicate(self):
        with self.assertRaisesRegex(ValueError, "duplicate"):
            certify_top_chain([(0, 1), (1, 0)])

    def test_nonorientable_rp2(self):
        tops = [tuple(map(int, s)) for s in
                ("123", "124", "135", "146", "156", "236", "245", "256", "345", "346")]
        with self.assertRaisesRegex(ValueError, "orientation contradiction"):
            certify_top_chain(tops)

    def test_facet_three_incidents(self):
        with self.assertRaisesRegex(ValueError, "incidences"):
            certify_top_chain([(0, 1), (0, 2), (0, 3)])

    def test_repeated_vertices_and_nonpure(self):
        for tops in ([(0, 0)], [(0, 1), (0, 1, 2)]):
            with self.subTest(tops=tops), self.assertRaises(ValueError):
                certify_top_chain(tops)


if __name__ == "__main__":
    unittest.main()
