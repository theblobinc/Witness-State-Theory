# SPDX-License-Identifier: MIT OR Apache-2.0
import tempfile,sqlite3,copy,runpy
from pathlib import Path
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
from cryptography.hazmat.primitives.serialization import Encoding,PublicFormat
from xavi_memory import wg_representation_contract_v1 as t
from xavi_memory.wg_arp_release_epoch_v1 import key_pin,signing_bytes,SCHEMA
from xavi_memory.wg_arp_release_consumption_v1 import initialize,TABLE
from xavi_memory.wg_arp_release_checkpoint_v1 import snapshot
from xavi_memory.wg_arp_release_custody_v1 import policy,propose,signing_bytes as custody_bytes,ROLES
from xavi_memory.ingress_release_bridge_v1 import challenge_ref,consume_plan,verify_plan_custody
f=runpy.run_path("/test_ingress.py"); search=f["search"];search.empty=False
original=search.search
def full_search(*args,**kwargs):
 r=original(*args,**kwargs);r.update(atomic_acl_epoch_verified=False,semantic_truth_verified=False)
 r.pop("receipt_ref");r["receipt_ref"]=t.commit("CURRENT-SEARCH",t.canon(r))
 return r
search.search=full_search
from xavi_memory.governed_ingress_v3 import GovernedIngress
adapter=GovernedIngress(current_search=search,resolve_verified_fact=f["facts"],verify_current_admission=lambda *a:True,model_ref=f["ref"]("6"),type_domain_ref=f["ref"]("7"),encoder_id="fixture",namespace="test",split="development")
args=dict(expected_scopes=[f["s"]],expected_head_ref=f["head"],trusted_public_key=f["key"].public_key(),principal_ref=f["principal"],request_object_ref=f["request_ref"],context=f["obj"],expected_profile_ref=f["p"]["state"]["profile_ref"])
plan,result=adapter.prepare_with_receipt(f["rows"],**args)
assert plan["search_receipt_ref"]==result["receipt_ref"]
assert adapter.prepare(f["rows"],**args)==plan
search.empty=True
other,other_result=adapter.prepare_with_receipt(f["rows"],**args)
assert not other["facts"] and other["search_receipt_ref"]!=plan["search_receipt_ref"]
assert plan["search_receipt_ref"]==result["receipt_ref"]
search.empty=False
ref=f["ref"];principal=f["principal"];nonce=ref("8")
key=Ed25519PrivateKey.generate();pub=key.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw)
expected=dict(namespace="test",split="development",principal_ref=principal,issuer_ref=ref("1"),head_ref=plan["memory_head_ref"],policy_ref=ref("2"),acl_epoch_ref=ref("3"),revocation_ref=ref("4"),search_ref=plan["search_receipt_ref"],challenge_ref=challenge_ref(plan,request_nonce_ref=nonce,principal_ref=principal))
payload=dict(expected,schema=SCHEMA,purpose="candidate-release",decision="allow",issued_at=90,expires_at=110)
envelope=dict(payload=payload,signature=key.sign(signing_bytes(payload)))
def reject(fn,reason):
 try:fn()
 except ValueError as e:
  assert reason in str(e),(reason,str(e))
  return
 raise AssertionError("invalid path accepted")
with tempfile.TemporaryDirectory() as tmp:
 conn=sqlite3.connect(Path(tmp)/"ledger.sqlite",isolation_level=None)
 conn.execute("PRAGMA synchronous=FULL");initialize(conn)
 ledger=ref("6");pin=snapshot(conn,ledger_ref=ledger)["checkpoint_ref"]
 args=dict(expected=expected,request_nonce_ref=nonce,authenticate_plan=lambda p:p==plan,ledger_ref=ledger,external_checkpoint_ref=pin,public_key=pub,external_key_ref=key_pin(pub),revoked_refs=set(),clock=lambda:100)
 def consume(p=plan,**kw):return consume_plan(conn,p,result,envelope,**dict(args,**kw))
 changed=copy.deepcopy(plan);changed["facts"][0]["confidence_ppm"]=999999
 changed.pop("plan_ref");changed["plan_ref"]=t.commit("GOVERNED-INGRESS-V2",t.canon(changed))
 reject(lambda:consume(changed),"plan_authentication_required")
 reject(lambda:consume(changed,authenticate_plan=lambda p:True),"plan_challenge_mismatch")
 reject(lambda:consume(request_nonce_ref=ref("9")),"plan_challenge_mismatch")
 reject(lambda:consume(revoked_refs={plan["plan_ref"]}),"plan_revoked")
 assert conn.execute("SELECT count(*) FROM "+TABLE).fetchone()[0]==0
 reject(lambda:consume_plan(conn,plan,other_result,envelope,**args),"plan_search_binding")
 out=consume()
 reject(consume,"checkpoint_mismatch")
 reject(lambda:consume(external_checkpoint_ref=out["successor_checkpoint_ref"]),"challenge_already_consumed")
 sk={r:Ed25519PrivateKey.generate() for r in ROLES}
 keys={r:k.public_key().public_bytes(Encoding.Raw,PublicFormat.Raw) for r,k in sk.items()}
 pol,refs=policy(keys)
 proposal=propose(conn,out,ledger_ref=ledger,external_predecessor_ref=pin,policy_ref=pol)
 signatures={r:sk[r].sign(custody_bytes(proposal,r,refs[r])) for r in ROLES}
 kw=dict(expected=expected,request_nonce_ref=nonce,authenticate_plan=lambda p:p==plan,ledger_ref=ledger,external_predecessor_ref=pin,external_policy_ref=pol,keys=keys,revoked_refs=set())
 receipt=verify_plan_custody(conn,plan,result,out,proposal,signatures,**kw)
 assert receipt["local_consumption_verified"] and receipt["dual_custody_signatures_verified"] and not receipt["release_authorized_here"] and not receipt["external_anchor_updated"]
 reject(lambda:verify_plan_custody(conn,plan,result,out,proposal,dict(signatures,**{ROLES[0]:bytes(64)}),**kw),"custody_signature")
 conn.close()
print("PASS: paired per-call search receipt, interleaved mismatched receipt rejected, exact ingress plan challenge, signed release, durable checkpoint consumption, replay denial, independent dual custody signatures, no external anchor or execution authority")
