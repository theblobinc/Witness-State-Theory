#!/usr/bin/env python3
"""gln-main statement census extractor (Python stdlib only).

Reads one family tarball (.tar.gz) in stream mode and emits one JSONL
record per .lean file:
  {path, size, sha256, decls: [{name, kind, stmt}], imports: [...],
   imports_ext: [...], sorry_count, axiom_count}

Extraction method: line-based regular expressions (a census, not a
parser). Declaration kinds: theorem/lemma/def/structure/class/
instance/abbrev, allowing leading attributes @[...] and modifiers
(private/protected/noncomputable/unsafe/partial/irreducible/nonrec)
on the same line. stmt is the declaration's first line, stripped,
truncated to 200 chars. sorry_count counts LINES containing a
standalone `sorry` token (word-boundary match, sorryAx excluded).
axiom_count counts lines beginning with an `axiom` declaration.
imports are `import` module paths whose root segment is a gln-main
top-level root (intra-gln); all other imports go to imports_ext.

Usage: gln_extract.py <tarball> <prefix> <out_jsonl> <progress_file> <roots_csv>
"""
import sys, os, re, json, hashlib, tarfile, time

DECL_RE = re.compile(
    r'^\s*(?:@\[[^\]]*\]\s*)?'
    r'(?:(?:private|protected|noncomputable|unsafe|partial|irreducible|nonrec)\s+)*'
    r'(theorem|lemma|def|structure|class|instance|abbrev)\b'
    r'\s*([^\s:(={]+)?')
IMPORT_RE = re.compile(r'^\s*import\s+(.+)$')
SORRY_RE = re.compile(r"(?<![A-Za-z0-9_'])sorry(?![A-Za-z0-9_'])")
AXIOM_RE = re.compile(r'^\s*axiom\s')


def process(path, data, roots):
    text = data.decode('utf-8', errors='replace')
    decls = []
    imports = []
    imports_ext = []
    sorry = 0
    axioms = 0
    for line in text.splitlines():
        if SORRY_RE.search(line):
            sorry += 1
        m = DECL_RE.match(line)
        if m:
            kind = m.group(1)
            name = m.group(2) or ''
            if kind == 'class' and name == 'inductive':
                rest = line[m.end():].strip()
                name = rest.split()[0] if rest else ''
            decls.append({'name': name, 'kind': kind,
                          'stmt': line.strip()[:200]})
        im = IMPORT_RE.match(line)
        if im:
            for mod in im.group(1).split():
                root = mod.split('.')[0]
                if root in roots:
                    imports.append(mod)
                else:
                    imports_ext.append(mod)
        if AXIOM_RE.match(line):
            axioms += 1
    return {'path': path, 'size': len(data),
            'sha256': hashlib.sha256(data).hexdigest(),
            'decls': decls, 'imports': imports,
            'imports_ext': imports_ext,
            'sorry_count': sorry, 'axiom_count': axioms}


def main():
    tarball, prefix, out_path, prog_path, roots_csv = sys.argv[1:6]
    roots = set(x for x in roots_csv.split(',') if x)
    n = 0
    ndecl = 0
    t0 = time.time()
    with open(out_path, 'w', encoding='utf-8') as out:
        with tarfile.open(tarball, 'r|gz') as tf:
            for member in tf:
                if not member.isfile() or not member.name.endswith('.lean'):
                    continue
                f = tf.extractfile(member)
                if f is None:
                    continue
                data = f.read()
                name = member.name
                if name.startswith('./'):
                    name = name[2:]
                path = (prefix + '/' + name) if prefix else name
                rec = process(path, data, roots)
                ndecl += len(rec['decls'])
                out.write(json.dumps(rec, ensure_ascii=False) + '\n')
                n += 1
                if n % 1000 == 0:
                    with open(prog_path, 'w') as pf:
                        json.dump({'files': n, 'decls': ndecl,
                                   'done': False, 'elapsed_s': round(time.time() - t0, 1)}, pf)
    with open(prog_path, 'w') as pf:
        json.dump({'files': n, 'decls': ndecl, 'done': True,
                   'elapsed_s': round(time.time() - t0, 1)}, pf)
    print('DONE files=%d decls=%d' % (n, ndecl))


if __name__ == '__main__':
    main()
