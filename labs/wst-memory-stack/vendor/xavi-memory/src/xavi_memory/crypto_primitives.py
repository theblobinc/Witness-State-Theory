from __future__ import annotations

import base64
import hashlib
import json
import struct
import unicodedata
from typing import Any, Iterable

SHAKE256_512_BYTES = 64
DUOID_PREFIX = "duoid:shake256-512:"


def canonical_json(value: Any) -> str:
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, default=str)


def _bytes(value: Any) -> bytes:
    if isinstance(value, bytes):
        return value
    if isinstance(value, bytearray):
        return bytes(value)
    if isinstance(value, str):
        return value.encode("utf-8")
    return canonical_json(value).encode("utf-8")


def shake256_hex(value: Any, *, out_bytes: int = SHAKE256_512_BYTES) -> str:
    return hashlib.shake_256(_bytes(value)).hexdigest(out_bytes)


def shake256_ref(value: Any, *, out_bytes: int = SHAKE256_512_BYTES) -> str:
    return f"shake256-{out_bytes * 8}:" + shake256_hex(value, out_bytes=out_bytes)


def _contract_validate(value: Any, path: str = "$") -> None:
    if isinstance(value, float):
        raise ValueError(f"binary floating-point value is forbidden at {path}")
    if isinstance(value, str) and unicodedata.normalize("NFC", value) != value:
        raise ValueError(f"text is not NFC-normalized at {path}")
    if isinstance(value, dict):
        for key, child in value.items():
            if not isinstance(key, str):
                raise ValueError(f"object key is not text at {path}")
            if unicodedata.normalize("NFC", key) != key:
                raise ValueError(f"object key is not NFC-normalized at {path}")
            _contract_validate(child, f"{path}.{key}")
    elif isinstance(value, list):
        for index, child in enumerate(value):
            _contract_validate(child, f"{path}[{index}]")


def contract_canonical_bytes(value: Any) -> bytes:
    _contract_validate(value)
    return json.dumps(value, ensure_ascii=False, allow_nan=False, sort_keys=True, separators=(",", ":")).encode("utf-8")


def framed_shake256_digest(label: str, fields: Iterable[bytes], *, output_bytes: int = SHAKE256_512_BYTES) -> bytes:
    if not label.isascii() or not label.endswith("/v1"):
        raise ValueError("domain label must be versioned ASCII")
    material = list(fields)
    sponge = hashlib.shake_256()
    encoded_label = label.encode("ascii")
    sponge.update(struct.pack(">Q", len(encoded_label)))
    sponge.update(encoded_label)
    sponge.update(struct.pack(">I", len(material)))
    for field in material:
        sponge.update(struct.pack(">Q", len(field)))
        sponge.update(field)
    return sponge.digest(output_bytes)


def framed_shake256_duoid(label: str, *fields: bytes) -> str:
    raw = framed_shake256_digest(label, fields)
    encoded = base64.urlsafe_b64encode(raw).rstrip(b"=").decode("ascii")
    return DUOID_PREFIX + encoded


def semantic_content_id(content_type: str, body: dict[str, Any]) -> str:
    return framed_shake256_duoid(
        "DUOTRONIC/SEMANTIC-CONTENT/v1",
        content_type.encode("utf-8"),
        contract_canonical_bytes(body),
    )
