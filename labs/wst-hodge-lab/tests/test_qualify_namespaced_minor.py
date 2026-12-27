import json
from pathlib import Path
import sys,tempfile,unittest
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from qualify_namespaced_minor import CORE,import_shards,validate,digest

class NamespacedRunner(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.addCleanup(self.tmp.cleanup)
        self.root=Path(self.tmp.name);self.lab=self.root/"lab";self.gen=self.root/"gen";self.shard=self.root/"shard";self.work=self.root/"work"
        for p in [self.lab/"lean",self.lab/"witnesses",self.gen,self.shard,self.work]:p.mkdir(parents=True)
        self.rank={"prime":2,"n":1,"initial_sha256":"packed","chunks":[]}
        self.exact={"prime":2,"n":1,"packed_minor_sha256":"packed","exact_minor_sha256":"exact","chunks":[]}
        self.map={"prime":2,"n":1,"literal_packed_sha256":"packed","literal_exact_sha256":"exact","modules":[]}
        for old in ["RowTraceData.lean","RowChunk0000.lean","RowTraceAssembly.lean","RowTraceDeterminant.lean","ExactChunk0000.lean","ExactMinorAssembly.lean"]:
            new="SexticP2"+old;f=self.gen/new;f.write_text("def toy := 0\n")
            sha=digest(f);old_sha="original-"+old
            self.map["modules"].append({"original":old,"renamed":new,"original_sha256":old_sha,"renamed_sha256":sha})
            if old=="RowChunk0000.lean":self.rank["chunks"]=[{"file":old,"sha256":old_sha,"count":1,"start":0}]
            elif old=="ExactChunk0000.lean":self.exact["chunks"]=[{"file":old,"sha256":old_sha,"rank_chunk_sha256":"original-RowChunk0000.lean","count":1,"start":0}]
            elif old=="ExactMinorAssembly.lean":self.exact["assembly_sha256"]=old_sha
            elif old=="RowTraceData.lean":self.rank["trace_source_sha256"]=old_sha
            elif old=="RowTraceAssembly.lean":self.rank["assembly_sha256"]=old_sha
            else:self.rank["endpoint_sha256"]=old_sha
        for name,obj in [("packed-row-trace-manifest.json",{"2":self.rank}),("exact-minor-binding-manifest.json",{"2":self.exact}),("prime2-namespace-map.json",self.map)]:
            (self.lab/"witnesses"/name).write_text(json.dumps(obj))
        (self.gen/"namespace-map.json").write_text(json.dumps(self.map))
        core={}
        for name in CORE[:-1]:
            f=self.lab/"lean"/name;f.write_text("def toy := 0\n")
            core[name]={"qualified":True,"returncode":0,"source_sha256":digest(f)}
        (self.lab/"witnesses/lean-packed-list-qualification.json").write_text(json.dumps({"modules":core}))
        self.mapping,self.pairs=validate(self.lab,self.gen)
        self.report={"schema":"wst-hodge-namespaced-minor-qualification/v1","prime":2,"map_sha256":"map",
                     "runner_sha256":"runner","lean_version":"test","lean_executable_sha256":"test-sha"}
        hashes={};self.mods={}
        for name in CORE:
            self.make_artifact(name,hashes)
            hashes[name]=self.mods[name]["olean_sha256"]
        a,b=self.pairs[0]["rank"],self.pairs[0]["exact"]
        self.make_artifact(a,hashes)
        self.make_artifact(b,{**hashes,a:self.mods[a]["olean_sha256"]})
        self.receipt={**self.report,"modules":self.mods}
        self.save()
    def make_artifact(self,name,deps):
        f=self.shard/name; original=(self.lab/"lean"/name) if name in CORE[:-1] else (self.gen/name)
        f.write_bytes(original.read_bytes())
        f.with_suffix(".olean").write_bytes(("fixture "+name).encode())
        self.mods[name]={"source":name,"sha256":digest(f),"olean_sha256":digest(f.with_suffix(".olean")),
                         "qualified":True,"returncode":0,"dependency_oleans":dict(deps),
                         "expected_audits":0,"axioms":{},"output":""}
    def save(self):(self.shard/"receipt.json").write_text(json.dumps(self.receipt))
    def load(self,dirs=None):return import_shards(self.report,self.pairs,self.mapping,dirs or [self.shard],self.work)
    def test_valid_pair(self):
        records,_=self.load();self.assertEqual(set(records),set(CORE)|{self.pairs[0]["rank"],self.pairs[0]["exact"]})
    def test_missing_exact(self):
        self.mods[self.pairs[0]["exact"]]["qualified"]=False;self.save()
        with self.assertRaisesRegex(ValueError,"missing qualified"):self.load()
    def test_wrong_rank_artifact(self):
        self.mods[self.pairs[0]["exact"]]["dependency_oleans"][self.pairs[0]["rank"]]="wrong";self.save()
        with self.assertRaisesRegex(ValueError,"dependency artifact"):self.load()
    def test_tamper_olean(self):
        (self.shard/self.pairs[0]["rank"]).with_suffix(".olean").write_bytes(b"wrong")
        with self.assertRaisesRegex(ValueError,"changed artifact"):self.load()
    def test_wrong_namespace_map(self):
        self.receipt["map_sha256"]="wrong";self.save()
        with self.assertRaisesRegex(ValueError,"provenance mismatch"):self.load()
    def test_duplicate_pair(self):
        with self.assertRaisesRegex(ValueError,"duplicate paired"):self.load([self.shard,self.shard])
    def test_generated_source_tamper(self):
        (self.gen/self.pairs[0]["rank"]).write_text("tampered")
        with self.assertRaisesRegex(ValueError,"source hash mismatch"):validate(self.lab,self.gen)
if __name__=="__main__":unittest.main()
