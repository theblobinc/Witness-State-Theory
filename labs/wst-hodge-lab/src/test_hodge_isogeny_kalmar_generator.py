import unittest
from copy import deepcopy
from hodge_isogeny_kalmar_generator import graph,validate_record,parity_record,words,weight


class CorrespondenceTests(unittest.TestCase):
    def test_graphs(self):
        for m in range(1,7):
            r=graph(m)
            self.assertTrue(validate_record(r))
            self.assertEqual(r["graph_residual_pairing"],-4*m)
            self.assertEqual(r["surface_degree"],6*(2*m*m+1))

    def test_signed_candidates(self):
        for n in range(1,101):
            r=parity_record(n)
            self.assertEqual(sum(map(weight,words(n))),r["net_signed_multiplicity"])
            self.assertNotEqual(r["net_signed_multiplicity"],0)
        self.assertEqual(parity_record(6)["net_signed_multiplicity"],2)

    def test_bad_serialization(self):
        r=graph(2)
        for field in ("elliptic_map_degree","graph_residual_pairing","surface_degree"):
            bad=deepcopy(r); bad[field]+=1
            with self.assertRaises(AssertionError): validate_record(bad)
        bad=deepcopy(r)
        bad["rational_map"]["Y_over_y"]["numerator_desc"][0]="0"
        with self.assertRaises(AssertionError): validate_record(bad)


if __name__=="__main__":
    unittest.main()
