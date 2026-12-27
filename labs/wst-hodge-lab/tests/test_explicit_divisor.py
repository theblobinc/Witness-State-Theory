import json,unittest
from pathlib import Path
import numpy as np
from divisor_explicit_norm import equations,det4,surface_period,run
from divisor_smoothness import run as smooth,verify
from divisor_explicit_cone import run as cone
from divisor_symmetric_norm import run as norm
from export_explicit_divisor_lean import source
W=Path(__file__).resolve().parents[1]/"witnesses"
def get(name):return json.loads((W/(name+".json")).read_bytes())
class ExplicitDivisorTests(unittest.TestCase):
    def test_exact_characteristic_zero_equations_and_periods(self):
        w=get("divisor-equation-target")
        for k,sgn in [(-1,1),(1,-1)]:
            q,A,c,cg,_=equations(2,1,k)
            self.assertTrue(np.array_equal(surface_period(det4([q,A,c,cg])),sgn*np.array(w["periods"])))
    def test_full_intersection_replay(self):
        r=run(get("divisor-equation-target"))
        self.assertEqual(r,get("divisor-explicit-norm"))
        self.assertEqual(len(r["matching_equations"]),2)
    def test_smoothness_certificates(self):
        r=smooth(); stored=get("divisor-smoothness")
        self.assertEqual(r,stored)
        for ch in stored["charts"]:
            gens=[{tuple(e):v for e,v in g} for g in ch["generator_terms"]]
            self.assertTrue(verify(gens,ch["unit_identity_terms"],109))
    def test_actual_cone_without_division(self):
        self.assertEqual(cone(W),get("divisor-explicit-cone"))
    def test_modular_search_small_fields(self):
        for p,mu in [(13,2),(37,8)]:
            self.assertEqual(norm(get("divisor-equation-target"),p,mu),get(f"divisor-symmetric-norm-{p}"))
    def test_lean_export_reproducible(self):
        s=source(get("divisor-explicit-norm"),get("divisor-equation-target"),get("divisor-smoothness"))
        self.assertEqual(s,(W.parent/"lean"/"HodgeExplicitDivisorData.lean").read_text())
