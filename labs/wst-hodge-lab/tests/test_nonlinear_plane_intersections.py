import json,os,unittest
from pathlib import Path
from nonlinear_plane_intersections import ring_setup,projective_length,geometric_intersection
class NonlinearPlaneIntersection(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.R,cls.B=ring_setup()
    def test_proper_scheme_length(self):
        R=self.R;u,v,w=R.gens
        self.assertEqual(projective_length([u**2,v**3],R)[0],6)
        self.assertEqual(projective_length([u,v,w],R)[0],0)
    def test_residual_and_excess(self):
        R=self.R;u,v,w=R.gens
        r=geometric_intersection([u*v,u*w,R.zero],[2,3,1],R)
        self.assertEqual((r["divisor_degree"],r["residual_length"],r["intersection"]),(1,1,0))
        r=geometric_intersection([u,R.zero,R.zero],[2,3,1],R)
        self.assertEqual(r["intersection"],-1)
        r=geometric_intersection([R.zero]*3,[1,1,1],R)
        self.assertEqual(r["intersection"],21)
    def test_source_bound_witness(self):
        p=Path(os.environ.get("WST_NONLINEAR_WITNESS",str(Path(__file__).resolve().parents[1]/"witnesses/nonlinear-plane-intersections.json")))
        r=json.loads(p.read_bytes())
        self.assertEqual(r["rows_checked"],1244)
        self.assertEqual(sum(r["proper_by_family"].values()),1192)
        self.assertEqual(sum(r["excess_by_family"].values()),52)
        self.assertEqual(len({x["row"] for x in r["records"]}),1244)
        self.assertIn("cone",r)
        self.assertEqual(r["cone"]["orbit_rows"],45)
        self.assertEqual(r["cone"]["summand_evaluations"],1710)
if __name__=="__main__":unittest.main()
