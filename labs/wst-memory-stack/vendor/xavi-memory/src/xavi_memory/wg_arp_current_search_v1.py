# SPDX-License-Identifier: MIT
"""Service boundary for authenticated, short-lived ARP current-head search.
A deployment-owned resolver must deliver a freshly signed head attestation
and authenticated ACL/witness decisions. No issuer keys are generated here.
"""
from __future__ import annotations
import secrets,hmac
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
from cryptography.exceptions import InvalidSignature
from . import wg_representation_contract_v1 as t
from .wg_faiss_v1 import trust_policy_ref
from .wg_arp_postgres_head_v1 import read_current
from .wg_arp_portfolio_v1 import RestoredPortfolio,_scope
FIELDS={"schema","scope","principal_ref","issuer_ref","head_ref","policy_ref","revoked_refs","nonce","issued_at","expires_at"}
def issuer_pin(public_key):
    if type(public_key) is not bytes or len(public_key)!=32:raise ValueError("issuer_key")
    return t.commit("CURRENT-ISSUER-KEY",public_key)
def signing_bytes(p):
    if not isinstance(p,dict) or set(p)!=FIELDS or p["schema"]!="xavi-wg/arp-current-attestation/v1":raise ValueError("attestation_shape")
    if p["scope"]!=_scope(**p["scope"]) or not all(t.ref_ok(p[k]) for k in ("principal_ref","issuer_ref","head_ref","policy_ref")):raise ValueError("attestation_scope")
    nonce=p["nonce"]
    if not isinstance(nonce,str) or len(nonce)!=64 or any(c not in "0123456789abcdef" for c in nonce):raise ValueError("nonce")
    a,b=p["issued_at"],p["expires_at"]
    if type(a) is not int or type(b) is not int or not 0<=a<b<=2**53-1 or b-a>60:raise ValueError("attestation_lifetime")
    r=p["revoked_refs"]
    if not isinstance(r,list) or len(r)>4096 or any(not isinstance(x,str) or not 1<=len(x)<=512 for x in r) or r!=sorted(set(r)):raise ValueError("revocations")
    return bytes.fromhex(t.commit("CURRENT-ATTESTATION",t.canon(p)).split(":")[1])
def verify_attestation(envelope,*,scope,principal_ref,nonce,now,issuer_ref,public_key,pinned_key_ref,trust):
    if not t.ref_ok(pinned_key_ref) or not hmac.compare_digest(issuer_pin(public_key),pinned_key_ref):raise ValueError("issuer_pin")
    if not isinstance(envelope,dict) or set(envelope)!={"payload","signature"}:raise ValueError("attestation")
    p=envelope["payload"];msg=signing_bytes(p);sig=envelope["signature"]
    if type(sig) is not bytes or len(sig)!=64:raise ValueError("signature_shape")
    if p["scope"]!=scope or p["principal_ref"]!=principal_ref or p["nonce"]!=nonce or p["issuer_ref"]!=issuer_ref or p["policy_ref"]!=trust_policy_ref(trust):raise ValueError("attestation_context")
    if type(now) is not int or not p["issued_at"]<=now<p["expires_at"]:raise ValueError("attestation_expired")
    revoked=set(p["revoked_refs"])
    if any(x in revoked for x in (issuer_ref,pinned_key_ref,p["head_ref"],p["policy_ref"],principal_ref)):raise ValueError("revoked_authority")
    try:Ed25519PublicKey.from_public_bytes(public_key).verify(sig,msg)
    except InvalidSignature:raise ValueError("attestation_signature") from None
    return dict(head_ref=p["head_ref"],policy_ref=p["policy_ref"],revoked_refs=revoked,issued_at=p["issued_at"],expires_at=p["expires_at"],attestation_ref=t.commit("CURRENT-ATTESTATION-SIGNED",msg,sig))
