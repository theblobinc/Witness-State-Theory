# SPDX-License-Identifier: MIT
"""Bounded read-only verification of native v2 checkpoint artifacts.

Caller supplies trusted identities, byte ceilings and a private scratch root.
This is a loader, not a training or promotion grant. Container memory limits
remain necessary: archive expansion bounds are not total process RSS bounds.
"""
import hashlib
import io
import json
import math
import os
import stat
import tempfile
import zipfile
from pathlib import Path
import numpy as np
from .learned_core import LearnedWGRNNCore, CHECKPOINT_SCHEMA, SCHEMA_VERSION
from .wg_sfm_teacher_witness_v1 import _ref


def _read(path, limit):
    fd=os.open(path,os.O_RDONLY|os.O_NOFOLLOW|os.O_NONBLOCK)
    with os.fdopen(fd,"rb") as f:
        before=os.fstat(f.fileno())
        if not stat.S_ISREG(before.st_mode) or not 0<before.st_size<=limit:
            raise ValueError("checkpoint_file_budget")
        raw=f.read(limit+1)
        after=os.fstat(f.fileno())
        if (len(raw)!=before.st_size or len(raw)>limit
                or (before.st_size,before.st_mtime_ns,before.st_ctime_ns)
                !=(after.st_size,after.st_mtime_ns,after.st_ctime_ns)):
            raise ValueError("checkpoint_file_changed")
    return raw


def _sha(raw):
    return "shake256-512:"+hashlib.shake_256(raw).hexdigest(64)


def _unique(pairs):
    result={}
    for key,value in pairs:
        if key in result:
            raise ValueError("checkpoint_duplicate_metadata_key")
        result[key]=value
    return result


def _integer(v,lo,hi):
    if type(v) is not int or not lo<=v<=hi:
        raise ValueError("checkpoint_metadata_integer")
    return v


