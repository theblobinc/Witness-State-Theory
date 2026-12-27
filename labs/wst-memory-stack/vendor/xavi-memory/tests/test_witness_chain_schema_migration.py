import sqlite3

from xavi_memory.witness_chain_patterns import WitnessChainPatternIndex


def test_legacy_group_id_schema_migrates_to_independence_group(tmp_path):
    path = tmp_path / "legacy.sqlite3"
    with sqlite3.connect(path) as conn:
        conn.executescript(
            """
            CREATE TABLE index_meta (
                key TEXT PRIMARY KEY,
                value TEXT NOT NULL
            );
            CREATE TABLE chains (
                chain_id TEXT PRIMARY KEY,
                chain_digest TEXT NOT NULL,
                source_ref TEXT NOT NULL DEFAULT '',
                source_digest TEXT NOT NULL DEFAULT '',
                group_id TEXT NOT NULL DEFAULT '',
                modality TEXT NOT NULL DEFAULT 'cross-modal',
                step_count INTEGER NOT NULL CHECK(step_count >= 1),
                payload_json TEXT NOT NULL,
                inserted_at_ms INTEGER NOT NULL
            );
            CREATE INDEX idx_wcp_chains_source ON chains(source_digest, source_ref);
            CREATE INDEX idx_wcp_chains_group ON chains(group_id);
            """
        )
        conn.execute(
            "INSERT INTO chains(chain_id,chain_digest,source_ref,source_digest,group_id,modality,step_count,payload_json,inserted_at_ms) "
            "VALUES(?,?,?,?,?,?,?,?,?)",
            ("chain:legacy", "shake256-512:legacy", "source:a", "digest:a", "source-a", "text", 1, "{}", 1),
        )

    WitnessChainPatternIndex(path)

    with sqlite3.connect(path) as conn:
        columns = {row[1] for row in conn.execute("PRAGMA table_info(chains)")}
        assert "group_id" in columns
        assert "independence_group" in columns
        row = conn.execute(
            "SELECT group_id,independence_group FROM chains WHERE chain_id='chain:legacy'"
        ).fetchone()
        assert row == ("source-a", "source-a")
        indexes = {row[0] for row in conn.execute(
            "SELECT name FROM sqlite_master WHERE type='index' AND tbl_name='chains'"
        )}
        assert "idx_wcp_chains_independence" in indexes


def test_migration_is_idempotent(tmp_path):
    path = tmp_path / "idempotent.sqlite3"
    WitnessChainPatternIndex(path)
    WitnessChainPatternIndex(path)
    with sqlite3.connect(path) as conn:
        columns = [row[1] for row in conn.execute("PRAGMA table_info(chains)")]
        assert columns.count("independence_group") == 1
