import sys
from pathlib import Path
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from container_workflow import command, valid_receipt, CLIENT, FORMAL_COMMIT

class ContainerWorkflowTest(unittest.TestCase):
    def test_immutable_input(self):
        c = command("sha256:"+"a"*64, "/tmp/staged.lean", "foo.bar", "b"*64)
        self.assertIn("--network=none", c)
        self.assertIn("--cap-drop=ALL", c)
        self.assertIn("type=bind,src=/tmp/staged.lean,target=/input/candidate.lean,ro", c)
        self.assertNotIn("--privileged", c)
        with self.assertRaises(ValueError):
            command("checker:latest", "/tmp/staged.lean", "foo.bar", "b"*64)
    def test_receipt_gate(self):
        r = dict(accepted=True, rc=0, fresh_verdict=True, id="foo.bar",
                 proof_sha256="b"*64, client_commit=CLIENT,
                 formal_conjectures_commit=FORMAL_COMMIT, checked_file="proofs/foo.bar.lean")
        self.assertTrue(valid_receipt(r,"foo.bar","b"*64,0))
        self.assertFalse(valid_receipt(r,"foo.bar","b"*64,1))
        self.assertFalse(valid_receipt(r,"foo.bar","c"*64,0))
        r["fresh_verdict"]=False
        self.assertFalse(valid_receipt(r,"foo.bar","b"*64,0))
