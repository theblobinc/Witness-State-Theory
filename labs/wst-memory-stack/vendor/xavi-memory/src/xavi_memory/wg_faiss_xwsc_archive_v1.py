# SPDX-License-Identifier: MIT
"""Scoped immutable reference cache for XWSC. No production authority.

Only callers with authorized access to the original bytes may publish.
The cache is optional and does not replace canonical witness records.
"""
from pathlib import Path
import json
import os
import stat
from hashlib import shake_256
from .wg_faiss_content_store_v1 import _private_dir, _publish, _read
from .wg_faiss_v1 import commitment, _canon
from .wg_faiss_xwsc_reference_v1 import Reference, _ref, MAX_RAW, MAX_DESCRIPTOR
from .wg_representation_space_v1 import validate

VERSION = "1.0.0"
CHUNK = 1024 * 1024
SCHEMA = "xavi-memory/xwsc-reference-cache/v1"

def _bounded_read(path, size):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, "rb") as f:
        s = os.fstat(f.fileno())
        if (not stat.S_ISREG(s.st_mode) or s.st_uid != os.geteuid()
            or stat.S_IMODE(s.st_mode) & 0o077 or s.st_size != size):
            raise ValueError("reference_chunk_size_or_custody")
        data = f.read(size + 1)
    if len(data) != size:
        raise ValueError("reference_chunk_length")
    return data

class ReferenceArchive:
    def __init__(self, content_store, *, space, descriptor):
        self.scope_ref = content_store.scope_ref
        self.space_ref = validate(space)["space_ref"]
        if not _ref(self.scope_ref) or type(descriptor) is not bytes or not 0 < len(descriptor) <= MAX_DESCRIPTOR:
            raise ValueError("reference_scope_descriptor")
        self.descriptor = descriptor
        self.descriptor_ref = commitment("XWSC-DESCRIPTOR", descriptor)
        root = Path(content_store.path)
        _private_dir(root)
        self.path = root / "xwsc-reference-cache-v1"
        self.chunks = self.path / "chunks"
        self.locators = self.path / "locators"
        for p in (self.path, self.chunks, self.locators):
            p.mkdir(mode=0o700, exist_ok=True)
            _private_dir(p)

    def _locator(self, obj, wit):
        if not _ref(obj) or not _ref(wit):
            raise ValueError("reference_locator")
        key = commitment("XWSC-LOCATOR", _canon([self.scope_ref,self.space_ref,self.descriptor_ref,obj,wit]))
        return self.locators / (key.split(":")[1] + ".json")

    def publish(self, ref):
        if not isinstance(ref, Reference) or (ref.scope_ref,ref.space_ref,ref.descriptor) != (
            self.scope_ref,self.space_ref,self.descriptor):
            raise ValueError("reference_scope")
        identity = ref.identity()
        chunks = []
        for i in range(0,len(ref.raw),CHUNK):
            part = ref.raw[i:i+CHUNK]
            cid = commitment("XWSC-REFERENCE-CHUNK",part)
            _publish(self.chunks / (cid.split(":")[1]+".bin"),part)
            chunks.append(cid)
        manifest = dict(schema=SCHEMA,scope_ref=self.scope_ref,space_ref=self.space_ref,
                        descriptor_ref=self.descriptor_ref,object_ref=ref.object_ref,
                        witness_ref=ref.witness_ref,reference_id=identity,
                        raw_bytes=len(ref.raw),chunks=chunks)
        _publish(self._locator(ref.object_ref,ref.witness_ref),_canon(manifest))
        return identity

    def resolve(self,obj,wit,expected_bytes):
        if type(expected_bytes) is not int or not 0 < expected_bytes <= MAX_RAW:
            raise ValueError("reference_read_budget")
        try:
            data = _read(self._locator(obj,wit))
        except FileNotFoundError:
            return None
        m = json.loads(data)
        expected = dict(schema=SCHEMA,scope_ref=self.scope_ref,space_ref=self.space_ref,
                        descriptor_ref=self.descriptor_ref,object_ref=obj,witness_ref=wit,
                        raw_bytes=expected_bytes)
        if (type(m) is not dict or set(m)!=set(expected)|{"reference_id","chunks"}
            or _canon(m)!=data or any(m.get(k)!=v for k,v in expected.items())
            or not _ref(m.get("reference_id"))):
            raise ValueError("reference_manifest")
        chunks = m["chunks"]
        if (type(chunks) is not list or len(chunks)!=(expected_bytes+CHUNK-1)//CHUNK
            or not all(_ref(x) for x in chunks)):
            raise ValueError("reference_chunks")
        parts=[]
        for i,cid in enumerate(chunks):
            size=min(CHUNK,expected_bytes-i*CHUNK)
            part=_bounded_read(self.chunks/(cid.split(":")[1]+".bin"),size)
            if commitment("XWSC-REFERENCE-CHUNK",part)!=cid:
                raise ValueError("reference_chunk_commitment")
            parts.append(part)
        ref=Reference(self.scope_ref,self.space_ref,obj,wit,self.descriptor,b"".join(parts))
        if ref.identity()!=m["reference_id"]:
            raise ValueError("reference_identity")
        return ref

    def inventory(self, locators, *, max_bytes=64*1024*1024):
        """Verify explicit local locators; never enumerate or advertise the entire archive."""
        if type(locators) not in (list,tuple) or len(locators)>256:
            raise ValueError("inventory_locator_budget")
        if type(max_bytes) is not int or not 0<=max_bytes<=64*1024*1024:
            raise ValueError("inventory_byte_budget")
        ids=set()
        for obj,wit,n in locators:
            if type(n) is not int or not 0<n<=MAX_RAW:
                raise ValueError("inventory_reference_size")
            if n>max_bytes:
                break
            max_bytes-=n
            try:
                ref=self.resolve(obj,wit,n)
                if ref is not None: ids.add(ref.identity())
            except (OSError,ValueError,KeyError,TypeError):
                continue
        return frozenset(ids)
