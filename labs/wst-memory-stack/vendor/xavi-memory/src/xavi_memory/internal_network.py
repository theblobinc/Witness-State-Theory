from __future__ import annotations

import ipaddress
from urllib.parse import urlsplit


_PRIVATE_LAN = ipaddress.ip_network("10.77.0.0/24")
_LOOPBACK_V4 = ipaddress.ip_network("127.0.0.0/8")


def is_internal_host(host: str) -> bool:
    value = str(host or "").strip().lower().rstrip(".")
    if not value:
        return False
    if value == "localhost" or value.endswith(".local") or value.endswith(".home.arpa"):
        return True
    try:
        address = ipaddress.ip_address(value)
    except ValueError:
        return False
    if address.version == 4:
        return address in _PRIVATE_LAN or address in _LOOPBACK_V4
    return bool(address.is_loopback)


def validate_internal_url(url: str, *, name: str = "endpoint") -> str:
    value = str(url or "").strip().rstrip("/")
    if not value:
        raise ValueError(f"{name} is required")
    parsed = urlsplit(value)
    if parsed.scheme not in {"http", "https"}:
        raise ValueError(f"{name} must use http or https")
    if parsed.username or parsed.password:
        raise ValueError(f"{name} must not embed credentials")
    host = parsed.hostname or ""
    if not is_internal_host(host):
        raise ValueError(
            f"{name} must resolve through localhost, the dedicated 10.77.0.0/24 LAN, "
            "or an intranet .local/.home.arpa name; public/WAN endpoints are forbidden for core dependencies"
        )
    return value


def offline_first_contract() -> dict[str, object]:
    return {
        "schema_version": "xavi-offline-first-network/v1",
        "offline_first": True,
        "public_internet_required": False,
        "private_backend_cidr": str(_PRIVATE_LAN),
        "intranet_suffixes": [".local", ".home.arpa"],
        "public_xavi_app_is_presentation_only": True,
        "silent_public_fallback": False,
    }
