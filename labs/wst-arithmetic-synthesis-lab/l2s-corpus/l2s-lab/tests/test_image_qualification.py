import sys
import unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"src"))
from image_qualification import CLIENT, FORMAL_COMMIT, PROFILE, validate_qualification, runtime_args, REPLAY

IMAGE="sha256:"+"a"*64
def record():
    return {"schema":"wst-lts-image-qualification-v1","qualified":True,
            "host":"worker","image_id":IMAGE,"profile":PROFILE,"rootless":True,"process_rc":0,
            "probe":{"ready":True,"sandbox_rc":0,"uid":10001,"client_commit":CLIENT,"lean":"Lean (version 4.33.1)"},
            "fixture":{"id":"example","path":"proofs/example.lean","sha256":"b"*64},
            "replay":{"id":"example","checked_file":"proofs/example.lean","proof_sha256":"b"*64,
                      "accepted":True,"rc":0,"fresh_verdict":True,"client_commit":CLIENT,"formal_conjectures_commit":FORMAL_COMMIT}}

class ImageQualificationTests(unittest.TestCase):
    def test_full_gate(self):
        self.assertTrue(validate_qualification(record(),IMAGE,"worker"))
        self.assertFalse(validate_qualification(record(),IMAGE,"other"))
        self.assertFalse(validate_qualification(record(),"sha256:"+"c"*64,"worker"))
        self.assertFalse(validate_qualification(record(),"latest","worker"))
    def test_probe_failure(self):
        q=record();q["probe"]["sandbox_rc"]=1
        self.assertFalse(validate_qualification(q,IMAGE,"worker"))
    def test_replay_binding(self):
        q=record();q["replay"]["proof_sha256"]="c"*64
        self.assertFalse(validate_qualification(q,IMAGE,"worker"))
        q=record();q["replay"]["fresh_verdict"]=False
        self.assertFalse(validate_qualification(q,IMAGE,"worker"))
    def test_no_privileges_or_upload(self):
        args=runtime_args(IMAGE)
        self.assertIn("--network=none",args)
        self.assertNotIn("--privileged",args)
        compile(REPLAY,"upstream-replay","exec")
