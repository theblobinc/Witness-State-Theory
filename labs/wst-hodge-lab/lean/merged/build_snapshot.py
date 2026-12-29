#!/usr/bin/env python3
"""Create the Hodge lab's exact tracked-source mirror and equation-source index.

Run from the canonical Hodge lab or from lean/merged. This never modifies the
original sources, never concatenates Lean modules, and excludes merged itself.
The generated source catalogue is a transcription, not a theorem verifier.
"""
import bisect
import collections
import hashlib
import json
import pathlib
import re
import shutil
import subprocess
import textwrap
import unicodedata

MERGED = pathlib.Path(__file__).resolve().parent
LAB = MERGED.parent.parent


def git(*args):
    return subprocess.check_output(['git', '-C', str(LAB), *args])


def sha(data):
    return hashlib.sha256(data).hexdigest()


def write(path, text):
    path.write_text(text, encoding='utf-8')


def markdown(s):
    return s.replace('|', r'\|').replace('\n', ' ').strip()


def summary(source):
    # A leading module-doc title is preferred. Otherwise show real declaration
    # names, avoiding fabricated prose when source documentation is absent.
    docs = re.findall(r'/\-!([\s\S]*?)-/', source)
    for block in docs[:2]:
        for line in block.splitlines():
            line = line.strip().lstrip('#').strip()
            if line and not line.startswith(('Copyright', 'All rights', 'Authors:', 'Released under')):
                title = line[:180]
                break
        else:
            continue
        break
    else:
        title = ''
    stripped = re.sub(r'/\-[\s\S]*?-/', '', source)
    stripped = re.sub(r'--[^\n]*', '', stripped)
    names = re.findall(r'(?m)^\s*(?:(?:private|protected|noncomputable|unsafe|partial)\s+)*(?:theorem|lemma|def|abbrev|structure|inductive|class|axiom)\s+([^\s:(\[{]+)', stripped)
    namespace = re.findall(r'(?m)^\s*namespace\s+([^\s]+)',stripped)
    return title, names, namespace[:2]


MATH_DELIM = re.compile(r'(?<!\\)\$\$([\s\S]+?)(?<!\\)\$\$|\\\[([\s\S]+?)\\\]|\\\(([\s\S]+?)\\\)|(?<![\\$])\$(?!\$)([^\n$]+?)(?<!\\)\$(?!\$)')
FENCE = re.compile(r'(?m)^\s*(`{3,}|~{3,})([^\n]*)\n([\s\S]*?)^\s*\1\s*$', re.M)
INLINE_CODE = re.compile(r'(?<!`)`([^`\n]+)`(?!`)')
MATH_SIGNAL = re.compile(r'\\(?:frac|sum|prod|int|binom|operatorname|mathbb|sqrt|leq?|geq?|equiv|times|to|alpha|beta|Pi|zeta)\b|[∑∏∫∈∉≠≤≥≡⇔↔→⊗⊕∩∪√∂∞ℚℤℂ]|(?:[A-Za-z0-9_)\]]\s*(?:=|<=|>=|:=)\s*[^=])')
NOT_MATH = re.compile(r'^(?:https?://|git\s|cd\s|python\d?\s|pip\s|sudo\s|lake\s|lean\s|curl\s|sha256sum\s|export\s|set\s+-|echo\s|[{}\[\]]\s*$|[\w.-]+\.(?:py|lean|json|md|zip|log)\s*$)',re.I)


def equation_like(x):
    return bool(MATH_SIGNAL.search(x) and not NOT_MATH.search(x.strip()) and len(x.strip()) <= 1800)


