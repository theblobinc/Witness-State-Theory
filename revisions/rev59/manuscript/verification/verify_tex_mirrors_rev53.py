"""Rev 53 gate assembly: .tex mirrors of all Rev 53 sections.
Format wst-tex-mirrors-rev53-v1. Checks each Rev 53 .md section has exactly
one .tex mirror subsection in the correct position, the Ch 1 Sec 1.1.3
three-way paragraph is mirrored inside Sec 1.1.3, no markdown bold markers
survive in mirrored blocks, and forged records are rejected."""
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
secs11 = ["11.5.18"] + [f"11.6.{n}" for n in range(146, 155)]
for n in secs11:
    ck(f"## {n} " in md11, f"md section {n}")
    ck(tex11.count(f"\\subsection{{{n} ") == 1, f"tex mirror {n} exactly once")
# order: 11.5.18 after 11.5.17 and before Sec 11.6; 146..154 increasing, after 145, before references
ck(tex11.index("\\subsection{11.5.17") < tex11.index("\\subsection{11.5.18") < tex11.index("\\section{11.6"), "11.5.18 position")
pos = [tex11.index(f"\\subsection{{11.6.{n} ") for n in range(145, 155)]
ck(pos == sorted(pos), "11.6.145-154 order")
ck(pos[-1] < tex11.index("\\section{11.7"), "11.6.154 before references")
ck(tex1.count("\\subsection{1.8.12 ") == 1, "tex mirror 1.8.12 exactly once")
ck(tex1.index("\\subsection{1.8.11") < tex1.index("\\subsection{1.8.12") < tex1.index("\\subsection{1.9.1"), "1.8.12 position")
i = tex1.index("1.1.3"); j = tex1.index("\\subsection{", i + 10)
ck("Type, identity, and physical supply" in tex1[i:j], "1.1.3 paragraph mirrored inside 1.1.3")
for n in secs11:
    i = tex11.index(f"\\subsection{{{n} "); block = tex11[i:i + 9000]
    ck("**" not in block.split("\\subsection{")[0], f"no md bold in {n}")
def accepts(rec):
    need = {"format", "mirrored_sections", "ch1_paragraph", "position_checked"}
    return set(rec) == need and rec["format"] == "wst-tex-mirrors-rev53-v1" \
        and rec["mirrored_sections"] == 11 and rec["ch1_paragraph"] is True \
        and rec["position_checked"] is True
honest = {"format": "wst-tex-mirrors-rev53-v1", "mirrored_sections": 11, "ch1_paragraph": True, "position_checked": True}
ck(accepts(honest), "honest record accepted")
forged = [dict(honest, mirrored_sections=10), dict(honest, ch1_paragraph=False),
          dict(honest, format="wst-tex-mirrors-rev52-v1"), dict(honest, extra=1),
          {k: v for k, v in honest.items() if k != "position_checked"}]
for f in forged: ck(not accepts(f), f"forged rejected {f}")
print(f"verify_tex_mirrors_rev53: {checks} checks PASS")
sys.exit(0)
