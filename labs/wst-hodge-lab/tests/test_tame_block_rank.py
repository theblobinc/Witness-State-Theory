import json,os,tempfile,unittest
from pathlib import Path
from itertools import product
import numpy as np
from tame_block_rank import (extend,project,eliminate,binary_expansion,ground_rank,
    counts,F4_MUL,run)
from export_tame_block_lean import emit

class TameBlockRank(unittest.TestCase):
    def test_direct_projection(self):
        rng=np.random.default_rng(42)
        rows=rng.integers(-3,4,size=(2,3125))
        for p in (2,3):
            q=6//p;v=extend(rows,p);f=project(rows,p)
            for a,w in (([0]*5,[0]*5),([1]*5,[1]*5),([q-1,0,1,0,1],[p-1,0,1,0,1])):
                total=np.zeros(2,dtype=np.uint8)
                for t in product(range(q),repeat=5):
                    g=tuple((q*x+p*y)%6 for x,y in zip(w,t))
                    exponent=-sum(x*y for x,y in zip(a,t))
                    if p==2:total^=F4_MUL[v[(slice(None),)+g],[1,2,3][exponent%3]]
                    else:total=((total.astype(int)+v[(slice(None),)+g]*((-1)**(exponent%2)%3))%3).astype(np.uint8)
                af=sum(x*q**i for i,x in enumerate(reversed(a)))
                wf=sum(x*p**i for i,x in enumerate(reversed(w)))
                self.assertTrue(np.array_equal(total,f[:,af,wf]))
    def test_field_expansion(self):
        a=np.array([[2,1],[3,0]],dtype=np.uint8)
        r,c=eliminate(a,2)
        self.assertEqual(len(r),2)
        self.assertEqual(ground_rank(binary_expansion(a),2),(4,1))
        self.assertEqual(ground_rank(binary_expansion(np.array([[1,2],[2,3]],dtype=np.uint8)),2)[0],2)
    def test_character_counts(self):
        for q in (2,3):self.assertEqual(sum(counts(q).values()),1751)
    def test_full_signed_source_and_export(self):
        w=Path(os.environ.get("WST_HODGE_WITNESSES",str(Path(__file__).resolve().parents[1]/"witnesses")))
        published=Path(os.environ.get("WST_TAME_WITNESS",str(Path(__file__).resolve().parents[1]/"witnesses/tame-block-rank.json")))
        r=run(w)
        # JSON key normalization.
        self.assertEqual(json.loads(json.dumps(r)),json.loads(published.read_bytes()))
        with tempfile.TemporaryDirectory() as d:
            manifest=emit(r,d)
            self.assertEqual(len(manifest["modules"]),154)
            self.assertEqual(max(b["dimension"] for b in manifest["modules"]),141)
            self.assertEqual(sum(x["ground_entries"] for x in r["primes"].values()),149562)

if __name__=="__main__":unittest.main()
