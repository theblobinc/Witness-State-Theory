# SPDX-License-Identifier: MIT OR Apache-2.0
"""Witness-gated external teacher bridge. No vault access or self-admission.

The trusted memory dispatcher supplies independently authenticated evidence
verifiers and addressable content resolution. A successful projection is
eligible for the existing replay gate, not an automatic training DB write.
"""
from __future__ import annotations

import hashlib
import json
import re
from typing import Mapping, Callable
from .wg_model_learning import project_model_proposal, assess_replay_admission
from .muse_account_evidence_v1 import validate_account_events

SCHEMA = "xavi.wg.muse.teacher-replay/v1"
MODELS = frozenset(("muse-spark-1.3","muse-wonder-1.0","muse-wonder-full-1.0"))
DIGEST = re.compile(r"shake256-512:[0-9a-f]{128}")
SHA256 = re.compile(r"[0-9a-f]{64}")
PURPOSES = frozenset(("feasibility_analysis","diagnostic_analysis","resource_optimization",
                      "semantic_review","self_development","algorithm_research","code_review"))

def canonical(value):
    return json.dumps(value,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False).encode()

def identity(domain, value):
    return "shake256-512:" + hashlib.shake_256(domain + b"\x00" + canonical(value)).hexdigest(64)

def content_digest(raw):
    return "sha256:" + hashlib.sha256(raw).hexdigest()

