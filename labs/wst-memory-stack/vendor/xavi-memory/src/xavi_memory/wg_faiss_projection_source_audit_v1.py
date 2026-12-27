# SPDX-License-Identifier: MIT
"""Reconstruct private projection batch identities from pinned source pages.
Scratch files must be private, ephemeral and local to the test/audit container.
A matching deterministic replay is integrity evidence, not independent custody,
semantic evaluation, training admission or production authorization.
"""
from __future__ import annotations
import argparse,json,tempfile
from pathlib import Path
from .wg_faiss_v1 import commitment,_canon
from .wg_faiss_content_store_v1 import _private_dir
from .wg_faiss_private_projection_ingest_v1 import ingest
from .wg_faiss_projection_generation_v1 import read_generation,_state

def audit(source,destination,generations,*,generation_ref,scratch_root):
    source=Path(source);destination=Path(destination);generations=Path(generations);scratch_root=Path(scratch_root)
    for p in (source,destination,generations,scratch_root):_private_dir(p)
    paths=[p.resolve() for p in (source,destination,generations,scratch_root)]
    if any(paths[3]==p or p in paths[3].parents or paths[3] in p.parents for p in paths[:3]):raise ValueError("scratch_isolation")
    g=read_generation(generations,generation_ref)
    if g.get("training_admission") is not False or g.get("production_authority") is not False or g.get("source_custody_verified") is not False or g.get("external_head_authenticated") is not False:raise ValueError("generation_authority")
    records,events,pages,counts=_state(destination,g["batch_refs"])
    if g["counts"]!=counts or g["event_count"]!=len(events) or g["source_page_count"]!=len(pages):raise ValueError("generation_readback")
    with tempfile.TemporaryDirectory(prefix="arp-source-audit-",dir=scratch_root) as tmp:
        replay=ingest(source,Path(tmp))
        if replay["batch_refs"]!=g["batch_refs"]:raise ValueError("source_batch_mismatch")
        rr,ee,pp,nn=_state(Path(tmp),replay["batch_refs"])
        if (rr,ee,pp,nn)!=(records,events,pages,counts):raise ValueError("source_record_mismatch")
    result=dict(schema="xavi-memory/private-projection-source-audit/v1",generation_ref=generation_ref,batch_refs=g["batch_refs"],counts=counts,event_count=len(events),source_page_count=len(pages),empty_vectors_withheld=replay["empty_vectors_withheld"],deterministic_source_replay_verified=True,independent_source_custody_verified=False,external_head_authenticated=False,raw_payload_exported=False,training_admission=False,production_authority=False)
    return dict(result,audit_ref=commitment("PRIVATE-PROJECTION-SOURCE-AUDIT",_canon(result)))

def main():
    p=argparse.ArgumentParser()
    for a in ("source","destination","generations","generation-ref","scratch-root"):p.add_argument("--"+a,required=True)
    a=p.parse_args()
    print(json.dumps(audit(a.source,a.destination,a.generations,generation_ref=a.generation_ref,scratch_root=a.scratch_root),sort_keys=True))
if __name__=="__main__":main()
