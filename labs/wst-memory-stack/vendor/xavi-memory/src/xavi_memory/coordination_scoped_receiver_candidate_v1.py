# SPDX-License-Identifier: MIT OR Apache-2.0
"""Native scoped bridge admission. Deployed policy is pinned, credential-bound.
No arbitrary memory request, promotion, or retry authority.
"""
from __future__ import annotations
import hashlib,hmac,json,os,re
from pathlib import Path
from typing import Any
SCHEMA="xavi-wg/coordination-scoped-admission/v1"
HANDOFF="xavi-wg/coordination-learning-handoff/v1"
NAMESPACE="system/coordination-bridge/xavi-wg"
POLICY_PATH=Path("/runtime/config/coordination-admission-v1.json")
MAX_POLICY_BYTES=65536
def canonical(value: Any) -> str:
    return json.dumps(value,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False)
def digest(value: Any) -> str:
    return "shake256-512:"+hashlib.shake_256(canonical(value).encode()).hexdigest(64)
class ScopedAdmissionDenied(ValueError):pass
class ScopedAdmissionUnavailable(RuntimeError):pass
def authorize(binding: dict[str,Any],authorization: str|None) -> tuple[str,dict[str,Any]]:
    verifier=os.getenv("COORDINATION_ADMISSION_CREDENTIAL_SHA256","")
    if re.fullmatch(r"[0-9a-f]{64}",verifier) is None:
        raise ScopedAdmissionUnavailable("scoped credential not provisioned")
    if not isinstance(authorization,str) or not authorization.startswith("Bearer "):
        raise ScopedAdmissionDenied("invalid scoped credential")
    token=authorization[7:]
    if not 32<=len(token)<=256 or not hmac.compare_digest(hashlib.sha256(token.encode()).hexdigest(),verifier):
        raise ScopedAdmissionDenied("invalid scoped credential")
    if type(binding) is not dict or set(binding)!={"event_id","event_digest","policy_digest"}:
        raise ScopedAdmissionDenied("invalid scoped identity")
    pin=os.getenv("COORDINATION_ADMISSION_POLICY_DIGEST","")
    if re.fullmatch(r"shake256-512:[0-9a-f]{128}",pin) is None:
        raise ScopedAdmissionUnavailable("scoped policy not configured")
    try:
        with POLICY_PATH.open("rb") as f:raw=f.read(MAX_POLICY_BYTES+1)
        if len(raw)>MAX_POLICY_BYTES:raise ValueError("oversized policy")
        policy=json.loads(raw)
        if type(policy) is not dict or set(policy)!={"schema","approved"} or policy["schema"]!=SCHEMA or type(policy["approved"]) is not dict or digest(policy)!=pin:
            raise ValueError("invalid policy pin")
    except Exception as exc:
        raise ScopedAdmissionUnavailable("scoped policy unavailable") from exc
    event=binding["event_id"];proof=binding["event_digest"]
    if type(event) is not int or event<=0 or not isinstance(proof,str) or re.fullmatch(r"shake256-512:[0-9a-f]{128}",proof) is None or binding["policy_digest"]!=pin:
        raise ScopedAdmissionDenied("invalid event binding")
    approved=policy["approved"].get(str(event))
    if not isinstance(approved,list) or len(approved)!=2 or approved[0]!=proof or not isinstance(approved[1],str) or not 1<=len(approved[1])<=1024:
        raise ScopedAdmissionDenied("event not approved")
    projection={"schema":HANDOFF,"project":"xavi-wg","event_id":event,"event_digest":proof,"summary":approved[1],"authority":"operational_observation_only"}
    aid="coordination:"+digest(projection)
    req={"user_id":"system","agent_id":"coordination-bridge","thread_id":"xavi-wg","prompt":"Observed Xavi coordination work checkpoint: "+canonical(projection),"response_text":"","requested_action":"observe","evidence_quality":0.25,"tags":["coordination-bridge","operational-observation","not-semantic-attestation"]}
    return aid,req
def validate_readback(result: dict[str,Any],aid: str,req: dict[str,Any]) -> dict[str,Any]:
    if type(result) is not dict or result.get("admission_id")!=aid or result.get("namespace")!=NAMESPACE or result.get("retry_authority") is not False:
        raise ScopedAdmissionUnavailable("invalid authoritative readback")
    if result.get("status")=="AbsentAtRead" and result.get("record") is None:return result
    r=result.get("record")
    if result.get("status")!="Found" or type(r) is not dict:
        raise ScopedAdmissionUnavailable("invalid authoritative readback")
    c=r.get("content");p=r.get("provenance")
    if (r.get("namespace")!=NAMESPACE or type(r.get("memory_id")) is not int or r["memory_id"]<=0
        or r.get("trust_status")!="candidate" or type(c) is not dict or type(p) is not dict
        or p.get("admission_id")!=aid or any(c.get(k)!=req[k] for k in ("prompt","response_text","requested_action"))
        or not isinstance(r.get("state_digest"),str) or not 8<=len(r["state_digest"])<=256):
        raise ScopedAdmissionUnavailable("mismatched authoritative candidate")
    return result


# Memory-local binding of the exact Runtime scoped policy above.
# Only the already-authority-wired object is injected. No separate core.
from threading import RLock
from fastapi import APIRouter, Header, HTTPException
POLICY_PATH=Path("/etc/xavi-memory/coordination-admission-v1.json")
def register_scoped_coordination(router: APIRouter, authority: Any) -> None:
    lock=RLock()
    def authorize_request(binding, authorization):
        try:return authorize(binding,authorization)
        except ScopedAdmissionDenied as exc:raise HTTPException(403,"coordination admission denied") from exc
        except Exception as exc:raise HTTPException(503,"coordination admission scope unavailable") from exc
    def read(aid,req):
        return validate_readback(authority.lookup_coordination_admission(admission_id=aid),aid,req)
    @router.post("/coordination/scoped/lookup")
    def lookup(binding: dict[str,Any], authorization: str|None=Header(default=None)):
        aid,req=authorize_request(binding,authorization)
        try:
            with lock:return read(aid,req)
        except Exception as exc:raise HTTPException(503,"coordination admission lookup unavailable") from exc
    @router.post("/coordination/scoped/admit")
    def admit(binding: dict[str,Any], authorization: str|None=Header(default=None)):
        aid,req=authorize_request(binding,authorization)
        try:
            with lock:
                prior=read(aid,req)
                if prior["status"]=="Found":return prior
                # Native authority still enforces its own witness, retention,
                # learning, and commit gates. No promotion or raw payload.
                kwargs={k:req[k] for k in ("prompt","response_text","requested_action","evidence_quality","user_id","agent_id","thread_id")}
                authority.step(**kwargs,metadata={"tags":req["tags"],"admission_id":aid})
                result=read(aid,req)
                if result["status"]!="Found":raise RuntimeError("no committed admission readback")
                return result
        except Exception as exc:raise HTTPException(503,"coordination admission outcome uncertain") from exc
