#!/usr/bin/env python3
"""GLN-style line-based declaration census for the L2S / OMA wp-hodge corpus.
Stdlib only. Usage: l2s_census.py <root> <area> <out.jsonl>
Per .lean file: declarations (theorem/lemma/def/structure/class/instance/abbrev),
H-hypothesis defs (def H<k>), sorry/admit counts, import edges (intra-corpus
module names resolved to file paths where possible), size, sha256.
"""
import os, re, sys, json, hashlib

DECL_RE = re.compile(r'^\s*(?:private\s+|protected\s+|noncomputable\s+|unsafe\s+|partial\s+)*'
                     r'(theorem|lemma|def|structure|class|instance|abbrev|axiom)\s+([A-Za-z0-9_\'\.]+)')
HDEF_RE = re.compile(r'^\s*(?:private\s+)?def\s+(H\d+)\b')
IMPORT_RE = re.compile(r'^\s*import\s+([A-Za-z0-9_\.]+)')
SORRY_RE = re.compile(r'\bsorry\b')
ADMIT_RE = re.compile(r'\badmit\b')

def census_file(path, root):
    data = open(path, 'rb').read()
    sha = hashlib.sha256(data).hexdigest()
    text = data.decode('utf-8', errors='replace')
    decls = []
    imports = []
    sorry = 0; admit = 0
    in_block = False
    for ln in text.splitlines():
        s = ln.strip()
        # crude block-comment tracking for /- ... -/ (not nested-aware)
        if in_block:
            if '-/' in ln: in_block = False
            continue
        if s.startswith('/-') and '-/' not in s[2:]:
            in_block = True
            continue
        code = ln.split('--')[0]
        m = IMPORT_RE.match(code)
        if m: imports.append(m.group(1))
        m = DECL_RE.match(code)
        if m: decls.append({'kind': m.group(1), 'name': m.group(2)})
        if HDEF_RE.match(code): pass  # already counted as def; flagged below
        sorry += len(SORRY_RE.findall(code))
        admit += len(ADMIT_RE.findall(code))
    hdefs = sorted(set(re.findall(r'^\s*(?:private\s+)?def\s+(H\d+)\s*:', text, flags=re.M)))
    rel = os.path.relpath(path, root)
    return {'path': rel, 'bytes': len(data), 'sha256': sha,
            'declarations': decls, 'n_declarations': len(decls),
            'h_hypotheses': hdefs, 'sorry': sorry, 'admit': admit,
            'imports': imports}

def main():
    root, area, outp = sys.argv[1], sys.argv[2], sys.argv[3]
    rows = []
    for dp, dn, fn in os.walk(root):
        dn.sort()
        for f in sorted(fn):
            if f.endswith('.lean'):
                rows.append(census_file(os.path.join(dp, f), root))
    # resolve import edges: OMA files import each other by module names like
    # OMAReductions.<...> or by plain names; record raw import strings and
    # count how many resolve to a file in the set by basename stem.
    stems = {}
    for r in rows:
        stem = os.path.splitext(os.path.basename(r['path']))[0]
        stems.setdefault(stem, []).append(r['path'])
    edges = 0; intra = 0
    for r in rows:
        r['area'] = area
        for imp in r['imports']:
            edges += 1
            tail = imp.split('.')[-1]
            if tail in stems: intra += 1
    with open(outp, 'w') as fh:
        for r in rows:
            fh.write(json.dumps(r) + '\n')
    kinds = {}
    tot_decl = 0; sorry_files = []
    for r in rows:
        tot_decl += r['n_declarations']
        for d in r['declarations']:
            kinds[d['kind']] = kinds.get(d['kind'], 0) + 1
        if r['sorry'] or r['admit']:
            sorry_files.append({'path': r['path'], 'sorry': r['sorry'], 'admit': r['admit']})
    summary = {'area': area, 'files': len(rows), 'bytes': sum(r['bytes'] for r in rows),
               'declarations': tot_decl, 'decl_kinds': kinds,
               'import_edges_total': edges, 'import_edges_intra_by_basename': intra,
               'sorry_files': sorry_files}
    print(json.dumps(summary, indent=1))

if __name__ == '__main__':
    main()
