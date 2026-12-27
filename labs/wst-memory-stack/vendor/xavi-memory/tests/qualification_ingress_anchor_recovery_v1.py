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
 search.last=copy.deepcopy(r);return r
search.search=full_search
plan=f["prep"]();result=search.last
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
 import os,psycopg
 from xavi_memory.ingress_postgres_anchor_v1 import initialize as init_pg,enroll,read_head,commit_checkpoint,read_commit
 dsn=os.environ["ARP_DISPOSABLE_POSTGRES_DSN"]
 with psycopg.connect(dsn,autocommit=True) as pg:
  init_pg(pg)
  reject(lambda:enroll(pg,ledger_ref=ledger,genesis_ref=pin,authorize_genesis=lambda *a:False),"genesis_authority")
  enroll(pg,ledger_ref=ledger,genesis_ref=pin,authorize_genesis=lambda l,g:l==ledger and g==pin)
  reject(lambda:enroll(pg,ledger_ref=ledger,genesis_ref=pin,authorize_genesis=lambda *a:True),"ledger_exists")
  def commit(**overrides):
   return commit_checkpoint(pg,conn,plan,result,out,proposal,signatures,**dict(dict(kw,clock=lambda:100,recheck_current=lambda *a:True),**overrides))
  reject(lambda:commit(recheck_current=lambda *a:False),"anchor_current_authority")
  assert read_head(pg,ledger)["sequence"]==0
  times=iter([100,110])
  reject(lambda:commit(clock=lambda:next(times)),"anchor_expired_before_commit")
  assert read_head(pg,ledger)["sequence"]==0
  assert pg.execute("SELECT count(*) FROM xavi_ingress_anchor_history_v1 WHERE ledger_ref=%s",(ledger,)).fetchone()[0]==0
  from xavi_memory.ingress_anchor_recovery_v1 import reconcile
  import concurrent.futures, threading
  pending=reconcile(pg,conn,ledger_ref=ledger,expected_anchor_ref=pin)
  assert pending["status"]=="local_append_pending_anchor"
  assert pending["pending"]["consumption_ref"]==out["consumption_ref"]
  assert not pending["mutation_performed"] and not pending["production_authority"]
  reject(lambda:reconcile(pg,conn,ledger_ref=ledger,expected_anchor_ref=ref("9")),"recovery_anchor_changed")
  barrier=threading.Barrier(4)
  def contender(i):
   local=sqlite3.connect(Path(tmp)/"ledger.sqlite",isolation_level=None,timeout=10)
   local.execute("PRAGMA synchronous=FULL")
   try:
    with psycopg.connect(dsn,autocommit=True) as separate:
     barrier.wait(timeout=10)
     try:
      return commit_checkpoint(separate,local,plan,result,out,proposal,signatures,**dict(kw,clock=lambda:100,recheck_current=lambda *a:True))
     except ValueError as e:return str(e)
   finally:local.close()
  with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:results=list(pool.map(contender,range(4)))
  assert results.count("anchor_predecessor_conflict")==3,results
  r=next(x for x in results if isinstance(x,dict))
  aligned=reconcile(pg,conn,ledger_ref=ledger,expected_anchor_ref=out["successor_checkpoint_ref"])
  assert aligned["status"]=="aligned" and aligned["pending"] is None
  assert pg.execute("SELECT count(*) FROM xavi_ingress_anchor_history_v1 WHERE ledger_ref=%s",(ledger,)).fetchone()[0]==1
  empty=sqlite3.connect(Path(tmp)/"empty.sqlite",isolation_level=None);empty.execute("PRAGMA synchronous=FULL");initialize(empty)
  try:
   diverged=reconcile(pg,empty,ledger_ref=ledger,expected_anchor_ref=out["successor_checkpoint_ref"])
   assert diverged["status"]=="divergence_requires_custody_review"
  finally:empty.close()
  print("PASS: four competing anchor consumers, exactly one committed; interrupted local append identified, aligned readback, lost local ledger denied, no automatic repair")
  assert r["postgres_anchor_committed"] and not r["release_authorized_here"] and not r["distributed_acl_atomicity_verified"]
  with psycopg.connect(dsn,autocommit=True) as other:
   assert read_head(other,ledger)["checkpoint_ref"]==out["successor_checkpoint_ref"]
   assert read_commit(other,ledger_ref=ledger,sequence=1,expected_receipt_ref=r["receipt_ref"])==r
   reject(lambda:read_commit(other,ledger_ref=ledger,sequence=1,expected_receipt_ref=ref("9")),"anchor_receipt_missing")
  reject(commit,"anchor_predecessor_conflict")
 print("PASS: actual PostgreSQL external checkpoint CAS, independent readback, stale predecessor denial, authority denial, expiry rollback, no distributed authorization")
 conn.close()
print("PASS: exact ingress plan challenge, signed release, durable checkpoint consumption, replay denial, independent dual custody signatures, no external anchor or execution authority")
