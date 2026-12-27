"""Bounded source-bound exact signed minor qualification.

Reuses successful rank shard artifacts, never launches the costly rank replay
again. This runner only qualifies the exact input checker, chunk equalities,
and (on complete coverage) the exact assembly, not the geometric comparison.
"""
import argparse
import concurrent.futures
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import time

from qualify_row_trace import CORE, STANDARD, audits, digest, select_chunks

EXACT_CORE = ("HodgePackedInputBinding.lean", "HodgePackedListAssembly.lean",
              "HodgePackedExactRows.lean")


def read_json(path):
    return json.loads(Path(path).read_text())


def artifact(directory, record, expected, dependencies):
    """Verify an already compiled source and actual artifact against its receipt."""
    source = directory / record["source"]
    olean = source.with_suffix(".olean")
    if (record.get("returncode") != 0 or record.get("qualified") is not True
            or record.get("sha256") != expected or digest(source) != expected
            or digest(olean) != record.get("olean_sha256")):
        raise ValueError("unqualified or changed artifact: " + source.name)
    expected_audits = len(re.findall(r"^\s*#print axioms\s+", source.read_text(), re.M))
    a = record.get("axioms", {})
    if (len(a) != expected_audits or record.get("expected_audits") != expected_audits
            or audits(record.get("output", "")) != a
            or any(not set(v) <= STANDARD for v in a.values())
            or "sorryAx" in record.get("output", "")
            or "declaration uses 'sorry'" in record.get("output", "")):
        raise ValueError("axiom audit mismatch: " + source.name)
    if record.get("dependency_oleans") != dependencies:
        raise ValueError("dependency artifact mismatch: " + source.name)
    return source, olean


def copy_artifact(src, dst, expected):
    if dst.exists():
        if digest(dst) != expected:
            raise ValueError("incompatible imported artifact: " + dst.name)
        return
    shutil.copyfile(src, dst)
    if digest(dst) != expected:
        raise ValueError("artifact copy mismatch: " + dst.name)


def validate_manifests(lab, rank_generated, exact_generated, prime):
    rank = read_json(rank_generated / "manifest.json")
    exact = read_json(exact_generated / "manifest.json")
    rank_pub = read_json(lab / "witnesses/packed-row-trace-manifest.json")
    exact_pub = read_json(lab / "witnesses/exact-minor-binding-manifest.json")
    key = str(prime)
    if rank != rank_pub[key] or exact != exact_pub[key]:
        raise ValueError("generated manifests differ from published manifests")
    for package in (rank_pub, exact_pub):
        for path, expected in package["generator_sources"].items():
            if digest(lab / path) != expected:
                raise ValueError("generator source mismatch: " + path)
    if (rank["prime"] != prime or exact["prime"] != prime
            or rank["n"] != exact["n"] or rank["initial_sha256"] != exact["packed_minor_sha256"]
            or len(rank["chunks"]) != len(exact["chunks"])):
        raise ValueError("rank/exact manifest mismatch")
    at = 0
    for r, e in zip(rank["chunks"], exact["chunks"]):
        if (r["start"] != at or r["count"] <= 0
                or e["start"] != at or e["count"] != r["count"]
                or e["rank_chunk_sha256"] != r["sha256"]
                or r["file"] != f"RowChunk{at:04}.lean" or e["file"] != f"ExactChunk{at:04}.lean"):
            raise ValueError("rank/exact chunk correspondence mismatch")
        at += r["count"]
    if at != rank["n"]:
        raise ValueError("incomplete manifest coverage")
    return rank, exact


def import_rank(lab, rank, prime, selected, directories, work, lean_sha, lean_version):
    """Accept qualified individual rows from partial receipts; reject overlaps.

    A terminal per-module record plus a verified source, artifact and dependency
    chain is needed. A failed sibling row does not invalidate a successful one.
    """
    wanted = {c["file"]: c["sha256"] for c in selected}
    core_sources = {name: digest(lab / "lean" / name) for name in CORE[:2]}
    core_sources[CORE[2]] = rank["trace_source_sha256"]
    seen = {}
    core_hashes = None
    origins = []
    for directory in map(Path, directories):
        path = directory / "receipt.json"
        r = read_json(path)
        if (r.get("schema") != "wst-hodge-row-qualification/v1" or r.get("prime") != prime
                or r.get("lean_executable_sha256") != lean_sha or r.get("lean_version") != lean_version):
            raise ValueError("rank receipt toolchain or prime mismatch")
        modules = r["modules"]
        chosen = [k for k in wanted if k in modules and modules[k].get("qualified") is True]
        if not chosen:
            continue
        hashes = {}
        for k in CORE:
            record = modules[k]
            if record["source"] != k:
                raise ValueError("rank core module name mismatch")
            source, olean = artifact(directory, record, core_sources[k], dict(hashes))
            hashes[k] = record["olean_sha256"]
            copy_artifact(source, work / source.name, record["sha256"])
            copy_artifact(olean, work / olean.name, record["olean_sha256"])
        if core_hashes is not None and hashes != core_hashes:
            raise ValueError("rank shard cores differ")
        core_hashes = hashes
        for k in chosen:
            if k in seen:
                raise ValueError("duplicate rank chunk")
            record = modules[k]
            if record["source"] != k:
                raise ValueError("rank module name mismatch")
            source, olean = artifact(directory, record, wanted[k], hashes)
            copy_artifact(source, work / source.name, wanted[k])
            copy_artifact(olean, work / olean.name, record["olean_sha256"])
            seen[k] = record
        origins.append({"receipt_sha256": digest(path), "chunks": chosen})
    if set(seen) != set(wanted):
        raise ValueError("missing qualified rank chunk coverage")
    return core_hashes, seen, origins