class CurrentSearch:
    """Deployment-owned service object. The query caller cannot supply resolvers."""
    def __init__(self,*,connect,root,namespace,split,issuer_ref,public_key,pinned_key_ref,trust,attest,authorize,resolve,clock,byte_budget):
        if not all(callable(x) for x in (connect,attest,authorize,resolve,clock)):raise ValueError("trusted_services_required")
        self._scope=_scope(namespace,split);self._root=root;self._connect=connect
        self._issuer=issuer_ref;self._key=public_key;self._pin=pinned_key_ref;self._trust=trust
        self._attest=attest;self._authorize=authorize;self._resolve=resolve;self._clock=clock;self._budget=byte_budget
    def _current(self,principal):
        nonce=secrets.token_hex(32)
        return verify_attestation(self._attest(dict(self._scope),principal,nonce),scope=self._scope,principal_ref=principal,nonce=nonce,now=self._clock(),issuer_ref=self._issuer,public_key=self._key,pinned_key_ref=self._pin,trust=self._trust)
    def search(self,space,values,*,encoder_id,principal_ref,k=10):
        # Principal must be derived from authenticated service request context.
        if not t.ref_ok(principal_ref):raise ValueError("principal")
        a=self._current(principal_ref)
        with self._connect() as conn:
            h,m=read_current(conn,self._root,**self._scope,external_head_ref=a["head_ref"],policy_ref=a["policy_ref"],trust=self._trust,revoked_refs=a["revoked_refs"])
        portfolio=RestoredPortfolio(self._root,**self._scope,external_portfolio_ref=m["portfolio_ref"],byte_budget=self._budget)
        # Capture only evidence for this request; never expose cached authority
        # as a caller-supplied credential. Recheck selected hits before release.
        from copy import deepcopy
        bindings={};contexts={}
        def authorization(scope,principal,binding):
            if self._authorize(dict(scope),principal,deepcopy(binding)) is not True:return False
            bindings[binding["binding_ref"]]=deepcopy(binding)
            return True
        def resolve_context(w,b,attestation):
            ctx=self._resolve(dict(self._scope),principal_ref,attestation["policy_ref"],w,b)
            if not isinstance(ctx,dict) or not isinstance(ctx.get("revoked_refs"),(set,frozenset)):return None
            return deepcopy(dict(ctx,revoked_refs=set(ctx["revoked_refs"])|attestation["revoked_refs"]))
        def resolver(w,b):
            ctx=resolve_context(w,b,a)
            if ctx is not None:contexts[b]=deepcopy(ctx)
            return ctx
        started=self._clock()
        out=portfolio.search(space,values,encoder_id=encoder_id,external_portfolio_ref=m["portfolio_ref"],principal_ref=principal_ref,policy_head_ref=a["policy_ref"],now=started,resolve=resolver,authorize=authorization,k=k)
        # Fresh second attestation and DB read, withhold entire answer on change.
        b=self._current(principal_ref)
        if any(a[x]!=b[x] for x in ("head_ref","policy_ref","revoked_refs")):raise ValueError("authority_changed_during_search")
        with self._connect() as conn:
            read_current(conn,self._root,**self._scope,external_head_ref=b["head_ref"],policy_ref=b["policy_ref"],trust=self._trust,revoked_refs=b["revoked_refs"])
        expiries=[]
        for hit in out["candidates"]:
            ref=hit["binding_ref"];binding=bindings[ref];original=contexts[ref]
            if self._authorize(dict(self._scope),principal_ref,deepcopy(binding)) is not True:raise ValueError("acl_changed_during_search")
            fresh=resolve_context(binding["arp"]["witness_ref"],ref,b)
            # A changed receipt, signer or revocation view requires a new query
            # rather than reusing a result proved under different evidence.
            if fresh!=original:raise ValueError("witness_changed_during_search")
            expiries.append(original["receipt"]["payload"]["expires_at"])
        ended=self._clock()
        if type(ended) is not int or ended<started or not b["issued_at"]<=ended<b["expires_at"] or any(ended>=e for e in expiries):raise ValueError("authority_expired_during_search")
        r=dict(schema="xavi-wg/arp-current-search/v1",head_ref=b["head_ref"],attestation_refs=[a["attestation_ref"],b["attestation_ref"]],result=out,head_pin_signature_verified=True,selected_candidate_access_rechecked=True,atomic_acl_epoch_verified=False,production_authority=False,semantic_truth_verified=False)
        return dict(r,receipt_ref=t.commit("CURRENT-SEARCH",t.canon(r)))
