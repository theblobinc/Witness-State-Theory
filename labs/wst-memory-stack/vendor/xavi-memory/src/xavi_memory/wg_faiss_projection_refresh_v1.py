# SPDX-License-Identifier: MIT
"""Bounded incremental corpus refresh; only candidate generation publication.

The trusted caller provides the predecessor pin. Never discover a latest
head by listing files. Source pages must be immutable, cumulative and private.
No training, production promotion, or raw conversation export.
"""
from __future__ import annotations
import argparse,json
from pathlib import Path
from .wg_faiss_private_projection_ingest_v1 import ingest,HEX,PAGE_SCHEMA,_legacy_sha
from .wg_faiss_projection_generation_v1 import read_generation,publish_generation,_state
from .wg_faiss_content_store_v1 import _private_dir,_read

def _checked_pages(source):
    files=sorted(source.glob("text-page-*.json"))
    if not 1<=len(files)<=128:raise ValueError("page_budget")
    refs=set()
    for p in files:
        h=p.stem.removeprefix("text-page-")
        a=json.loads(_read(p))
        if not HEX.fullmatch(h) or not isinstance(a,dict) or set(a)!={"schema","samples_sha256","samples","production_authority"} or a["schema"]!=PAGE_SCHEMA or a["production_authority"] is not False or a["samples_sha256"]!=h or not isinstance(a["samples"],list) or len(a["samples"])>512 or _legacy_sha(a["samples"])!=h:raise ValueError("source_page_integrity")
        refs.add(h)
    return refs

def refresh(source,destination,generations,*,previous_ref):
    source=Path(source);destination=Path(destination);generations=Path(generations)
    for p in (source,destination,generations):_private_dir(p)
    old=read_generation(generations,previous_ref)
    rows,events,pages,counts=_state(destination,old["batch_refs"])
    if old["counts"]!=counts or old["event_count"]!=len(events) or old["source_page_count"]!=len(pages) or old["training_admission"] is not False or old["production_authority"] is not False:raise ValueError("previous_state")
    observed_names={p.stem.removeprefix("text-page-") for p in source.glob("text-page-*.json")}
    if not pages<=observed_names:raise ValueError("source_page_regression")
    observed=_checked_pages(source)
    if observed!=observed_names:raise ValueError("source_page_set_changed")
    if observed==pages:
        # Verify the committed sample checksums even when filenames have not
        # changed. Integrity is not independent source custody.
        g=old;status="unchanged_verified_source_pages"
    else:
        batch=ingest(source,destination)
        g=publish_generation(destination,generations,batch["batch_refs"],previous_ref=previous_ref)
        status="candidate_published" if g["generation_ref"]!=previous_ref else "unchanged"
    r,e,p,n=_state(destination,g["batch_refs"])
    if g["counts"]!=n or g["event_count"]!=len(e) or g["source_page_count"]!=len(p):raise ValueError("generation_readback")
    return dict(schema="xavi-memory/private-projection-refresh/v1",status=status,previous_ref=previous_ref,generation_ref=g["generation_ref"],sequence=g["sequence"],counts=n,event_count=len(e),source_page_count=len(p),new_record_count=0 if g["generation_ref"]==previous_ref else g["new_record_count"],source_custody_verified=False,external_head_authenticated=False,raw_payload_exported=False,training_admission=False,production_authority=False)

def main():
    p=argparse.ArgumentParser()
    for a in ("source","destination","generations","previous-ref"):p.add_argument("--"+a,required=True)
    a=p.parse_args()
    print(json.dumps(refresh(a.source,a.destination,a.generations,previous_ref=a.previous_ref),sort_keys=True))
if __name__=="__main__":main()
