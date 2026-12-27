# SPDX-License-Identifier: MIT
import unittest
import numpy as np
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory import wg_representation_contract_v1 as typed
from xavi_memory.wg_arp_faiss_bridge_v1 import bind
from xavi_memory.wg_arp_witness_readback_v1 import verify,signing_bytes

def ref(x):return typed.commit("FIXTURE",x.encode())
class Witness(unittest.TestCase):
    def setUp(self):
        self.s=typed.space(model_ref=ref("model"),projection_ref=ref("projection"),modality="text",dimension=512,type_domain_ref=ref("domain"))
        self.b,self.v=bind(self.s,np.arange(1,513,dtype=np.float32),encoder_id="test",object_ref=ref("object"),object_type="native-meta",source_ref=ref("source"),witness_ref=ref("witness"),byte_budget=2048)
        self.k=Ed25519PrivateKey.generate()
        self.ctx=dict(trusted_public_key=self.k.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw),issuer_ref=ref("issuer"),namespace="test",split="development",principal_ref=ref("principal"),current_policy_head_ref=ref("head"),revoked_refs=set(),now=100,byte_budget=2048)
        p=dict(schema="xavi-wg/arp-witness-receipt/v1",binding_ref=self.b["binding_ref"],witness_ref=ref("witness"),namespace="test",split="development",principal_ref=ref("principal"),purpose="representation-retrieval",policy_head_ref=ref("head"),issuer_ref=ref("issuer"),issued_at=90,expires_at=110)
        self.r=dict(payload=p,signature=self.k.sign(signing_bytes(p)))
    def runcheck(self,**kw):return verify(kw.pop("binding",self.b),kw.pop("space",self.s),kw.pop("actual_vector",self.v),kw.pop("receipt",self.r),**dict(self.ctx,**kw))
    def test_valid_faiss_readback(self):
        import faiss
        i=faiss.IndexFlatIP(512);i.add(self.v.reshape(1,512))
        r=self.runcheck(actual_vector=i.reconstruct(0))
        self.assertTrue(r["vector_integrity_verified"]);self.assertTrue(r["witness_signature_verified"]);self.assertFalse(r["production_authority"])
    def test_tampering(self):
        v=self.v.copy();v[0]+=0.001
        with self.assertRaisesRegex(ValueError,"vector_digest_mismatch"):self.runcheck(actual_vector=v)
        b=dict(self.b,source_ref=ref("other"))
        with self.assertRaisesRegex(ValueError,"binding_integrity"):self.runcheck(binding=b)
    def test_scope_and_head(self):
        for k,v in (("namespace","other"),("split","heldout"),("principal_ref",ref("other")),("current_policy_head_ref",ref("new"))):
            with self.assertRaisesRegex(ValueError,"receipt_context_mismatch"):self.runcheck(**{k:v})
    def test_expiry_and_revocation(self):
        for t in (89,110):
            with self.assertRaisesRegex(ValueError,"receipt_expired"):self.runcheck(now=t)
        for r in (ref("witness"),self.b["binding_ref"],ref("issuer"),ref("head")):
            with self.assertRaisesRegex(ValueError,"revoked"):self.runcheck(revoked_refs={r})
    def test_forgery(self):
        with self.assertRaisesRegex(ValueError,"invalid_witness_signature"):self.runcheck(receipt=dict(self.r,signature=b"0"*64))
        with self.assertRaisesRegex(ValueError,"revocation_state_required"):self.runcheck(revoked_refs=None)
if __name__=="__main__":unittest.main()
