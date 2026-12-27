# SPDX-License-Identifier: MIT
"""Native witness transport with plain JSON fallback."""
from . import witness_xwsc_envelope_v1 as xwsc

def profile(model):
    if not isinstance(model.get("model_id"),str) or not isinstance(model.get("runtime"),str):
        raise ValueError("faculty identity")
    return {"model_id":model["model_id"],"runtime":model["runtime"],"node":model.get("node"),
            "codec":xwsc.CODEC,"transport_supported":xwsc.available(),
            "peer_negotiation_required":True,"execution_ready":model.get("execution_ready") is True,
            "native_compressed_context_qualified":False,"native_state_continuation_qualified":False,
            "authority_changed":False}

def wire_size(value):
    return len(xwsc.canonical(value))

def prepare(payload,*,peer_codec=None,max_raw=xwsc.MAX_RAW):
    if type(payload) is not dict or "witness_stream" in payload:raise ValueError("invalid payload")
    if peer_codec not in (None,xwsc.CODEC):raise ValueError("unsupported codec")
    if peer_codec is None or not xwsc.available():return payload
    packed=xwsc.envelope(payload,max_raw=max_raw)
    if packed is None:return payload
    candidate={"witness_stream":packed}
    return candidate if wire_size(candidate)<wire_size(payload) else payload

def restore(result,*,peer_codec=None,max_raw=xwsc.MAX_RAW):
    if type(result) is not dict:raise ValueError("invalid result")
    if peer_codec not in (None,xwsc.CODEC):raise ValueError("unsupported codec")
    if "witness_stream" not in result:return result
    if peer_codec!=xwsc.CODEC or set(result)!={"witness_stream"}:raise ValueError("unexpected codec")
    return xwsc.open_envelope(result["witness_stream"],max_raw=max_raw)

def dispatch(executor,models,request,*,peer_codec=None):
    encoded="witness_stream" in request
    result=executor(models,restore(request,peer_codec=peer_codec))
    return prepare(result,peer_codec=peer_codec) if encoded else result
