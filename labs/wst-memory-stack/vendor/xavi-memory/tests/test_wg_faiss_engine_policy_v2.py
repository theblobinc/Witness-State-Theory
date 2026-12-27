# SPDX-License-Identifier: MIT OR Apache-2.0
"""Tail-aware proposal regressions. Fixture metrics confer no admission."""
import unittest
from copy import deepcopy
from xavi_memory.wg_faiss_v1 import commitment
from xavi_memory.wg_faiss_engine_policy_v2 import propose
from xavi_memory.crypto_primitives import contract_canonical_bytes
def r(s):return commitment("FIXTURE",s.encode())
class TailPolicy(unittest.TestCase):
    def setUp(self):
        self.refs=[r(s) for s in ("scope","snapshot","engine","evaluation")]
        self.reference=r("reference")
        self.row=dict(zip(("scope_ref","snapshot_ref","engine_ref","evaluation_ref"),self.refs))
        self.row.update(observed_ms=1000,engine="ivfflat",config={"nlist":128,"nprobe":8},queries=128,batch_us=200,exact_batch_us=1000,heldout=True,synthetic=False,k=10,identity_hits_per_query=[10]*128,reference_ref=self.reference)
    def p(self,rows=None,exact=False,**kw):
        args=dict(now_ms=1000,reference_ref=self.reference,top_k=10,require_exact=exact)
        args.update(kw)
        return propose(*self.refs,[self.row] if rows is None else rows,**args)
    def test_eligible(self):
        p=self.p()
        self.assertEqual(p["engine"],"ivfflat")
        self.assertEqual(p["mean_identity_recall_ppm"],1000000)
        self.assertEqual(p["worst_query_identity_recall_ppm"],1000000)
        self.assertFalse(p["measurement_signature_verified"])
        self.assertFalse(p["engine_activation_authorized"])
        self.assertFalse(p["production_authority"])
    def test_worst_query(self):
        self.row["identity_hits_per_query"][0]=0
        self.assertEqual(self.p()["engine"],"flat")
    def test_mean(self):
        self.row["identity_hits_per_query"]=[9]*128
        self.assertEqual(self.p()["engine"],"flat")
    def test_boundary(self):
        self.row["identity_hits_per_query"][0]=9
        p=self.p()
        self.assertEqual(p["engine"],"ivfflat")
        self.assertEqual(p["worst_query_identity_recall_ppm"],900000)
    def test_wrong_reference(self):
        self.row["reference_ref"]=r("other")
        self.assertEqual(self.p()["engine"],"flat")
    def test_wrong_k(self):
        self.row.update(k=5,identity_hits_per_query=[5]*128)
        self.assertEqual(self.p()["engine"],"flat")
    def test_exact_default(self):
        self.assertEqual(propose(*self.refs,[self.row],now_ms=1000,reference_ref=self.reference,top_k=10)["engine"],"flat")
    def test_malformed(self):
        for hits in ([10]*127,[11]*128,[True]*128,[10.0]*128):
            self.assertEqual(self.p([dict(self.row,identity_hits_per_query=hits)])["engine"],"flat")
    def test_legacy_constraints(self):
        for mod in ({"synthetic":True},{"heldout":False},{"batch_us":1001},{"snapshot_ref":r("wrong")}):
            self.assertEqual(self.p([dict(self.row,**mod)])["engine"],"flat")
        self.assertEqual(self.p(now_ms=86401001)["engine"],"flat")
    def test_order_and_isolation(self):
        a=deepcopy(self.row);b=deepcopy(a);b["batch_us"]=300
        p=self.p([a,b]);self.assertEqual(p,self.p([b,a]))
        a["config"]["nprobe"]=16
        self.assertEqual(p["config"]["nprobe"],8)
        body={k:v for k,v in p.items() if k!="proposal_ref"}
        self.assertEqual(p["proposal_ref"],commitment("ENGINE-PROPOSAL-V2",contract_canonical_bytes(body)))
if __name__=="__main__":unittest.main()
