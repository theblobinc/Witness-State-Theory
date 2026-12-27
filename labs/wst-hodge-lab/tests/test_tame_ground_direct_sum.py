import json,tempfile,unittest
from pathlib import Path
import numpy as np
from tame_ground_direct_sum import F4_MUL,TRACE4,ROOT4,DUAL4,BASIS4,construct_ground,grid,P6
from export_tame_projection_shards import generate,exact_classes
class TestTameDirectSum(unittest.TestCase):
    def test_trace_dual_orientation(self):
        for x in range(4):
            for i,d in enumerate(DUAL4):
                for j,b in enumerate(BASIS4):
                    self.assertEqual(int(TRACE4[F4_MUL[b,F4_MUL[d,x]]]),int(F4_MUL[x,b]>>i)&1)
    def test_actual_translate_combination(self):
        v=np.zeros((1,7776),dtype=np.int64);v[0,0]=1
        for p in (2,3):
            q=6//p;a=[1,0,0,0,0]
            c={"character":a,"orbit":[a,[2,0,0,0,0]] if p==2 else [a],"rows":[0]}
            z,_=construct_ground(v,[c],p)
            t=grid(q);ix=((p*t)%6)@P6
            if p==2:
                for i,d in enumerate(DUAL4):
                    self.assertTrue(np.array_equal(z[i,ix],TRACE4[F4_MUL[d,ROOT4[t[:,0]]]]))
            else:self.assertTrue(np.array_equal(z[0,ix],2*((-1)**t[:,0])%3))
    def test_exact_dedup(self):
        v=np.zeros((2,7776),dtype=np.int64)
        c={"character":[0]*5,"orbit":[[0]*5],"rows":[0,1],"columns":[0,1],"ground_matrix":[[0,0],[0,0]]}
        g=exact_classes(v,c,2)
        self.assertEqual(g,[[(0,0),(0,1),(1,0),(1,1)]])
        t={"source_matrix_sha256":"toy","primes":{"2":{"components":[c]}}}
        with tempfile.TemporaryDirectory() as root:
            d=generate(v,t,2,0,1,4,Path(root)/"new",include_pilot=True)
            self.assertEqual(d["generated_proof_entries"],1)
            self.assertEqual(d["generated_field_entries_covered"],4)
            self.assertEqual(len(d["modules"]),1)
    def test_published_replay_totals(self):
        w=Path(__file__).resolve().parents[1]/"witnesses"
        r=json.loads((w/"tame-ground-direct-sum.json").read_bytes())
        self.assertEqual(sum(x["off_diagonal_zero_entries"] for x in r["primes"].values()),5982440)
        self.assertEqual(sum(x["ground_diagonal_entries"] for x in r["primes"].values()),149562)
        self.assertEqual(r["full_rank"],1752)
        r=json.loads((w/"tame-input-exact-dedup.json").read_bytes())
        self.assertEqual(sum(x["exact_classes"] for x in r["primes"].values()),6976)
        self.assertEqual(sum(x["classes_requiring_new_proof"] for x in r["primes"].values()),6967)
if __name__=="__main__":unittest.main()
