"""Chapter 11 counting basis after the Rev 50 verification-appendix move.

At the fiftieth revision, Sections 11.6.28--11.6.109 of Chapter 11 (the
DUO zero-consistency pass) moved verbatim into the companion document
WST_Chapter_11_Verification_Appendix (issued as the Chapter 11
Verification Appendix, v50). The chapter inventory is computed over the
main text with the appendix body spliced back at the splice marker, in
the original section order, so every count is unchanged by the move.
Suites read Chapter 11 through this module so the basis is stated once,
in the open, rather than re-implemented per suite.
"""
from pathlib import Path

MARKER_MD = "<!-- WST-APPENDIX-SPLICE: ch11-verification-appendix -->"
MARKER_TEX = "% WST-APPENDIX-SPLICE: ch11-verification-appendix"
APPENDIX_MD = "WST_Chapter_11_Verification_Appendix.md"
APPENDIX_TEX = "WST_Chapter_11_Verification_Appendix.tex"
CHAPTER_MD = "Witness_State_Theory_Chapter_11.md"
CHAPTER_TEX = "Witness_State_Theory_Chapter_11.tex"


def _body(text, begin, end):
    i = text.index(begin) + len(begin)
    j = text.index(end)
    body = text[i:j]
    return body[1:] if body.startswith("\n") else body


def splice_md(text, work):
    if MARKER_MD not in text:
        return text
    app = (Path(work) / APPENDIX_MD).read_text()
    body = _body(app, "<!-- WST-APPENDIX-BODY-BEGIN -->",
                 "<!-- WST-APPENDIX-BODY-END -->")
    return text.replace(MARKER_MD, body)


def splice_tex(text, work):
    if MARKER_TEX not in text:
        return text
    app = (Path(work) / "typesetting" / APPENDIX_TEX).read_text()
    body = _body(app, "% WST-APPENDIX-BODY-BEGIN", "% WST-APPENDIX-BODY-END")
    return text.replace(MARKER_TEX, body)


def read_chapter11_md(work):
    return splice_md((Path(work) / CHAPTER_MD).read_text(), work)


def read_chapter11_tex(work):
    return splice_tex(
        (Path(work) / "typesetting" / CHAPTER_TEX).read_text(), work)


def splice_md_for_file(text, path, work):
    if Path(path).name == CHAPTER_MD:
        return splice_md(text, work)
    return text
