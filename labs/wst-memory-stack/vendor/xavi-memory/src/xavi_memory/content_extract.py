from __future__ import annotations

import hashlib
import html
import io
import json
import re
import zipfile
from dataclasses import dataclass, asdict
from html.parser import HTMLParser
from pathlib import Path, PurePosixPath
from typing import Any, Iterable
from xml.etree import ElementTree as ET

from .meta_objects import stable_digest

EXTRACT_SCHEMA_VERSION = "xavi-memory-source-unit/v1"
_TEXT_SUFFIXES = {".txt", ".md", ".rst", ".log", ".csv", ".tsv", ".srt", ".vtt"}
_HTML_SUFFIXES = {".html", ".htm", ".xhtml"}
_IMAGE_SUFFIXES = {".png", ".jpg", ".jpeg", ".jfif", ".webp", ".gif", ".bmp", ".tif", ".tiff", ".avif"}
_AUDIO_SUFFIXES = {".mp3", ".flac", ".wav", ".m4a", ".m4b", ".aac", ".ogg", ".opus", ".wma", ".aiff", ".aa"}
_VIDEO_SUFFIXES = {".mp4", ".mkv", ".webm", ".mov", ".avi", ".m4v", ".mpeg", ".mpg", ".ts"}
_REFERENCE_DOCUMENT_SUFFIXES = {".mobi", ".azw", ".azw3", ".prc", ".djvu", ".djv", ".rtf", ".odt", ".doc"}


@dataclass(frozen=True)
class SourceUnit:
    unit_ref: str
    unit_kind: str
    modality: str
    sequence_index: int
    locator: dict[str, Any]
    text: str = ""
    metadata: dict[str, Any] | None = None
    content_digest: str = ""

    def as_dict(self) -> dict[str, Any]:
        value = asdict(self)
        value["metadata"] = dict(self.metadata or {})
        return value

    def as_meta_record(
        self,
        *,
        parent_source_ref: str,
        parent_source_digest: str = "",
        source_kind: str = "xavi-memory-source-unit",
        observer_id: str = "xavi-memory-content-extract",
    ) -> dict[str, Any]:
        """Return the canonical producer record consumed by meta_ingest.normalise_record().

        The extractor owns only parsing and source coordinates.  Meta-object identity,
        observations, edges and hyperedges are constructed by the existing canonical
        meta_ingest path so format adapters cannot create a competing graph schema.
        """
        provenance = {
            "source_ref": self.unit_ref,
            "source_digest": self.content_digest or parent_source_digest,
            "source_kind": source_kind,
            "parent_source_ref": str(parent_source_ref),
            "parent_source_digest": str(parent_source_digest),
            "coordinates": {"source_unit": dict(self.locator)},
        }
        return {
            "kind": self.unit_kind,
            "record_id": self.unit_ref,
            "modality": self.modality,
            "text": self.text,
            "value": self.text if self.text else dict(self.metadata or {}),
            "source_ref": self.unit_ref,
            "source_digest": self.content_digest or parent_source_digest,
            "observer_id": observer_id,
            "observer_kind": "deterministic_extractor",
            "extractor": observer_id,
            "epistemic_class": "machine_derived",
            "confidence": 1.0,
            "sequence_index": int(self.sequence_index),
            "locator": dict(self.locator),
            "provenance": provenance,
            "metadata": {
                **dict(self.metadata or {}),
                "source_unit_schema": EXTRACT_SCHEMA_VERSION,
                "parent_source_ref": str(parent_source_ref),
                "parent_source_digest": str(parent_source_digest),
                "sequence_index": int(self.sequence_index),
                "locator": dict(self.locator),
            },
        }

    def as_graph_fragment(
        self,
        *,
        parent_source_ref: str,
        parent_source_digest: str = "",
        source_kind: str = "xavi-memory-source-unit",
        observer_id: str = "xavi-memory-content-extract",
    ) -> dict[str, Any]:
        """Normalize this source unit through the existing meta-object graph adapter."""
        from .meta_ingest import normalise_record

        return normalise_record(
            self.as_meta_record(
                parent_source_ref=parent_source_ref,
                parent_source_digest=parent_source_digest,
                source_kind=source_kind,
                observer_id=observer_id,
            ),
            default_modality=self.modality,
            source_kind=source_kind,
            observer_id=observer_id,
        )


