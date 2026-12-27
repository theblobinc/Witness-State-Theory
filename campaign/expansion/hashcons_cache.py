#!/usr/bin/env python3
"""Hash-consed certified-result cache — WST Expansion Programme, Tier 2
(architecture #3).

Certified-result lookup keyed by canonical AST hash. Design decisions
(recorded in the programme file, Dec 25, 2026):

- Per-node SQLite caches with merge. NO shared LMDB on NFS (locking
  hazard the paste missed). Local DBs run in WAL mode.
- Hash-consing: every term is interned — structurally equal subterms
  share one node id, so the cache key is the canonical hash of the
  interned DAG, not of a surface string. Two labs writing the same
  result under different surface spellings hit the same entry.
- A cached result is a CERTIFIED record: (term_hash, value, verifier,
  provenance). Lookup returns the record only if the stored value's
  hash re-verifies; a tampered or stale entry is a FAULT, not a hit.
- Merge never silently overwrites: same hash + same value/verifier =
  dedupe; same hash + different value or verifier = CONFLICT row,
  both records preserved, human/lab adjudication owed. Nothing is
  collapsed and discarded.

MIT, completely free (Hugh's standing rule for Us's work).
"""
import hashlib
import json
import sqlite3
import sys
import time

SCHEMA_VERSION = 1


def canon(term):
    """Canonical serialization of a term tree (dict/list/scalar).
    Sorted keys, typed scalar tags, no whitespace variance."""
    if isinstance(term, dict):
        items = sorted(term.items(), key=lambda kv: str(kv[0]))
        return "{" + ",".join(json.dumps(str(k)) + ":" + canon(v) for k, v in items) + "}"
    if isinstance(term, (list, tuple)):
        return "[" + ",".join(canon(x) for x in term) + "]"
    if isinstance(term, bool):
        return "b:" + ("1" if term else "0")
    if isinstance(term, int):
        return "i:" + str(term)
    if isinstance(term, float):
        return "f:" + repr(term)
    if isinstance(term, str):
        return "s:" + json.dumps(term)
    if term is None:
        return "n:null"
    raise TypeError(f"uncanonicalizable term component: {type(term)}")


def term_hash(term):
    return hashlib.sha256(canon(term).encode()).hexdigest()


class Interner:
    """Hash-consing interner: structurally equal subterms share an id."""

    def __init__(self):
        self.table = {}   # canonical string -> node id
        self.nodes = {}   # node id -> (head, [child ids]) or ('atom', canon)

    def intern(self, term):
        c = canon(term)
        if c in self.table:
            return self.table[c]
        if isinstance(term, dict):
            head, kids = "{}", [self.intern(v) for _, v in sorted(term.items(), key=lambda kv: str(kv[0]))]
            keys = [str(k) for k, _ in sorted(term.items(), key=lambda kv: str(kv[0]))]
            node = ("dict", tuple(keys), tuple(kids))
        elif isinstance(term, (list, tuple)):
            node = ("list", (), tuple(self.intern(x) for x in term))
        else:
            node = ("atom", c, ())
        nid = len(self.nodes)
        self.nodes[nid] = node
        self.table[c] = nid
        return nid

    def node_count(self):
        return len(self.nodes)