def import_exact(lab, exact, chunks, rank_records, report, directories, work):
    """Reassemble verified exact shards without recomputing their chunks."""
    wanted = {c["file"]: c for c in chunks}
    result, origins, exact_core_hashes = {}, [], None
    provenance = ("schema", "prime", "lean_executable_sha256", "lean_version",
                  "rank_manifest_sha256", "exact_manifest_sha256",
                  "published_exact_manifest_sha256", "runner_sha256")
    for directory in map(Path, directories):
        path = directory / "receipt.json"
        r = read_json(path)
        if any(r.get(k) != report.get(k) for k in provenance):
            raise ValueError("exact shard provenance mismatch")
        if r.get("rank_core_oleans") != report["rank_core_oleans"]:
            raise ValueError("exact shard rank core mismatch")
        modules = r["modules"]
        selected = [k for k in wanted if k in modules and modules[k].get("qualified") is True]
        if not selected:
            continue
        hashes = dict(report["rank_core_oleans"])
        for name in EXACT_CORE:
            record = modules[name]
            if record["source"] != name:
                raise ValueError("exact core module name mismatch")
            source, olean = artifact(directory, record, digest(lab / "lean" / name), hashes)
            hashes[name] = record["olean_sha256"]
            copy_artifact(source, work / source.name, record["sha256"])
            copy_artifact(olean, work / olean.name, record["olean_sha256"])
            result[name] = record
        if exact_core_hashes is not None and hashes != exact_core_hashes:
            raise ValueError("exact shard core mismatch")
        exact_core_hashes = hashes
        for name in selected:
            if name in result:
                raise ValueError("duplicate exact chunk")
            rank_name = "RowChunk" + name.removeprefix("ExactChunk")
            rank_hash = rank_records[rank_name]["olean_sha256"]
            if r["rank_chunk_oleans"].get(rank_name) != rank_hash:
                raise ValueError("exact chunk imported wrong rank artifact")
            record = modules[name]
            if record["source"] != name:
                raise ValueError("exact chunk module name mismatch")
            source, olean = artifact(directory, record, wanted[name]["sha256"],
                                     {**hashes, rank_name: rank_hash})
            copy_artifact(source, work / source.name, record["sha256"])
            copy_artifact(olean, work / olean.name, record["olean_sha256"])
            result[name] = record
        origins.append({"receipt_sha256": digest(path), "chunks": selected})
    if set(result) != set(EXACT_CORE) | set(wanted):
        raise ValueError("missing qualified exact chunk coverage")
    return result, origins


