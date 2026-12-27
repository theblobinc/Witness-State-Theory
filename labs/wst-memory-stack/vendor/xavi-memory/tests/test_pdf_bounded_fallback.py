from __future__ import annotations

import pypdf

from xavi_memory.content_extract import extract_source_units


class LimitReachedError(Exception):
    pass


class _RejectedPages:
    def __iter__(self):
        raise LimitReachedError("Maximum page tree depth reached: 101 > 100")


class _TextPage(dict):
    def __init__(self, text: str):
        super().__init__({"/Type": "/Page"})
        self._text = text

    def extract_text(self) -> str:
        return self._text


def _page_tree(page, wrappers: int):
    node = page
    for _ in range(wrappers):
        node = {"/Type": "/Pages", "/Kids": [node]}
    return node


def _reader_for(tree):
    class FakeReader:
        def __init__(self, *args, **kwargs):
            self.pages = _RejectedPages()
            self.trailer = {"/Root": {"/Pages": tree}}

    return FakeReader


def test_pdf_depth_limit_uses_bounded_iterative_fallback(monkeypatch, tmp_path):
    pdf = tmp_path / "deep.pdf"
    pdf.write_bytes(b"%PDF-1.7\n% synthetic test fixture\n")
    tree = _page_tree(_TextPage("Recovered witnessed PDF text."), 101)
    monkeypatch.setattr(pypdf, "PdfReader", _reader_for(tree))

    result = extract_source_units(
        pdf,
        source_ref="xavi-training://books/deep.pdf",
        source_digest="shake256-512:" + ("a" * 128),
        max_units=8,
    )

    manifest = result["manifest"]
    assert manifest["extractor"] == "pypdf-bounded-page-tree"
    assert manifest["pdf_page_tree_fallback"] == "iterative-bounded"
    assert manifest["degraded_extraction"] is False
    assert manifest["ocr_candidate"] is False
    assert manifest["unit_count"] == 1

    unit = result["units"][0]
    assert unit["unit_kind"] == "pdf-page"
    assert unit["text"] == "Recovered witnessed PDF text."
    assert unit["metadata"]["pdf_page_tree_fallback"] == "iterative-bounded"
    assert unit["metadata"]["pdf_page_tree_standard_limit_exceeded"] is True
    assert unit["metadata"]["degraded_extraction"] is False


def test_pdf_fallback_remains_bounded_and_emits_degraded_reference(monkeypatch, tmp_path):
    pdf = tmp_path / "too-deep.pdf"
    pdf.write_bytes(b"%PDF-1.7\n% synthetic test fixture\n")
    tree = _page_tree(_TextPage("Must not be reached."), 513)
    monkeypatch.setattr(pypdf, "PdfReader", _reader_for(tree))

    result = extract_source_units(
        pdf,
        source_ref="xavi-training://books/too-deep.pdf",
        source_digest="shake256-512:" + ("b" * 128),
        max_units=8,
    )

    manifest = result["manifest"]
    assert manifest["extractor"] == "pdf-reference-degraded"
    assert manifest["pdf_page_tree_fallback"] == "iterative-bounded"
    assert manifest["degraded_extraction"] is True
    assert manifest["ocr_candidate"] is True
    assert manifest["specialized_pdf_extractor_candidate"] is True
    assert manifest["unit_count"] == 1

    unit = result["units"][0]
    assert unit["unit_kind"] == "pdf-document-reference"
    assert unit["modality"] == "document"
    assert unit["metadata"]["degraded_extraction"] is True
    assert unit["metadata"]["pdf_page_tree_fallback_failed"] is True
    assert unit["metadata"]["parse_error"] == "RuntimeError"
    assert unit["metadata"]["ocr_requested"] is True
    assert unit["metadata"]["specialized_pdf_extractor_requested"] is True