class _TextHTMLParser(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.parts: list[str] = []
        self._skip = 0

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        if tag.lower() in {"script", "style", "noscript"}:
            self._skip += 1
        elif tag.lower() in {"p", "br", "div", "li", "h1", "h2", "h3", "h4", "h5", "h6", "tr"}:
            self.parts.append("\n")

    def handle_endtag(self, tag: str) -> None:
        if tag.lower() in {"script", "style", "noscript"} and self._skip:
            self._skip -= 1
        elif tag.lower() in {"p", "div", "li", "tr"}:
            self.parts.append("\n")

    def handle_data(self, data: str) -> None:
        if not self._skip:
            self.parts.append(data)

    def text(self) -> str:
        value = html.unescape("".join(self.parts))
        value = re.sub(r"[ \t\f\v]+", " ", value)
        value = re.sub(r"\n\s*\n\s*\n+", "\n\n", value)
        return value.strip()


def _decode(data: bytes) -> str:
    if data.startswith(b"\xef\xbb\xbf"):
        return data.decode("utf-8-sig", errors="replace")
    if data.startswith((b"\xff\xfe", b"\xfe\xff")):
        return data.decode("utf-16", errors="replace")
    return data.decode("utf-8", errors="replace")


def _html_text(data: bytes | str) -> str:
    parser = _TextHTMLParser()
    parser.feed(data if isinstance(data, str) else _decode(data))
    parser.close()
    return parser.text()


def _text_digest(text: str) -> str:
    d = hashlib.shake_256(text.encode("utf-8", errors="replace"))
    return "shake256-512:" + d.hexdigest(64)


def _unit_ref(source_ref: str, locator: dict[str, Any]) -> str:
    return source_ref + "#unit=" + stable_digest(locator).split(":", 1)[-1]


def _chunk_text(
    text: str,
    *,
    source_ref: str,
    unit_kind: str,
    locator_base: dict[str, Any] | None = None,
    max_chars: int = 24000,
    overlap_chars: int = 800,
    start_sequence: int = 1,
    metadata: dict[str, Any] | None = None,
) -> list[SourceUnit]:
    text = text.strip()
    if not text:
        return []
    max_chars = max(1000, int(max_chars))
    overlap_chars = max(0, min(int(overlap_chars), max_chars // 4))
    locator_base = dict(locator_base or {})
    units: list[SourceUnit] = []
    start = 0
    seq = int(start_sequence)
    while start < len(text):
        hard_end = min(len(text), start + max_chars)
        end = hard_end
        if hard_end < len(text):
            floor = start + max_chars // 2
            candidates = [text.rfind("\n\n", floor, hard_end), text.rfind(". ", floor, hard_end), text.rfind("\n", floor, hard_end)]
            best = max(candidates)
            if best > floor:
                end = best + (2 if text[best:best + 2] == ". " else 0)
        chunk = text[start:end].strip()
        if chunk:
            locator = {**locator_base, "char_start": start, "char_end": end}
            units.append(
                SourceUnit(
                    unit_ref=_unit_ref(source_ref, locator),
                    unit_kind=unit_kind,
                    modality="text",
                    sequence_index=seq,
                    locator=locator,
                    text=chunk,
                    metadata=dict(metadata or {}),
                    content_digest=_text_digest(chunk),
                )
            )
            seq += 1
        if end >= len(text):
            break
        start = max(start + 1, end - overlap_chars)
    return units


def _safe_zip_member(name: str) -> bool:
    p = PurePosixPath(name)
    return bool(name) and not p.is_absolute() and ".." not in p.parts and "\x00" not in name


def _zip_member_metadata(info: zipfile.ZipInfo) -> dict[str, Any]:
    return {
        "archive_member": info.filename,
        "compressed_size": int(info.compress_size),
        "uncompressed_size": int(info.file_size),
        "crc32": f"{int(info.CRC) & 0xffffffff:08x}",
    }


def _epub_units(path: Path, source_ref: str, *, max_chars: int, max_units: int) -> list[SourceUnit]:
    units: list[SourceUnit] = []
    with zipfile.ZipFile(path) as zf:
        names = {x.filename for x in zf.infolist() if not x.is_dir() and _safe_zip_member(x.filename)}
        ordered: list[str] = []
        opf_name = ""
        try:
            root = ET.fromstring(zf.read("META-INF/container.xml"))
            for elem in root.iter():
                full = elem.attrib.get("full-path")
                if full:
                    opf_name = full
                    break
        except Exception:
            opf_name = ""
        if opf_name and opf_name in names:
            try:
                opf = ET.fromstring(zf.read(opf_name))
                manifest: dict[str, str] = {}
                spine: list[str] = []
                for elem in opf.iter():
                    tag = elem.tag.rsplit("}", 1)[-1].lower()
                    if tag == "item" and elem.attrib.get("id") and elem.attrib.get("href"):
                        manifest[elem.attrib["id"]] = elem.attrib["href"]
                    elif tag == "itemref" and elem.attrib.get("idref"):
                        spine.append(elem.attrib["idref"])
                base = PurePosixPath(opf_name).parent
                for item_id in spine:
                    href = manifest.get(item_id)
                    if href:
                        candidate = str(base / href)
                        if candidate in names:
                            ordered.append(candidate)
            except Exception:
                ordered = []
        if not ordered:
            ordered = sorted(n for n in names if PurePosixPath(n).suffix.lower() in _HTML_SUFFIXES)
        seq = 1
        for name in ordered:
            if len(units) >= max_units:
                break
            try:
                text = _html_text(zf.read(name))
            except Exception:
                continue
            chapter_units = _chunk_text(
                text,
                source_ref=source_ref,
                unit_kind="epub-chapter",
                locator_base={"archive_member": name, "chapter_index": seq},
                max_chars=max_chars,
                start_sequence=seq,
                metadata={"format": "epub", "archive_member": name},
            )
            for unit in chapter_units:
                if len(units) >= max_units:
                    break
                units.append(unit)
                seq += 1
    return units


def _docx_units(path: Path, source_ref: str, *, max_chars: int, max_units: int) -> list[SourceUnit]:
    with zipfile.ZipFile(path) as zf:
        raw = zf.read("word/document.xml")
    root = ET.fromstring(raw)
    paras: list[str] = []
    for elem in root.iter():
        if elem.tag.rsplit("}", 1)[-1] == "p":
            texts = [x.text or "" for x in elem.iter() if x.tag.rsplit("}", 1)[-1] == "t"]
            value = "".join(texts).strip()
            if value:
                paras.append(value)
    return _chunk_text(
        "\n\n".join(paras),
        source_ref=source_ref,
        unit_kind="docx-text",
        locator_base={"archive_member": "word/document.xml"},
        max_chars=max_chars,
        metadata={"format": "docx"},
    )[:max_units]


def _pdf_raw(node: Any, key: str) -> Any:
    raw_get = getattr(node, "raw_get", None)
    if callable(raw_get):
        try:
            return raw_get(key)
        except Exception:
            pass
    try:
        return node.get(key)
    except Exception:
        return None


def _pdf_resolve(value: Any) -> Any:
    getter = getattr(value, "get_object", None)
    if callable(getter):
        return getter()
    return value


def _bounded_pdf_pages(reader: Any, *, max_depth: int = 512, max_entries: int = 100_000) -> Iterable[Any]:
    """Traverse a PDF page tree without relaxing pypdf's process-global safety limits.

    This path is used only after pypdf rejects an unusually deep page tree.  It is
    iterative, cycle checked, depth bounded and entry bounded so a malformed PDF
    cannot turn the fallback into unbounded recursion or work.
    """
    from pypdf import PageObject  # BSD-3-Clause

    root_ref = _pdf_raw(reader.trailer, "/Root")
    root = _pdf_resolve(root_ref)
    pages_ref = _pdf_raw(root, "/Pages")
    if pages_ref is None:
        return

    inheritable = ("/Resources", "/MediaBox", "/CropBox", "/Rotate", "/UserUnit")
    stack: list[tuple[Any, int, dict[str, Any]]] = [(pages_ref, 1, {})]
    seen: set[tuple[Any, ...]] = set()
    entries = 0

    while stack:
        ref, depth, inherited = stack.pop()
        if depth > max_depth:
            raise RuntimeError(f"bounded PDF page-tree depth exceeded: {depth} > {max_depth}")
        entries += 1
        if entries > max_entries:
            raise RuntimeError(f"bounded PDF page-tree entries exceeded: {entries} > {max_entries}")

        node = _pdf_resolve(ref)
        if node is None:
            continue
        idnum = getattr(ref, "idnum", None)
        generation = getattr(ref, "generation", None)
        if idnum is None:
            indirect = getattr(node, "indirect_reference", None)
            idnum = getattr(indirect, "idnum", None)
            generation = getattr(indirect, "generation", None)
        key = ("indirect", idnum, generation) if idnum is not None else ("direct", id(node))
        if key in seen:
            continue
        seen.add(key)

        node_type = str(node.get("/Type") or "") if hasattr(node, "get") else ""
        kids = _pdf_raw(node, "/Kids")
        if node_type == "/Page" or (kids is None and hasattr(node, "extract_text")):
            page = node
            if not hasattr(page, "extract_text"):
                indirect = ref if getattr(ref, "idnum", None) is not None else getattr(node, "indirect_reference", None)
                page = PageObject(reader, indirect)
                page.update(node)
            for attr, value in inherited.items():
                if attr not in page:
                    page[attr] = value
            yield page
            continue

        next_inherited = dict(inherited)
        for attr in inheritable:
            value = _pdf_raw(node, attr)
            if value is not None:
                next_inherited[attr] = value
        if kids is None:
            continue
        try:
            children = list(kids)
        except Exception:
            children = []
        for child in reversed(children):
            stack.append((child, depth + 1, next_inherited))


def _pdf_degraded_reference(source_ref: str, error: Exception) -> SourceUnit:
    locator = {"whole_file": True}
    return SourceUnit(
        unit_ref=_unit_ref(source_ref, locator),
        unit_kind="pdf-document-reference",
        modality="document",
        sequence_index=1,
        locator=locator,
        metadata={
            "format": "pdf",
            "degraded_extraction": True,
            "pdf_page_tree_fallback": "iterative-bounded",
            "pdf_page_tree_fallback_failed": True,
            "parse_error": type(error).__name__,
            "ocr_requested": True,
            "specialized_pdf_extractor_requested": True,
            "raw_source_is_read_only_evidence": True,
        },
    )


def _pdf_units(path: Path, source_ref: str, *, max_chars: int, max_units: int) -> list[SourceUnit]:
    try:
        from pypdf import PdfReader  # BSD-3-Clause
    except Exception:
        return []

    try:
        reader = PdfReader(str(path), strict=False)
    except Exception as exc:
        return [_pdf_degraded_reference(source_ref, exc)]

    def collect(pages: Iterable[Any], *, fallback: bool) -> list[SourceUnit]:
        collected: list[SourceUnit] = []
        for page_index, page in enumerate(pages, start=1):
            if len(collected) >= max_units:
                break
            try:
                text = page.extract_text() or ""
            except Exception:
                text = ""
            metadata: dict[str, Any] = {"format": "pdf", "page": page_index}
            if fallback:
                metadata.update({
                    "pdf_page_tree_fallback": "iterative-bounded",
                    "pdf_page_tree_standard_limit_exceeded": True,
                    "degraded_extraction": False,
                })
            page_units = _chunk_text(
                text,
                source_ref=source_ref,
                unit_kind="pdf-page",
                locator_base={"page": page_index},
                max_chars=max_chars,
                metadata=metadata,
            )
            for unit in page_units:
                if len(collected) >= max_units:
                    break
                collected.append(unit)
        return collected

    try:
        return collect(reader.pages, fallback=False)
    except Exception as exc:
        if type(exc).__name__ != "LimitReachedError":
            return [_pdf_degraded_reference(source_ref, exc)]
        try:
            units = collect(_bounded_pdf_pages(reader), fallback=True)
            return units or [_pdf_degraded_reference(source_ref, exc)]
        except Exception as fallback_exc:
            return [_pdf_degraded_reference(source_ref, fallback_exc)]


def _image_unit(path: Path, source_ref: str) -> SourceUnit:
    metadata: dict[str, Any] = {"format": path.suffix.lower().lstrip("."), "observer_handoff": "vision"}
    digest = ""
    try:
        from PIL import Image  # Pillow: permissive HPND/MIT-CMU family
        with Image.open(path) as img:
            metadata.update({"width": int(img.width), "height": int(img.height), "mode": str(img.mode), "frames": int(getattr(img, "n_frames", 1))})
            frame = img.convert("L").resize((9, 8))
            values = list(frame.getdata())
            bits = []
            for y in range(8):
                row = values[y * 9:(y + 1) * 9]
                bits.extend(row[x] > row[x + 1] for x in range(8))
            number = 0
            for bit in bits:
                number = (number << 1) | int(bit)
            metadata["perceptual_dhash64"] = f"{number:016x}"
            metadata["template_family"] = "dhash64:" + f"{number:016x}"
    except Exception as exc:
        metadata["image_metadata_error"] = type(exc).__name__
    locator = {"whole_file": True}
    return SourceUnit(
        unit_ref=_unit_ref(source_ref, locator),
        unit_kind="image-object",
        modality="image",
        sequence_index=1,
        locator=locator,
        metadata=metadata,
        content_digest=digest,
    )


def _zip_units(path: Path, source_ref: str, *, max_chars: int, max_units: int, max_member_bytes: int) -> tuple[list[SourceUnit], dict[str, Any]]:
    units: list[SourceUnit] = []
    total_members = 0
    rejected_members = 0
    with zipfile.ZipFile(path) as zf:
        for info in zf.infolist():
            if info.is_dir():
                continue
            total_members += 1
            if not _safe_zip_member(info.filename):
                rejected_members += 1
                continue
            if len(units) >= max_units:
                continue
            suffix = PurePosixPath(info.filename).suffix.lower()
            meta = _zip_member_metadata(info)
            locator = {"archive_member": info.filename, "crc32": meta["crc32"]}
            member_ref = _unit_ref(source_ref, locator)
            if info.file_size <= max_member_bytes and suffix in (_TEXT_SUFFIXES | _HTML_SUFFIXES | {".json", ".xml"}):
                try:
                    raw = zf.read(info)
                    if suffix in _HTML_SUFFIXES:
                        text = _html_text(raw)
                    elif suffix == ".json":
                        obj = json.loads(_decode(raw))
                        text = json.dumps(obj, ensure_ascii=False, sort_keys=True, separators=(",", ":"))
                    elif suffix == ".xml":
                        root = ET.fromstring(raw)
                        text = "\n".join(x.strip() for x in root.itertext() if x and x.strip())
                    else:
                        text = _decode(raw)
                    chunks = _chunk_text(
                        text,
                        source_ref=member_ref,
                        unit_kind="archive-text-member",
                        locator_base=locator,
                        max_chars=max_chars,
                        start_sequence=len(units) + 1,
                        metadata={**meta, "archive_virtual_member": True},
                    )
                    for chunk in chunks:
                        if len(units) >= max_units:
                            break
                        units.append(chunk)
                    continue
                except Exception as exc:
                    meta["inline_parse_error"] = type(exc).__name__
            if suffix in _IMAGE_SUFFIXES:
                modality, kind = "image", "archive-image-member"
            elif suffix in _AUDIO_SUFFIXES:
                modality, kind = "audio", "archive-audio-member"
            elif suffix in _VIDEO_SUFFIXES:
                modality, kind = "video", "archive-video-member"
            else:
                modality, kind = "binary", "archive-member"
            units.append(
                SourceUnit(
                    unit_ref=member_ref,
                    unit_kind=kind,
                    modality=modality,
                    sequence_index=len(units) + 1,
                    locator=locator,
                    metadata={**meta, "archive_virtual_member": True, "temporary_extraction_only": True},
                )
            )
    return units, {"archive_member_count": total_members, "archive_rejected_member_count": rejected_members, "units_truncated": total_members > max_units}


def extract_source_units(
    path: str | Path,
    *,
    source_ref: str,
    source_digest: str = "",
    max_chars: int = 24000,
    max_units: int = 128,
    max_member_bytes: int = 64 * 1024 * 1024,
) -> dict[str, Any]:
    path = Path(path)
    suffix = path.suffix.lower()
    units: list[SourceUnit] = []
    manifest: dict[str, Any] = {
        "schema_version": EXTRACT_SCHEMA_VERSION,
        "source_ref": source_ref,
        "source_digest": source_digest,
        "suffix": suffix,
        "extractor": "reference",
        "raw_source_immutable": True,
        "units_truncated": False,
    }
    try:
        if suffix in _TEXT_SUFFIXES:
            units = _chunk_text(_decode(path.read_bytes()), source_ref=source_ref, unit_kind="text-span", max_chars=max_chars)[:max_units]
            manifest["extractor"] = "plain-text"
        elif suffix in _HTML_SUFFIXES:
            units = _chunk_text(_html_text(path.read_bytes()), source_ref=source_ref, unit_kind="html-text", max_chars=max_chars)[:max_units]
            manifest["extractor"] = "html"
        elif suffix == ".xml":
            root = ET.fromstring(path.read_bytes())
            text = "\n".join(x.strip() for x in root.itertext() if x and x.strip())
            units = _chunk_text(text, source_ref=source_ref, unit_kind="xml-text", max_chars=max_chars)[:max_units]
            manifest["extractor"] = "xml"
        elif suffix == ".epub":
            units = _epub_units(path, source_ref, max_chars=max_chars, max_units=max_units)
            manifest["extractor"] = "epub-zip-spine"
        elif suffix == ".docx":
            units = _docx_units(path, source_ref, max_chars=max_chars, max_units=max_units)
            manifest["extractor"] = "docx-openxml"
        elif suffix == ".pdf":
            units = _pdf_units(path, source_ref, max_chars=max_chars, max_units=max_units)
            pdf_meta = [dict(unit.metadata or {}) for unit in units]
            used_fallback = any(meta.get("pdf_page_tree_fallback") for meta in pdf_meta)
            degraded = any(bool(meta.get("degraded_extraction")) for meta in pdf_meta)
            if degraded:
                manifest["extractor"] = "pdf-reference-degraded"
            elif used_fallback:
                manifest["extractor"] = "pypdf-bounded-page-tree"
            else:
                manifest["extractor"] = "pypdf" if units else "pdf-reference"
            manifest["pdf_page_tree_fallback"] = "iterative-bounded" if used_fallback else ""
            manifest["degraded_extraction"] = degraded
            manifest["ocr_candidate"] = degraded or not any(bool(unit.text.strip()) for unit in units)
            manifest["specialized_pdf_extractor_candidate"] = degraded
        elif suffix == ".zip":
            units, extra = _zip_units(path, source_ref, max_chars=max_chars, max_units=max_units, max_member_bytes=max_member_bytes)
            manifest.update(extra)
            manifest["extractor"] = "zip-virtual-members"
        elif suffix in _IMAGE_SUFFIXES:
            units = [_image_unit(path, source_ref)]
            manifest["extractor"] = "image-metadata-perceptual"
            if "meta-media/memes" in path.as_posix():
                manifest["meme_candidate"] = True
                units[0].metadata.update({"meme_candidate": True, "ocr_requested": True, "template_matching_requested": True})
        elif suffix in _AUDIO_SUFFIXES:
            locator = {"whole_file": True}
            units = [SourceUnit(_unit_ref(source_ref, locator), "audio-object", "audio", 1, locator, metadata={"observer_handoff": "audio", "transcription_requested": True})]
            manifest["extractor"] = "audio-reference"
        elif suffix in _VIDEO_SUFFIXES:
            locator = {"whole_file": True}
            units = [SourceUnit(_unit_ref(source_ref, locator), "video-object", "video", 1, locator, metadata={"observer_handoff": "video", "transcription_requested": True, "frame_sampling_requested": True})]
            manifest["extractor"] = "video-reference"
        elif suffix in _REFERENCE_DOCUMENT_SUFFIXES:
            locator = {"whole_file": True}
            units = [SourceUnit(_unit_ref(source_ref, locator), "document-reference", "document", 1, locator, metadata={"format": suffix.lstrip("."), "extractor_plugin_required": True})]
            manifest["extractor"] = "document-plugin-reference"
        else:
            locator = {"whole_file": True}
            units = [SourceUnit(_unit_ref(source_ref, locator), "binary-reference", "binary", 1, locator, metadata={"extractor_plugin_required": True})]
    except Exception as exc:
        manifest["extractor_error"] = f"{type(exc).__name__}: {exc}"[:1000]
        units = []
    manifest["unit_count"] = len(units)
    manifest["unit_manifest_digest"] = stable_digest([u.as_dict() for u in units])
    return {"manifest": manifest, "units": [u.as_dict() for u in units]}
