#!/usr/bin/env python3
"""Replay the exact archived OMA imports and the three Dec 29 follow-up modules.

Root theorem remains admitted; the leaf axiom audit is checked independently.
Run from any cwd. A failing module is recorded and causes a nonzero exit.
"""
import argparse
import concurrent.futures
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tempfile
import zipfile

LAB = Path(__file__).resolve().parents[1]
PARENT = 'R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H2_R1'
DEP_NAMES = ['S_wp_hodge_conjecture', 'R_wp_hodge_conjecture_R3',
             'R_wp_hodge_conjecture_R3_H2_R1',
             'R_wp_hodge_conjecture_R3_H2_R1_H3_R2', PARENT]
PREFIX = 'wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.'
TARGETS = {
    PREFIX + 'H1.R1.lean': 'OMA.' + PARENT + '_H1_R1.main',
    PREFIX + 'H2.R1.lean': 'OMA.' + PARENT + '_H2_R1.main',
    PREFIX + 'H33.lean': 'OMA.solution',
}
ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}


def sha(b):
    return hashlib.sha256(b).hexdigest()


def run(args, cwd, timeout=300, env=None):
    p = subprocess.run(args, cwd=cwd, env=env, capture_output=True, text=True,
                       timeout=timeout)
    return {'exit_code': p.returncode, 'output': p.stdout + p.stderr}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--project', type=Path, required=True)
    parser.add_argument('--lake', default='lake')
    parser.add_argument('--receipt', type=Path, required=True)
    parser.add_argument('--workers', type=int, default=3)
    a = parser.parse_args()
    project = a.project.resolve()
    manifest = json.loads((LAB / 'witnesses/oma-dec29-complete-input-manifest.json').read_text())
    records = {r['file']: r for r in manifest['files']}
    version = subprocess.check_output([a.lake, 'env', 'lean', '--version'], cwd=project, text=True).strip()
    if 'version 4.35.0' not in version:
        raise SystemExit(f'Unexpected Lean version: {version}')
    receipt = {'toolchain': version, 'root_is_admitted': True, 'dependencies': [], 'leaves': []}
    with tempfile.TemporaryDirectory(prefix='wst-oma-dec29b-') as tmp:
        build = Path(tmp)
        def lean(args, cwd=project):
            # Preserve Lake's mathlib search path and prepend the exact rebuilt imports.
            return run([a.lake, 'env', 'bash', '-c',
                        'export LEAN_PATH="$1:$LEAN_PATH"; shift; cd "$1"; shift; exec lean "$@"',
                        'bash', str(build), str(cwd), *map(str, args)], project)
        for name in DEP_NAMES:
            rec = records[name + '.lean']
            archive = LAB / 'witnesses' / rec['archive']
            if sha(archive.read_bytes()) != rec['archive_sha256']:
                raise ValueError(f'Archive hash mismatch: {archive}')
            with zipfile.ZipFile(archive) as z:
                data = z.read(rec['file'])
            if sha(data) != rec['sha256']:
                raise ValueError(f'Import hash mismatch: {name}')
            path = Path('OMAStatements' if name.startswith('S_') else 'OMAReductions') / (name + '.lean')
            (build / path).parent.mkdir(exist_ok=True)
            (build / path).write_bytes(data)
            result = lean(['-o', path.with_suffix('.olean'), path], build)
            receipt['dependencies'].append({'module': str(path), 'sha256': sha(data), **result})
            if result['exit_code']:
                a.receipt.write_text(json.dumps(receipt, indent=2) + '\n')
                return 1
        def leaf(item):
            name, target = item
            source = LAB / 'lean/drafts' / name
            data = source.read_bytes()
            # Each delivered source contains its own explicit target audit.
            # Compile the exact canonical file, not a rewritten replay copy.
            result = lean([source], build)
            reports = re.findall(r"'" + re.escape(target) + r"' depends on axioms: \[([^\]]*)\]", result['output'])
            no_axioms = f"'{target}' does not depend on any axioms" in result['output']
            axiom_pass = (bool(reports) or no_axioms) and all(set(x.split(', ')) <= ALLOWED for x in reports)
            return {'file': str(source.relative_to(LAB)), 'sha256': sha(data),
                    'target': target, 'axiom_audit_pass': axiom_pass, **result}
        with concurrent.futures.ThreadPoolExecutor(max_workers=a.workers) as pool:
            receipt['leaves'] = list(pool.map(leaf, TARGETS.items()))
    a.receipt.write_text(json.dumps(receipt, indent=2) + '\n')
    for r in receipt['leaves']:
        print(r['file'], r['sha256'], r['exit_code'], r['axiom_audit_pass'])
    return int(not all(r['exit_code'] == 0 and r['axiom_audit_pass'] for r in receipt['leaves']))


if __name__ == '__main__':
    raise SystemExit(main())