class Cache:
    def __init__(self, path):
        self.path = path
        self.db = sqlite3.connect(path)
        self.db.execute("PRAGMA journal_mode=WAL")
        self.db.executescript(
            """
            CREATE TABLE IF NOT EXISTS meta(k TEXT PRIMARY KEY, v TEXT);
            CREATE TABLE IF NOT EXISTS results(
                term_hash TEXT PRIMARY KEY,
                term_canon TEXT NOT NULL,
                value_json TEXT NOT NULL,
                value_hash TEXT NOT NULL,
                verifier TEXT NOT NULL,
                provenance TEXT NOT NULL,
                stamped_ms INTEGER NOT NULL
            );
            CREATE TABLE IF NOT EXISTS conflicts(
                term_hash TEXT NOT NULL,
                kept TEXT NOT NULL,
                rejected TEXT NOT NULL,
                stamped_ms INTEGER NOT NULL
            );
            """
        )
        self.db.execute(
            "INSERT OR REPLACE INTO meta VALUES('schema_version', ?)", (str(SCHEMA_VERSION),)
        )
        self.db.commit()

    def put(self, term, value, verifier, provenance):
        th = term_hash(term)
        vj = json.dumps(value, sort_keys=True)
        vh = hashlib.sha256(vj.encode()).hexdigest()
        row = self.db.execute(
            "SELECT value_json, verifier FROM results WHERE term_hash=?", (th,)
        ).fetchone()
        now = int(time.time() * 1000)
        if row is not None:
            if row[0] == vj and row[1] == verifier:
                return ("DEDUP", th)
            self.db.execute(
                "INSERT INTO conflicts VALUES(?,?,?,?)",
                (th, json.dumps({"value": json.loads(row[0]), "verifier": row[1]}),
                 json.dumps({"value": value, "verifier": verifier}), now),
            )
            self.db.commit()
            return ("CONFLICT", th)
        self.db.execute(
            "INSERT INTO results VALUES(?,?,?,?,?,?,?)",
            (th, canon(term), vj, vh, verifier, provenance, now),
        )
        self.db.commit()
        return ("STORED", th)

    def get(self, term):
        th = term_hash(term)
        row = self.db.execute(
            "SELECT value_json, value_hash, verifier, provenance FROM results WHERE term_hash=?",
            (th,),
        ).fetchone()
        if row is None:
            return ("MISS", th)
        if hashlib.sha256(row[0].encode()).hexdigest() != row[1]:
            return ("FAULT_TAMPERED", th)
        return ("HIT", {"term_hash": th, "value": json.loads(row[0]),
                        "verifier": row[2], "provenance": row[3]})

    def merge(self, other_path):
        """Merge another node's cache DB into this one. Returns counts."""
        src = sqlite3.connect(f"file:{other_path}?mode=ro", uri=True)
        counts = {"stored": 0, "dedup": 0, "conflict": 0}
        for th, tc, vj, vh, ver, prov, _ts in src.execute(
            "SELECT term_hash, term_canon, value_json, value_hash, verifier, provenance, stamped_ms FROM results"
        ):
            if hashlib.sha256(vj.encode()).hexdigest() != vh:
                counts["conflict"] += 1
                self.db.execute(
                    "INSERT INTO conflicts VALUES(?,?,?,?)",
                    (th, "{}", json.dumps({"value_json": vj, "note": "source value_hash mismatch"}),
                     int(time.time() * 1000)),
                )
                continue
            term = _decanon_check(tc, th)
            status, _ = self.put(term, json.loads(vj), ver, prov)
            counts[status.lower() if status != "STORED" else "stored"] += 1
        self.db.commit()
        src.close()
        return counts

    def conflicts(self):
        return self.db.execute("SELECT COUNT(*) FROM conflicts").fetchone()[0]

    def size(self):
        return self.db.execute("SELECT COUNT(*) FROM results").fetchone()[0]

    def close(self):
        self.db.close()


def _decanon_check(canon_str, expected_hash):
    """Merge path integrity: the stored canonical string must hash to
    the key it was filed under. The term itself is re-supplied by the
    caller on put(); here we only verify the filing integrity."""
    if hashlib.sha256(canon_str.encode()).hexdigest() != expected_hash:
        raise ValueError("canonical string does not hash to its key")
    return _parse_canon(canon_str)


def _parse_canon(s):
    """Minimal inverse of canon() for the merge path (dict/list/atom)."""
    pos = 0

    def parse():
        nonlocal pos
        if s[pos] == "{":
            pos += 1
            out = {}
            if s[pos] == "}":
                pos += 1
                return out
            while True:
                end = s.index(":", pos)
                # key is a JSON string; find its closing quote properly
                kend = pos
                depth_str = True
                i = pos + 1
                while depth_str:
                    if s[i] == "\\":
                        i += 2
                        continue
                    if s[i] == '"':
                        depth_str = False
                    i += 1
                key = json.loads(s[pos:i])
                assert s[i] == ":"
                pos = i + 1
                out[key] = parse()
                if s[pos] == ",":
                    pos += 1
                    continue
                assert s[pos] == "}"
                pos += 1
                return out
        if s[pos] == "[":
            pos += 1
            out = []
            if s[pos] == "]":
                pos += 1
                return out
            while True:
                out.append(parse())
                if s[pos] == ",":
                    pos += 1
                    continue
                assert s[pos] == "]"
                pos += 1
                return out
        # typed atom: tag ':' payload, payload ends at , ] } or EOS
        colon = s.index(":", pos)
        tag = s[pos:colon]
        j = colon + 1
        if tag == "s":
            i = j + 1
            while True:
                if s[i] == "\\":
                    i += 2
                    continue
                if s[i] == '"':
                    break
                i += 1
            raw = s[j:i + 1]
            pos = i + 1
            return json.loads(raw)
        k = j
        while k < len(s) and s[k] not in ",]}":
            k += 1
        raw = s[j:k]
        pos = k
        if tag == "i":
            return int(raw)
        if tag == "f":
            return float(raw)
        if tag == "b":
            return raw == "1"
        if tag == "n":
            return None
        raise ValueError(f"bad atom tag {tag}")

    out = parse()
    assert pos == len(s), "trailing canon data"
    return out


