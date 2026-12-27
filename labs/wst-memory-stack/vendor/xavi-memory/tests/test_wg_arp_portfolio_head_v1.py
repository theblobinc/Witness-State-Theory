# SPDX-License-Identifier: MIT
import unittest,tempfile,os
from pathlib import Path
import numpy as np
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory import wg_representation_contract_v1 as t
from xavi_memory.wg_faiss_v1 import ROLES,trust_policy_ref
from xavi_memory.wg_arp_portfolio_v1 import publish,RestoredPortfolio
from xavi_memory.wg_arp_portfolio_head_v1 import propose,verify_head,verify_transition,signing_bytes
def ref(x):return t.commit("FIXTURE",x.encode())
class Head(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory(dir=os.environ.get("ARP_TEST_ROOT"));self.addCleanup(self.tmp.cleanup);self.root=Path(self.tmp.name)
        self.keys={r:Ed25519PrivateKey.generate() for r in ROLES}
        self.trust={r:dict(key_id=r,public_key=k.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)) for r,k in self.keys.items()}
        self.policy=trust_policy_ref(self.trust)
        self.entries=[dict(space=t.space(model_ref=ref("model"),projection_ref=ref("projection"),modality="text",dimension=d,type_domain_ref=ref("domain")),values=np.ones(d),attrs=dict(encoder_id="test",object_ref=ref("object"),object_type="meta",source_ref=ref("source"),witness_ref=ref("witness"))) for d in (256,512,8192)]
        self.scope=dict(namespace="fixture",split="development")
        self.m1=publish(self.root,self.entries,**self.scope,sequence=1,predecessor_ref=None,byte_budget=100000)
        self.h1=propose(self.m1,policy_ref=self.policy)
        self.m2=publish(self.root,self.entries,**self.scope,sequence=2,predecessor_ref=self.m1["portfolio_ref"],byte_budget=100000)
        self.h2=propose(self.m2,policy_ref=self.policy,previous=self.h1)
    def receipts(self,h):
        return [dict(role=r,head_ref=h["head_ref"],key_id=r,signature=k.sign(signing_bytes(h["head_ref"],r,r))) for r,k in self.keys.items()]
    def check(self,h,**kw):
        args=dict(**self.scope,external_head_ref=h["head_ref"],external_policy_ref=self.policy,trust=self.trust,revoked_refs=set())
        args.update(kw)
        return verify_head(self.root,h,args.pop("receipts",self.receipts(h)),**args)
    def test_signed_chain(self):
        a=self.check(self.h1);b=self.check(self.h2)
        r=verify_transition(self.h1,self.h2,previous_manifest=a,current_manifest=b,externally_authenticated_previous_ref=self.h1["head_ref"])
        self.assertTrue(r["continuity_checked"]);self.assertFalse(r["production_authority"])
        RestoredPortfolio(self.root,**self.scope,external_portfolio_ref=b["portfolio_ref"],byte_budget=100000)
    def test_fork_gap_rollback(self):
        for m in (dict(self.m2,sequence=3),dict(self.m2,predecessor_ref=ref("fork")),self.m1):
            with self.assertRaisesRegex(ValueError,"rollback_fork_or_gap"):propose(m,policy_ref=self.policy,previous=self.h1)
        with self.assertRaises(ValueError):verify_transition(self.h1,self.h2,previous_manifest=self.m1,current_manifest=self.m2,externally_authenticated_previous_ref=ref("wrong"))
    def test_pin_scope_policy(self):
        for args in (dict(external_head_ref=self.h2["head_ref"]),dict(split="heldout"),dict(external_policy_ref=ref("policy"))):
            with self.assertRaisesRegex(ValueError,"external_pin_mismatch"):self.check(self.h1,**args)
    def test_receipts(self):
        rs=self.receipts(self.h1)
        with self.assertRaises(ValueError):self.check(self.h1,receipts=rs[:1])
        with self.assertRaises(ValueError):self.check(self.h1,receipts=self.receipts(self.h2))
        rs[0]["signature"]=b"0"*64
        with self.assertRaisesRegex(ValueError,"signature"):self.check(self.h1,receipts=rs)
    def test_revocation(self):
        for r in (self.h1["head_ref"],self.m1["portfolio_ref"],self.policy,ROLES[0]):
            with self.assertRaises(ValueError):self.check(self.h1,revoked_refs={r})
if __name__=="__main__":unittest.main()
