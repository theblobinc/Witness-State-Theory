import unittest
from dataclasses import replace
from xavi_memory.wg_adaptive_representation_v1 import RepresentationProfile, candidate_binding

D = "shake256-512:" + "a" * 128

class AdaptiveRepresentationTests(unittest.TestCase):
    def profile(self, dimension):
        return RepresentationProfile("encoder", D, "semantic-v1", "text", dimension, "l2")

    def test_dimensions_and_stable_object(self):
        a, b = self.profile(256), self.profile(1024)
        x = candidate_binding(object_id=D, object_type="document", profile=a,
                              values=[1.0]*256, witness_ref=D, max_dimension=2048)
        y = candidate_binding(object_id=D, object_type="document", profile=b,
                              values=[1.0]*1024, witness_ref=D, max_dimension=2048)
        self.assertEqual(x["object_id"], y["object_id"])
        self.assertNotEqual(x["vector_digest"], y["vector_digest"])
        self.assertNotEqual(a.partition, b.partition)

    def test_profile_isolation(self):
        p = self.profile(2)
        for other in (replace(p, space_id="other"), replace(p, metric="cosine"),
                      replace(p, encoder_digest="shake256-512:"+"b"*128),
                      replace(p, modality="image")):
            self.assertNotEqual(p.partition, other.partition)

    def test_bad_vectors(self):
        p = self.profile(2)
        for values in ([1], [1, float("nan")], [1, float("inf")], [1, 1e100],
                       [1, True], [1, "2"]):
            with self.assertRaises(ValueError):
                p.vector_digest(values, max_dimension=2)
        with self.assertRaises(ValueError):
            p.vector_digest([1, 2], max_dimension=1)

    def test_canonical_zero_and_tampering(self):
        p = self.profile(2)
        self.assertEqual(p.vector_digest([0., 1.], max_dimension=2),
                         p.vector_digest([-0., 1.], max_dimension=2))
        self.assertNotEqual(p.vector_digest([0., 1.], max_dimension=2),
                            p.vector_digest([0., 2.], max_dimension=2))

    def test_cosine_zero_and_norm(self):
        p = replace(self.profile(2), metric="cosine", normalization="unit_l2")
        for values in ([0, 0], [1, 1]):
            with self.assertRaises(ValueError):
                p.vector_digest(values, max_dimension=2)
        self.assertTrue(p.vector_digest([1, 0], max_dimension=2).startswith("shake256-512:"))

if __name__ == "__main__":
    unittest.main()
