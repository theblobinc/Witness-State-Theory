# SPDX-License-Identifier: MIT
import unittest,tempfile
from pathlib import Path
import numpy as np
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory import wg_representation_contract_v1 as t
from xavi_memory.wg_arp_portfolio_v1 import publish,RestoredPortfolio
from xavi_memory.wg_arp_witness_readback_v1 import signing_bytes
from xavi_memory.wg_arp_faiss_bridge_v1 import bind
def ref(x):return t.commit("FIXTURE",x.encode())
class Portfolio(unittest.TestCase):
    def setUp(self):
        import os
        self.tmp=tempfile.TemporaryDirectory(dir=os.environ.get("ARP_TEST_ROOT"))
        self.addCleanup(self.tmp.cleanup);self.root=Path(self.tmp.name)
        self.key=Ed25519PrivateKey.generate();self.receipts={};self.entries=[];self.spaces=[]
        for d in (256,512,8192):
            s=t.space(model_ref=ref("model"),projection_ref=ref("projection"),modality="text",dimension=d,type_domain_ref=ref("domain"))
            self.spaces.append(s)
            for name in ("allowed","denied"):
                v=np.arange(1,d+1,dtype=np.float32)
                attrs=dict(encoder_id="test",object_ref=ref(name),object_type="meta",source_ref=ref("source"),witness_ref=ref(name+"-witness"))
                self.entries.append(dict(space=s,values=v,attrs=attrs))
                b,_=bind(s,v,byte_budget=4*d,**attrs)
                p=dict(schema="xavi-wg/arp-witness-receipt/v1",binding_ref=b["binding_ref"],witness_ref=attrs["witness_ref"],namespace="fixture",split="development",principal_ref=ref("principal"),purpose="representation-retrieval",policy_head_ref=ref("policy"),issuer_ref=ref("issuer"),issued_at=90,expires_at=110)
                self.receipts[b["binding_ref"]]=dict(receipt=dict(payload=p,signature=self.key.sign(signing_bytes(p))),trusted_public_key=self.key.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw),issuer_ref=ref("issuer"),revoked_refs=set())
        self.args=dict(namespace="fixture",split="development",sequence=1,predecessor_ref=None,byte_budget=100000)
        self.m=publish(self.root,self.entries,**self.args)
        self.p=RestoredPortfolio(self.root,namespace="fixture",split="development",external_portfolio_ref=self.m["portfolio_ref"],byte_budget=100000)
    def search(self,s,**kw):
        a=dict(encoder_id="test",external_portfolio_ref=self.m["portfolio_ref"],principal_ref=ref("principal"),policy_head_ref=ref("policy"),now=100,resolve=lambda w,b:self.receipts[b],authorize=lambda scope,p,b:b["arp"]["object_id"]==ref("allowed"))
        a.update(kw)
        return self.p.search(s,np.arange(1,s["dimension"]+1),**a)
    def test_restore_and_access(self):
        for s in self.spaces:
            r=self.search(s);self.assertEqual(len(r["candidates"]),1);self.assertEqual(r["candidates"][0]["object_ref"],ref("allowed"));self.assertFalse(r["production_authority"])
    def test_order_and_replay(self):
        self.assertEqual(publish(self.root,list(reversed(self.entries)),**self.args),self.m)
    def test_revocation_expiry(self):
        for c in self.receipts.values():c["revoked_refs"].add(ref("allowed-witness"))
        self.assertEqual(self.search(self.spaces[0])["candidates"],[])
        self.assertEqual(self.search(self.spaces[0],now=110,authorize=lambda *a:True)["candidates"],[])
    def test_head_scope_budget(self):
        with self.assertRaises(ValueError):self.search(self.spaces[0],external_portfolio_ref=ref("wrong"))
        for split,budget in (("heldout",100000),("development",4)):
            with self.assertRaises(ValueError):RestoredPortfolio(self.root,namespace="fixture",split=split,external_portfolio_ref=self.m["portfolio_ref"],byte_budget=budget)
    def test_record_tampering(self):
        p=self.root/(self.m["records"][0].split(":")[1]+".json");p.write_bytes(b"{}")
        with self.assertRaises(ValueError):RestoredPortfolio(self.root,namespace="fixture",split="development",external_portfolio_ref=self.m["portfolio_ref"],byte_budget=100000)
if __name__=="__main__":unittest.main()