def expressions(path, data):
    s = data.decode('utf-8', errors='replace')
    lines = [m.start() for m in re.finditer('\n',s)]
    found = []
    spans = []
    def put(start, end, kind, source, expr):
        if expr.strip() and not any(start < b and end > a for a,b in spans):
            spans.append((start,end))
            found.append(dict(path=path,line=bisect.bisect_right(lines,start)+1,
                              end_line=bisect.bisect_right(lines,max(start,end-1))+1,
                              kind=kind,source=source,expression=expr))
    # Fenced source is not scanned as prose. Preserve explicit math fences and
    # selected equation-bearing lines in other non-programming fences.
    fenced = list(FENCE.finditer(s))
    for f in fenced:
        lang = f.group(2).strip().lower().split(' ')[0]
        if lang in ('math','latex','tex'):
            put(f.start(),f.end(),'math-fence',f.group(0),f.group(3))
        elif lang in ('','text','plain','plaintext'):
            for m in re.finditer(r'(?m)^.*\S.*$',f.group(3)):
                if equation_like(m.group(0)):
                    st=f.start(3)+m.start();en=f.start(3)+m.end()
                    put(st,en,'math-like-fenced-line',m.group(),m.group())
    def outside(start,end):
        return not any(start < f.end() and end > f.start() for f in fenced)
    for m in MATH_DELIM.finditer(s):
        if outside(m.start(),m.end()):
            x=next(g for g in m.groups() if g is not None)
            put(m.start(),m.end(),'display-or-inline-math',m.group(),x)
    for m in INLINE_CODE.finditer(s):
        if outside(m.start(),m.end()) and equation_like(m.group(1)):
            put(m.start(),m.end(),'math-like-inline-code',m.group(),m.group(1))
    # Include equation-like standalone lines that are neither prose paragraphs
    # nor fenced programming commands; this is deliberately heuristic.
    for m in re.finditer(r'(?m)^\s*(?:[-*]\s+)?[^\n]{2,240}$',s):
        x=m.group().strip()
        if outside(m.start(),m.end()) and equation_like(x) and not x.startswith(('#','|','>','[')):
            if re.match(r'^(?:[A-Za-z][\w_]*(?:\([^)]{0,40}\))?\s*(?:=|:=|≤|≥|≡)|[∑∏∫])',x):
                put(m.start(),m.end(),'math-like-standalone-line',m.group(),m.group())
    return sorted(found,key=lambda q:(q['line'],q['end_line'],q['kind']))


UNICODE = {'α':'alpha','β':'beta','γ':'gamma','δ':'delta','ε':'epsilon','ζ':'zeta','η':'eta','θ':'theta','λ':'lambda','μ':'mu','ν':'nu','π':'pi','ρ':'rho','σ':'sigma','τ':'tau','φ':'phi','χ':'chi','ψ':'psi','ω':'omega','Γ':'Gamma','Δ':'Delta','Σ':'Sigma','Π':'Pi','Ω':'Omega','ℚ':'Q','ℤ':'Z','ℂ':'C','ℝ':'R','ℕ':'N','∑':'sum','∏':'prod','∫':'int','∈':' in ','∉':' notin ','≠':'!=','≤':'<=','≥':'>=','≡':' equiv ','→':' -> ','↔':' <-> ','⇔':' <=> ','⊗':' tensor ','⊕':' direct_sum ','∩':' intersect ','∪':' union ','√':'sqrt','∂':'partial','∞':'infty','−':'-','×':'*','·':'*','–':'-','—':'--','’':"'",'“':'"','”':'"','⁻':'-','¹':'^1','²':'^2','³':'^3'}


def ascii_math(x):
    x=''.join(UNICODE.get(c,c) for c in x)
    return unicodedata.normalize('NFKD',x).encode('ascii','backslashreplace').decode('ascii')


def catalogue(entries, revision):
    out=[r'\documentclass[10pt]{article}',r'\usepackage[OT1]{fontenc}',r'\usepackage[margin=0.65in]{geometry}',r'\usepackage[hidelinks]{hyperref}',r'\usepackage{verbatim}',r'\setlength{\parindent}{0pt}',r'\begin{document}',r'\section*{Hodge lab: equation source catalogue}',
         'Snapshot '+revision+r'\\',
         f'{len(entries)} extracted expressions from tracked documentation. This is a source transcription, not a proof or a completeness claim. Explicit math delimiters are indexed; math-like code and standalone lines are heuristic. Exact UTF-8 is retained in equation-index.json; printable ASCII and line wrapping are used in this PDF-oriented source.',r'\small']
    for name, group in __import__('itertools').groupby(entries,key=lambda e:e['path']):
        out += [r'\par\medskip\noindent\textbf{\detokenize{'+name+r'}}\par',r'\begin{verbatim}']
        for e in group:
            out.append(f"L{e['line']}-{e['end_line']} | {e['kind']}")
            for line in ascii_math(e['expression']).splitlines():
                # Do not allow a copied environment terminator to close verbatim.
                for chunk in textwrap.wrap(line,width=100,replace_whitespace=False,drop_whitespace=False,break_long_words=True,break_on_hyphens=False) or ['']:
                    out.append(chunk.replace(r'\end{verbatim}',r'\end {verbatim}'))
            out.append('')
        out += [r'\end{verbatim}']
    out += [r'\end{document}']
    return '\n'.join(out)+'\n'


