# SPDX-License-Identifier: MIT
"""Restore a signed candidate snapshot and read back native composition membership.

The external current-head reference and signer trust policy are deployment
inputs, never search-client parameters. No production authorization is implied.
"""
from __future__ import annotations
from .wg_faiss_snapshot_builder_v1 import restore
from .wg_faiss_v1 import GovernedIndex,commitment,_canon,ref_ok
from .wg_faiss_native_readback_v1 import readback,_check,OCCURRENCE_TYPE

class RestoredSearch:
    def __init__(self,directory,artifact_ref,store,*,external_head_ref,receipts,trust,backend="faiss"):
        artifact,rows=restore(directory,artifact_ref,store)
        if not ref_ok(external_head_ref) or artifact["snapshot_ref"]!=external_head_ref:
            raise ValueError("external_head_mismatch")
        self._artifact=artifact
        self._store=store
        self._index=GovernedIndex(artifact["scope"],rows,sequence=artifact["sequence"],
            predecessor_ref=artifact["predecessor_ref"],expected_snapshot_ref=external_head_ref,
            receipts=receipts,trust=trust,backend=backend)
        self._origins={r["occurrence_id"]:tuple(r["graph_refs"]) for r in artifact["occurrence_graph_refs"]}
    def search(self,vector,*,external_head_ref,k=10):
        a=self._artifact
        if external_head_ref!=a["snapshot_ref"]:raise ValueError("external_head_changed")
        q=self._index.search(vector,scope=a["scope"],expected_snapshot_ref=external_head_ref,k=k)
        native=readback(q,self._store.fetch)
        matched=[];withheld=list(native["withheld"]);graphs={}
        for hit in native["matched"]:
            try:
                oid=hit["occurrence_id"];refs=self._origins[oid];compositions=[]
                if not refs:raise ValueError("no_origin")
                for ref in refs:
                    if ref not in graphs:
                        if len(graphs)>=64:raise ValueError("origin_budget")
                        graphs[ref]=self._store.read_graph(ref)
                    m,rows=graphs[ref]
                    cid=m["composition_content_id"]
                    actual,comp=_check(rows[cid],"duotronic_information_composition/v2")
                    occurrence,ob=_check(rows[oid],OCCURRENCE_TYPE)
                    if actual!=cid or occurrence!=oid or oid not in comp["ordered_occurrence_ids"] or comp["information_content_id"]!=ob["information_content_id"] or ob["meta_object_id"]!=hit["meta_object_id"] or m["root_content_id"]!=hit["information_content_id"]:
                        raise ValueError("composition_membership")
                    compositions.append(dict(graph_ref=ref,composition_content_id=cid))
                matched.append(dict(hit,composition_membership_verified=True,compositions=compositions))
            except (ValueError,KeyError,TypeError,OSError):
                withheld.append(hit["entry_ref"])
        r=dict(schema="xavi-memory/wg-faiss-restored-search/v1",artifact_ref=a["artifact_ref"],
               snapshot_ref=external_head_ref,retrieval_ref=q["retrieval_ref"],native_readback_ref=native["readback_ref"],
               matched=matched,withheld=withheld,external_head_authentication_performed_here=False,
               source_custody_verified=False,semantic_truth_verified=False,extrapolation_authorized=False,
               memory_admitted=False,production_authority=False)
        return dict(r,receipt_ref=commitment("RESTORED-SEARCH",_canon(r)))
