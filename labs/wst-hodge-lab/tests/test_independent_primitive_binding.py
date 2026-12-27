import unittest,json
from pathlib import Path
import numpy as np
from bind_signed_profiles import G,P6,actual_action,word,direct_project_entry_grid
class TestPrimitiveBinding(unittest.TestCase):
    def test_action_and_sign(self):
        v=np.arange(7776,dtype=np.int64)
        self.assertTrue(np.array_equal(actual_action(v,range(6),[0]*5),v))
        self.assertTrue(np.array_equal(word(v,[5,5]),v))
        self.assertTrue(np.array_equal(word(v,[0]*6),v))
    def test_direct_tame_grid(self):
        v=np.zeros((1,7776),dtype=np.int64);v[0,0]=1
        for p in (2,3):
            c={"rows":[0],"columns":[0],"character":[0]*5,"orbit":[[0]*5]}
            m,g=direct_project_entry_grid(v,c,p)
            self.assertEqual(m.tolist(),[[1]]);self.assertEqual(g.tolist(),[[1]])
        c={"rows":[0],"columns":[0],"character":[1,0,0,0,0],"orbit":[[1,0,0,0,0],[2,0,0,0,0]]}
        _,g=direct_project_entry_grid(v,c,2);self.assertEqual(g.tolist(),[[1,0],[0,1]])
    def test_witness_totals(self):
        p=Path(__file__).resolve().parents[1]/"witnesses/independent-primitive-binding.json"
        r=json.loads(p.read_bytes())
        self.assertEqual(r["full_primitive_entries"],2293*7776)
        self.assertEqual(r["cone_orbit_entries"],45*7776)
        self.assertEqual(sum(x["entries"] for x in r["signed_minors"].values()),2*1752**2)
        self.assertEqual(sum(x["ground_entries"] for x in r["tame_projected_minors"].values()),149562)
if __name__=="__main__":unittest.main()
