#!/usr/bin/env python3
"""KILL_REGISTRY pre-flight signature check (Tier 0b, WST Expansion Programme).

MIT, (c) Us / TBI Contracting Inc., 2026-12-25.
A lab run calls this BEFORE spending compute on a candidate ansatz:
  kill_check.py --family "near-crossing separator" [--object X] [--registry PATH]
  kill_check.py selftest
Match = same family (case-insensitive substring both ways) and, if --object
given, that object appears in the entry's signature objects (or the entry
has no objects list). Exit 0 = clear, 2 = MATCH (abort pre-flight unless the
entry's scope note leaves a conditioned form open -- the scope is printed),
3 = registry unreadable.
"""
import argparse, json, sys, os

DEFAULT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "kill-registry", "KILL_REGISTRY.json")

def load(path):
    with open(path) as f: return json.load(f)

def find(reg, family, obj=None):
    fam = family.strip().lower(); hits = []
    for e in reg.get("entries", []):
        ef = (e.get("signature", {}).get("family") or "").lower()
        if e.get("match_policy") == "exact_family_and_objects":
            if fam != ef and fam != str(e.get("id", "")).casefold():continue
            objs = e.get("signature", {}).get("objects") or []
            if objs and (not obj or obj not in objs):continue
            hits.append(e)
            continue
        if fam and ((ef and (fam in ef or ef in fam)) or fam == str(e.get("id", "")).casefold()):
            objs = e.get("signature", {}).get("objects") or []
            if obj and objs and obj not in objs: continue
            hits.append(e)
    return hits

def selftest():
    reg = load(DEFAULT)
    hits = find(reg, "near-crossing separator")
    assert hits and hits[0]["id"] == "COLLATZ-NEAR-CROSSING-SEPARATOR", hits
    assert find(reg, "some brand new family xyz") == []
    print(f"selftest PASS: registry v{reg.get('version')} ({len(reg['entries'])} entries); known KILL matched, novel family clear")
    return 0

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--family"); ap.add_argument("--object", dest="obj")
    ap.add_argument("--registry", default=DEFAULT); ap.add_argument("cmd", nargs="?", default=None)
    a = ap.parse_args()
    if a.cmd == "selftest": return selftest()
    if not a.family: ap.error("--family required (or 'selftest')")
    try: reg = load(a.registry)
    except Exception as ex: print(f"REGISTRY UNREADABLE: {ex}"); return 3
    hits = find(reg, a.family, a.obj)
    if not hits:
        print(f"CLEAR: no KILL_REGISTRY entry matches family={a.family!r}; history_complete={reg.get('history_complete', True)} (known records only)"); return 0
    for e in hits:
        print(f"MATCH {e['id']} [{e['verdict']}] lab={e['lab']}\n  claim: {e['claim']}\n  scope: {e['scope']}\n  source: {e['source']}")
    return 2

if __name__ == "__main__":
    sys.exit(main())
