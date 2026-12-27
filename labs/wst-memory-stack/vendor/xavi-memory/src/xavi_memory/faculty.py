from __future__ import annotations

import hashlib
import json
import os
from dataclasses import dataclass, asdict, field
from pathlib import Path
from typing import Any, Iterable
from concurrent.futures import ThreadPoolExecutor, as_completed
import urllib.parse
import urllib.request

from .observer_adapters import observe_via_protocol


@dataclass(frozen=True)
class ObserverProfile:
    observer_id: str
    endpoint: str
    protocol: str = "xavi-observe-v1"
    options: dict[str, Any] = field(default_factory=dict)
    modalities: tuple[str, ...] = ("text",)
    tasks: tuple[str, ...] = ("observe",)
    capabilities: tuple[str, ...] = ()
    model: str = ""
    model_version: str = ""
    reliability: float = 0.5
    cost: float = 0.5
    group_id: str = ""
    source_family: str = ""
    enabled: bool = True
    timeout_seconds: float = 45.0
    recurrent_preference: int = 100

    @classmethod
    def from_mapping(cls, item: dict[str, Any]) -> "ObserverProfile":
        return cls(
            observer_id=str(item.get("observer_id") or item.get("id") or item.get("model") or "").strip(),
            endpoint=str(item.get("endpoint") or "").rstrip("/"),
            protocol=str(item.get("protocol") or "xavi-observe-v1").strip().lower(),
            options=dict(item.get("options") or {}),
            modalities=tuple(str(x).lower() for x in (item.get("modalities") or ["text"])),
            tasks=tuple(str(x).lower() for x in (item.get("tasks") or ["observe"])),
            capabilities=tuple(str(x).lower() for x in (item.get("capabilities") or [])),
            model=str(item.get("model") or ""),
            model_version=str(item.get("model_version") or item.get("version") or ""),
            reliability=max(0.0, min(float(item.get("reliability", 0.5)), 1.0)),
            cost=max(0.0, float(item.get("cost", 0.5))),
            group_id=str(item.get("group_id") or ""),
            source_family=str(item.get("source_family") or ""),
            enabled=bool(item.get("enabled", True)),
            timeout_seconds=max(1.0, float(item.get("timeout_seconds", 45.0))),
            recurrent_preference=int(item.get("recurrent_preference", 100)),
        )

    def public(self) -> dict[str, Any]:
        data = asdict(self)
        data["modalities"] = list(self.modalities)
        data["tasks"] = list(self.tasks)
        data["capabilities"] = list(self.capabilities)
        return data


