# SPDX-License-Identifier: MIT
"""Bounded multi-space candidate retrieval. No witness or learning admission."""
from threading import RLock
import math
import re
import numpy as np
from .wg_representation_space_v1 import validate, comparable

_REF = re.compile(r"shake256-512:[0-9a-f]{128}\Z")
_METRICS = {"cosine": "cosine_similarity", "inner_product": "inner_product", "l2": "squared_l2_distance"}

class MultiSpaceIndex:
    def __init__(self, *, namespace, split, max_vector_bytes, max_spaces=32,
                 max_records=100000, max_dimension=65536):
        if not isinstance(namespace, str) or not 1 <= len(namespace) <= 512 or split not in ("development", "heldout", "operational"):
            raise ValueError("scope")
        for n, upper in ((max_vector_bytes, 2**63-1), (max_spaces, 256),
                         (max_records, 2**31-1), (max_dimension, 1048576)):
            if type(n) is not int or not 1 <= n <= upper:
                raise ValueError("budget")
        self.namespace, self.split = namespace, split
        self.max_vector_bytes, self.max_spaces = max_vector_bytes, max_spaces
        self.max_records, self.max_dimension = max_records, max_dimension
        self._spaces = {}
        self._bytes = self._records = 0
        self._lock = RLock()

    def _space(self, space):
        s = validate(space)
        if s["dtype"] != "float32" or s["metric"] not in _METRICS:
            raise ValueError("unsupported_index_space")
        if s["dimension"] > self.max_dimension or s["dimension"]*4 > self.max_vector_bytes:
            raise ValueError("dimension_budget")
        return s

    def _vector(self, s, values):
        d = s["dimension"]
        if not isinstance(values, (list, tuple, np.ndarray)) or len(values) != d:
            raise ValueError("vector_shape")
        raw = np.asarray(values)
        if raw.shape != (d,) or raw.dtype.kind not in "fiu":
            raise ValueError("vector_shape_or_type")
        with np.errstate(over="ignore", invalid="ignore"):
            v = raw.astype(np.float32)
        if not np.isfinite(v).all():
            raise ValueError("nonfinite_vector")
        n = float(np.linalg.norm(v.astype(np.float64)))
        if s["metric"] == "cosine":
            if not n > 0:
                raise ValueError("cosine_undefined_at_origin")
            v = v.astype(np.float64)/n
        elif n > math.sqrt(np.finfo(np.float32).max)/4:
            # Keep native dot products and squared distances within float32.
            raise ValueError("metric_overflow_risk")
        return np.ascontiguousarray(v.reshape(1,d), dtype=np.float32)

    def add(self, space, vector, *, object_ref, witness_ref):
        import faiss
        s = self._space(space)
        if not all(isinstance(x,str) and _REF.fullmatch(x) for x in (object_ref,witness_ref)):
            raise ValueError("evidence_refs")
        with self._lock:
            key = s["space_ref"]; d = s["dimension"]
            e = self._spaces.get(key)
            if e is not None:
                if e["failed"] or not comparable(e["space"],s):
                    raise ValueError("space_unavailable")
                if object_ref in e["ids"]:
                    raise ValueError("duplicate_object")
            elif len(self._spaces) >= self.max_spaces:
                raise ValueError("space_budget")
            if self._bytes+d*4 > self.max_vector_bytes or self._records>=self.max_records:
                raise ValueError("capacity_budget")
            v = self._vector(s,vector)
            fresh = e is None
            if fresh:
                index = faiss.IndexFlatL2(d) if s["metric"]=="l2" else faiss.IndexFlatIP(d)
                e = dict(space=dict(s),index=index,records=[],ids=set(),failed=False)
            try:
                e["index"].add(v)
                if e["index"].ntotal != len(e["records"])+1:
                    raise RuntimeError("index_cardinality")
                e["records"].append((object_ref,witness_ref))
                e["ids"].add(object_ref)
            except Exception:
                e["failed"]=True
                raise
            if fresh:self._spaces[key]=e
            self._bytes+=d*4; self._records+=1

    def search(self, space, vector, *, k=10):
        s=self._space(space)
        if type(k) is not int or not 1<=k<=100:
            raise ValueError("k")
        with self._lock:
            e=self._spaces.get(s["space_ref"])
            if e is None or e["failed"] or not comparable(e["space"],s):
                raise ValueError("unknown_or_unavailable_space")
            v=self._vector(s,vector)
            scores,ids=e["index"].search(v,min(k,len(e["records"])))
            rows=[]
            for score,i in zip(scores[0],ids[0]):
                i=int(i); x=float(score)
                if not 0<=i<len(e["records"]) or not math.isfinite(x):
                    raise ValueError("invalid_native_result")
                a,b=e["records"][i]
                rows.append(dict(object_ref=a,witness_ref=b,score=x,
                                 score_kind=_METRICS[s["metric"]],admitted=False))
            return dict(schema="xavi-wg/multi-space-candidates/v2",
                        namespace=self.namespace,split=self.split,space_ref=s["space_ref"],
                        dimension=s["dimension"],modality=s["modality"],role=s["role"],
                        metric=s["metric"],ordering="ascending" if s["metric"]=="l2" else "descending",
                        candidates=rows,truth_authority=False,memory_authority=False,
                        promotion_authority=False,training_authority=False)

    def status(self):
        with self._lock:
            return dict(vector_bytes=self._bytes,records=self._records,spaces=len(self._spaces),
                        failed_spaces=sum(e["failed"] for e in self._spaces.values()),
                        raw_vector_budget=self.max_vector_bytes,maximum_dimension=self.max_dimension,
                        maximum_records=self.max_records,maximum_spaces=self.max_spaces)