def project_teacher_replay(*, binding: Mapping, worker_receipt: Mapping,
                           execution_evidence: Mapping, semantic_evidence: Mapping,
                           learning_evidence: Mapping,
                           resolve_content: Callable[[str],bytes],
                           verify_dispatch: Callable[[dict,dict],bool],
                           verify_execution: Callable[[dict,dict],bool],
                           verify_semantics: Callable[[dict,dict],bool],
                           verify_learning: Callable[[dict,dict],bool],
                           contract_context: Mapping,
                           verify_contract_context: Callable[[dict],bool]) -> dict:
    """Return an advisory replay envelope; all independent checks fail closed.

    Each verifier must be supplied by trusted code, not by the model or API
    caller. The verified semantic issuer must be independent of the teacher.
    Content refs are resolved locally; raw prompt/answer never enter the envelope.
    """
    # A non-authoritative sandbox projection only. The independently
    # checked descriptor, registry and suite are selected outside this bridge.
    if (contract_context.get("authority_profile") != "sandbox-test-only"
        or contract_context.get("production_eligible") is not False
        or not all(isinstance(contract_context.get(k),str) and contract_context[k]
                   for k in ("authority_namespace","evidence_environment","trust_registry_snapshot_id",
                             "cryptographic_suite_id","contract_version","descriptor_digest"))
        or not callable(verify_contract_context)
        or verify_contract_context(dict(contract_context)) is not True):
        raise ValueError("contract_context_unverified")
    domain = {k:contract_context[k] for k in ("authority_namespace","authority_profile",
        "evidence_environment","production_eligible","trust_registry_snapshot_id",
        "cryptographic_suite_id","contract_version","descriptor_digest")}
    if binding.get("schema") != "xavi.wg.shared-muse-task/v1" or binding.get("provider") != "meta_muse_code_subscription":
        raise ValueError("invalid_dispatch_schema")
    task = dict(binding)
    task_digest = task.pop("task_digest", None)
    if task_digest != identity(b"xavi.wg.shared-muse-task/v1",task):
        raise ValueError("dispatch_digest_mismatch")
    model = task.get("model")
    if model not in MODELS or task.get("purpose") not in PURPOSES:
        raise ValueError("unsupported_teacher_task")
    if not SHA256.fullmatch(str(task.get("prompt_sha256",""))):
        raise ValueError("invalid_prompt_digest")
    account = task.get("credential_delivery") == "account_login"
    if account:
        exact = {"schema":"xavi.muse.reviewed-task-receipt/v1",
                 "task_id":task.get("task_id"),"model":model,
                 "prompt_sha256":task["prompt_sha256"],"auth_mode":"account_login",
                 "task_sha256":task.get("reviewed_task_sha256")}
        if not SHA256.fullmatch(str(task.get("reviewed_task_sha256",""))):
            raise ValueError("reviewed_task_digest_missing")
    else:
        if task.get("credential_delivery","broker_stdin") != "broker_stdin":
            raise ValueError("unsupported_credential_delivery")
        exact = {"schema":"xavi.muse_code.task_receipt.v1","task_id":task.get("task_id"),
                 "model":model,"provider":"meta_muse_code_subscription","kind":"coding_task",
                 "prompt_sha256":task["prompt_sha256"],"execution_status":"completed",
                 "timed_out":False,"production_promotion_allowed":False,
                 "credential_delivery":"broker_stdin"}
    if any(worker_receipt.get(k) != v for k,v in exact.items()) or type(worker_receipt.get("exit_code")) is not int or worker_receipt["exit_code"] != 0:
        raise ValueError("worker_receipt_mismatch")
    stdout = str(worker_receipt.get("stdout_sha256",""))
    if not SHA256.fullmatch(stdout):
        raise ValueError("invalid_output_digest")
    receipt_digest = identity(b"xavi.wg.muse.worker-receipt/v1",dict(worker_receipt))
    proof = {"contract_context":domain,"task_digest":task_digest,"worker_receipt_digest":receipt_digest,
             "model":model,"prompt_digest":"sha256:"+task["prompt_sha256"],
             "stdout_digest":"sha256:"+stdout}
    if account:
        proof.update({"credential_delivery":"account_login",
                      "reviewed_task_digest":"sha256:"+task["reviewed_task_sha256"]})
    dispatch=execution_evidence.get("dispatch")
    if not isinstance(dispatch,Mapping) or not callable(verify_dispatch) or verify_dispatch(dict(dispatch),dict(proof)) is not True:
        raise ValueError("dispatch_unverified")
    if execution_evidence.get("authenticated_inference") is not True:
        raise ValueError("authenticated_inference_unverified")
    revision = execution_evidence.get("provider_revision")
    if not isinstance(revision,str) or not 0 < len(revision) <= 160:
        raise ValueError("provider_revision_missing")
    def resolved(name, expected=None, *, include_bytes=False):
        ref = execution_evidence.get(name)
        if not isinstance(ref,str) or not 0 < len(ref) <= 512:
            raise ValueError("missing_content_ref")
        raw = resolve_content(ref)
        if not isinstance(raw,bytes) or not 0 < len(raw) <= 1024*1024:
            raise ValueError("invalid_content")
        d = content_digest(raw)
        if expected is not None and d != expected:
            raise ValueError("content_digest_mismatch")
        return (ref,d,raw) if include_bytes else (ref,d)
    input_ref,input_digest,input_bytes=resolved("input_ref",proof["prompt_digest"],include_bytes=True)
    output_ref,output_digest,output_bytes=resolved("output_ref",include_bytes=True)
    if account:
        task_ref,_,task_bytes=resolved("reviewed_task_ref",proof["reviewed_task_digest"],include_bytes=True)
        events_ref,_,events_bytes=resolved("stdout_ref",proof["stdout_digest"],include_bytes=True)
        projection=validate_account_events(receipt=worker_receipt,task_bytes=task_bytes,
            prompt_bytes=input_bytes,events_bytes=events_bytes,output_bytes=output_bytes)
        proof.update({"reviewed_task_ref":task_ref,"stdout_ref":events_ref,
                      "account_event_projection_digest":identity(
                          b"xavi.wg.muse.account-event-projection/v1",projection)})
    if execution_evidence.get("output_digest") != output_digest:
        raise ValueError("output_digest_mismatch")
    proof.update({"output_digest":output_digest,"input_ref":input_ref,"output_ref":output_ref,
                  "provider_revision":revision})
    if not callable(verify_execution) or verify_execution(dict(execution_evidence),dict(proof)) is not True:
        raise ValueError("execution_unverified")
    issuer = semantic_evidence.get("issuer_family")
    witness = semantic_evidence.get("witness_digest")
    if (issuer != "wg-srnn" or not DIGEST.fullmatch(str(witness)) or
        semantic_evidence.get("validated_output_digest") != output_digest or
        semantic_evidence.get("task_digest") != task_digest or
        semantic_evidence.get("passed") is not True or
        not callable(verify_semantics) or verify_semantics(dict(semantic_evidence),dict(proof)) is not True):
        raise ValueError("independent_semantics_unverified")
    proof["semantic_witness_digest"]=witness
    required=("outcomeWitnessed","temporalCreditAvailable","dependencyCreditAvailable","validationPassed","lineageSafe")
    if (any(learning_evidence.get(k) is not True for k in required) or
        not callable(verify_learning) or verify_learning(dict(learning_evidence),dict(proof)) is not True):
        raise ValueError("learning_evidence_unverified")
    proposal=project_model_proposal({"kind":"external-teacher-proposal","model":{"modelId":model,"revision":revision},
            "inputDigest":input_digest,"outputDigest":output_digest,"inputRef":input_ref,"outputRef":output_ref,
            "proposalWitnessDigest":receipt_digest,"routeWitnessDigest":task_digest,
            "capability":task["purpose"],"evidenceWitnessDigests":[witness]})
    admission=assess_replay_admission(proposal,dict(learning_evidence),{
        "origin":"validated-proposal","epistemicStatus":"supported","witnessDigest":witness,
        "authorityFamily":issuer,"contentDigest":output_digest,"contentRef":output_ref})
    if admission.get("trainingEligible") is not True:
        raise ValueError("existing_replay_gate_denied")
    record={"schema":SCHEMA,"contract_context":domain,"production_eligible":False,"task_digest":task_digest,"proposal":proposal,"replay_admission":admission,
            "specialty":"muse-witnessed-"+task["purpose"],"teacher":model,
            "training_target_owner":"wg-sfm" if task["purpose"] in ("feasibility_analysis","resource_optimization") else "wg-rnn",
            "state":"SandboxReplayCandidateOnly",
            "automatic_training":False,"automatic_promotion":False,"memory_write_authority":False,
            "execution_authority":False}
    return {**record,"replay_identity":identity(b"xavi.wg.muse.teacher-replay/v1",record)}