class ObserverFaculty:
    """On-demand model faculty.

    Profiles are model-agnostic HTTP observers. Agreement is never promoted to truth
    here; the memory cell evaluates independence, provenance and contradiction later.
    """

    def __init__(self, profiles: Iterable[ObserverProfile] = ()) -> None:
        self.profiles = {p.observer_id: p for p in profiles if p.observer_id}

    @classmethod
    def from_env(cls) -> "ObserverFaculty":
        raw = os.environ.get("XAVI_MEMORY_OBSERVERS_JSON", "").strip()
        path = os.environ.get("XAVI_MEMORY_OBSERVERS_FILE", "").strip()
        data: Any = []
        if raw:
            data = json.loads(raw)
        elif path and Path(path).is_file():
            data = json.loads(Path(path).read_text())
        if isinstance(data, dict):
            data = data.get("observers") or data.get("models") or []
        profiles = [ObserverProfile.from_mapping(item) for item in data if isinstance(item, dict)]
        router_url = str(os.environ.get("XAVI_MEMORY_ROUTER_URL") or "").rstrip("/")
        if router_url and str(os.environ.get("XAVI_MEMORY_ROUTER_OBSERVERS", "1")).lower() not in {"0", "false", "no", "off"}:
            try:
                params = urllib.parse.urlencode({"resolve_missing": "true", "allow_web": "false"})
                with urllib.request.urlopen(router_url + "/v1/models/observers?" + params, timeout=5.0) as response:
                    router_data = json.load(response)
                dynamic = [ObserverProfile.from_mapping(item) for item in (router_data.get("observers") or []) if isinstance(item, dict)]
                merged = {p.observer_id: p for p in dynamic if p.observer_id}
                merged.update({p.observer_id: p for p in profiles if p.observer_id})
                profiles = list(merged.values())
            except Exception:
                pass
        return cls(profiles)

    def list(self) -> list[dict[str, Any]]:
        return [p.public() for p in sorted(self.profiles.values(), key=lambda p: p.observer_id)]

    def digest(self) -> str:
        raw=json.dumps(self.list(),sort_keys=True,separators=(",",":"),ensure_ascii=False,default=str).encode("utf-8")
        return "sha256:"+hashlib.sha256(raw).hexdigest()

    def status(self) -> dict[str, Any]:
        digest=self.digest()
        return {"schema_version":"xavi-memory-faculty/v2","generation":"sha256:"+digest.split(":",1)[1][:24],"digest":digest,"observer_count":len(self.profiles),"observers":self.list()}

    def select(
        self,
        *,
        modality: str,
        task: str = "observe",
        limit: int = 4,
        prefer_recurrent: bool = False,
    ) -> list[ObserverProfile]:
        modality = str(modality or "unknown").lower()
        task = str(task or "observe").lower()
        candidates = []
        for profile in self.profiles.values():
            if not profile.enabled or not profile.endpoint:
                continue
            if modality not in profile.modalities and "*" not in profile.modalities:
                continue
            if task not in profile.tasks and "*" not in profile.tasks:
                continue
            score = profile.reliability * 4.0 - profile.cost
            if prefer_recurrent:
                score += max(0.0, 10.0 - float(profile.recurrent_preference)) * 0.25
                if "rwkv" in profile.model.lower() or "rwkv" in profile.observer_id.lower():
                    score += 2.0
            candidates.append((score, profile))
        candidates.sort(key=lambda item: (-item[0], item[1].observer_id))
        return [profile for _, profile in candidates[: max(1, int(limit))]]

    def observe(
        self,
        profile: ObserverProfile,
        *,
        base_object: dict[str, Any],
        task: str,
        question: str = "",
        context: dict[str, Any] | None = None,
    ) -> dict[str, Any]:
        result = observe_via_protocol(
            profile,
            base_object=base_object,
            task=task,
            question=question,
            context=context,
        )
        if not isinstance(result, dict):
            raise RuntimeError(f"observer {profile.observer_id} returned a non-object response")
        result.setdefault("observer_id", profile.observer_id)
        result.setdefault("observer_kind", "model")
        result.setdefault("model", profile.model)
        result.setdefault("model_version", profile.model_version)
        result.setdefault("reliability", profile.reliability)
        source_digest = str(base_object.get("source_digest") or "").strip()
        default_group = profile.group_id or (
            f"source:{source_digest}" if source_digest else f"observer:{profile.observer_id}"
        )
        result.setdefault("group_id", default_group)
        result.setdefault("source_family", profile.source_family)
        return result

    def observe_many(
        self,
        *,
        base_object: dict[str, Any],
        modality: str,
        task: str = "observe",
        question: str = "",
        context: dict[str, Any] | None = None,
        limit: int = 4,
        prefer_recurrent: bool = False,
    ) -> dict[str, Any]:
        outputs_by_id: dict[str, dict[str, Any]] = {}
        errors_by_id: dict[str, dict[str, str]] = {}
        selected = self.select(
            modality=modality,
            task=task,
            limit=limit,
            prefer_recurrent=prefer_recurrent,
        )
        workers = max(1, min(len(selected), int(os.environ.get("XAVI_MEMORY_OBSERVER_CONCURRENCY", "8"))))
        def run(profile: ObserverProfile) -> dict[str, Any]:
            return self.observe(profile, base_object=base_object, task=task, question=question, context=context)
        if selected:
            with ThreadPoolExecutor(max_workers=workers, thread_name_prefix="xavi-observer") as pool:
                future_map = {pool.submit(run, profile): profile for profile in selected}
                for future in as_completed(future_map):
                    profile = future_map[future]
                    try:
                        outputs_by_id[profile.observer_id] = future.result()
                    except Exception as exc:
                        errors_by_id[profile.observer_id] = {"observer_id": profile.observer_id, "error": f"{type(exc).__name__}:{exc}"}
        return {
            "schema_version": "xavi-memory-observer-batch/v2",
            "selected": [p.observer_id for p in selected],
            "outputs": [outputs_by_id[p.observer_id] for p in selected if p.observer_id in outputs_by_id],
            "errors": [errors_by_id[p.observer_id] for p in selected if p.observer_id in errors_by_id],
            "concurrent": True,
        }
