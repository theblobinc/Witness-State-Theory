# SPDX-License-Identifier: MIT
"""Synthetic cumulative generation regressions; no private corpus access."""
import hashlib,json,tempfile,unittest
from pathlib import Path
from xavi_memory.wg_faiss_v1 import commitment
from xavi_memory.wg_faiss_private_projection_ingest_v1 import ingest
from xavi_memory.wg_faiss_projection_generation_v1 import publish_generation,read_generation
def ref(x):return commitment("FIXTURE",x.encode())
def sample(name,*,reserved=False,chunk=1,component=0):
    v=[0.0]*256;v[component]=1.0
    return dict(event_digest=ref(name),field="conversation",chunk=chunk,chunk_digest=hashlib.sha256((name+str(chunk)).encode()).hexdigest(),reserved=reserved,vector=v)
class Generation(unittest.TestCase):
    def setUp(self):
        self.tmp=tempfile.TemporaryDirectory();self.addCleanup(self.tmp.cleanup)
        self.root=Path(self.tmp.name)
        self.src=self.root/"source";self.dst=self.root/"destination";self.gen=self.root/"generations"
        for p in (self.src,self.dst,self.gen):p.mkdir(mode=0o700)
        self.first=self.page([sample("dev"),sample("heldout",reserved=True)])
        self.a=self.make()
    def page(self,samples):
        h=hashlib.sha256(json.dumps(samples,sort_keys=True,separators=(",",":"),ensure_ascii=False,allow_nan=False).encode()).hexdigest()
        p=self.src/("text-page-"+h+".json")
        p.write_text(json.dumps(dict(schema="private-postgres-text-projection-page/v1",samples_sha256=h,samples=samples,production_authority=False)));p.chmod(0o600)
        return p
    def make(self,previous=None):
        refs=ingest(self.src,self.dst)["batch_refs"]
        return publish_generation(self.dst,self.gen,refs,previous_ref=previous)
    def test_append_replay(self):
        self.assertEqual(self.make(self.a["generation_ref"]),self.a)
        self.page([sample("new"),sample("dev",chunk=2)])
        b=self.make(self.a["generation_ref"])
        self.assertEqual(b["sequence"],2);self.assertEqual(b["new_record_count"],2)
        self.assertEqual(b["counts"],{"development":3,"heldout":1})
        self.assertEqual(b["predecessor_ref"],self.a["generation_ref"])
        self.assertEqual(read_generation(self.gen,b["generation_ref"]),b)
        self.assertFalse(b["training_admission"])
    def test_missing_source_page(self):
        self.first.unlink();self.page([sample("new")])
        with self.assertRaisesRegex(ValueError,"source_page_regression"):self.make(self.a["generation_ref"])
    def test_conflicting_chunk(self):
        self.page([sample("dev",component=1)])
        with self.assertRaisesRegex(ValueError,"source_chunk_conflict"):self.make(self.a["generation_ref"])
    def test_split_conflict(self):
        self.page([sample("dev",reserved=True,chunk=2)])
        with self.assertRaisesRegex(ValueError,"event_split_conflict"):self.make(self.a["generation_ref"])
    def test_tampered_record(self):
        b=self.a["batch_refs"]["development"].split(":")[1]
        m=json.loads((self.dst/"development"/("batch-"+b+".json")).read_text())
        p=self.dst/"development"/(m["record_refs"][0].split(":")[1]+".json")
        raw=json.loads(p.read_text());raw["chunk"]=2;p.write_text(json.dumps(raw))
        with self.assertRaisesRegex(ValueError,"record_integrity"):publish_generation(self.dst,self.gen,self.a["batch_refs"])
if __name__=="__main__":unittest.main()
