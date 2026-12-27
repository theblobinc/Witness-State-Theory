import json
import sys
from pathlib import Path
import tempfile
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from export_row_kernel_endpoint import emit, digest

class EndpointTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.generated = self.root / "generated"
        self.generated.mkdir()
        self.published = self.root / "published.json"
        self.output = self.root / "RowTraceNaturalKernel.lean"
        for name in ("RowTraceData.lean", "RowTraceAssembly.lean", "RowChunk0000.lean", "RowChunk0001.lean"):
            (self.generated / name).write_text(name)
        self.manifest = dict(prime=2, n=2,
            trace_source_sha256=digest(self.generated / "RowTraceData.lean"),
            assembly_sha256=digest(self.generated / "RowTraceAssembly.lean"),
            chunks=[dict(file=f"RowChunk{i:04}.lean", start=i, count=1,
                     sha256=digest(self.generated / f"RowChunk{i:04}.lean")) for i in range(2)])
        self.save()
    def save(self):
        (self.generated / "manifest.json").write_text(json.dumps(self.manifest))
        self.published.write_text(json.dumps({"2": self.manifest}))
    def test_generation(self):
        result = emit(self.generated, self.published, 2, self.output)
        self.assertEqual(result["checked_source_files"], 4)
        self.assertEqual(result["endpoint_sha256"], digest(self.output))
        self.assertIn("checked_list_zero_kernel", self.output.read_text())
        self.assertIn("Fin 2", self.output.read_text())
    def test_tampered_source(self):
        (self.generated / "RowChunk0001.lean").write_text("modified")
        with self.assertRaisesRegex(ValueError, "source mismatch"):
            emit(self.generated, self.published, 2, self.output)
    def test_incomplete_coverage(self):
        self.manifest["chunks"].pop()
        self.save()
        with self.assertRaisesRegex(ValueError, "incomplete chunk coverage"):
            emit(self.generated, self.published, 2, self.output)
    def test_manifest_mismatch(self):
        self.manifest["n"] = 3
        (self.generated / "manifest.json").write_text(json.dumps(self.manifest))
        with self.assertRaisesRegex(ValueError, "published manifest mismatch"):
            emit(self.generated, self.published, 2, self.output)
    def test_reject_overwriting_sources(self):
        with self.assertRaisesRegex(ValueError, "endpoint filename"):
            emit(self.generated, self.published, 2, self.generated / "RowTraceData.lean")

if __name__ == "__main__":
    unittest.main()
