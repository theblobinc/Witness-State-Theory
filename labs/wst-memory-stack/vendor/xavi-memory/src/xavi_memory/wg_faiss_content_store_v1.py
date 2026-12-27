# SPDX-License-Identifier: MIT
"""NFS-compatible immutable canonical content and graph manifests for WG-FAISS.

No shared SQLite writer, no deserialization of native FAISS binaries. An
authorized service binds namespace/split; files are content addressed and
published with no-replace hard links. Source integrity is not semantic truth.
"""
from __future__ import annotations
import os,stat,json,tempfile
from pathlib import Path
from .wg_faiss_v1 import commitment,_canon
from .wg_faiss_native_readback_v1 import native_ref,_closure,OBJECT_TYPE,OCCURRENCE_TYPE,_check
from .faiss_meta_graph_bridge_v1 import _validated_graph

MAX_RECORD=2*1024*1024
MAX_GRAPH_BYTES=64*1024*1024
MAX_RECORDS=20000
def _private_dir(p):
    s=p.lstat()
    if not stat.S_ISDIR(s.st_mode) or s.st_uid!=os.geteuid() or stat.S_IMODE(s.st_mode)&0o077:
        raise ValueError("private_owned_directory_required")
def _fsync_dir(p):
    fd=os.open(p,os.O_RDONLY|os.O_DIRECTORY|os.O_NOFOLLOW)
    try:os.fsync(fd)
    finally:os.close(fd)
def _read(p):
    fd=os.open(p,os.O_RDONLY|os.O_NOFOLLOW|os.O_NONBLOCK)
    with os.fdopen(fd,"rb") as f:
        s=os.fstat(f.fileno())
        if not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid() or stat.S_IMODE(s.st_mode)&0o077 or not 0<s.st_size<=MAX_RECORD:
            raise ValueError("invalid_private_record")
        data=f.read(MAX_RECORD+1)
    if len(data)!=s.st_size:raise ValueError("record_size")
    return data
def _publish(p,data):
    if not 0<len(data)<=MAX_RECORD:raise ValueError("record_budget")
    fd,tmp=tempfile.mkstemp(prefix=".stage-",dir=p.parent)
    try:
        with os.fdopen(fd,"wb") as f:f.write(data);f.flush();os.fsync(f.fileno())
        try:os.link(tmp,p,follow_symlinks=False)
        except FileExistsError:
            if _read(p)!=data:raise ValueError("immutable_record_conflict")
        _fsync_dir(p.parent)
    finally:os.unlink(tmp)
class ContentStore:
    def __init__(self,root,*,namespace,split):
        if not isinstance(namespace,str) or not 0<len(namespace)<=256 or split not in ("development","heldout","review_only","operational"):raise ValueError("scope")
        self.scope=dict(namespace=namespace,split=split)
        self.scope_ref=commitment("CONTENT-SCOPE",_canon(self.scope))
        root=Path(root);_private_dir(root)
        self.path=root/self.scope_ref.split(":")[1]
        self.path.mkdir(mode=0o700,exist_ok=True);_private_dir(self.path)
        self.objects=self.path/"objects";self.manifests=self.path/"graphs"
        for p in (self.objects,self.manifests):
            p.mkdir(mode=0o700,exist_ok=True);_private_dir(p)
        _publish(self.path/"scope.json",_canon(self.scope))
    def _path(self,cid,create=False):
        key=native_ref(cid).split(":")[1]
        p=self.objects/key[:2]
        if create:p.mkdir(mode=0o700,exist_ok=True)
        _private_dir(p)
        return p/(key+".json")
    def fetch(self,cid):
        try:data=_read(self._path(cid))
        except FileNotFoundError:raise KeyError(cid) from None
        r=json.loads(data)
        actual,_=_check(r,r["content_type"])
        if actual!=cid or _canon(r)!=data:raise ValueError("canonical_record_mismatch")
        return r
    def put_graph(self,graph):
        by_id,top,root,composition=_validated_graph(graph)
        if len(by_id)>MAX_RECORDS:raise ValueError("graph_record_budget")
        # Validate full canonical records, including the independently declared
        # descendant closure of each occurrence, before any publication.
        budget=[16384]
        comp=by_id[composition]["body"]
        for oid in comp["ordered_occurrence_ids"]:
            o=by_id[oid]["body"]
            _closure(by_id.__getitem__,o["meta_object_id"],o,budget)
        prepared=[];total=0
        for cid,row in sorted(by_id.items()):
            actual,_=_check(row,row["content_type"])
            if actual!=cid:raise ValueError("canonical_id_mismatch")
            data=_canon(dict(semantic_content_id=cid,content_type=row["content_type"],body=row["body"]))
            total+=len(data)
            if len(data)>MAX_RECORD or total>MAX_GRAPH_BYTES:raise ValueError("graph_byte_budget")
            prepared.append((cid,data))
        for cid,data in prepared:_publish(self._path(cid,True),data)
        manifest=dict(schema="xavi-memory/wg-faiss-content-graph/v1",scope_ref=self.scope_ref,
                      root_content_id=root,composition_content_id=composition,content_ids=[cid for cid,_ in prepared],
                      source_custody_verified=False,training_admission=False,production_authority=False)
        ref=commitment("CONTENT-GRAPH",_canon(manifest))
        _publish(self.manifests/(ref.split(":")[1]+".json"),_canon(manifest))
        return dict(manifest,manifest_ref=ref)
    def read_graph(self,ref):
        from .wg_faiss_v1 import ref_ok
        if not ref_ok(ref):raise ValueError("manifest_ref")
        m=json.loads(_read(self.manifests/(ref.split(":")[1]+".json")))
        if m.get("scope_ref")!=self.scope_ref or commitment("CONTENT-GRAPH",_canon(m))!=ref:raise ValueError("manifest_integrity")
        rows=m.get("content_ids")
        if not isinstance(rows,list) or len(rows)>MAX_RECORDS or len(set(rows))!=len(rows):raise ValueError("manifest_records")
        return m,{cid:self.fetch(cid) for cid in rows}
