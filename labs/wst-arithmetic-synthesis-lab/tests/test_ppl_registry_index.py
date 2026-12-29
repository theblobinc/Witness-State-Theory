# SPDX-License-Identifier: MIT
"""Regression tests for the WCAS corpus-index path defect (Dec 29, 2026).

Both ppl_registry and crosslab_context pointed INDEX at labs/corpus-index
(which does not exist), so every tick burned a retrieval attempt and drove
obligations to 'failed' on a missing-file infrastructure error. The correct
index root is corpus/corpus-index relative to the repository root, as in
motif_refresh.py / structural_v1.py.

Run from anywhere:  python3 tests/test_ppl_registry_index.py
"""
import os
import sqlite3
import sys
import tempfile
import unittest
from pathlib import Path

LAB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, LAB)

import crosslab_context  # noqa: E402
import ppl_registry  # noqa: E402


class TestIndexPath(unittest.TestCase):
    def test_index_resolves_to_existing_corpus_index(self):
        for mod in (ppl_registry, crosslab_context):
            self.assertTrue(
                (Path(mod.INDEX) / "query_index.py").is_file(),
                f"{mod.__name__}.INDEX={mod.INDEX} lacks query_index.py",
            )
            self.assertTrue(
                (Path(mod.STORE) / "chunks_meta.jsonl").is_file(),
                f"{mod.__name__}.STORE={mod.STORE} lacks chunks_meta.jsonl",
            )

    def test_index_available_helper_true_here(self):
        self.assertTrue(ppl_registry.index_available())


class TestDeferWithoutBurn(unittest.TestCase):
    def test_missing_index_defers_without_attempt(self):
        db = sqlite3.connect(":memory:")
        ppl_registry.schema(db)
        db.execute(
            "insert into ppl_obligations(job,ppl_id,record_sha,scope,query,state,updated,priority)"
            " values('j1','001','r','lab','q','ready',0,0)"
        )
        db.commit()
        saved = (ppl_registry.INDEX, ppl_registry.STORE)
        try:
            with tempfile.TemporaryDirectory() as td:
                ppl_registry.INDEX = Path(td) / "nope"
                ppl_registry.STORE = ppl_registry.INDEX / "store"
                msg = ppl_registry.tick(db)
        finally:
            ppl_registry.INDEX, ppl_registry.STORE = saved
        self.assertEqual(msg, "deferred-index-missing")
        state, attempts = db.execute(
            "select state,attempts from ppl_obligations where job='j1'"
        ).fetchone()
        self.assertEqual((state, attempts), ("ready", 0))


class TestInfraFailureRepair(unittest.TestCase):
    def test_seed_repairs_only_index_missing_failures(self):
        db = sqlite3.connect(":memory:")
        ppl_registry.schema(db)
        rows = ppl_registry.parse()
        ppl_registry.seed(db, rows)
        # Simulate the Dec 29 damage plus one genuine failure.
        db.execute(
            "update ppl_obligations set state='failed',attempts=3,"
            "result=? where job=(select job from ppl_obligations limit 1)",
            ('{"error": "[Errno 2] No such file or directory: '
             "'/x/labs/corpus-index/store/chunks_meta.jsonl'\"}",),
        )
        db.execute(
            "update ppl_obligations set state='failed',attempts=3,"
            "result=? where job=(select job from ppl_obligations "
            "where state='ready' limit 1)",
            ('{"error": "index query failed: real error"}',),
        )
        db.commit()
        ppl_registry.seed(db, rows)
        states = dict(db.execute(
            "select state,count(*) from ppl_obligations group by state"
        ).fetchall())
        self.assertEqual(states.get("failed"), 1)
        repaired = db.execute(
            "select count(*) from ppl_obligations where state='ready' and attempts=0"
            " and result like '%chunks_meta.jsonl%'"
        ).fetchone()[0]
        self.assertEqual(repaired, 1)


if __name__ == "__main__":
    unittest.main(verbosity=2)
