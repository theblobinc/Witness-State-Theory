#!/usr/bin/env python3
"""Rank open OMA reduction leaves for a selected problem and Git ref (v3).

Compared with oma_leaf_triage.py:
  * parses `lemma` and `theorem` hypotheses consistently in both discovery
    and statement extraction;
  * reads all source blobs from one Git ref by default (no HEAD/worktree mix);
  * checks Git command failures rather than silently treating them as empty data;
  * offers explicit `--worktree` mode for local edits.

The ranking is heuristic triage, not a proof search or mathematical verifier.
"""
from __future__ import annotations

import argparse
import json
import hashlib
import os
import re
import subprocess
import sys
from typing import Any

H_STEP_RE = re.compile(
    r'^(?:private\s+)?(?:(?:noncomputable\s+)?(?:def|abbrev|theorem|lemma))\s+(H\d+)\b',
    re.M,
)
DECL_SPLIT_RE = re.compile(
    r'^(?:private\s+)?(?:(?:noncomputable\s+)?(?:def|abbrev|theorem|lemma)\b'
    r'|section\b|end\b|open\b|namespace\b|import\b|attribute\b'
    r'|variable\b|include\b|omit\b|set_option\b|noncomputable\s+section\b)'
    r'.*$',
    re.M,
)
DECL_NAME_RE = re.compile(
    r'^(?:private\s+)?(?:(?:noncomputable\s+)?(?:def|abbrev|theorem|lemma))\s+{}\b',
    re.M,
)

DOMAINS = [
    ('lin_alg', [r'\bfinrank\b', r'\bDual\b', r'\bSubmodule\b', r'\bLinearEquiv\b',
                 r'\bLinearMap\b', r'\bModule\.End\b', r'\bLinearIndependent\b', r'\bBilinearForm\b']),
    ('arithmetic', [r'\bMvPolynomial\b', r'\bGalois\b', r'\bFrobenius\b', r'\bprime\b',
                    r'\bFintype\b', r'\bAlgebraicIndependent\b', r'\bdecide\b', r'\bCountable\b']),
    ('chains', [r'\bChain\b', r'\bperiod\b', r'\bOffDiagonalTest\b', r'\bAmbientForm\b',
                r'\bsimplex\b', r'\bboundary\b', r'\bIsCycle\b', r'\bhomolog']),
    ('geometry', [r'\bProjAlg\b', r'\bSmoothProj\b', r'\bSmallSupport\b', r'\bHSpace\b',
                  r'\bprojPt\b', r'\bhyperplane\b', r'\bhypersurface\b', r'\bvariety\b', r'\bdivisor\b']),
    ('smooth_analysis', [r'\bContDiff\b', r'\bfderiv\b', r'\bextDeriv\b', r'\bretract\b',
                         r'\bdist\b', r'\bIntegral\b', r'\bMeasure\b', r'\bmeasurable\b',
                         r'\bdimH\b', r'μH', r'\bWirtinger\b', r'\bFourier\b', r'\bSard\b']),
    ('topology', [r'\bIsOpen\b', r'\bIsClosed\b', r'\bIsCompact\b', r'\bhomotopy\b',
                  r'\bContinuousOn\b', r'\bContinuous\b', r'\bhomeomorph', r'\bMapsTo\b',
                  r'\bIsConnected\b', r'\bSimplyConnected\b']),
]
HARD = [
    (r'\bOffDiagonalTest\b', -4, 'period/Hodge-type test in statement'),
    (r'\bperiod\b', -2, 'periods of forms'),
    (r'\bretract|contraction|deform', -3, 'retraction/homotopy contraction demanded'),
    (r'\bdimH\b|μH|\bMeasure\b|\bmeasurable\b', -3, 'geometric measure theory'),
    (r'\bSmoothProj\b', -2, 'needs the smooth-projective hypothesis'),
    (r'\bContDiff\b', -2, 'smoothness bookkeeping'),
    (r'\bhomotopy\b', -2, 'homotopy construction'),
]
EASY = [
    (r'\bfinrank\b', +2, 'rank bookkeeping'),
    (r'\bLinearEquiv\b|\bSubmodule\b|\bModule\.End\b', +2, 'linear algebra primitives'),
]
SUSPICIOUS = [r'\bretract|contraction\b', r'∃ V.*IsOpen V.*∀.*IsCycle', r'\bdeform']


