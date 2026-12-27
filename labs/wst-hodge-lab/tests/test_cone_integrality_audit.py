import json
from pathlib import Path
import unittest
import numpy as np
from shioda_surface import lattice
from cone_integrality_audit import integral_check,replay_relation,pham_relations,curve_indices
from direct_cone_relation import run as direct_cone_run
from fermat_degree_scan import hodge,linear_support,plane_rows,modular_elimination,minor_det

W=Path(__file__).resolve().parents[1]/"witnesses"

class ReviewTests(unittest.TestCase):
    def test_integral_pham_quotient(self):
        m,_=lattice();r=integral_check(m[53])
        self.assertEqual(r["free_quotient_rank"],105)
        self.assertEqual(r["smith_invariants"],{1:111})
        self.assertEqual(r["relation_count"],144)
    def test_compact_relation(self):
        target=lattice()[0][53];r=replay_relation(target,json.loads((W/"divisor-compact-relation.json").read_bytes()))
        self.assertEqual((r["term_count"],r["l1"],r["max_abs_coefficient"],r["hyperplane_coefficient"]),(54,127,7,-1))
    def test_curve_quotient(self):
        m,_=lattice()
        r=curve_indices(m,m[53])
        self.assertEqual([x["index"] for x in r],[3**18,3**6])
        self.assertEqual([x["target_order"] for x in r],[3,3])
    def test_direct_cone_relation(self):
        r=direct_cone_run(json.loads((W/"translate-basis-certificate.json").read_bytes()),json.loads((W/"divisor-compact-relation.json").read_bytes()))
        self.assertEqual(r["direct_comparisons"],54)
        self.assertEqual(r["cone_plane_pairing"],-1)
        self.assertEqual(r,json.loads((W/"direct-cone-relation.json").read_bytes()))
    def test_neighbor_degrees(self):
        for d,p,h in ((3,3,20),(4,2,141),(5,5,400)):
            self.assertEqual(len(hodge(d)),h);self.assertEqual(set(hodge(d)),linear_support(d))
            a,_=plane_rows(d);rank,rows,cols,det=modular_elimination(a,p)
            self.assertEqual(rank,h);self.assertEqual(minor_det(a[np.ix_(rows,cols)],p),det)

if __name__=="__main__":unittest.main()
