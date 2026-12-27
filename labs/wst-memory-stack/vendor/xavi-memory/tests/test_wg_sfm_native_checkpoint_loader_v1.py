"""Native checkpoint loader regression with real native checkpoint pairs."""
import hashlib
import io
import json
import zipfile
import numpy as np
import pytest
from xavi_memory.learned_core import LearnedWGRNNCore
from xavi_memory.wg_sfm_native_checkpoint_loader_v1 import load_verified_checkpoint


def digest(raw):
    return "shake256-512:"+hashlib.shake_256(raw).hexdigest(64)


@pytest.fixture
def parent(tmp_path):
    core=LearnedWGRNNCore(6,memory_dim=4,horizons=(1,2))
    base=tmp_path/"parent"
    receipt=core.save_checkpoint(base)
    args=dict(expected_checkpoint_ref=receipt["checkpoint_digest"],
              expected_npz_ref=digest(base.with_suffix(".npz").read_bytes()),
              expected_metadata_ref=digest(base.with_suffix(".json").read_bytes()),
              expected_state_dim=6,scratch_root=tmp_path,max_dimension=32,
              max_archive_bytes=1048576,max_metadata_bytes=65536,
              max_expanded_bytes=1048576,max_members=64,max_runtime_bytes=1048576)
    return core,base,args


def test_native_checkpoint_verified_detached_parent(parent):
    original,base,args=parent
    before=(base.with_suffix(".npz").read_bytes(),base.with_suffix(".json").read_bytes())
    core,receipt=load_verified_checkpoint(base,**args)
    assert core is not original
    assert core.parameter_digest()==original.parameter_digest()
    assert receipt["private_snapshot_verified"] is True
    for flag in ("training_admitted","execution_authorized","production_authority","promotion_authority"):
        assert receipt[flag] is False
    core.W_z[0,0]+=1
    assert core.parameter_digest()!=original.parameter_digest()
    assert before==(base.with_suffix(".npz").read_bytes(),base.with_suffix(".json").read_bytes())


@pytest.mark.parametrize("field",["expected_npz_ref","expected_metadata_ref","expected_checkpoint_ref"])
def test_native_checkpoint_rejects_wrong_digest(parent,field):
    _,base,args=parent
    args[field]=digest(b"wrong")
    with pytest.raises(ValueError,match="checkpoint_(file|semantic)_digest"):
        load_verified_checkpoint(base,**args)


@pytest.mark.parametrize("field",["max_archive_bytes","max_metadata_bytes","max_expanded_bytes","max_members"])
def test_native_checkpoint_rejects_resource_excess(parent,field):
    _,base,args=parent
    args[field]=1
    with pytest.raises(ValueError,match="checkpoint_"):
        load_verified_checkpoint(base,**args)


def test_native_checkpoint_rejects_wrong_state_dimension(parent):
    _,base,args=parent
    args["expected_state_dim"]=8
    with pytest.raises(ValueError,match="state_dimension"):
        load_verified_checkpoint(base,**args)


def rewrite_archive(base,args,mutate):
    path=base.with_suffix(".npz")
    with zipfile.ZipFile(path) as z:
        members=[(i.filename,z.read(i)) for i in z.infolist()]
    members=mutate(members)
    with zipfile.ZipFile(path,"w",compression=zipfile.ZIP_DEFLATED) as z:
        for name,raw in members:
            z.writestr(name,raw)
    args["expected_npz_ref"]=digest(path.read_bytes())


def array_bytes(a):
    out=io.BytesIO()
    np.save(out,a,allow_pickle=False)
    return out.getvalue()


