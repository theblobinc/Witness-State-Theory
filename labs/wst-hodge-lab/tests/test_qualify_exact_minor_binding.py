import json
from pathlib import Path
import sys
import tempfile
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/"src"))
from qualify_exact_minor_binding import artifact, import_rank, import_exact, digest, CORE, EXACT_CORE

class ExactRankImports(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.lab = self.root/"lab"
        (self.lab/"lean").mkdir(parents=True)
        self.shard = self.root/"rank"
        self.shard.mkdir()
        self.work = self.root/"work"
        self.work.mkdir()
        self.modules = {}
        self.hashes = {}
        for i, name in enumerate(CORE):
            self.add_module(name, dict(self.hashes), body="def toy := 0\n")
            if i < 2:
                (self.lab/"lean"/name).write_bytes((self.shard/name).read_bytes())
            self.hashes[name] = self.modules[name]["olean_sha256"]
        self.name = "RowChunk0000.lean"
        self.add_module(self.name, self.hashes, body="theorem checked : True := trivial\n#print axioms checked\n",
                        axioms={"checked": []}, output="'checked' does not depend on any axioms\n")
        self.rank = {"trace_source_sha256": self.modules[CORE[2]]["sha256"]}
        self.selected = [{"file": self.name, "sha256": self.modules[self.name]["sha256"]}]
        self.receipt = {"schema":"wst-hodge-row-qualification/v1","prime":2,"lean_version":"test",
                        "lean_executable_sha256":"test-sha","modules":self.modules,
                        "qualified_shard":False}
        self.write_receipt()

    def add_module(self,name,deps,body,axioms=None,output=""):
        f=self.shard/name
        f.write_text(body)
        f.with_suffix(".olean").write_bytes(("fake fixture "+name).encode())
        a=axioms or {}
        self.modules[name]={"source":name,"sha256":digest(f),"olean_sha256":digest(f.with_suffix(".olean")),
                            "returncode":0,"qualified":True,"dependency_oleans":dict(deps),
                            "expected_audits":len(a),"axioms":a,"output":output}

    def write_receipt(self):
        (self.shard/"receipt.json").write_text(json.dumps(self.receipt))

    def load(self,dirs=None):
        return import_rank(self.lab,self.rank,2,self.selected,dirs or [self.shard],self.work,"test-sha","test")

    def test_completed_record_in_partial_shard(self):
        core,rows,origins=self.load()
        self.assertEqual(core,self.hashes)
        self.assertEqual(set(rows),{self.name})
        self.assertEqual(origins[0]["receipt_sha256"],digest(self.shard/"receipt.json"))
        self.assertEqual(digest((self.work/self.name).with_suffix(".olean")),self.modules[self.name]["olean_sha256"])

    def test_missing_qualified_chunk(self):
        self.modules[self.name]["qualified"]=False
        self.write_receipt()
        with self.assertRaisesRegex(ValueError,"missing qualified"):
            self.load()

    def test_reject_artifact_tampering(self):
        (self.shard/self.name).with_suffix(".olean").write_bytes(b"tampered")
        with self.assertRaisesRegex(ValueError,"changed artifact"):
            self.load()

    def test_reject_source_tampering(self):
        (self.shard/self.name).write_text("wrong")
        with self.assertRaisesRegex(ValueError,"changed artifact"):
            self.load()

    def test_reject_nonstandard_axiom(self):
        self.modules[self.name]["axioms"]={"checked":["sorryAx"]}
        self.modules[self.name]["output"]="'checked' depends on axioms: [sorryAx]\n"
        self.write_receipt()
        with self.assertRaisesRegex(ValueError,"axiom audit"):
            self.load()

    def test_reject_wrong_dependencies(self):
        self.modules[self.name]["dependency_oleans"]={}
        self.write_receipt()
        with self.assertRaisesRegex(ValueError,"dependency artifact"):
            self.load()

    def test_reject_wrong_toolchain(self):
        self.receipt["lean_version"]="other"
        self.write_receipt()
        with self.assertRaisesRegex(ValueError,"toolchain"):
            self.load()

    def test_reject_overlap(self):
        with self.assertRaisesRegex(ValueError,"duplicate rank"):
            self.load([self.shard,self.shard])

    def exact_fixture(self):
        core, rows, _ = self.load()
        # Separate receipt representing exact compilation. Fixture bytes are
        # not Lean artifacts; these tests exercise integrity checks only.
        directory=self.root/"exact"
        directory.mkdir()
        old=self.shard
        self.shard=directory
        self.modules={}
        hashes=dict(core)
        for name in EXACT_CORE:
            self.add_module(name,hashes,"def toy := 0\n")
            (self.lab/"lean"/name).write_bytes((directory/name).read_bytes())
            hashes[name]=self.modules[name]["olean_sha256"]
        name="ExactChunk0000.lean"
        self.add_module(name,{**hashes,self.name:rows[self.name]["olean_sha256"]},
                        "theorem checked : True := trivial\n#print axioms checked\n",
                        {"checked":[]},"'checked' does not depend on any axioms\n")
        self.shard=old
        report={"schema":"wst-hodge-exact-minor-qualification/v1","prime":2,
                "lean_version":"test","lean_executable_sha256":"test-sha",
                "rank_manifest_sha256":"rank","exact_manifest_sha256":"exact",
                "published_exact_manifest_sha256":"published","runner_sha256":"runner",
                "rank_core_oleans":core}
        receipt={**report,"rank_chunk_oleans":{self.name:rows[self.name]["olean_sha256"]},
                 "modules":self.modules}
        chunks=[{"file":name,"sha256":self.modules[name]["sha256"]}]
        (directory/"receipt.json").write_text(json.dumps(receipt))
        return chunks,rows,report,directory,receipt

    def test_import_exact_shard(self):
        chunks,rows,report,directory,receipt=self.exact_fixture()
        result,origins=import_exact(self.lab,{},chunks,rows,report,[directory],self.work)
        self.assertEqual(set(result),set(EXACT_CORE)|{chunks[0]["file"]})
        self.assertEqual(origins[0]["receipt_sha256"],digest(directory/"receipt.json"))

    def test_import_exact_rejects_wrong_rank_artifact(self):
        chunks,rows,report,directory,receipt=self.exact_fixture()
        receipt["rank_chunk_oleans"][self.name]="wrong"
        (directory/"receipt.json").write_text(json.dumps(receipt))
        with self.assertRaisesRegex(ValueError,"wrong rank artifact"):
            import_exact(self.lab,{},chunks,rows,report,[directory],self.work)

if __name__ == "__main__":
    unittest.main()
