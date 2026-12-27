from __future__ import annotations

import hashlib
import mimetypes
import os
import sqlite3
import threading
import time
from pathlib import Path
from typing import Any, Iterable, TYPE_CHECKING

from .meta_objects import stable_digest

if TYPE_CHECKING:
    from .memory_cell import FullMemoryCell


CORPUS_SCHEMA_VERSION = "xavi-memory-training-corpus/v1"

_TEXT = {".txt", ".md", ".rst", ".log", ".csv", ".tsv", ".srt", ".vtt", ".html", ".htm"}
_DOCUMENT = {".pdf", ".epub", ".mobi", ".azw", ".azw3", ".doc", ".docx", ".odt", ".rtf", ".djvu"}
_IMAGE = {".png", ".jpg", ".jpeg", ".webp", ".gif", ".bmp", ".tif", ".tiff", ".svg", ".heic", ".avif"}
_AUDIO = {".mp3", ".flac", ".wav", ".m4a", ".aac", ".ogg", ".opus", ".wma", ".aiff"}
_VIDEO = {".mp4", ".mkv", ".webm", ".mov", ".avi", ".m4v", ".mpeg", ".mpg", ".ts"}
_DATA = {".json", ".jsonl", ".ndjson", ".xml", ".yaml", ".yml", ".sqlite", ".sqlite3", ".db", ".parquet", ".arrow", ".feather"}
_CODE = {".py", ".js", ".ts", ".tsx", ".jsx", ".java", ".c", ".cc", ".cpp", ".h", ".hpp", ".rs", ".go", ".rb", ".php", ".sh", ".ps1", ".sql", ".toml", ".ini"}
_CAD = {".dxf", ".dwg", ".step", ".stp", ".iges", ".igs", ".stl", ".obj", ".gltf", ".glb", ".3mf", ".fcstd"}
_ARCHIVE = {".zip", ".7z", ".rar", ".tar", ".gz", ".bz2", ".xz", ".zst", ".tgz", ".tbz", ".txz"}


def _now_ms() -> int:
    return int(time.time() * 1000)


def _classify(path: Path) -> tuple[str, str]:
    suffix = path.suffix.lower()
    mime = mimetypes.guess_type(path.name, strict=False)[0] or "application/octet-stream"
    if suffix in _TEXT:
        return "text", mime
    if suffix in _DOCUMENT:
        return "document", mime
    if suffix in _IMAGE:
        return "image", mime
    if suffix in _AUDIO:
        return "audio", mime
    if suffix in _VIDEO:
        return "video", mime
    if suffix in _DATA:
        return "data", mime
    if suffix in _CODE:
        return "code", mime
    if suffix in _CAD:
        return "cad", mime
    if suffix in _ARCHIVE:
        return "archive", mime
    return "binary", mime


def _content_digest(path: Path, *, chunk_bytes: int = 8 * 1024 * 1024) -> str:
    digest = hashlib.shake_256()
    with path.open("rb") as handle:
        while True:
            chunk = handle.read(chunk_bytes)
            if not chunk:
                break
            digest.update(chunk)
    return "shake256-512:" + digest.hexdigest(64)


def _reference_digest(*, source_ref: str, size_bytes: int, mtime_ns: int) -> str:
    value = stable_digest(
        {
            "schema_version": "xavi-memory-reference-fingerprint/v1",
            "source_ref": source_ref,
            "size_bytes": int(size_bytes),
            "mtime_ns": int(mtime_ns),
        }
    )
    return "reference-" + value


