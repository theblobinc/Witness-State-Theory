import unittest
from cycle_purity import certificate, triangular_certificate
import cycle_certificates as cc


class CyclePurityTest(unittest.TestCase):
    def test_exact_degrees_and_normal_bundle(self):
        data = certificate()["families"]
        for kind, deg, self_int, primitive in (
            ("linear",1,21,"125/6"),
            ("aoki-shioda",6,66,"60"),
            ("type3",12,120,"96"),
        ):
            with self.subTest(kind=kind):
                row=data[kind]
                self.assertEqual((row["free_rank_and_projective_degree"],
                                  row["cycle_self_intersection"],
                                  row["primitive_self_intersection"]),
                                 (deg,self_int,primitive))
                self.assertEqual(sum(row["hilbert_numerator"]),deg)
                self.assertEqual(row["codimension_in_sextic"],2)
                h=row["hilbert_function_0_to_9"]
                self.assertEqual(h[-1]-2*h[-2]+h[-3],deg)
                self.assertTrue(row["residue_pairing_matches"])

    def test_rejects_wrong_fermat_factor(self):
        pairs=cc.factors("linear")
        pairs[0]=(cc.x(0),pairs[0][1])
        with self.assertRaisesRegex(ValueError,"Fermat identity"):
            triangular_certificate("linear",pairs)

    def test_rejects_nonmonic_unit_change(self):
        # Preserve F by scaling f by -1 and g by -1.
        pairs=cc.factors("linear")
        pairs[0]=tuple(cc.neg(p) for p in pairs[0])
        with self.assertRaisesRegex(ValueError,"not monic"):
            triangular_certificate("linear",pairs)


if __name__=="__main__":
    unittest.main()
