import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from qualify_row_trace import audits,STANDARD

class QualificationAudit(unittest.TestCase):
    def test_standard_and_axiom_free(self):
        a=audits("'X.a' depends on axioms: [propext, Quot.sound]\n'X.b' does not depend on any axioms\n")
        self.assertEqual(a,{"X.a":["Quot.sound","propext"],"X.b":[]})
        self.assertTrue(all(set(v)<=STANDARD for v in a.values()))
    def test_nonstandard_rejected(self):
        a=audits("'X.a' depends on axioms: [sorryAx, propext]\n")
        self.assertFalse(all(set(v)<=STANDARD for v in a.values()))

import json,tempfile
from qualify_row_trace import import_shards,select_chunks,digest,CORE,PROVENANCE

class Shards(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.root=Path(self.tmp.name)
        self.lab=self.root/"lab";(self.lab/"lean").mkdir(parents=True);self.generated=self.root/"generated";self.generated.mkdir()
        self.work=self.root/"work";self.work.mkdir()
        self.names=["RowChunk0000.lean","RowChunk0016.lean"]
        self.report={k:k+"-test" for k in PROVENANCE};self.report["prime"]=2
        for name in CORE[:2]:(self.lab/"lean"/name).write_text("--"+name+"\n")
        for name in (CORE[2],*self.names):(self.generated/name).write_text("--"+name+"\n")
        self.manifest={"trace_source_sha256":digest(self.generated/CORE[2]),"chunks":[{"file":n,"sha256":digest(self.generated/n)} for n in self.names]}
        self.dirs=[self.make_shard(j) for j in range(2)]

    def tearDown(self):self.tmp.cleanup()

    def make_shard(self,j):
        d=self.root/f"shard{j}";d.mkdir()
        report={**self.report,"chunk_range":[j,j+1],"modules":{}}
        hashes={}
        for name in (*CORE,self.names[j]):
            src=(self.lab/"lean"/name) if name in CORE[:2] else (self.generated/name)
            f=d/name;f.write_bytes(src.read_bytes())
            o=f.with_suffix(".olean");o.write_bytes(("artifact "+name).encode())
            hashes[name]=digest(o)
            deps=CORE[:CORE.index(name)] if name in CORE else CORE
            report["modules"][name]={"source":name,"sha256":digest(f),"qualified":True,"returncode":0,"olean_sha256":digest(o),"expected_audits":0,"axioms":{},"output":"","dependency_oleans":{x:hashes[x] for x in deps}}
        (d/"receipt.json").write_text(json.dumps(report));return d

    def merge(self,dirs=None):
        return import_shards(self.dirs if dirs is None else dirs,self.report,self.manifest,self.lab,self.generated,self.work)

    def mutate(self,j,fn):
        p=self.dirs[j]/"receipt.json";r=json.loads(p.read_text());fn(r);p.write_text(json.dumps(r))

    def test_ranges(self):
        self.assertEqual(select_chunks(self.names,1,2),self.names[1:])
        with self.assertRaises(ValueError):select_chunks(self.names,1,1)
        with self.assertRaises(ValueError):select_chunks(self.names,1,limit=1)

    def test_disjoint_complete_shards(self):
        records,receipts=self.merge()
        self.assertEqual(set(records),set(CORE)|set(self.names));self.assertEqual(len(receipts),2)
        self.assertTrue((self.work/"RowChunk0016.olean").is_file())

    def test_missing_duplicate(self):
        with self.assertRaisesRegex(ValueError,"missing chunk"):self.merge(self.dirs[:1])
        with self.assertRaisesRegex(ValueError,"duplicate"):self.merge([self.dirs[0],self.dirs[0]])

    def test_wrong_prime(self):
        self.mutate(1,lambda r:r.update(prime=3))
        with self.assertRaisesRegex(ValueError,"provenance"):self.merge()

    def test_artifact_tamper(self):
        (self.dirs[1]/"RowChunk0016.olean").write_text("tampered")
        with self.assertRaisesRegex(ValueError,"artifact"):self.merge()

    def test_dependency_tamper(self):
        self.mutate(1,lambda r:r["modules"][self.names[1]]["dependency_oleans"].update({"RowTraceData.lean":"bad"}))
        with self.assertRaisesRegex(ValueError,"dependency"):self.merge()

    def test_audit_tamper(self):
        self.mutate(1,lambda r:r["modules"][self.names[1]].update(axioms={"x":["sorryAx"]}))
        with self.assertRaisesRegex(ValueError,"audit"):self.merge()
