# SPDX-License-Identifier: MIT OR Apache-2.0
"""Lossless canonical meta-object witness representation; not a cryptographic hash.
The exact vector must never be normalized or projected before decoding.
"""
from __future__ import annotations
import json
import math
import hashlib
from .crypto_primitives import contract_canonical_bytes, framed_shake256_digest
MAX_BYTES=65536
MAX_DEPTH=32
def _strict(value, depth=0):
    if depth>MAX_DEPTH: raise ValueError("meta_depth")
    if type(value) in (str,int,bool,type(None)): return
    if type(value) is list:
        for x in value: _strict(x,depth+1)
    elif type(value) is dict:
        for k,v in value.items():
            if type(k) is not str: raise ValueError("key_type")
            _strict(v,depth+1)
    else: raise ValueError("unsupported_meta_type")
def canonical_meta(obj):
    if type(obj) is not dict: raise ValueError("meta_object_required")
    _strict(obj)
    data=contract_canonical_bytes(obj)
    if not 1<=len(data)<=MAX_BYTES: raise ValueError("meta_byte_budget")
    return data
def _ref(label,*fields):
    return "shake256-512:"+framed_shake256_digest("XAVI/WG-META/"+label+"/v1",fields).hex()
def encode(obj):
    raw=canonical_meta(obj)
    # 1..256 is exactly representable in IEEE float32; no lossy normalization.
    vector=[b+1 for b in raw]
    body={"schema":"xavi-wg/meta-witness-lossless/v1","codec":"utf8-canonical-json-byte-plus-one/v1",
          "dimension":len(vector),"object_ref":"shake256-512:"+hashlib.shake_256(raw).hexdigest(64),
          "encoding_ref":_ref("ENCODING",raw)}
    body["witness_ref"]=_ref("WITNESS",contract_canonical_bytes(body))
    return {"state":body,"vector":vector}
def decode(encoded):
    if type(encoded) is not dict or set(encoded)!={"state","vector"}: raise ValueError("encoding_fields")
    state=encoded["state"];vector=encoded["vector"]
    if type(state) is not dict or type(vector) is not list or not 1<=len(vector)<=MAX_BYTES: raise ValueError("encoding_shape")
    if type(state.get("dimension")) is not int or state["dimension"]!=len(vector): raise ValueError("dimension")
    if any(type(x) not in (int,float) or not math.isfinite(x) or not 1<=x<=256 or int(x)!=x for x in vector): raise ValueError("coordinate")
    raw=bytes(int(x)-1 for x in vector)
    obj=json.loads(raw.decode("utf-8"))
    expected=encode(obj)
    if raw!=canonical_meta(obj) or state!=expected["state"]: raise ValueError("witness_integrity")
    return obj
def signing_message(encoded):
    decode(encoded)
    return framed_shake256_digest("XAVI/WG-META/SIGNATURE/v1",[contract_canonical_bytes(encoded["state"])])
def sign(encoded,private_key):
    return private_key.sign(signing_message(encoded))
def verify(encoded,signature,public_key):
    public_key.verify(signature,signing_message(encoded))
    return True
