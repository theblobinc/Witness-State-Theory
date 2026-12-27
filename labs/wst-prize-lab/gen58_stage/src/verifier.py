"""Exact verifier for Kaggle Santa 2026 Elf Calculator. Ground truth (Python).
Spec: 48 regs 0-47; positive ints only; per-puzzle value_limit; ops + - * / (exact);
undefined regs unreadable; sources read before dest overwrite; sources may overlap / be equal;
targets credited once produced and stay credited after overwrite; starting values that are
targets count as covered; max 4096 instructions; max 131072 UTF-8 bytes per program cell.
"""
import json

OPS = {"+", "-", "*", "/"}
MAX_INS = 4096
MAX_BYTES = 131072
NREG = 48

class Invalid(Exception):
    pass

def verify_program(starting_values, targets, value_limit, program):
    """program: list of [op, a, b, dest]. Returns dict(valid, covered, missing, steps, reason)."""
    if not isinstance(program, list):
        raise Invalid("program not a list")
    if len(program) > MAX_INS:
        raise Invalid(f"too many instructions: {len(program)}")
    cell = json.dumps(program, separators=(",", ":"))
    if len(cell.encode("utf-8")) > MAX_BYTES:
        raise Invalid("program cell too many bytes")
    regs = [None] * NREG
    for i, v in enumerate(starting_values):
        if i >= NREG:
            raise Invalid("too many starting values")
        if not isinstance(v, int) or isinstance(v, bool) or v <= 0 or v > value_limit:
            raise Invalid(f"bad starting value {v}")
        regs[i] = v
    target_set = set(targets)
    covered = set(v for v in regs if v is not None and v in target_set)
    for step, ins in enumerate(program):
        if not (isinstance(ins, list) and len(ins) == 4):
            raise Invalid(f"step {step}: instruction not 4-array")
        op, a, b, d = ins
        if op not in OPS:
            raise Invalid(f"step {step}: bad op {op!r}")
        for r in (a, b, d):
            if not isinstance(r, int) or isinstance(r, bool) or not (0 <= r < NREG):
                raise Invalid(f"step {step}: bad register {r!r}")
        va, vb = regs[a], regs[b]  # read both before overwrite
        if va is None or vb is None:
            raise Invalid(f"step {step}: read of undefined register")
        if op == "+":
            res = va + vb
        elif op == "-":
            res = va - vb
        elif op == "*":
            res = va * vb
        else:
            if vb == 0 or va % vb != 0:
                raise Invalid(f"step {step}: inexact division")
            res = va // vb
        if res <= 0:
            raise Invalid(f"step {step}: non-positive result {res}")
        if res > value_limit:
            raise Invalid(f"step {step}: value {res} exceeds limit {value_limit}")
        regs[d] = res
        if res in target_set:
            covered.add(res)
    missing = target_set - covered
    return {"valid": not missing, "covered": sorted(covered), "missing": sorted(missing),
            "steps": len(program)}

def load_submission_csv(path):
    """Load a submission CSV as an ordered row list, BEFORE any dict conversion.
    Hardening (adopted directive 2026-12-21, item B):
    - duplicate id -> Invalid (never a silent dict overwrite)
    - each program cell, as serialized in the CSV field itself, must be
      <= MAX_BYTES UTF-8 bytes (in addition to the reserialized check in
      verify_program).
    Returns list of (id, program_list, cell_bytes)."""
    import csv as _csv
    _csv.field_size_limit(1 << 24)
    rows = []
    seen = set()
    with open(path, newline="", encoding="utf-8") as f:
        rdr = _csv.DictReader(f)
        if rdr.fieldnames != ["id", "program"]:
            raise Invalid(f"bad header: {rdr.fieldnames}")
        for row in rdr:
            pid = row["id"]
            if pid in seen:
                raise Invalid(f"duplicate id in submission: {pid}")
            seen.add(pid)
            cell = row["program"]
            nb = len(cell.encode("utf-8"))
            if nb > MAX_BYTES:
                raise Invalid(f"{pid}: serialized CSV program cell {nb} bytes > {MAX_BYTES}")
            rows.append((pid, json.loads(cell), nb))
    return rows

def verify_submission_csv(path, puzzles):
    """Full-file verification straight from the CSV on disk (duplicate-safe,
    serialized-cell byte limit enforced). Returns verify_submission result
    plus max_cell_bytes."""
    rows_list = load_submission_csv(path)
    rows = {pid: prog for pid, prog, _ in rows_list}
    res = verify_submission(puzzles, rows)
    if res.get("valid"):
        res["max_cell_bytes"] = max(nb for _, _, nb in rows_list)
        res["n_rows"] = len(rows_list)
    return res

def verify_submission(puzzles, rows):
    """puzzles: {id: (starting, targets, limit)}; rows: {id: program}. Full-file check."""
    expected = {f"scored_{i:04d}" for i in range(1, 1001)}
    if set(rows) != expected:
        return {"valid": False, "reason": f"id set mismatch: extra={sorted(set(rows)-expected)[:5]} missing={sorted(expected-set(rows))[:5]}"}
    total = 0
    per = {}
    for pid in sorted(expected):
        if pid not in puzzles:
            return {"valid": False, "reason": f"no puzzle data for {pid}"}
        s, t, lim = puzzles[pid]
        try:
            r = verify_program(s, t, lim, rows[pid])
        except Invalid as e:
            return {"valid": False, "reason": f"{pid}: {e}"}
        if not r["valid"]:
            return {"valid": False, "reason": f"{pid}: missing targets {r['missing'][:5]}"}
        per[pid] = r["steps"]
        total += r["steps"]
    return {"valid": True, "total_instructions": total, "per_puzzle": per}
