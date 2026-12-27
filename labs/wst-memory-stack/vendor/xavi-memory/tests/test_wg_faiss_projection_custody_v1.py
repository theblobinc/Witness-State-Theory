# SPDX-License-Identifier: MIT
import unittest
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from test_wg_faiss_projection_generation_v1 import Generation,ref,sample
from xavi_memory.wg_faiss_projection_source_audit_v1 import audit
from xavi_memory.wg_faiss_projection_custody_v1 import verify,signing_bytes,SCHEMA,PURPOSE
from xavi_memory.wg_faiss_v1 import ROLES,trust_policy_ref
class Custody(unittest.TestCase):
    def setUp(self):
        self.f=Generation("test_append_replay");self.f.setUp();self.addCleanup(self.f.doCleanups)
        self.scratch=self.f.root/"scratch";self.scratch.mkdir(mode=0o700)
        self.gen=self.f.a["generation_ref"]
        self.a=audit(self.f.src,self.f.dst,self.f.gen,generation_ref=self.gen,scratch_root=self.scratch)
        self.keys={r:Ed25519PrivateKey.generate() for r in ROLES}
        self.trust={r:dict(key_id=r,public_key=k.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)) for r,k in self.keys.items()}
        self.policy=trust_policy_ref(self.trust);self.challenge=ref("challenge")
    def receipts(self,**overrides):
        out=[]
        for role in ROLES:
            p=dict(schema=SCHEMA,purpose=PURPOSE,namespace="owner-private-transcript-features",generation_ref=self.gen,audit_ref=self.a["audit_ref"],policy_ref=self.policy,challenge_ref=self.challenge,role=role,key_id=role,issued_at=90,expires_at=110);p.update(overrides)
            out.append(dict(payload=p,signature=self.keys[role].sign(signing_bytes(p))))
        return out
    def check(self,receipts=None,**kw):
        args=dict(external_generation_ref=self.gen,external_audit_ref=self.a["audit_ref"],external_policy_ref=self.policy,external_challenge_ref=self.challenge,trust=self.trust,revoked_refs=set(),clock=lambda:100,scratch_root=self.scratch);args.update(kw)
        return verify(self.f.src,self.f.dst,self.f.gen,self.receipts() if receipts is None else receipts,**args)
    def test_exact_signed_readback(self):
        r=self.check();self.assertTrue(r["independent_key_signatures_verified"]);self.assertTrue(r["source_replay_verified"]);self.assertFalse(r["training_admission"]);self.assertEqual(list(self.scratch.iterdir()),[])
    def test_wrong_challenge_and_scope(self):
        with self.assertRaisesRegex(ValueError,"custody_binding"):self.check(self.receipts(challenge_ref=ref("other")))
        with self.assertRaisesRegex(ValueError,"custody_scope"):self.receipts(namespace="public")
    def test_quorum_and_signature(self):
        with self.assertRaisesRegex(ValueError,"witness_quorum"):self.check(self.receipts()[:1])
        r=self.receipts();r[0]["signature"]=bytes(64)
        with self.assertRaisesRegex(ValueError,"custody_signature"):self.check(r)
    def test_revocation_and_expiry(self):
        with self.assertRaisesRegex(ValueError,"revoked_signer"):self.check(revoked_refs={ROLES[0]})
        with self.assertRaisesRegex(ValueError,"custody_expired"):self.check(clock=lambda:110)
        times=iter([100,110])
        with self.assertRaisesRegex(ValueError,"custody_expired_during_readback"):self.check(clock=lambda:next(times))
    def test_source_changed_after_signature(self):
        self.f.page([sample("extra")])
        with self.assertRaisesRegex(ValueError,"source_batch_mismatch"):self.check()
    def test_wrong_policy(self):
        with self.assertRaisesRegex(ValueError,"external_pin_mismatch"):self.check(external_policy_ref=ref("wrong"))
if __name__=="__main__":unittest.main()