def run(lean, lab, rank_generated, exact_generated, prime, work, rank_shards,
        start=0, stop=None, jobs=1, timeout=240, exact_shards=()):
    lean = Path(lean).resolve(strict=True)
    lab, rank_generated, exact_generated, work = map(lambda p: Path(p).resolve(),
                                                      (lab, rank_generated, exact_generated, work))
    if not 1 <= jobs <= 4 or timeout <= 0:
        raise ValueError("invalid bounded execution parameters")
    rank, exact = validate_manifests(lab, rank_generated, exact_generated, prime)
    chunks = select_chunks(exact["chunks"], start, stop)
    selected = select_chunks(rank["chunks"], start, stop)
    work.mkdir(parents=True, exist_ok=False)
    version = subprocess.check_output([str(lean), "--version"], text=True).strip()
    lean_sha = digest(lean)
    report = {"schema": "wst-hodge-exact-minor-qualification/v1", "prime": prime,
              "chunk_range": [start, start + len(chunks)], "lean_version": version,
              "lean_executable_sha256": lean_sha, "runner_sha256": digest(Path(__file__)),
              "rank_manifest_sha256": digest(rank_generated / "manifest.json"),
              "exact_manifest_sha256": digest(exact_generated / "manifest.json"),
              "published_exact_manifest_sha256": digest(lab / "witnesses/exact-minor-binding-manifest.json"),
              "modules": {}, "qualified_shard": False, "qualified_full_input": False}

    def checkpoint():
        f = work / "receipt.tmp"
        f.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n")
        f.replace(work / "receipt.json")

    checkpoint()
    core_hashes, rank_records, origins = import_rank(
        lab, rank, prime, selected, rank_shards, work, lean_sha, version)
    report.update(rank_core_oleans=core_hashes, rank_imports=origins,
                  rank_chunk_oleans={k: r["olean_sha256"] for k, r in rank_records.items()})
    checkpoint()
    env = dict(os.environ, LEAN_PATH=str(work))

    def compile_source(source, expected, dependencies):
        name = source.name
        dst = work / name
        if digest(source) != expected:
            raise ValueError("source hash mismatch: " + name)
        copy_artifact(source, dst, expected)
        dep_hashes = {x: digest((work / x).with_suffix(".olean")) for x in dependencies}
        begin = time.monotonic()
        try:
            r = subprocess.run([str(lean), "-o", str(dst.with_suffix(".olean")), str(dst)],
                               cwd=work, env=env, capture_output=True, text=True, timeout=timeout)
            rc, output = r.returncode, r.stdout + r.stderr
        except subprocess.TimeoutExpired as e:
            rc, output = 124, str(e)
        a = audits(output)
        count = len(re.findall(r"^\s*#print axioms\s+", dst.read_text(), re.M))
        clean = (rc == 0 and dst.with_suffix(".olean").is_file() and len(a) == count
                 and all(set(v) <= STANDARD for v in a.values()) and "sorryAx" not in output
                 and "declaration uses 'sorry'" not in output)
        return {"source": name, "sha256": expected, "returncode": rc, "qualified": clean,
                "seconds": round(time.monotonic() - begin, 3), "axioms": a, "expected_audits": count,
                "output": output[-16000:], "dependency_oleans": dep_hashes,
                "olean_sha256": digest(dst.with_suffix(".olean")) if clean else None}

    def record(r):
        report["modules"][r["source"]] = r
        checkpoint()
        return r["qualified"]

    if exact_shards:
        report["modules"], report["exact_imports"] = import_exact(
            lab, exact, chunks, rank_records, report, exact_shards, work)
        checkpoint()
    else:
        for j, name in enumerate(EXACT_CORE):
            source = lab / "lean" / name
            if not record(compile_source(source, digest(source), (*CORE, *EXACT_CORE[:j]))):
                return report
        with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
            futures = [pool.submit(compile_source, exact_generated / c["file"], c["sha256"],
                                   (*CORE, *EXACT_CORE, r["file"])) for c, r in zip(chunks, selected)]
            for f in concurrent.futures.as_completed(futures):
                record(f.result())
    report["qualified_shard"] = all(report["modules"][c["file"]]["qualified"] for c in chunks)
    checkpoint()
    if not report["qualified_shard"] or len(chunks) != len(exact["chunks"]):
        return report
    rank_files = tuple(c["file"] for c in selected)
    if not record(compile_source(rank_generated / "RowTraceAssembly.lean",
                                 rank["assembly_sha256"], (*CORE, *rank_files))):
        return report
    report["qualified_full_input"] = record(compile_source(
        exact_generated / "ExactMinorAssembly.lean", exact["assembly_sha256"],
        (*CORE, *EXACT_CORE, *rank_files, "RowTraceAssembly.lean", *(c["file"] for c in chunks))))
    checkpoint()
    return report


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--lean", required=True)
    p.add_argument("--lab", type=Path, default=Path(__file__).resolve().parents[1])
    p.add_argument("--rank-generated", type=Path, required=True)
    p.add_argument("--exact-generated", type=Path, required=True)
    p.add_argument("--prime", type=int, choices=(2, 3), required=True)
    p.add_argument("--work", type=Path, required=True)
    p.add_argument("--rank-shard", type=Path, action="append", required=True)
    p.add_argument("--exact-shard", type=Path, action="append", default=[])
    p.add_argument("--start", type=int, default=0)
    p.add_argument("--stop", type=int)
    p.add_argument("--jobs", type=int, default=1)
    p.add_argument("--timeout", type=int, default=240)
    a = p.parse_args()
    r = run(a.lean, a.lab, a.rank_generated, a.exact_generated, a.prime, a.work,
            a.rank_shard, a.start, a.stop, a.jobs, a.timeout, a.exact_shard)
    print(json.dumps({"prime": a.prime, "range": r["chunk_range"],
                      "qualified_shard": r["qualified_shard"], "qualified_full_input": r["qualified_full_input"],
                      "receipt": str(a.work / "receipt.json")}))
    raise SystemExit(0 if r["qualified_full_input"] or (
        r["qualified_shard"] and (a.start != 0 or a.stop is not None)) else 1)