@pytest.mark.parametrize("mode",["extra","missing","duplicate","wrong_shape","wrong_dtype","nonfinite","trailing"])
def test_native_checkpoint_archive_manifest_and_array_checks(parent,mode):
    _,base,args=parent
    def mutate(members):
        if mode=="extra":
            return members+[("unexpected.npy",array_bytes(np.zeros(1)))]
        if mode=="missing":
            return members[1:]
        if mode=="duplicate":
            return members+[members[0]]
        out=[]
        for name,raw in members:
            if name=="W_z.npy":
                if mode=="wrong_shape": raw=array_bytes(np.zeros((7,6)))
                elif mode=="wrong_dtype": raw=array_bytes(np.zeros((6,6),dtype=np.float32))
                elif mode=="nonfinite": raw=array_bytes(np.full((6,6),np.nan))
                elif mode=="trailing": raw+=b"extra"
            out.append((name,raw))
        return out
    rewrite_archive(base,args,mutate)
    with pytest.raises(ValueError,match="checkpoint_"):
        load_verified_checkpoint(base,**args)


def test_native_checkpoint_rejects_symlink(parent):
    _,base,args=parent
    p=base.with_suffix(".npz")
    moved=p.with_name("real.npz")
    p.rename(moved)
    p.symlink_to(moved)
    with pytest.raises(OSError):
        load_verified_checkpoint(base,**args)


def test_native_checkpoint_rejects_duplicate_metadata(parent):
    _,base,args=parent
    p=base.with_suffix(".json")
    raw=b'{"state_dim":6,'+p.read_bytes()[1:]
    p.write_bytes(raw)
    args["expected_metadata_ref"]=digest(raw)
    with pytest.raises(ValueError,match="duplicate_metadata_key"):
        load_verified_checkpoint(base,**args)


def test_native_checkpoint_rejects_oversized_npy_header_before_allocation(parent):
    _,base,args=parent
    # Write a syntactically valid NPY header without allocating its declared array.
    out=io.BytesIO()
    np.lib.format.write_array_header_1_0(out,dict(descr="<f8",fortran_order=False,
                                                  shape=(999999999,6)))
    header=out.getvalue()
    with io.BytesIO(header) as stream:
        assert np.lib.format.read_magic(stream)==(1,0)
        assert np.lib.format.read_array_header_1_0(stream)[0]==(999999999,6)
    rewrite_archive(base,args,lambda members:[
        (name,header if name=="W_z.npy" else raw) for name,raw in members])
    with pytest.raises(ValueError,match="checkpoint_array_shape_or_dtype"):
        load_verified_checkpoint(base,**args)


def test_native_checkpoint_runtime_array_budget(parent):
    _,base,args=parent
    # 8 state vectors of width 6 and one 4 by 4 associative matrix.
    args["max_runtime_bytes"]=8*(8*6+4*4)
    core,_=load_verified_checkpoint(base,**args)
    assert core.associative.matrix.shape==(4,4)
    args["max_runtime_bytes"]-=1
    with pytest.raises(ValueError,match="checkpoint_runtime_array_budget"):
        load_verified_checkpoint(base,**args)


def test_native_checkpoint_expansion_overhead_budget(parent):
    _,base,args=parent
    _,receipt=load_verified_checkpoint(base,**args)
    args["max_expanded_bytes"]=receipt["parameter_bytes"]
    with pytest.raises(ValueError,match="checkpoint_expansion_budget"):
        load_verified_checkpoint(base,**args)


def test_native_checkpoint_roundtrip_distinct_adapter_profiles(parent):
    original,base,args=parent
    original.adapter("arp-profile:encoder-a",4,persist=True)
    original.adapter("arp-profile:encoder-b",4,persist=True)
    original.adapter("arp-profile:encoder-c",9,persist=True)
    written=original.save_checkpoint(base)
    args.update(expected_checkpoint_ref=written["checkpoint_digest"],
                expected_npz_ref=digest(base.with_suffix(".npz").read_bytes()),
                expected_metadata_ref=digest(base.with_suffix(".json").read_bytes()))
    loaded,receipt=load_verified_checkpoint(base,**args)
    assert loaded.parameter_digest()==original.parameter_digest()
    assert set(loaded.adapters)==set(original.adapters)
    assert len(loaded.adapters)==3
    for key,adapter in original.adapters.items():
        np.testing.assert_array_equal(loaded.adapters[key].weight,adapter.weight)
        np.testing.assert_array_equal(loaded.adapters[key].bias,adapter.bias)
    assert receipt["private_snapshot_verified"] is True
