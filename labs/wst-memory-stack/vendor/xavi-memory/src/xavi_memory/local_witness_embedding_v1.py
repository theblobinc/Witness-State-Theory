# SPDX-License-Identifier: MIT
"""Same-user BGE observer transport; preserves selected model and evidence identity."""
import math, os
from .witness_transport.witness_unix_transport_v1 import infer_local, socket_path

MODEL = "BAAI/bge-large-en-v1.5"
ENDPOINT = "http://10.77.0.2:18081"

def local_embedding(profile, evidence, timeout):
    # Deployment-owned opt-in. No socket address or model override from request data.
    if os.environ.get("XAVI_MEMORY_LOCAL_WITNESS_EMBEDDING") != "1":
        return None
    if str(getattr(profile,"model","")) != MODEL or str(getattr(profile,"endpoint","")).rstrip("/") != ENDPOINT:
        return None
    options = dict(getattr(profile,"options",{}) or {})
    if str(options.get("path","v1/embeddings")).strip("/") != "v1/embeddings":
        return None
    if not socket_path().exists():
        return None
    # Once selected, do not retry inference over a different path on failure.
    result, stats = infer_local({"texts":[evidence]},timeout=min(float(timeout),120.0))
    if result.get("model") != MODEL or result.get("dimension") != 1024 or result.get("normalized") is not True:
        raise RuntimeError("local witness embedding model identity mismatch")
    rows = result.get("embeddings")
    if not isinstance(rows,list) or len(rows)!=1 or not isinstance(rows[0],list) or len(rows[0])!=1024:
        raise RuntimeError("invalid local witness embedding shape")
    vector = rows[0]
    if any(type(v) not in (int,float) or not math.isfinite(v) for v in vector):
        raise RuntimeError("invalid local witness embedding values")
    return {"data":[{"embedding":vector}]}
