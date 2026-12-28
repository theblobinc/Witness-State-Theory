"""Exact independent replay of the Fermat totient/age and residue-carry profiles."""
import argparse
import hashlib
import json
from math import gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

def run(frontier: Path) -> dict:
    raw = frontier.read_bytes()
    rows = json.loads(raw)
    results = []
    for row in rows:
        m, a = row["degree"], row["representative"]
        assert len(a) == 6 and all(0 < x < m for x in a) and sum(a) == 3 * m
        units = [u for u in range(m) if gcd(u, m) == 1]
        age = [sum(t * x % m for x in a) for t in range(m)]
        assert all(age[u] == 3 * m for u in units)
        assert all(v % m == 0 for v in age)
        shifts = []
        for t in range(m):
            endpoints = [u for u in units if gcd(u + t, m) == 1]
            carries = {
                sum(((u*x % m) + (t*x % m)) // m for x in a)
                for u in endpoints
            }
            assert not endpoints or carries == {age[t] // m}
            # In these even conductors the CRT permits every even shift:
            # odd prime factors exclude at most two residues, and 2
            # excludes just the zero residue when t is even.
            if m % 2 == 0:
                assert bool(endpoints) == (t % 2 == 0)
            shifts.append({"t": t, "age": age[t] // m,
                           "unit_endpoint_count": len(endpoints),
                           "carry": next(iter(carries)) if carries else None})
        results.append({"degree": m, "representative": a,
                        "totient": len(units), "balanced_units": len(units),
                        "endpoint_pairs": sum(r["unit_endpoint_count"] for r in shifts),
                        "steps": shifts})
    return {"schema": "wst-fermat-totient-flux-v1",
            "frontier_sha256": hashlib.sha256(raw).hexdigest(),
            "records": results,
            "scope": "Exact arithmetic only; no algebraic cycle, rank or correspondence follows."}

if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--frontier", type=Path,
                   default=ROOT / "witnesses/extended-chain-frontier.json")
    p.add_argument("--json-out", type=Path, required=True)
    args = p.parse_args()
    result = run(args.frontier)
    args.json_out.write_text(json.dumps(result, indent=2) + "\n")
    print("records", len(result["records"]),
          "unit checks", sum(r["totient"] for r in result["records"]),
          "endpoint checks", sum(r["endpoint_pairs"] for r in result["records"]))
