# SPDX-License-Identifier: MIT
import unittest,copy
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory import wg_representation_contract_v1 as t
from xavi_memory.wg_arp_release_epoch_v1 import verify,key_pin,signing_bytes,SCHEMA
def ref(x):return t.commit("FIXTURE",x.encode())
class ReleaseEpoch(unittest.TestCase):
    def setUp(self):
        self.key=Ed25519PrivateKey.generate()
        self.pub=self.key.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)
        self.expected=dict(namespace="fixture",split="development",principal_ref=ref("principal"),issuer_ref=ref("issuer"),head_ref=ref("head"),policy_ref=ref("policy"),acl_epoch_ref=ref("epoch"),revocation_ref=ref("revocations"),challenge_ref=ref("challenge"))
        self.result=dict(schema="xavi-wg/arp-current-search/v1",head_ref=self.expected["head_ref"],attestation_refs=[ref("a"),ref("b")],result=dict(scope=dict(namespace="fixture",split="development"),candidates=[dict(binding_ref=ref("candidate"))]),head_pin_signature_verified=True,selected_candidate_access_rechecked=True,atomic_acl_epoch_verified=False,production_authority=False,semantic_truth_verified=False)
        self.result["receipt_ref"]=t.commit("CURRENT-SEARCH",t.canon(self.result));self.expected["search_ref"]=self.result["receipt_ref"]
    def signed(self,**changes):
        p=dict(self.expected,schema=SCHEMA,purpose="candidate-release",decision="allow",issued_at=90,expires_at=110);p.update(changes)
        return dict(payload=p,signature=self.key.sign(signing_bytes(p)))
    def check(self,envelope=None,result=None,**changes):
        kw=dict(expected=self.expected,public_key=self.pub,external_key_ref=key_pin(self.pub),revoked_refs=set(),clock=lambda:100);kw.update(changes)
        return verify(self.result if result is None else result,self.signed() if envelope is None else envelope,**kw)
    def test_valid_candidate_only(self):
        r=self.check();self.assertTrue(r["signature_verified"])
        for k in ("external_pins_authenticated_here","challenge_consumed","atomic_acl_epoch_verified","release_authorized_here","production_authority"):self.assertFalse(r[k])
    def test_exact_epoch_revocation_challenge_principal(self):
        for k in ("acl_epoch_ref","revocation_ref","challenge_ref","principal_ref","head_ref","policy_ref","search_ref"):
            with self.subTest(k=k),self.assertRaisesRegex(ValueError,"release_context_changed"):self.check(self.signed(**{k:ref("other")}))
    def test_tampered_result(self):
        r=copy.deepcopy(self.result);r["result"]["candidates"]=[]
        with self.assertRaisesRegex(ValueError,"search_integrity"):self.check(result=r)
        r["receipt_ref"]=t.commit("CURRENT-SEARCH",t.canon({k:v for k,v in r.items() if k!="receipt_ref"}))
        with self.assertRaisesRegex(ValueError,"search_binding"):self.check(result=r)
    def test_wrong_key_or_signature(self):
        with self.assertRaisesRegex(ValueError,"external_context"):self.check(external_key_ref=ref("other"))
        r=self.signed();r["signature"]=bytes(64)
        with self.assertRaisesRegex(ValueError,"release_signature"):self.check(r)
    def test_expired_or_revoked(self):
        with self.assertRaisesRegex(ValueError,"release_expired"):self.check(clock=lambda:110)
        times=iter([100,110])
        with self.assertRaisesRegex(ValueError,"release_expired_during_verification"):self.check(clock=lambda:next(times))
        with self.assertRaisesRegex(ValueError,"revoked_release_context"):self.check(revoked_refs={self.expected["acl_epoch_ref"]})
    def test_lifetime_scope_and_denial(self):
        for changes in (dict(expires_at=121),dict(split="public"),dict(decision="deny")):
            with self.assertRaises(ValueError):self.signed(**changes)
if __name__=="__main__":unittest.main()
