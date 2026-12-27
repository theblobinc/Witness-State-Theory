import sys,tempfile,json,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from namespace_minor_certificates import transform, source_map, digest

class NamespaceTest(unittest.TestCase):
    def fixture(self,root):
        r=root/"r";e=root/"e";r.mkdir();e.mkdir()
        contents={"RowTraceData.lean":"namespace RowTraceData\ndef value := 123456\nend RowTraceData\n",
                  "RowChunk0000.lean":"import RowTraceData\nnamespace RowChunk0000\ndef foo := RowTraceData.value\nend RowChunk0000\n",
                  "RowTraceAssembly.lean":"import RowChunk0000\nnamespace RowTraceAssembly\nend RowTraceAssembly\n",
                  "RowTraceDeterminant.lean":"import RowTraceAssembly\nnamespace RowTraceDeterminant\nend RowTraceDeterminant\n",
                  "ExactChunk0000.lean":"import RowChunk0000\nnamespace ExactChunk0000\nend ExactChunk0000\n",
                  "ExactMinorAssembly.lean":"import ExactChunk0000\nimport RowTraceAssembly\nnamespace ExactMinorAssembly\nend ExactMinorAssembly\n"}
        for name,s in contents.items():
            (e/name if name.startswith("Exact") else r/name).write_text(s)
        rank={"prime":2,"n":1,"chunks":[{"file":"RowChunk0000.lean","sha256":digest(r/"RowChunk0000.lean")}],
              "trace_source_sha256":digest(r/"RowTraceData.lean"),"assembly_sha256":digest(r/"RowTraceAssembly.lean"),
              "endpoint_sha256":digest(r/"RowTraceDeterminant.lean"),"initial_sha256":"packed"}
        exact={"prime":2,"n":1,"chunks":[{"file":"ExactChunk0000.lean","sha256":digest(e/"ExactChunk0000.lean")}],
               "assembly_sha256":digest(e/"ExactMinorAssembly.lean"),"packed_minor_sha256":"packed","exact_minor_sha256":"exact"}
        (r/"manifest.json").write_text(json.dumps(rank));(e/"manifest.json").write_text(json.dumps(exact))
        return r,e,{"2":rank},{"2":exact}
    def test_tokens_only(self):
        self.assertEqual(transform("RowTraceData.trace RowTraceDataExtra 1752",{"RowTraceData":"SexticP2RowTraceData"}),
                         "SexticP2RowTraceData.trace RowTraceDataExtra 1752")
    def test_transform_and_roundtrip(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);r,e,rm,em=self.fixture(root);out=root/"out"
            m=source_map(r,e,rm,em,2,out)
            self.assertEqual(len(m["modules"]),6)
            self.assertIn("123456",(out/"SexticP2RowTraceData.lean").read_text())
            self.assertIn("import SexticP2RowTraceAssembly",(out/"SexticP2ExactMinorAssembly.lean").read_text())
            self.assertEqual(m["literal_packed_sha256"],"packed")
    def test_reject_changed_source(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);r,e,rm,em=self.fixture(root)
            (r/"RowChunk0000.lean").write_text("changed")
            with self.assertRaisesRegex(ValueError,"source hash"):
                source_map(r,e,rm,em,2,root/"out")
    def test_reject_unpublished_manifest(self):
        with tempfile.TemporaryDirectory() as d:
            root=Path(d);r,e,rm,em=self.fixture(root)
            rm["2"]["n"]=2
            with self.assertRaisesRegex(ValueError,"unpublished"):
                source_map(r,e,rm,em,2,root/"out")
if __name__=="__main__":unittest.main()