def main():
    revision=git('rev-parse','HEAD').decode().strip()
    prefix=git('rev-parse','--show-prefix').decode().strip()
    tracked=[x.decode() for x in git('ls-files','-z').split(b'\0') if x]
    tracked=sorted(x for x in tracked if not x.startswith('lean/merged/'))
    dirty=set(git('diff','--name-only','-z','HEAD','--','.').decode().split('\0'))
    srcpaths=[x for x in tracked if pathlib.Path(x).suffix.lower() in ('.lean','.tex','.ltx','.latex','.bib','.sty','.cls')]
    docpaths=[x for x in tracked if x.startswith('docs/') and x.endswith('.md') or x in ('README.md','STATE.md')]
    records=[]; infos=[]; docrecords=[]; entries=[]
    for name in srcpaths:
        # Copy actual in-repository source. Refuse dirty source inputs rather than
        # silently capturing an uncommitted change into a published mirror.
        if name in dirty or (prefix+name) in dirty:
            raise RuntimeError('Source modified relative to HEAD: '+name)
        source=LAB/name; data=source.read_bytes()
        dest=MERGED/'sources'/name
        dest.parent.mkdir(parents=True,exist_ok=True)
        if dest.exists() and dest.read_bytes()!=data:
            raise RuntimeError('Existing mirror conflicts: '+str(dest))
        dest.write_bytes(data)
        assert sha(dest.read_bytes())==sha(data)
        rec=dict(original=name,copy='sources/'+name,bytes=len(data),sha256=sha(data))
        records.append(rec)
        if name.endswith('.lean'):
            title,names,ns=summary(data.decode('utf-8',errors='replace'))
            infos.append((rec,title,names,ns))
    for name in docpaths:
        # Use committed bytes for documentation; no untracked drafts are published.
        data=git('show',revision+':'+prefix+name)
        extracted=expressions(name,data)
        docrecords.append(dict(path=name,sha256=sha(data),expressions=len(extracted)))
        entries.extend(extracted)
    write(MERGED/'SOURCE_MANIFEST.json',json.dumps(dict(snapshot=revision,source_count=len(records),files=records,document_count=len(docrecords),documents=docrecords,expression_count=len(entries)),indent=2,ensure_ascii=False)+'\n')
    write(MERGED/'equation-index.json',json.dumps(dict(snapshot=revision,scope='Tracked Markdown docs, README and STATE; math delimited plus heuristic math-like snippets; not a proof attestation',entries=entries),indent=2,ensure_ascii=False)+'\n')
    write(MERGED/'Equation_Source_Catalogue.tex',catalogue(entries,revision))
    index=['# Lean source index','',f'Snapshot: `{revision}`. {len(infos)} exact Lean copies. Titles and declaration hints are mechanically extracted from source, not build or proof-status claims. Draft placement and original qualification receipts govern interpretation.','', '| Copied source | Description / declaration hints |','|---|---|']
    decl=['# Lean declaration locator','', 'Lexical names from the original source (not elaborated names or an axiom audit).', '']
    for rec,title,names,ns in infos:
        desc=title or ('Namespace: '+', '.join(ns) if ns else 'Lean module')
        hint=', '.join(names[:4])
        if hint: desc+='; declarations: '+hint
        index.append(f"| [{rec['original']}]({rec['copy']}) | {markdown(desc)} |")
        decl.extend([f"## [{rec['original']}]({rec['copy']})",'',f"Lexical names ({len(names)}): "+', '.join('`'+n+'`' for n in names),''])
    write(MERGED/'LEAN_SOURCE_INDEX.md','\n'.join(index)+'\n')
    write(MERGED/'LEAN_DECLARATION_INDEX.md','\n'.join(decl)+'\n')
    groups=collections.Counter(str(pathlib.Path(r['original']).parent) for r in records)
    readme=['# Hodge lab — merged research reference','',f'**Source snapshot:** `{revision}`. **{len(records)} exact copied source files**, {len(docrecords)} tracked documentation files indexed, {len(entries)} extracted expressions.','', 'This is a reference bundle, not a new Lean package or proof of the general Hodge conjecture. Original files stay in their canonical locations. The copy hierarchy below preserves names and namespaces; do not import every copy together or count mirrored copies as new verified modules.','', '## Contents','', '| File | Purpose |','|---|---|','| [Hodge_Equations.tex](Hodge_Equations.tex) | Main readable LaTeX equation compendium. |','| [Hodge_Equations.pdf](Hodge_Equations.pdf) | Compiled compendium. |','| [OMA.tex](OMA.tex) | General Hodge/OMA reductions and scope. |','| [Fermat.tex](Fermat.tex) | Fermat characters, cycles, lattice and geometric frontier. |','| [Kalmar.tex](Kalmar.tex) | Kalmár arithmetic, periods, Picard–Fuchs and geometry. |','| [Equation_Source_Catalogue.tex](Equation_Source_Catalogue.tex) | Source-referenced raw expression catalogue, printable ASCII transcription. |','| [Equation_Source_Catalogue.pdf](Equation_Source_Catalogue.pdf) | Compiled raw expression catalogue. |','| [BUILD_RECEIPT.json](BUILD_RECEIPT.json) | PDF and source verification results. |','| [equation-index.json](equation-index.json) | Exact UTF-8 expressions, source provenance and line spans. |','| [LEAN_SOURCE_INDEX.md](LEAN_SOURCE_INDEX.md) | Every mirrored Lean file with title/declaration hints and links. |','| [LEAN_DECLARATION_INDEX.md](LEAN_DECLARATION_INDEX.md) | Lexical declaration locator, not an axiom audit. |','| [SOURCE_MANIFEST.json](SOURCE_MANIFEST.json) | Original paths, copy paths, exact SHA-256 digests, document provenance. |','| [build_snapshot.py](build_snapshot.py) | Reproducible source mirror and catalogue generator. |','', '## Copied source groups','', '| Original directory | Files |','|---|---:|']
    readme += [f'| `{k}` | {v} |' for k,v in sorted(groups.items())]
    readme += ['', 'All tracked lab Lean and existing LaTeX/support sources are included (excluding this merged folder). At this snapshot no pre-existing LaTeX source was found in the tracked lab. Archived historical collaborator input ZIPs are still kept in the original `witnesses/` directory; they are not presented as current Lean modules. Untracked files are excluded from this public reference. The expression catalogue covers explicit math syntax plus selected math-like code and standalone lines; equations only encoded in prose or Lean may not be extracted. The full exact Lean sources and original documentation remain authoritative.', '', '## Build', '', 'From this folder:', '', '```sh','pdflatex -interaction=nonstopmode -halt-on-error Hodge_Equations.tex','pdflatex -interaction=nonstopmode -halt-on-error Hodge_Equations.tex','pdflatex -interaction=nonstopmode -halt-on-error Equation_Source_Catalogue.tex','```','', 'Rebuild the snapshot with `python3 build_snapshot.py` in the canonical checkout. Existing mirror files with different bytes are rejected rather than overwritten; use a reviewed refresh for changed copies. No proof qualification is inferred from a filename, compilation of this PDF, or a copied source.','']
    write(MERGED/'README.md','\n'.join(readme))
    assert all(sha((MERGED/r['copy']).read_bytes())==r['sha256'] for r in records)
    print(f'{len(records)} exact sources, {len(docrecords)} docs, {len(entries)} expressions; snapshot {revision}')

if __name__=='__main__': main()
