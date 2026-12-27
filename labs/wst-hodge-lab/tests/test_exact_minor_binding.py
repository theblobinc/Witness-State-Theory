import json
from pathlib import Path
import sys,tempfile,unittest
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from export_exact_minor_binding import encode_exact,decode_exact,packed,packed_sha,matrix_sha,emit
class BindingTest(unittest.TestCase):
    def fixture(self):
        a=np.array([[-2,-1,8],[4,-25,21],[0,5,6]],dtype=np.int64)
        b={"full_matrix_shape":[3,3],"full_matrix_sha256":matrix_sha(a),"rank_replay":{"explicit_mod3":{"rank":3,"rows":[2,0,1],"columns":[1,2,0]}}}
        minor=a[np.ix_([2,0,1],[1,2,0])]
        m={"prime":3,"n":3,"initial_sha256":packed_sha([packed(r,3) for r in minor],3),"chunks":[{"start":0,"count":2,"file":"RowChunk0000.lean","sha256":"x"},{"start":2,"count":1,"file":"RowChunk0002.lean","sha256":"y"}]}
        return a,b,m
    def test_signed_roundtrip(self):
        row=[-25,21,0,-1,3,-25,8,11,-24]
        self.assertEqual(decode_exact(encode_exact(row,-25,6),-25,len(row)),row)
    def test_overflow(self):
        with self.assertRaises(ValueError):encode_exact([64],0,6)
    def test_emit(self):
        a,b,m=self.fixture()
        with tempfile.TemporaryDirectory() as d:
            o=Path(d)/"out"; r=emit(a,b,m,3,o)
            self.assertEqual((r["entries"],r["offset"],r["width"]),(9,-25,6))
            self.assertIn("RowChunk0000.rows",(o/"ExactChunk0000.lean").read_text())
            self.assertIn("checked_entries",(o/"ExactMinorAssembly.lean").read_text())
            self.assertEqual(r["exact_minor_sha256"],matrix_sha(a[np.ix_([2,0,1],[1,2,0])]))
    def test_source_mismatch(self):
        a,b,m=self.fixture();a[0,0]+=1
        with tempfile.TemporaryDirectory() as d:
            with self.assertRaisesRegex(ValueError,"published basis"):emit(a,b,m,3,Path(d)/"out")
    def test_packed_mismatch(self):
        a,b,m=self.fixture();m["initial_sha256"]="wrong"
        with tempfile.TemporaryDirectory() as d:
            with self.assertRaisesRegex(ValueError,"published rank trace"):emit(a,b,m,3,Path(d)/"out")
    def test_chunk_gap(self):
        a,b,m=self.fixture();m["chunks"][1]["start"]=1
        with tempfile.TemporaryDirectory() as d:
            with self.assertRaisesRegex(ValueError,"rank chunk coverage"):emit(a,b,m,3,Path(d)/"out")
if __name__=="__main__":unittest.main()