def selftest():
    import os
    import tempfile

    tmp = tempfile.mkdtemp(prefix="hashcons_")
    # 1. Canon stability + hash-consing: repeated subterms share ids.
    t1 = {"op": "add", "args": [{"op": "pow", "args": [2, 10]}, {"op": "pow", "args": [2, 10]}]}
    t2 = {"args": [{"args": [2, 10], "op": "pow"}, {"args": [2, 10], "op": "pow"}], "op": "add"}
    assert term_hash(t1) == term_hash(t2), "canonical hash must ignore key order"
    it = Interner()
    root = it.intern(t1)
    # nodes: atoms {add,pow,2,10}=4 + pow list+dict=2 + add list+dict=2 = 8;
    # without consing the repeated pow subtree would add 2 more
    assert it.node_count() == 8, f"hash-consing failed: {it.node_count()} nodes"
    it.intern({"op": "pow", "args": [3, 10]})
    assert it.node_count() > 8, "a distinct subtree must add nodes"
    assert it.intern(t2) == root, "equal terms must intern to the same id"

    # 2. Store / hit / dedupe.
    a = Cache(os.path.join(tmp, "nodeA.db"))
    st, th = a.put(t1, {"result": 2048}, "exact-python", "selftest/run1")
    assert st == "STORED"
    assert a.put(t2, {"result": 2048}, "exact-python", "selftest/run1")[0] == "DEDUP"
    hit = a.get(t1)
    assert hit[0] == "HIT" and hit[1]["value"] == {"result": 2048}
    assert a.get({"op": "mul", "args": [1, 2]})[0] == "MISS"

    # 3. Conflict: same term, different certified value — preserved, not overwritten.
    assert a.put(t1, {"result": 9999}, "exact-python", "selftest/run2")[0] == "CONFLICT"
    assert a.get(t1)[1]["value"] == {"result": 2048}, "conflict must not overwrite"
    assert a.conflicts() == 1

    # 4. Tamper detection: corrupt the stored value directly.
    a.db.execute("UPDATE results SET value_json=? WHERE term_hash=?", ('{"result": 1}', th))
    a.db.commit()
    assert a.get(t1)[0] == "FAULT_TAMPERED"
    a.close()

    # 5. Merge: node B has a fresh entry + a dedup + a conflict vs A.
    b = Cache(os.path.join(tmp, "nodeB.db"))
    b.put({"op": "fact", "args": [5]}, {"result": 120}, "exact-python", "selftest/runB")
    b.put(t1, {"result": 2048}, "exact-python", "selftest/run1")
    b.close()
    c = Cache(os.path.join(tmp, "nodeC.db"))
    c.put(t1, {"result": 2048}, "exact-python", "selftest/run1")
    counts = c.merge(os.path.join(tmp, "nodeB.db"))
    assert counts == {"stored": 1, "dedup": 1, "conflict": 0}, counts
    assert c.size() == 2
    assert c.get({"op": "fact", "args": [5]})[0] == "HIT"
    # WAL mode actually engaged
    mode = c.db.execute("PRAGMA journal_mode").fetchone()[0]
    assert mode == "wal", mode
    c.close()
    print("hashcons_cache self-test PASS: canon stable, interning 8 nodes for "
          "shared-subterm term, STORED/DEDUP/HIT/MISS, CONFLICT preserved "
          "(no overwrite), FAULT_TAMPERED detected, merge stored=1 dedup=1 "
          "conflict=0, WAL on")
    return 0


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "selftest":
        sys.exit(selftest())
    print(__doc__)
