# SPDX-License-Identifier: MIT
import copy,unittest
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from test_wg_arp_release_guarded_consumption_v1 import GuardedConsumption,ref
from xavi_memory.wg_arp_release_custody_v1 import policy,propose,verify,signing_bytes,ROLES
class Custody(unittest.TestCase):
    def setUp(self):
        self.f=GuardedConsumption("test_commit_and_successor_readback");self.f.setUp();self.addCleanup(self.f.doCleanups)
        self.out=self.f.consume()
        self.sk={r:Ed25519PrivateKey.generate() for r in ROLES}
        self.keys={r:k.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw) for r,k in self.sk.items()}
        self.p,self.refs=policy(self.keys)
        self.args=dict(ledger_ref=self.f.ledger,external_predecessor_ref=self.f.pin)
        self.prop=propose(self.f.f.conn,self.out,policy_ref=self.p,**self.args)
        self.sigs={r:self.sk[r].sign(signing_bytes(self.prop,r,self.refs[r])) for r in ROLES}
    def check(self,**kw):
        a=dict(self.args,external_policy_ref=self.p,keys=self.keys,revoked_refs=set());a.update(kw)
        return verify(self.f.f.conn,self.out,self.prop,self.sigs,**a)
    def test_dual_signed_readback(self):
        r=self.check();self.assertTrue(r["dual_signatures_verified"]);self.assertTrue(r["source_readback_verified"])
        for k in ("custodian_cas_committed","external_anchor_updated","release_authorized_here","production_authority"):self.assertFalse(r[k])
    def test_distinct_keys_and_pinned_policy(self):
        with self.assertRaisesRegex(ValueError,"distinct_custody_keys"):self.check(keys={r:self.keys[ROLES[0]] for r in ROLES})
        with self.assertRaisesRegex(ValueError,"custody_policy"):self.check(external_policy_ref=ref("other"))
    def test_role_substitution_and_revocation(self):
        with self.assertRaisesRegex(ValueError,"custody_revoked"):self.check(revoked_refs={self.refs[ROLES[1]]})
        self.sigs[ROLES[1]]=self.sigs[ROLES[0]]
        with self.assertRaisesRegex(ValueError,"custody_signature"):self.check()
    def test_wrong_predecessor(self):
        with self.assertRaisesRegex(ValueError,"transition_integrity"):self.check(external_predecessor_ref=ref("wrong"))
    def test_changed_local_source(self):
        self.f.consume(pin=self.out["successor_checkpoint_ref"],challenge=ref("fresh"))
        with self.assertRaisesRegex(ValueError,"successor_changed"):self.check()
    def test_tampered_transition_and_proposal(self):
        original=copy.deepcopy(self.out);self.out["receipt"]["consumed_at"]=101
        with self.assertRaisesRegex(ValueError,"receipt_integrity"):self.check()
        self.out=original;self.prop["sequence"]+=1
        with self.assertRaisesRegex(ValueError,"custody_proposal_changed"):self.check()
if __name__=="__main__":unittest.main()
