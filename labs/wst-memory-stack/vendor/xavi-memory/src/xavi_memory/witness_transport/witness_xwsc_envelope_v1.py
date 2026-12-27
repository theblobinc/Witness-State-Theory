# SPDX-License-Identifier: MIT
"""Independent XWSC JSON envelope inside an already authorized Router exchange."""
import base64
import hashlib
import json

CODEC="xavi-wsc/v1"
SCHEMA="xavi.witness.stream/xwsc-v1"
MAX_RAW=32*1024*1024
DESCRIPTOR=b"xavi-router/witness-json/v1"

def canonical(obj):
    return json.dumps(obj,ensure_ascii=False,allow_nan=False,separators=(",",":")).encode("utf-8")

def _transport(max_raw):
    from xavi_wsc.transport import Transport,CAPABILITY
    caps=frozenset({CAPABILITY})
    return Transport(local=caps,peer=caps,enabled=True,max_raw=min(max_raw,MAX_RAW))

def available():
    try:
        _transport(MAX_RAW)
        return True
    except (ImportError,OSError,RuntimeError,ValueError):
        return False

def envelope(obj,*,max_raw=MAX_RAW):
    raw=canonical(obj)
    if len(raw)>min(max_raw,MAX_RAW):return None
    p=_transport(max_raw).pack(raw,descriptor=DESCRIPTOR)
    if p.codec=="none":return None
    return dict(schema=SCHEMA,codec=CODEC,data=base64.b64encode(p.data).decode("ascii"),
                raw_bytes=len(raw),raw_sha256=hashlib.sha256(raw).hexdigest(),wire_bytes=len(p.data))

def open_envelope(value,*,max_raw=MAX_RAW):
    if (type(value) is not dict or set(value)!={"schema","codec","data","raw_bytes","raw_sha256","wire_bytes"}
        or value["schema"]!=SCHEMA or value["codec"]!=CODEC):
        raise ValueError("xwsc envelope")
    n=value["raw_bytes"];w=value["wire_bytes"];data=value["data"]
    if (type(n) is not int or not 0<n<=min(max_raw,MAX_RAW)
        or type(w) is not int or not 0<w<n or type(data) is not str
        or len(data)!=4*((w+2)//3)):
        raise ValueError("xwsc envelope budget")
    if type(value["raw_sha256"]) is not str or len(value["raw_sha256"])!=64:
        raise ValueError("xwsc digest")
    packed=base64.b64decode(data,validate=True)
    if len(packed)!=w or base64.b64encode(packed).decode("ascii")!=data:
        raise ValueError("xwsc wire length")
    from xavi_wsc.transport import Payload
    raw=_transport(max_raw).unpack(Payload(CODEC,packed,n),descriptor=DESCRIPTOR)
    if hashlib.sha256(raw).hexdigest()!=value["raw_sha256"]:
        raise ValueError("xwsc commitment")
    obj=json.loads(raw)
    if type(obj) is not dict or "witness_stream" in obj or canonical(obj)!=raw:
        raise ValueError("xwsc canonical object")
    return obj
