# SPDX-License-Identifier: MIT
"""Bridge refined witness candidates into existing WG-FAISS representation spaces."""
import hashlib
import numpy as np
from .wg_representation_space_v1 import validate

def search_refined_candidate(index,space,values,receipt,*,k=8):
    s=validate(space)
    if s["role"] not in ("embedding","structural","witness_feature") or s["dtype"]!="float32" or s["metric"]!="cosine":
        raise ValueError("unsupported retrieval space")
    if type(k) is not int or not 1<=k<=64:raise ValueError("retrieval budget")
    if receipt.get("schema")!="xavi.witness.refinement/v1" or receipt.get("candidate_only") is not True or any(receipt.get(key) is not False for key in ("truth_authority","memory_authority","learning_authority","execution_authority")):
        raise ValueError("candidate authority boundary")
    expected=dict(model=s["producer_ref"],revision=s["projection_ref"],coordinate=s["space_ref"],dimension=s["dimension"])
    if receipt.get("space")!=expected:raise ValueError("representation identity")
    a=np.asarray(values,dtype=np.float32)
    if a.shape!=(s["dimension"],) or not np.isfinite(a).all():raise ValueError("vector shape")
    trajectory=receipt.get("trajectory")
    if not isinstance(trajectory,list) or not 1<=len(trajectory)<=32:raise ValueError("trajectory bound")
    digest=hashlib.sha256(a.astype("<f4").tobytes()).hexdigest()
    if trajectory[-1].get("output_sha256")!=digest:raise ValueError("vector commitment")
    # This is a consistency check, not independent verification of the transformation.
    result=index.search(s,a,k=k)
    if result.get("space_ref")!=s["space_ref"] or result.get("dimension")!=s["dimension"] or any(result.get(key) is not False for key in ("source_custody_verified","semantic_truth_verified","production_authority")):
        raise ValueError("unexpected index response")
    return dict(result,schema="xavi.witness.refined-retrieval/v1",query_sha256=digest,
        candidate_only=True,truth_authority=False,memory_authority=False,learning_authority=False,
        execution_authority=False,transformation_independently_verified=False)