class TrainingCorpus:
    """Resumable catalog and witnessed ingestion queue for the shared WG-RNN corpus.

    Discovery is intentionally cheaper than admission.  NFS trees may contain
    terabytes of books/media/databases, so scans record stable file metadata first.
    Files below ``max_hash_bytes`` receive a streaming SHAKE256-512 content digest
    when they are selected for ingestion.  Larger artifacts remain explicit
    reference objects until a dataset-specific adapter elects to hash/chunk them.
    """

    def __init__(
        self,
        *,
        root: str | Path,
        state_path: str | Path,
        cell: FullMemoryCell,
        canonical_root: str | Path = "/mnt/store/xavi-storage/wg-rnn/training",
        allowed_external_roots: Iterable[str | Path] = (),
        max_hash_bytes: int = 4 * 1024 * 1024 * 1024,
        run_observers: bool = True,
        observer_limit: int = 2,
        max_attempts: int = 3,
    ) -> None:
        self.root = Path(root).resolve()
        self.state_path = Path(state_path)
        self.state_path.parent.mkdir(parents=True, exist_ok=True)
        self.cell = cell
        self.canonical_root = Path(canonical_root)
        self.allowed_external_roots = tuple(Path(x).resolve() for x in allowed_external_roots)
        self.max_hash_bytes = max(0, int(max_hash_bytes))
        self.run_observers = bool(run_observers)
        self.observer_limit = max(1, min(int(observer_limit), 16))
        self.max_attempts = max(1, int(max_attempts))
        self._lock = threading.RLock()
        self._init_db()

    def _db(self) -> sqlite3.Connection:
        conn = sqlite3.connect(self.state_path, timeout=30.0)
        conn.row_factory = sqlite3.Row
        conn.execute("PRAGMA journal_mode=WAL")
        conn.execute("PRAGMA synchronous=NORMAL")
        conn.execute("PRAGMA busy_timeout=30000")
        return conn

    def _init_db(self) -> None:
        with self._db() as db:
            db.executescript(
                """
                CREATE TABLE IF NOT EXISTS corpus_sources (
                    source_id INTEGER PRIMARY KEY AUTOINCREMENT,
                    source_ref TEXT NOT NULL UNIQUE,
                    relative_path TEXT NOT NULL DEFAULT '',
                    storage_ref TEXT NOT NULL,
                    canonical_ref TEXT NOT NULL DEFAULT '',
                    is_external INTEGER NOT NULL DEFAULT 0,
                    size_bytes INTEGER NOT NULL DEFAULT 0,
                    mtime_ns INTEGER NOT NULL DEFAULT 0,
                    modality TEXT NOT NULL DEFAULT 'binary',
                    mime_type TEXT NOT NULL DEFAULT 'application/octet-stream',
                    discovery_fingerprint TEXT NOT NULL,
                    content_digest TEXT NOT NULL DEFAULT '',
                    digest_kind TEXT NOT NULL DEFAULT '',
                    status TEXT NOT NULL DEFAULT 'discovered',
                    attempts INTEGER NOT NULL DEFAULT 0,
                    first_seen_ms INTEGER NOT NULL,
                    last_seen_ms INTEGER NOT NULL,
                    ingested_at_ms INTEGER,
                    base_object_id TEXT NOT NULL DEFAULT '',
                    memory_id INTEGER,
                    duplicate_of INTEGER,
                    result_digest TEXT NOT NULL DEFAULT '',
                    last_error TEXT NOT NULL DEFAULT '',
                    metadata_json TEXT NOT NULL DEFAULT '{}'
                );
                CREATE INDEX IF NOT EXISTS idx_corpus_sources_status
                    ON corpus_sources(status, size_bytes, source_id);
                CREATE INDEX IF NOT EXISTS idx_corpus_sources_status_source_id
                    ON corpus_sources(status, source_id DESC);
                CREATE INDEX IF NOT EXISTS idx_corpus_sources_digest
                    ON corpus_sources(content_digest, status);
                CREATE TABLE IF NOT EXISTS corpus_meta (
                    key TEXT PRIMARY KEY,
                    value TEXT NOT NULL
                );
                """
            )
            db.execute("UPDATE corpus_sources SET status='retry' WHERE status='processing'")
            db.commit()

    def _meta_get(self, db: sqlite3.Connection, key: str, default: str = "") -> str:
        row = db.execute("SELECT value FROM corpus_meta WHERE key=?", (key,)).fetchone()
        return str(row["value"]) if row else default

    def _meta_set(self, db: sqlite3.Connection, key: str, value: str) -> None:
        db.execute(
            "INSERT INTO corpus_meta(key,value) VALUES(?,?) "
            "ON CONFLICT(key) DO UPDATE SET value=excluded.value",
            (key, str(value)),
        )

    @staticmethod
    def _skip_relative(relative: str) -> bool:
        parts = Path(relative).parts
        if not parts:
            return True
        if any(part in {".xavi-memory", ".nfs-exports", "lost+found"} for part in parts):
            return True
        name = parts[-1]
        return name in {".DS_Store", "Thumbs.db"} or name.startswith("._")

    def _catalog_file(self, db: sqlite3.Connection, path: Path, relative: str, now: int) -> tuple[str, bool]:
        stat = path.stat(follow_symlinks=False)
        source_ref = "xavi-training://" + relative.replace(os.sep, "/")
        canonical_ref = str(self.canonical_root / relative)
        modality, mime_type = _classify(path)
        fingerprint = stable_digest(
            {
                "schema_version": "xavi-memory-discovery-fingerprint/v1",
                "source_ref": source_ref,
                "size_bytes": int(stat.st_size),
                "mtime_ns": int(stat.st_mtime_ns),
            }
        )
        row = db.execute(
            "SELECT source_id,discovery_fingerprint FROM corpus_sources WHERE source_ref=?",
            (source_ref,),
        ).fetchone()
        if row and str(row["discovery_fingerprint"]) == fingerprint:
            db.execute(
                "UPDATE corpus_sources SET last_seen_ms=?,storage_ref=?,canonical_ref=? WHERE source_id=?",
                (now, str(path), canonical_ref, int(row["source_id"])),
            )
            return "unchanged", False
        metadata = {
            "corpus": "wg-rnn-training",
            "relative_path": relative.replace(os.sep, "/"),
            "canonical_path": canonical_ref,
            "size_bytes": int(stat.st_size),
            "mtime_ns": int(stat.st_mtime_ns),
            "suffix": path.suffix.lower(),
            "discovery_authority": "candidate-evidence-only",
        }
        import json
        encoded = json.dumps(metadata, sort_keys=True, separators=(",", ":"))
        if row:
            db.execute(
                """
                UPDATE corpus_sources SET
                    relative_path=?,storage_ref=?,canonical_ref=?,is_external=0,
                    size_bytes=?,mtime_ns=?,modality=?,mime_type=?,discovery_fingerprint=?,
                    content_digest='',digest_kind='',status='discovered',attempts=0,
                    last_seen_ms=?,ingested_at_ms=NULL,base_object_id='',memory_id=NULL,
                    duplicate_of=NULL,result_digest='',last_error='',metadata_json=?
                WHERE source_id=?
                """,
                (
                    relative,
                    str(path),
                    canonical_ref,
                    int(stat.st_size),
                    int(stat.st_mtime_ns),
                    modality,
                    mime_type,
                    fingerprint,
                    now,
                    encoded,
                    int(row["source_id"]),
                ),
            )
            return "changed", True
        db.execute(
            """
            INSERT INTO corpus_sources(
                source_ref,relative_path,storage_ref,canonical_ref,is_external,
                size_bytes,mtime_ns,modality,mime_type,discovery_fingerprint,
                status,first_seen_ms,last_seen_ms,metadata_json
            ) VALUES(?,?,?,?,0,?,?,?,?,?,'discovered',?,?,?)
            """,
            (
                source_ref,
                relative,
                str(path),
                canonical_ref,
                int(stat.st_size),
                int(stat.st_mtime_ns),
                modality,
                mime_type,
                fingerprint,
                now,
                now,
                encoded,
            ),
        )
        return "discovered", True

    def scan(self, *, max_files: int = 5000) -> dict[str, Any]:
        max_files = max(1, min(int(max_files), 100_000))
        if not self.root.is_dir():
            return {
                "schema_version": CORPUS_SCHEMA_VERSION,
                "ok": False,
                "root": str(self.root),
                "error": "training-root-unavailable",
                "scanned": 0,
            }
        with self._lock, self._db() as db:
            cursor = self._meta_get(db, "scan_cursor", "")
            now = _now_ms()
            stats = {"discovered": 0, "changed": 0, "unchanged": 0, "errors": 0}
            scanned = 0
            last_relative = cursor
            found_after_cursor = False
            for dirpath, dirnames, filenames in os.walk(self.root, followlinks=False):
                dirnames[:] = sorted(
                    d for d in dirnames if d not in {".xavi-memory", ".nfs-exports", "lost+found"}
                )
                for filename in sorted(filenames):
                    path = Path(dirpath) / filename
                    if path.is_symlink():
                        continue
                    try:
                        relative = str(path.relative_to(self.root))
                    except ValueError:
                        continue
                    if self._skip_relative(relative) or (cursor and relative <= cursor):
                        continue
                    found_after_cursor = True
                    try:
                        state, changed = self._catalog_file(db, path, relative, now)
                        stats[state] = stats.get(state, 0) + 1
                    except (FileNotFoundError, PermissionError, OSError):
                        stats["errors"] += 1
                    scanned += 1
                    last_relative = relative
                    if scanned >= max_files:
                        break
                if scanned >= max_files:
                    break
            wrapped = False
            if not found_after_cursor and cursor:
                self._meta_set(db, "scan_cursor", "")
                wrapped = True
                self._meta_set(db, "last_full_scan_ms", str(now))
            elif scanned:
                self._meta_set(db, "scan_cursor", last_relative)
            self._meta_set(db, "last_scan_ms", str(now))
            db.commit()
            return {
                "schema_version": CORPUS_SCHEMA_VERSION,
                "ok": True,
                "root": str(self.root),
                "canonical_root": str(self.canonical_root),
                "scanned": scanned,
                "cursor": "" if wrapped else last_relative,
                "wrapped": wrapped,
                **stats,
            }

    def _allowed_path(self, value: str) -> Path:
        path = Path(value).resolve()
        if path == self.root or self.root in path.parents:
            return path
        if any(path == root or root in path.parents for root in self.allowed_external_roots):
            return path
        raise ValueError("corpus source path is outside the allowed training/datalake roots")

    def register_external(
        self,
        *,
        source_ref: str,
        storage_ref: str,
        modality: str | None = None,
        mime_type: str | None = None,
        source_digest: str | None = None,
        metadata: dict[str, Any] | None = None,
    ) -> dict[str, Any]:
        source_ref = str(source_ref or "").strip()
        if not source_ref:
            raise ValueError("source_ref is required")
        path = self._allowed_path(storage_ref)
        stat = path.stat()
        guessed_modality, guessed_mime = _classify(path)
        now = _now_ms()
        fingerprint = stable_digest(
            {
                "schema_version": "xavi-memory-external-source/v1",
                "source_ref": source_ref,
                "storage_ref": str(path),
                "size_bytes": int(stat.st_size),
                "mtime_ns": int(stat.st_mtime_ns),
            }
        )
        import json
        body = {
            **dict(metadata or {}),
            "external": True,
            "size_bytes": int(stat.st_size),
            "mtime_ns": int(stat.st_mtime_ns),
            "registration_authority": "candidate-evidence-only",
        }
        digest = str(source_digest or "")
        digest_kind = "declared-content" if digest else ""
        with self._lock, self._db() as db:
            db.execute(
                """
                INSERT INTO corpus_sources(
                    source_ref,relative_path,storage_ref,canonical_ref,is_external,
                    size_bytes,mtime_ns,modality,mime_type,discovery_fingerprint,
                    content_digest,digest_kind,status,first_seen_ms,last_seen_ms,metadata_json
                ) VALUES(?,?,?,?,1,?,?,?,?,?,?,?,?,?,?,?)
                ON CONFLICT(source_ref) DO UPDATE SET
                    storage_ref=excluded.storage_ref,is_external=1,size_bytes=excluded.size_bytes,
                    mtime_ns=excluded.mtime_ns,modality=excluded.modality,mime_type=excluded.mime_type,
                    discovery_fingerprint=excluded.discovery_fingerprint,
                    content_digest=CASE WHEN excluded.content_digest!='' THEN excluded.content_digest ELSE corpus_sources.content_digest END,
                    digest_kind=CASE WHEN excluded.digest_kind!='' THEN excluded.digest_kind ELSE corpus_sources.digest_kind END,
                    status=CASE WHEN corpus_sources.status='ingested' AND corpus_sources.discovery_fingerprint=excluded.discovery_fingerprint THEN 'ingested' ELSE 'discovered' END,
                    last_seen_ms=excluded.last_seen_ms,metadata_json=excluded.metadata_json,last_error=''
                """,
                (
                    source_ref,
                    "",
                    str(path),
                    str(path),
                    int(stat.st_size),
                    int(stat.st_mtime_ns),
                    str(modality or guessed_modality),
                    str(mime_type or guessed_mime),
                    fingerprint,
                    digest,
                    digest_kind,
                    "discovered",
                    now,
                    now,
                    json.dumps(body, sort_keys=True, separators=(",", ":")),
                ),
            )
            db.commit()
            row = db.execute("SELECT * FROM corpus_sources WHERE source_ref=?", (source_ref,)).fetchone()
        return dict(row) if row else {}

    def _claim_next(self, db: sqlite3.Connection) -> sqlite3.Row | None:
        row = db.execute(
            """
            SELECT * FROM corpus_sources
            WHERE status IN ('discovered','retry') AND attempts < ?
            ORDER BY CASE WHEN size_bytes <= ? THEN 0 ELSE 1 END, size_bytes, source_id
            LIMIT 1
            """,
            (self.max_attempts, self.max_hash_bytes),
        ).fetchone()
        if row is None:
            return None
        db.execute(
            "UPDATE corpus_sources SET status='processing',attempts=attempts+1,last_error='' WHERE source_id=?",
            (int(row["source_id"]),),
        )
        db.commit()
        return db.execute("SELECT * FROM corpus_sources WHERE source_id=?", (int(row["source_id"]),)).fetchone()

    def process_one(self, *, run_observers: bool | None = None) -> dict[str, Any] | None:
        with self._lock, self._db() as db:
            row = self._claim_next(db)
        if row is None:
            return None
        source_id = int(row["source_id"])
        try:
            path = self._allowed_path(str(row["storage_ref"]))
            stat = path.stat()
            if int(stat.st_size) != int(row["size_bytes"]) or int(stat.st_mtime_ns) != int(row["mtime_ns"]):
                with self._db() as db:
                    db.execute(
                        "UPDATE corpus_sources SET status='discovered',content_digest='',digest_kind='',last_error='source-changed-during-processing' WHERE source_id=?",
                        (source_id,),
                    )
                    db.commit()
                return {"source_id": source_id, "status": "changed"}

            digest = str(row["content_digest"] or "")
            digest_kind = str(row["digest_kind"] or "")
            if not digest:
                if int(row["size_bytes"]) <= self.max_hash_bytes:
                    digest = _content_digest(path)
                    digest_kind = "content-shake256-512"
                else:
                    digest = _reference_digest(
                        source_ref=str(row["source_ref"]),
                        size_bytes=int(row["size_bytes"]),
                        mtime_ns=int(row["mtime_ns"]),
                    )
                    digest_kind = "reference-metadata-fingerprint"

            duplicate_of: int | None = None
            if digest_kind == "content-shake256-512":
                with self._db() as db:
                    dup = db.execute(
                        """
                        SELECT source_id FROM corpus_sources
                        WHERE content_digest=? AND digest_kind='content-shake256-512'
                          AND status='ingested' AND source_id<>?
                        ORDER BY source_id LIMIT 1
                        """,
                        (digest, source_id),
                    ).fetchone()
                if dup:
                    duplicate_of = int(dup["source_id"])

            if duplicate_of is not None:
                with self._db() as db:
                    db.execute(
                        "UPDATE corpus_sources SET status='duplicate',content_digest=?,digest_kind=?,duplicate_of=?,ingested_at_ms=? WHERE source_id=?",
                        (digest, digest_kind, duplicate_of, _now_ms(), source_id),
                    )
                    db.commit()
                return {"source_id": source_id, "status": "duplicate", "duplicate_of": duplicate_of}

            import json
            metadata = json.loads(str(row["metadata_json"] or "{}"))
            metadata.update(
                {
                    "corpus_source_id": source_id,
                    "digest_kind": digest_kind,
                    "size_bytes": int(row["size_bytes"]),
                    "mtime_ns": int(row["mtime_ns"]),
                    "content_hash_complete": digest_kind == "content-shake256-512",
                    "training_corpus": True,
                    "raw_source_preserved_by_reference": True,
                    "raw_source_truth_authority": False,
                }
            )
            payload = {
                "base_object": {
                    "kind": "training_corpus_object",
                    "modality": str(row["modality"]),
                    "mime_type": str(row["mime_type"]),
                    "source_ref": str(row["source_ref"]),
                    "storage_ref": str(path),
                    "source_digest": digest,
                    "source_created_at_ms": int(row["mtime_ns"]) // 1_000_000,
                    "metadata": metadata,
                },
                "summary": f"WG-RNN training corpus {row['modality']} object {row['source_ref']}",
                "run_observers": self.run_observers if run_observers is None else bool(run_observers),
                "observer_limit": self.observer_limit,
                "observer_task": "training-corpus-observation",
                "observer_context": {
                    "corpus": "wg-rnn-training",
                    "source_ref": str(row["source_ref"]),
                    "digest_kind": digest_kind,
                },
                "outcome_witnessed": False,
                "validation_passed": False,
                "memory_tier": "historical",
                "freshness": {
                    "observed_at": _now_ms(),
                    "source_created_at_ms": int(row["mtime_ns"]) // 1_000_000,
                },
            }
            result = self.cell.ingest(payload, agent_id="wg-rnn-corpus", thread_id="canonical-training-corpus")
            base = result.get("base_object") if isinstance(result.get("base_object"), dict) else {}
            memory = result.get("memory") if isinstance(result.get("memory"), dict) else {}
            update = memory.get("memory_update") if isinstance(memory.get("memory_update"), dict) else {}
            result_digest = stable_digest(
                {
                    "base_object_id": base.get("base_object_id"),
                    "memory_id": update.get("memory_id"),
                    "state_digest": update.get("state_digest"),
                    "learning_gate_receipt": result.get("learning_gate_receipt"),
                }
            )
            with self._db() as db:
                db.execute(
                    """
                    UPDATE corpus_sources SET status='ingested',content_digest=?,digest_kind=?,
                        ingested_at_ms=?,base_object_id=?,memory_id=?,result_digest=?,last_error=''
                    WHERE source_id=?
                    """,
                    (
                        digest,
                        digest_kind,
                        _now_ms(),
                        str(base.get("base_object_id") or ""),
                        update.get("memory_id"),
                        result_digest,
                        source_id,
                    ),
                )
                db.commit()
            return {
                "source_id": source_id,
                "status": "ingested",
                "source_ref": str(row["source_ref"]),
                "digest_kind": digest_kind,
                "base_object_id": base.get("base_object_id"),
                "memory_id": update.get("memory_id"),
                "learning_candidate_eligible": bool(
                    (result.get("learning_gate_receipt") or {}).get("candidate_training_eligible")
                ) if isinstance(result.get("learning_gate_receipt"), dict) else False,
            }
        except Exception as exc:
            attempts = int(row["attempts"] or 0)
            status = "failed" if attempts >= self.max_attempts else "retry"
            with self._db() as db:
                db.execute(
                    "UPDATE corpus_sources SET status=?,last_error=? WHERE source_id=?",
                    (status, f"{type(exc).__name__}: {exc}"[:2000], source_id),
                )
                db.commit()
            return {"source_id": source_id, "status": status, "error": f"{type(exc).__name__}: {exc}"}

    def process(self, *, limit: int = 1, run_observers: bool | None = None) -> dict[str, Any]:
        limit = max(1, min(int(limit), 100))
        results: list[dict[str, Any]] = []
        for _ in range(limit):
            result = self.process_one(run_observers=run_observers)
            if result is None:
                break
            results.append(result)
        return {
            "schema_version": CORPUS_SCHEMA_VERSION,
            "processed": len(results),
            "results": results,
        }

    def source(self, source_ref: str) -> dict[str, Any] | None:
        source_ref = str(source_ref or "").strip()
        if not source_ref:
            return None
        with self._db() as db:
            row = db.execute("SELECT * FROM corpus_sources WHERE source_ref=?", (source_ref,)).fetchone()
        return dict(row) if row else None

    def mark_distributed_ingested(
        self,
        source_ref: str,
        *,
        content_digest: str,
        digest_kind: str,
        base_object_id: str,
        memory_id: int | None,
        result_digest: str,
    ) -> dict[str, Any]:
        source_ref = str(source_ref or "").strip()
        if not source_ref:
            raise ValueError("source_ref is required")
        now = _now_ms()
        with self._db() as db:
            cursor = db.execute(
                """
                UPDATE corpus_sources SET status='ingested',content_digest=?,digest_kind=?,
                    ingested_at_ms=?,base_object_id=?,memory_id=?,result_digest=?,last_error=''
                WHERE source_ref=?
                """,
                (
                    str(content_digest or ""),
                    str(digest_kind or ""),
                    now,
                    str(base_object_id or ""),
                    memory_id,
                    str(result_digest or ""),
                    source_ref,
                ),
            )
            if cursor.rowcount != 1:
                raise ValueError("corpus source no longer exists")
            db.commit()
        row = self.source(source_ref)
        if row is None:
            raise ValueError("corpus source no longer exists after distributed admission")
        return row

    def sources(
        self,
        *,
        status: str | None = None,
        limit: int = 100,
        before_source_id: int | None = None,
    ) -> list[dict[str, Any]]:
        limit = max(1, min(int(limit), 1000))
        before = None if before_source_id is None else int(before_source_id)
        if before is not None and before <= 0:
            return []
        with self._db() as db:
            if status and before is not None:
                rows = db.execute(
                    "SELECT * FROM corpus_sources WHERE status=? AND source_id<? ORDER BY source_id DESC LIMIT ?",
                    (str(status), before, limit),
                ).fetchall()
            elif status:
                rows = db.execute(
                    "SELECT * FROM corpus_sources WHERE status=? ORDER BY source_id DESC LIMIT ?",
                    (str(status), limit),
                ).fetchall()
            elif before is not None:
                rows = db.execute(
                    "SELECT * FROM corpus_sources WHERE source_id<? ORDER BY source_id DESC LIMIT ?",
                    (before, limit),
                ).fetchall()
            else:
                rows = db.execute("SELECT * FROM corpus_sources ORDER BY source_id DESC LIMIT ?", (limit,)).fetchall()
        return [dict(row) for row in rows]

    def status(self) -> dict[str, Any]:
        counts: dict[str, int] = {}
        with self._db() as db:
            for row in db.execute("SELECT status,COUNT(*) AS n FROM corpus_sources GROUP BY status"):
                counts[str(row["status"])] = int(row["n"])
            total_bytes = int(db.execute("SELECT COALESCE(SUM(size_bytes),0) AS n FROM corpus_sources").fetchone()["n"])
            last_scan_ms = int(self._meta_get(db, "last_scan_ms", "0") or 0)
            last_full_scan_ms = int(self._meta_get(db, "last_full_scan_ms", "0") or 0)
            cursor = self._meta_get(db, "scan_cursor", "")
        root_available = self.root.is_dir()
        free_bytes = 0
        if root_available:
            try:
                free_bytes = int(os.statvfs(self.root).f_bavail * os.statvfs(self.root).f_frsize)
            except OSError:
                pass
        return {
            "schema_version": CORPUS_SCHEMA_VERSION,
            "root": str(self.root),
            "canonical_root": str(self.canonical_root),
            "root_available": root_available,
            "counts": counts,
            "catalogued_bytes": total_bytes,
            "free_bytes": free_bytes,
            "last_scan_ms": last_scan_ms,
            "last_full_scan_ms": last_full_scan_ms,
            "scan_cursor": cursor,
            "max_hash_bytes": self.max_hash_bytes,
            "run_observers": self.run_observers,
            "observer_limit": self.observer_limit,
            "raw_corpus_is_evidence_not_truth": True,
            "model_observers_are_evidence_not_truth": True,
        }
