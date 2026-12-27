# SPDX-License-Identifier: MIT
"""Single-host managed cache: quota, expiry, explicit maintenance.

All users of this separate disposable cache must use this wrapper. Locking
is qualified only for local Linux filesystems, not shared NFS writers.
The original archive and historical witness records are never pruned here.
"""
import contextlib
import fcntl
import json
import os
import stat
import time
from pathlib import Path
from types import SimpleNamespace

from .wg_faiss_content_store_v1 import _private_dir, _read, _fsync_dir
from .wg_faiss_v1 import commitment, _canon
from .wg_faiss_xwsc_archive_v1 import ReferenceArchive, CHUNK, SCHEMA
from .wg_faiss_xwsc_reference_v1 import Reference, _ref, MAX_RAW

VERSION = "1.0.0"

class CacheFull(ValueError):
    pass

class ManagedReferenceArchive(ReferenceArchive):
    def __init__(self, content_store, *, space, descriptor,
                 max_bytes=256*1024*1024, max_references=512, ttl=86400):
        from .wg_representation_space_v1 import validate
        if type(max_bytes) is not int or not 8192<=max_bytes<=1024**3:
            raise ValueError("cache_byte_budget")
        if type(max_references) is not int or not 1<=max_references<=1024:
            raise ValueError("cache_reference_budget")
        if type(ttl) is not int or not 1<=ttl<=7*86400:
            raise ValueError("cache_ttl")
        if type(descriptor) is not bytes or not 0<len(descriptor)<=4096:
            raise ValueError("cache_descriptor")
        root=Path(content_store.path)
        _private_dir(root)
        key=commitment("XWSC-MANAGED-CACHE",_canon([content_store.scope_ref,validate(space)["space_ref"],commitment("XWSC-DESCRIPTOR",descriptor)]))
        managed=root/("xwsc-managed-"+key.split(":")[1])
        managed.mkdir(mode=0o700,exist_ok=True)
        _private_dir(managed)
        super().__init__(SimpleNamespace(path=managed,scope_ref=content_store.scope_ref),space=space,descriptor=descriptor)
        self.max_bytes=max_bytes
        self.max_references=max_references
        self.ttl=ttl
        self.lock_path=managed/"cache.lock"

    @contextlib.contextmanager
    def _lock(self):
        fd=os.open(self.lock_path,os.O_CREAT|os.O_RDWR|os.O_NOFOLLOW|os.O_NONBLOCK,0o600)
        try:
            s=os.fstat(fd)
            if not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid() or stat.S_IMODE(s.st_mode)&0o077:
                raise ValueError("cache_lock_custody")
            fcntl.flock(fd,fcntl.LOCK_EX)
            yield
        finally:
            os.close(fd)

    def _files(self,directory,suffix,limit):
        _private_dir(directory)
        rows={}
        with os.scandir(directory) as entries:
            for e in entries:
                if len(rows)>=limit:
                    raise CacheFull("cache_scan_budget")
                if not e.name.endswith(suffix) or not _ref("shake256-512:"+e.name[:-len(suffix)]):
                    raise ValueError("unrecognized_cache_file")
                s=e.stat(follow_symlinks=False)
                if (not stat.S_ISREG(s.st_mode) or s.st_uid!=os.geteuid()
                    or stat.S_IMODE(s.st_mode)&0o077 or not 0<s.st_size<=(CHUNK if suffix==".bin" else 8192)):
                    raise ValueError("cache_file_custody")
                rows[e.name]=s
        return rows

    def _snapshot(self):
        loc=self._files(self.locators,".json",2048)
        chunks=self._files(self.chunks,".bin",65536)
        return loc,chunks,sum(s.st_size for s in (*loc.values(),*chunks.values()))

    def _expired(self,s,now):
        return now-s.st_mtime>=self.ttl or s.st_mtime>now+60

    def publish(self,ref):
        if not isinstance(ref,Reference) or (ref.scope_ref,ref.space_ref,ref.descriptor)!=(self.scope_ref,self.space_ref,self.descriptor):
            raise ValueError("reference_scope")
        identity=ref.identity()
        with self._lock():
            loc,chunks,used=self._snapshot()
            target=self._locator(ref.object_ref,ref.witness_ref)
            if target.name in loc:
                old=super().resolve(ref.object_ref,ref.witness_ref,len(ref.raw))
                if old!=ref:raise ValueError("immutable_reference_conflict")
                if self._expired(loc[target.name],time.time()):raise CacheFull("expired_reference_needs_maintenance")
                return identity
            if len(loc)>=self.max_references:raise CacheFull("reference_count_quota")
            # Conservative allowance for manifest; existing chunks need no new space.
            growth=8192
            seen=set()
            for i in range(0,len(ref.raw),CHUNK):
                part=ref.raw[i:i+CHUNK]
                name=commitment("XWSC-REFERENCE-CHUNK",part).split(":")[1]+".bin"
                if name not in chunks and name not in seen:
                    growth+=len(part)
                    seen.add(name)
            if used+growth>self.max_bytes:raise CacheFull("reference_byte_quota")
            return super().publish(ref)

    def resolve(self,obj,wit,expected_bytes):
        with self._lock():
            target=self._locator(obj,wit)
            try:s=target.lstat()
            except FileNotFoundError:return None
            if self._expired(s,time.time()):return None
            return super().resolve(obj,wit,expected_bytes)

    def usage(self):
        with self._lock():
            loc,chunks,used=self._snapshot()
            return dict(references=len(loc),chunks=len(chunks),bytes=used,max_bytes=self.max_bytes,max_references=self.max_references)

    def prune_expired(self):
        """Explicit maintenance, only for this isolated disposable cache.

        Validate all locators before unlinking anything. A missing or malformed
        manifest stops collection; unknown files are never removed.
        """
        with self._lock():
            loc,chunks,_=self._snapshot()
            now=time.time()
            expired=[]
            live=set()
            for name,s in loc.items():
                path=self.locators/name
                data=_read(path)
                m=json.loads(data)
                if (type(m) is not dict or _canon(m)!=data
                    or m.get("schema")!=SCHEMA or m.get("scope_ref")!=self.scope_ref
                    or m.get("space_ref")!=self.space_ref or m.get("descriptor_ref")!=self.descriptor_ref
                    or self._locator(m.get("object_ref"),m.get("witness_ref"))!=path):
                    raise ValueError("cache_manifest_scope")
                n=m.get("raw_bytes")
                if type(n) is not int or not 0<n<=MAX_RAW:
                    raise ValueError("cache_manifest_size")
                # Validate complete reference (including bytes and commitments).
                ref=super().resolve(m["object_ref"],m["witness_ref"],n)
                if ref is None:raise ValueError("cache_manifest_missing")
                if self._expired(s,now):expired.append(path)
                else:live.update(cid.split(":")[1]+".bin" for cid in m["chunks"])
            for p in expired:p.unlink()
            _fsync_dir(self.locators)
            removed=0
            for name in chunks:
                if name not in live:
                    (self.chunks/name).unlink()
                    removed+=1
            _fsync_dir(self.chunks)
            return dict(expired_references=len(expired),removed_chunks=removed)