def run_git(repo: str, *args: str) -> str:
    proc = subprocess.run(['git', *args], cwd=repo, capture_output=True, text=True)
    if proc.returncode != 0:
        msg = proc.stderr.strip() or f'git command failed ({proc.returncode})'
        raise RuntimeError(msg)
    return proc.stdout


def read_file(repo: str, rel: str, ref: str, worktree: bool) -> str:
    path = os.path.join(repo, rel)
    if worktree and os.path.isfile(path):
        with open(path, encoding='utf-8', errors='replace') as f:
            return f.read()
    return run_git(repo, 'show', f'{ref}:{rel}')


def strip_comments(code: str) -> str:
    # Lean block comments can nest; this state-machine removes nested comments
    # and line comments without consuming comment-looking text inside strings.
    out: list[str] = []
    i = 0
    depth = 0
    in_string = False
    while i < len(code):
        if depth:
            if code.startswith('/-', i):
                depth += 1
                i += 2
            elif code.startswith('-/', i):
                depth -= 1
                i += 2
            else:
                if code[i] == '\n':
                    out.append('\n')
                i += 1
            continue
        if in_string:
            out.append(code[i])
            if code[i] == '\\' and i + 1 < len(code):
                out.append(code[i + 1])
                i += 2
                continue
            if code[i] == '"':
                in_string = False
            i += 1
            continue
        if code.startswith('/-', i):
            depth = 1
            out.append(" ")  # Keep adjacent tokens separated.
            i += 2
        elif code.startswith('--', i):
            j = code.find('\n', i)
            if j < 0:
                break
            out.append('\n')
            i = j + 1
        elif code[i] == '"':
            in_string = True
            out.append(code[i])
            i += 1
        else:
            out.append(code[i])
            i += 1
    return ''.join(out)


def load_tree(repo: str, problem: str, ref: str, worktree: bool):
    if worktree:
        all_files = run_git(repo, 'ls-files', '--cached', '--others', '--exclude-standard').splitlines()
        all_files = [f for f in all_files if os.path.isfile(os.path.join(repo, f))]
    else:
        all_files = run_git(repo, 'ls-tree', '-r', '--name-only', ref).splitlines()
    redfiles = [f for f in all_files if f.startswith(f'reductions/{problem}.') and f.endswith('.lean')]
    prooffiles = {f for f in all_files if f.startswith(f'proofs/{problem}.') and f.endswith('.lean')}
    steps: dict[str, str] = {}
    content: dict[str, str] = {}
    for f in redfiles:
        name = f[len(f'reductions/{problem}.'):-len('.lean')]
        body = strip_comments(read_file(repo, f, ref, worktree))
        content[name] = body
        for h in sorted(set(H_STEP_RE.findall(body))):
            sid = f'{name}.{h}'
            steps.setdefault(sid, name)
    proved = {f[len(f'proofs/{problem}.'):-len('.lean')] for f in prooffiles}
    reds_of: dict[str, list[str]] = {}
    for name in content:
        m = re.match(r'^(.*)\.R\d+$', name)
        if m:
            reds_of.setdefault(m.group(1), []).append(name)
    return steps, content, proved, reds_of


def extract_statement(sid: str, steps: dict[str, str], content: dict[str, str]) -> str:
    parent, h = steps[sid], sid.rsplit('.', 1)[-1]
    body = content[parent]
    # Match the declaration name anywhere at a line start.
    m = re.search(
        r'^(?:private\s+)?(?:(?:noncomputable\s+)?(?:def|abbrev|theorem|lemma))\s+'
        + re.escape(h) + r'\b', body, re.M)
    if not m:
        return ''
    rest = body[m.start():]
    decls = list(DECL_SPLIT_RE.finditer(rest))
    end = decls[1].start() if len(decls) > 1 else len(rest)
    return rest[:end if end > 0 else len(rest)].strip()


