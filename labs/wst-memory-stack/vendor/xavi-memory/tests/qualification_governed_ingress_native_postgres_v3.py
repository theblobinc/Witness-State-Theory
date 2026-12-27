# SPDX-License-Identifier: MIT OR Apache-2.0
"""Actual CurrentSearch/FAISS/Postgres integration with synthetic authority fixtures."""
import unittest,hashlib
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from xavi_memory import wg_representation_contract_v1 as t
from xavi_memory.wg_arp_portfolio_v1 import publish
from xavi_memory.wg_arp_portfolio_head_v1 import propose
from xavi_memory.temporal_meta_witness_v1 import make,transition_ref
from xavi_memory.reversible_semantic_projection_v1 import sign_replay,search_vector
from xavi_memory.governed_ingress_v2 import GovernedIngress,router_witnesses
from test_wg_arp_current_search_v1 import Current
from test_wg_arp_postgres_head_v1 import ref

class NativeIngress(unittest.TestCase):
    def test_current_search_through_ingress(self):
        fixture=Current("test_actual_current_search")
        # setUp is used directly; its independent disposable DB and signer fixtures are retained.
        self.addCleanup(fixture.doCleanups)
        fixture.setUp()
        f=fixture.fixture
        key=Ed25519PrivateKey.generate()
        obj={"type":"source","body":"python repository witness"}
        scope={"namespace":f.scope["namespace"],"policy_ref":f.policy,"principal_ref":fixture.principal,"predecessor_ref":None,"sequence":1}
        time={"clock_ref":ref("clock"),"observed_at_ns":100,"source_time_num":1,"source_time_den":1,"uncertainty_ns":1}
        p=make(obj,temporal=time,scope=scope,feature_dimension=32)
        sig=sign_replay(p,scope,key);head=transition_ref(p,scope,sig)
        rows=[{"projection":p,"scope":scope,"signature":sig}]
        request_ref="shake256-512:"+hashlib.shake_256(t.canon(obj)).hexdigest(64)
        model,domain=ref("model"),ref("domain")
        space=t.space(model_ref=model,projection_ref=p["state"]["profile_ref"],modality="text",dimension=32,type_domain_ref=domain)
        entry=dict(space=space,values=search_vector(p),attrs=dict(encoder_id="test",object_ref=ref("object"),object_type="meta",source_ref=ref("source"),witness_ref=ref("witness")))
        m=publish(f.root,[entry],**f.scope,sequence=2,predecessor_ref=f.m1["portfolio_ref"],byte_budget=100000)
        h=propose(m,policy_ref=f.policy,previous=f.h1)
        f.apply(h,f.h1["head_ref"]);fixture.head=h["head_ref"]
        def facts(hit,current_head,principal):
            self.assertEqual(current_head,fixture.head)
            self.assertEqual(principal,fixture.principal)
            self.assertEqual(hit["object_ref"],ref("object"))
            return dict(binding_ref=hit["binding_ref"],readback_ref=hit["readback_ref"],head_ref=current_head,principal_ref=principal,witness_ref=ref("witness"),group_id=ref("group"),categories=["coding"],confidence_ppm=600000,provenance_ppm=700000,freshness_ppm=800000)
        def prepare(service,gate=lambda *a:True,context=obj,profile=p["state"]["profile_ref"]):
            a=GovernedIngress(current_search=service,resolve_verified_fact=facts,verify_current_admission=gate,model_ref=model,type_domain_ref=domain,encoder_id="test",namespace=f.scope["namespace"],split=f.scope["split"])
            return a.prepare(rows,expected_scopes=[scope],expected_head_ref=head,trusted_public_key=key.public_key(),principal_ref=fixture.principal,request_object_ref=request_ref,context=context,expected_profile_ref=profile)
        with self.assertRaisesRegex(ValueError,"projection_profile_mismatch"):prepare(fixture.service(),profile=ref("wrong-profile"))
        with self.assertRaisesRegex(ValueError,"context_binding"):prepare(fixture.service(),context={"type":"source","body":"wrong"})
        plan=prepare(fixture.service())
        self.assertEqual(plan["status"],"evidence_available")
        self.assertEqual(plan["memory_head_ref"],fixture.head)
        self.assertEqual(len(plan["facts"]),1)
        self.assertFalse(plan["production_authority"])
        self.assertEqual(router_witnesses(plan,authenticate_and_recheck=lambda p:p==plan)[0]["confidence"],0.6)
        self.assertEqual(prepare(fixture.service(authorize=lambda *a:False))["status"],"no_verified_semantic_facts")
        fixture.revoked=[ref("witness")]
        self.assertEqual(prepare(fixture.service())["status"],"no_verified_semantic_facts")
        fixture.revoked=[];fixture.calls=0;fixture.change=True
        with self.assertRaisesRegex(ValueError,"authority_changed"):prepare(fixture.service())
        fixture.change=False
        with self.assertRaisesRegex(ValueError,"current_admission_required"):prepare(fixture.service(),gate=lambda *a:False)
        print("PASS: pinned profile and exact context, actual PostgreSQL current head, native FAISS portfolio, signed readback, ingress adapter, ACL/revocation/head-change denial")
if __name__=="__main__":unittest.main()
