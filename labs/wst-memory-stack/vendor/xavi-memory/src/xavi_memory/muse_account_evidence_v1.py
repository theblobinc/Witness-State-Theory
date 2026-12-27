# SPDX-License-Identifier: MIT OR Apache-2.0
"""Validate a reviewed Muse account-login observation against preserved raw events.

Structural qualification only. This cannot authenticate the provider, prove
billing entitlement, sign semantic evidence, or grant replay admission.
"""
from __future__ import annotations

import hashlib
import json
import re
from typing import Mapping

HEX = re.compile(r"^[0-9a-f]{64}$")
MODELS = frozenset(("muse-spark-1.3","muse-wonder-1.0","muse-wonder-full-1.0"))
MAX_BYTES = 1024 * 1024

def sha(raw: bytes) -> str:
    return hashlib.sha256(raw).hexdigest()

def _unique_object(pairs):
    out = {}
    for key, value in pairs:
        if key in out:
            raise ValueError("duplicate_json_key")
        out[key] = value
    return out

def _invalid_constant(_):
    raise ValueError("nonfinite_json")

def parse(raw):
    return json.loads(raw, object_pairs_hook=_unique_object, parse_constant=_invalid_constant)

def validate_account_events(*, receipt: Mapping, task_bytes: bytes,
                            prompt_bytes: bytes, events_bytes: bytes,
                            output_bytes: bytes) -> dict:
    for raw in (task_bytes,prompt_bytes,events_bytes,output_bytes):
        if not isinstance(raw,bytes) or not 0 < len(raw) <= MAX_BYTES:
            raise ValueError("account_content_invalid")
    if receipt.get("schema") != "xavi.muse.reviewed-task-receipt/v1":
        raise ValueError("account_receipt_schema")
    if (receipt.get("auth_mode") != "account_login"
        or receipt.get("production_authority") is not False
        or receipt.get("training_admitted") is not False
        or receipt.get("subscription_allowance_observed") is not True
        or type(receipt.get("exit_code")) is not int or receipt["exit_code"] != 0
        or receipt.get("terminal") != "completed"
        or type(receipt.get("model_calls")) is not int or receipt["model_calls"] != 1
        or type(receipt.get("completed_calls")) is not int or receipt["completed_calls"] != 1):
        raise ValueError("account_receipt_status")
    for key, raw in (("task_sha256",task_bytes),("prompt_sha256",prompt_bytes),
                     ("stdout_sha256",events_bytes)):
        if receipt.get(key) != sha(raw):
            raise ValueError("account_content_digest_mismatch")
    task=parse(task_bytes)
    if (not isinstance(task,dict) or task.get("schema")!="xavi.muse.reviewed-routing-task/v1"
        or task.get("data_scope")!="synthetic_public_safe"
        or task.get("task_id")!=receipt.get("task_id")
        or task.get("model")!=receipt.get("model") or task.get("model") not in MODELS
        or task.get("allow_paid_api") is not False
        or task.get("production_authority") is not False
        or task.get("training_admitted") is not False
        or type(task.get("max_model_steps")) is not int or task["max_model_steps"]!=1
        or not isinstance(task.get("prompt"),str)
        or task["prompt"].encode("utf-8")!=prompt_bytes):
        raise ValueError("account_task_mismatch")
    events=[parse(line) for line in events_bytes.splitlines() if line.strip()]
    if not events or len(events)>4096 or any(not isinstance(e,dict) for e in events):
        raise ValueError("account_event_structure")
    def one(kind):
        found=[e for e in events if e.get("payload_type")==kind]
        if len(found)!=1 or not isinstance(found[0].get("payload"),dict):
            raise ValueError("account_event_cardinality")
        return found[0]["payload"]
    configured=one("run.model.configured")
    supplied=one("turn.input.user")
    usage=one("run.usage")
    terminal=one("run.terminal.completed")
    run=configured.get("run_stream")
    if (not isinstance(run,dict) or run.get("kind")!="run"
        or not isinstance(run.get("id"),str) or not run["id"]
        or any(p.get("run_stream")!=run for p in (supplied,usage,terminal))
        or any(str(e.get("payload_type","")).startswith("run.terminal.")
               and e.get("payload_type")!="run.terminal.completed" for e in events)):
        raise ValueError("account_run_mismatch")
    if (configured.get("provider_id")!="meta" or configured.get("model_id")!=task["model"]
        or not isinstance(supplied.get("prompt"),str)
        or supplied["prompt"].encode("utf-8")!=prompt_bytes
        or terminal.get("terminal")!="completed"
        or not isinstance(terminal.get("text"),str)
        or terminal["text"].encode("utf-8")!=output_bytes):
        raise ValueError("account_event_content_mismatch")
    if any(type(usage.get(k)) is not int or usage[k]!=n for k,n in
           (("calls",1),("completed_calls",1),("failed_calls",0),("cancelled_calls",0))):
        raise ValueError("account_usage_mismatch")
    allowance=usage.get("allowance")
    models=usage.get("models")
    if (not isinstance(allowance,dict) or allowance.get("source")!="stream"
        or not isinstance(models,list) or len(models)!=1 or not isinstance(models[0],dict)
        or models[0].get("model")!=task["model"]
        or type(models[0].get("calls")) is not int or models[0]["calls"]!=1):
        raise ValueError("account_allowance_or_model_usage_missing")
    counters={}
    for key in ("input_tokens","output_tokens","cached_tokens","reasoning_tokens"):
        value=models[0].get(key)
        if type(value) is not int or value<0:
            raise ValueError("account_token_counter_invalid")
        counters[key]=value
    return {"schema":"xavi.muse.account-event-projection/v1",
            "task_sha256":sha(task_bytes),"prompt_sha256":sha(prompt_bytes),
            "stdout_sha256":sha(events_bytes),"output_sha256":sha(output_bytes),
            "model":task["model"],"run_id":run["id"],"auth_mode":"account_login",
            "allowance_stream_observed":True,"usage_counters":counters,
            "independent_signature_verified":False,"training_admitted":False,
            "production_authority":False}