def base_step(reduction: str) -> str:
    m = re.match(r'^(.*)\.R\d+$', reduction)
    return m.group(1) if m else ''


def children_of(reduction: str, steps: dict[str, str]) -> list[str]:
    return [s for s, parent in steps.items() if parent == reduction]


def closure(steps: dict[str, str], proved: set[str], reds_of: dict[str, list[str]]) -> set[str]:
    """Fixed point of the AND/OR reduction graph, not a mathematical proof.

    A parent follows if one available reduction has all nonempty children in
    the current completed set. The caller decides which reductions and proofs
    are trusted; never infer positive completion from counterexamples.
    """
    out = set(proved)
    changed = True
    while changed:
        changed = False
        for parent, alternatives in reds_of.items():
            if parent in out:
                continue
            if any((kids := children_of(r, steps)) and set(kids) <= out
                   for r in alternatives):
                out.add(parent)
                changed = True
    return out


def cascade(sid: str, steps: dict[str, str], proved: set[str], reds_of: dict[str, list[str]]) -> int:
    baseline = closure(steps, proved, reds_of)
    return len(closure(steps, baseline | {sid}, reds_of) - baseline - {sid})


def evidence_manifest(repo: str, problem: str, ref: str, filename: str,
                      steps: dict[str, str], content: dict[str, str]) -> tuple[set[str], dict[str, list[str]]]:
    """Restrict closure to explicitly attested, hash-matched source files.

    This authenticates the source selection, not a Lean execution receipt.
    Manifest attestations must be independently checked by the operator.
    """
    def git_hash(path: str) -> str:
        proc = subprocess.run(['git', 'show', f'{ref}:{path}'], cwd=repo, capture_output=True)
        if proc.returncode != 0:
            raise ValueError(f'attested file absent: {path}')
        return hashlib.sha256(proc.stdout).hexdigest()

    with open(filename, encoding='utf-8') as fh:
        data = json.load(fh)
    commit = run_git(repo, 'rev-parse', '--verify', ref + '^{commit}').strip()
    if data.get('problem') != problem or data.get('commit') != commit:
        raise ValueError('manifest problem or commit mismatch')
    good: set[str] = set()
    allowed: dict[str, list[str]] = {}
    for kind, root, candidates in [('proofs', 'proofs', steps), ('reductions', 'reductions', content)]:
        rows = data.get(kind, {})
        if not isinstance(rows, dict):
            raise ValueError(f'{kind}: expected map of step id to SHA256')
        for sid, digest in rows.items():
            if sid not in candidates:
                raise ValueError(f'attested unknown {kind} step: {sid}')
            if git_hash(f'{root}/{problem}.{sid}.lean') != digest:
                raise ValueError(f'attested file hash mismatch: {sid}')
            if kind == 'proofs':
                good.add(sid)
            else:
                parent = base_step(sid)
                if parent:
                    allowed.setdefault(parent, []).append(sid)
    return good, allowed


