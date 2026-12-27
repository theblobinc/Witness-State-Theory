# SPDX-License-Identifier: MIT OR Apache-2.0
import unittest
from xavi_memory.wg_faiss_v1 import commitment
from xavi_memory.wg_faiss_engine_policy_v1 import propose
class Policy(unittest.TestCase):
    def setUp(self):
        self.refs=[commitment("FIXTURE",x.encode()) for x in ("scope","head","engine","eval")]
        self.row=dict(zip(("scope_ref","snapshot_ref","engine_ref","evaluation_ref"),self.refs))
        self.row.update(observed_ms=1000,engine="ivfflat",config={"nlist":128,"nprobe":8},queries=128,recall_ppm=991406,batch_us=31753,exact_batch_us=105995,heldout=True,synthetic=False)
    def p(self,rows=None,exact=False,now=1000):
        return propose(*self.refs,[self.row] if rows is None else rows,now_ms=now,require_exact=exact)
    def test_candidate(self):
        r=self.p()
        self.assertEqual(r["engine"],"ivfflat")
        self.assertFalse(r["engine_activation_authorized"])
        self.assertFalse(r["measurement_signature_verified"])
        self.assertFalse(r["production_authority"])
    def test_exact(self):self.assertEqual(self.p(exact=True)["engine"],"flat")
    def test_synthetic(self):self.assertEqual(self.p([dict(self.row,synthetic=True)])["engine"],"flat")
    def test_low_recall(self):self.assertEqual(self.p([dict(self.row,recall_ppm=989999)])["engine"],"flat")
    def test_slow(self):self.assertEqual(self.p([dict(self.row,batch_us=106000)])["engine"],"flat")
    def test_wrong_head(self):self.assertEqual(self.p([dict(self.row,snapshot_ref=self.refs[0])])["engine"],"flat")
    def test_stale(self):self.assertEqual(self.p(now=86401001)["engine"],"flat")
    def test_unknown_config(self):self.assertEqual(self.p([dict(self.row,config={"nprobe":8})])["engine"],"flat")
    def test_no_holdout(self):self.assertEqual(self.p([dict(self.row,heldout=False)])["engine"],"flat")
    def test_config_alias(self):
        p=self.p()
        self.row["config"]["nprobe"]=128
        self.assertEqual(p["config"]["nprobe"],8)
        from xavi_memory.crypto_primitives import contract_canonical_bytes
        body={k:v for k,v in p.items() if k!="proposal_ref"}
        self.assertEqual(p["proposal_ref"],commitment("ENGINE-PROPOSAL",contract_canonical_bytes(body)))
    def test_order(self):
        b=dict(self.row,batch_us=30000)
        self.assertEqual(self.p([self.row,b]),self.p([b,self.row]))
if __name__=="__main__":unittest.main()
