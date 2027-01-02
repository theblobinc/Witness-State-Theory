"""Rev 55 gate assembly: .tex mirrors of all Rev 55 sections.
Format wst-tex-mirrors-rev55-v1. Checks each Rev 55 .md section has exactly
one .tex mirror subsection in the correct position, no markdown bold markers
survive in mirrored blocks, and no bare (unescaped, text-mode) underscore
survives in mirrored blocks. Two placement facts are asserted as they stand
in the tree: Sec 11.5.20's mirror sits after the Sec 11.6 section heading
and before Sec 11.6.1 (the position it was mirrored at), and Sec 1.8.14
carries the status tag hypothesis / proposed_dynamics, escaped in .tex.
Gate-prep find (2026-12-23 00:11 MST run): Sec 11.6.167's mirror originally
carried 19 markdown backtick code spans with bare underscores in text mode;
they were converted to \\texttt{...\\_...} in the same run and this suite
pins the converted state. Forged records are rejected."""
import pathlib, re, sys
W = pathlib.Path(__file__).resolve().parent.parent
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
md11 = (W / "Witness_State_Theory_Chapter_11.md").read_text()
tex11 = (W / "typesetting/Witness_State_Theory_Chapter_11.tex").read_text()
md1 = (W / "Witness_State_Theory_Chapter_1.md").read_text()
tex1 = (W / "typesetting/Witness_State_Theory_Chapter_1.tex").read_text()
secs11 = ["11.5.20"] + [f"11.6.{n}" for n in range(166, 177)]
for n in secs11:
    ck(f"## {n} " in md11, f"md section {n}")
    ck(tex11.count(f"\\subsection{{{n} ") == 1, f"tex mirror {n} exactly once")
ck(tex11.index("\\subsection{11.5.19") < tex11.index("\\section{11.6")
   < tex11.index("\\subsection{11.5.20") < tex11.index("\\subsection{11.6.1 "),
   "11.5.20 mirror position (after 11.6 heading, before 11.6.1)")
pos = [tex11.index(f"\\subsection{{11.6.{n} ") for n in range(165, 177)]
ck(pos == sorted(pos), "11.6.165-176 order")
ck(pos[-1] < tex11.index("\\section{11.7"), "11.6.176 before references")
ck("## 1.8.14 " in md1, "md section 1.8.14")
ck(tex1.count("\\subsection{1.8.14 ") == 1, "tex mirror 1.8.14 exactly once")
ck(tex1.index("\\subsection{1.8.13") < tex1.index("\\subsection{1.8.14") < tex1.index("\\subsection{1.9.1"), "1.8.14 position")
def block(tex, n):
    i = tex.index(f"\\subsection{{{n} ")
    ends = [x for x in (tex.find("\\subsection{", i + 10), tex.find("\\section{", i + 10)) if x != -1]
    return tex[i:min(ends) if ends else len(tex)]
for tex, n in [(tex11, s) for s in secs11] + [(tex1, "1.8.14")]:
    b = block(tex, n)
    ck("**" not in b, f"no md bold in {n}")
    ck(not re.search(r"`[^`'\s][^`]*`", b), f"no backtick code span in {n}")
    stripped = re.sub(r"\$[^$]*\$", "", b)
    stripped = re.sub(r"\\texttt\{[^}]*\}", "", stripped)
    ck(not re.search(r"(?<!\\)_", stripped), f"no bare underscore in {n}")
ck(r"genuine\_fields\_supplied" in block(tex11, "11.6.167"), "11.6.167 converted texttt span present")
ck(r"hypothesis / proposed\_dynamics" in block(tex1, "1.8.14"), "1.8.14 status tag escaped in tex")
ck("hypothesis / proposed_dynamics" in md1[md1.index("## 1.8.14"):], "1.8.14 status tag plain in md")
def accepts(rec):
    need = {"format", "mirrored_sections", "position_checked", "underscore_checked"}
    return set(rec) == need and rec["format"] == "wst-tex-mirrors-rev55-v1" \
        and rec["mirrored_sections"] == 13 and rec["position_checked"] is True \
        and rec["underscore_checked"] is True
honest = {"format": "wst-tex-mirrors-rev55-v1", "mirrored_sections": 13, "position_checked": True, "underscore_checked": True}
ck(accepts(honest), "honest record accepted")
forged = [dict(honest, mirrored_sections=12), dict(honest, position_checked=False),
          dict(honest, underscore_checked=False), dict(honest, format="wst-tex-mirrors-rev54-v1"),
          dict(honest, extra=1), {k: v for k, v in honest.items() if k != "position_checked"}]
for f in forged: ck(not accepts(f), f"forged rejected {f}")
print(f"verify_tex_mirrors_rev55: {checks} checks PASS")
sys.exit(0)