def _metadata(raw, state_dim, max_dimension, max_members):
    m=json.loads(raw,object_pairs_hook=_unique)
    if type(m) is not dict or m.get("schema_version")!=CHECKPOINT_SCHEMA or m.get("core_schema_version")!=SCHEMA_VERSION:
        raise ValueError("checkpoint_metadata_schema")
    d=_integer(m.get("state_dim"),4,max_dimension)
    if d!=state_dim or d%2 or m.get("runtime_state_embedded") is not False:
        raise ValueError("checkpoint_state_dimension")
    mem=_integer(m.get("memory_dim"),4,max_dimension)
    _integer(m.get("seed"),1,2**63-1)
    _integer(m.get("train_steps"),0,2**53-1)
    for k in ("min_half_life","max_half_life","temporal_gain","associative_gain"):
        v=m.get(k)
        if type(v) not in (int,float) or not math.isfinite(v) or not 0<v<=1e9:
            raise ValueError("checkpoint_metadata_numeric")
    if m["min_half_life"]>m["max_half_life"]:
        raise ValueError("checkpoint_half_life_order")
    h=m.get("horizons")
    if type(h) is not list or not 1<=len(h)<=32:
        raise ValueError("checkpoint_horizons")
    for v in h:
        _integer(v,1,65536)
    if h!=sorted(set(h)):
        raise ValueError("checkpoint_horizons")
    shapes={k:(d,d) for k in ("W_z","U_z","W_x","U_h")}
    shapes.update({k:(d,) for k in ("b_z","b_h","write_scale","write_bias")})
    shapes.update({k:(d//2,) for k in ("decay_logits","phase","phase_scale","phase_bias")})
    shapes.update({k:(mem,d) for k in ("assoc_W_key","assoc_W_query","assoc_W_value")})
    shapes.update(assoc_W_out=(d,mem),assoc_forget_logit=(1,),assoc_rate_logit=(1,))
    shapes.update({f"predictor_h{v}":(d,d) for v in h})
    adapters=m.get("adapters")
    if type(adapters) is not list or len(adapters)>32:
        raise ValueError("checkpoint_adapters")
    keys=[]
    for i,row in enumerate(adapters):
        if type(row) is not dict or set(row)!={"index","key","modality","input_dim","latent_dim"}:
            raise ValueError("checkpoint_adapter_schema")
        if type(row["index"]) is not int or row["index"]!=i or _integer(row["latent_dim"],4,max_dimension)!=d:
            raise ValueError("checkpoint_adapter_dimension")
        for field in ("key","modality"):
            if type(row[field]) is not str or not 1<=len(row[field])<=512:
                raise ValueError("checkpoint_adapter_label")
        keys.append(row["key"])
        n=_integer(row["input_dim"],1,max_dimension)
        shapes[f"adapter_{i}_weight"]=(d,n)
        shapes[f"adapter_{i}_bias"]=(d,)
    if keys!=sorted(set(keys)) or len(shapes)>max_members:
        raise ValueError("checkpoint_array_manifest")
    return m,shapes


def load_verified_checkpoint(base, *, expected_checkpoint_ref, expected_npz_ref,
                             expected_metadata_ref, expected_state_dim, scratch_root,
                             max_dimension, max_archive_bytes, max_metadata_bytes,
                             max_expanded_bytes, max_members, max_runtime_bytes):
    """Return a detached core and a non-authorizing verification receipt."""
    for ref in (expected_checkpoint_ref,expected_npz_ref,expected_metadata_ref):
        _ref(ref)
    for v,hi in ((max_dimension,4096),(max_archive_bytes,268435456),
                 (max_metadata_bytes,1048576),(max_expanded_bytes,268435456),(max_members,128),
                 (max_runtime_bytes,268435456)):
        _integer(v,1,hi)
    _integer(expected_state_dim,4,max_dimension)
    base=Path(base)
    npz=_read(base.with_suffix(base.suffix+".npz"),max_archive_bytes)
    meta=_read(base.with_suffix(base.suffix+".json"),max_metadata_bytes)
    if _sha(npz)!=expected_npz_ref or _sha(meta)!=expected_metadata_ref:
        raise ValueError("checkpoint_file_digest")
    m,shapes=_metadata(meta,expected_state_dim,max_dimension,max_members)
    # Native reset allocates eight state-width vectors and an associative
    # square matrix, none of which is included in the serialized parameters.
    runtime_bytes=8*(8*expected_state_dim+m["memory_dim"]**2)
    if runtime_bytes>max_runtime_bytes:
        raise ValueError("checkpoint_runtime_array_budget")
    parameter_bytes=sum(math.prod(shape)*8 for shape in shapes.values())
    if parameter_bytes>max_expanded_bytes:
        raise ValueError("checkpoint_parameter_budget")
    arrays={}
    with zipfile.ZipFile(io.BytesIO(npz)) as archive:
        infos=archive.infolist()
        names=[i.filename for i in infos]
        if len(names)!=len(shapes) or set(names)!={k+".npy" for k in shapes}:
            raise ValueError("checkpoint_array_manifest")
        if sum(i.file_size for i in infos)>max_expanded_bytes:
            raise ValueError("checkpoint_expansion_budget")
        for entry in infos:
            name=entry.filename[:-4]
            if entry.flag_bits&1 or entry.compress_type not in (zipfile.ZIP_STORED,zipfile.ZIP_DEFLATED):
                raise ValueError("checkpoint_archive_encoding")
            with archive.open(entry) as f:
                version=np.lib.format.read_magic(f)
                if version==(1,0):
                    shape,fortran,dtype=np.lib.format.read_array_header_1_0(f,max_header_size=4096)
                elif version==(2,0):
                    shape,fortran,dtype=np.lib.format.read_array_header_2_0(f,max_header_size=4096)
                else:
                    raise ValueError("checkpoint_npy_version")
                if shape!=shapes[name] or dtype!=np.dtype("<f8") or fortran:
                    raise ValueError("checkpoint_array_shape_or_dtype")
                n=math.prod(shape)*8
                if entry.file_size!=f.tell()+n:
                    raise ValueError("checkpoint_array_size")
                raw=f.read(n+1)
                if len(raw)!=n:
                    raise ValueError("checkpoint_array_size")
                arr=np.frombuffer(raw,dtype="<f8").reshape(shape)
                if not np.isfinite(arr).all():
                    raise ValueError("checkpoint_array_nonfinite")
                arrays[name]=arr
    if LearnedWGRNNCore._checkpoint_digest(meta,arrays)!=expected_checkpoint_ref:
        raise ValueError("checkpoint_semantic_digest")
    del arrays
    with tempfile.TemporaryDirectory(prefix="verified-wgrnn-",dir=scratch_root) as directory:
        private=Path(directory)/"parent"
        private.with_suffix(".npz").write_bytes(npz)
        private.with_suffix(".json").write_bytes(meta)
        core=LearnedWGRNNCore.load_checkpoint(private,expected_digest=expected_checkpoint_ref)
        if core.state_dim!=expected_state_dim or core.train_steps!=m["train_steps"]:
            raise ValueError("checkpoint_native_readback")
        # Detect legacy loader defaults or metadata normalization that would
        # otherwise change the verified parent identity on reconstruction.
        actual_meta=json.dumps(core.checkpoint_metadata(),sort_keys=True,separators=(",",":")).encode("utf-8")
        if LearnedWGRNNCore._checkpoint_digest(actual_meta,core._parameter_arrays())!=expected_checkpoint_ref:
            raise ValueError("checkpoint_native_reconstruction")
    return core,dict(schema="wg-sfm-verified-native-checkpoint/v1",
        checkpoint_ref=expected_checkpoint_ref,npz_ref=expected_npz_ref,metadata_ref=expected_metadata_ref,
        state_dim=core.state_dim,train_steps=core.train_steps,parameter_bytes=parameter_bytes,
        archive_bytes=len(npz),metadata_bytes=len(meta),array_count=len(shapes),
        private_snapshot_verified=True,training_admitted=False,execution_authorized=False,
        production_authority=False,promotion_authority=False)