def classify(stmt: str):
    profile = [name for name, pats in DOMAINS if any(re.search(p, stmt) for p in pats)]
    score, notes = 0, []
    for pat, delta, why in HARD + EASY:
        if re.search(pat, stmt):
            score += delta
            notes.append(('+' if delta > 0 else '') + f'{delta} {why}')
    if stmt and len(stmt) < 400:
        score += 1
    elif len(stmt) > 1200:
        score -= 1
    if re.search(r'n\s*≤\s*\d{2,}', stmt):
        score += 1
        notes.append('+1 bounded ambient (n ≤ cutoff)')
    suspicious = any(re.search(p, stmt, re.S) for p in SUSPICIOUS)
    return profile, score, notes, suspicious


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--repo', default='.', help='open-math-agents checkout')
    ap.add_argument('--problem', default='wp-hodge-conjecture')
    ap.add_argument('--ref', default='HEAD', help='Git ref used consistently for tree and blobs (default HEAD)')
    ap.add_argument('--worktree', action='store_true', help='read present working-tree files instead of ref blobs')
    ap.add_argument('--evidence-manifest', help='optional operator-attested proof and reduction SHA256 map for exact Git commit (not allowed in worktree mode)')
    ap.add_argument('--top', type=int, default=25)
    ap.add_argument('--all', action='store_true')
    ap.add_argument('--show', metavar='STEP')
    ap.add_argument('--json', action='store_true')
    args = ap.parse_args()

    try:
        steps, content, proved, reds_of = load_tree(args.repo, args.problem, args.ref, args.worktree)
        if args.evidence_manifest:
            if args.worktree:
                raise ValueError('evidence manifest cannot be combined with --worktree')
            proved, reds_of = evidence_manifest(args.repo, args.problem, args.ref,
                                               args.evidence_manifest, steps, content)
    except (OSError, RuntimeError, ValueError, TypeError, AttributeError) as e:
        print(f'error: {e}', file=sys.stderr)
        return 2

    evidence_mode = "operator_attested_hash_matched" if args.evidence_manifest else "filename_heuristic_unverified"
    completed = closure(steps, proved, reds_of)
    open_leaves = [s for s in sorted(steps) if s not in completed and s not in reds_of]
    internal_open = [s for s in sorted(steps) if s not in completed and s in reds_of]
    rows: list[dict[str, Any]] = []
    for sid in open_leaves:
        stmt = extract_statement(sid, steps, content)
        profile, score, notes, suspicious = classify(stmt)
        siblings = [s for s in steps if steps[s] == steps[sid]]
        proved_siblings = sum(1 for s in siblings if s in completed)
        rows.append(dict(id=sid, evidence_mode=evidence_mode, domains=profile, score=score, notes=notes,
                         suspicious=suspicious, parse_ok=bool(stmt), length=len(stmt),
                         stmt=stmt, n_siblings=len(siblings), siblings_proved=proved_siblings,
                         cascade=cascade(sid, steps, completed, reds_of)))

    if args.show:
        target = args.show.removeprefix(args.problem + '.')
        for row in rows:
            if row['id'] == target:
                print(f"== {row['id']} (score {row['score']}, cascade {row['cascade']}, "
                      f"{', '.join(row['domains']) or 'plain'})\n")
                print(row['stmt'] or '[statement parser found no declaration]')
                return 0
        print(f'not an open leaf: {target}', file=sys.stderr)
        return 1

    if args.json:
        print(json.dumps(rows, indent=2))
        return 0

    print(f'problem: {args.problem}   ref: {args.ref}   steps: {len(steps)}   direct evidence: {len(proved)}  graph-completed: {len(completed)}  mode: {evidence_mode}'
          f'   open leaves: {len(open_leaves)}   open but split further: {len(internal_open)}\n')
    rows.sort(key=lambda r: (-(r['cascade']), -r['score'], r['length']))
    shown = rows if args.all else rows[:args.top]
    hdr = f"{'score':>5} {'casc':>4} {'sib':>4} {'parse':>5}  {'leaf':<62} domains"
    print(hdr)
    print('-' * len(hdr))
    for row in shown:
        flag = ' *CHECK*' if row['suspicious'] else ''
        sib = f"{row['siblings_proved']}/{row['n_siblings']-1}"
        parse = 'yes' if row['parse_ok'] else 'NO'
        print(f"{row['score']:>5} {row['cascade']:>4} {sib:>4} {parse:>5}  "
              f"{row['id'].replace(args.problem+'.',''):<62}"
              f"{'+'.join(row['domains']) or 'plain'}{flag}")
    print('\n(casc = graph completions if this leaf were proved; *CHECK* = possible counterexample target)')
    print('Not a Lean verifier; filename heuristic and operator attestations require independent kernel audit.')
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
