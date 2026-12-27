from __future__ import annotations

import math
from typing import Any, Mapping, Sequence

WG_GEOCLIP_SCHEMA = "xavi-wg-geoclip/v1"
WG_GEOCLIP_GATE_SCHEMA = "xavi-wg-geoclip-gate/v1"
WG_GEOCLIP_PROFILE = "wg-geoclip-shared-evidence-v1"
WG_GEOCLIP_CAPSULE_SIGMAS = (1, 16, 256)
WG_GEOCLIP_AUTHORITY_PROFILE = {
    "authority": False,
    "neuralSelfAuthority": False,
    "exactLocationFactAuthority": False,
    "scaleDiagnosticsAreIndependentWitnesses": False,
    "externalWitnessRequiredForExactLocation": True,
}

_VALID_EPISTEMIC = {
    "observed", "reported", "inferred", "derived", "speculative",
    "supported", "refuted", "uncertain", "contested",
}
_EARTH_RADIUS_KM = 6371.0088


def _clamp(value: float, lo: float, hi: float) -> float:
    return max(lo, min(hi, float(value)))


def _finite(value: Any) -> bool:
    try:
        return math.isfinite(float(value))
    except (TypeError, ValueError):
        return False


def _text(value: Any, maximum: int = 256) -> str:
    if value is None:
        return ""
    return str(value).strip()[:maximum]


def _quantize(value: Any, digits: int = 9) -> float | None:
    try:
        number = float(value)
    except (TypeError, ValueError):
        return None
    if not math.isfinite(number):
        return None
    scale = 10 ** digits
    scaled = number * scale
    rounded = math.floor(scaled + 0.5) if scaled >= 0 else math.ceil(scaled - 0.5)
    out = rounded / scale
    return 0.0 if out == 0 else out


def _coordinate(value: Any, label: str = "coordinate") -> dict[str, float]:
    pair = value if isinstance(value, (list, tuple)) else None
    if pair is None and isinstance(value, Mapping) and isinstance(value.get("gps"), (list, tuple)):
        pair = value.get("gps")
    try:
        if pair is not None:
            latitude = float(pair[0])
            longitude = float(pair[1])
        else:
            if not isinstance(value, Mapping):
                raise TypeError
            latitude = float(value.get("latitude", value.get("lat")))
            longitude = float(value.get("longitude", value.get("lon", value.get("lng"))))
    except (TypeError, ValueError, IndexError) as exc:
        raise TypeError(f"{label} latitude/longitude must be finite") from exc
    if not math.isfinite(latitude) or latitude < -90 or latitude > 90:
        raise TypeError(f"{label} latitude must be finite and within [-90,90]")
    if not math.isfinite(longitude) or longitude < -180 or longitude > 180:
        raise TypeError(f"{label} longitude must be finite and within [-180,180]")
    return {"latitude": _quantize(latitude, 8), "longitude": _quantize(longitude, 8)}


def wg_geoclip_haversine_km(a: Any, b: Any) -> float:
    left = _coordinate(a, "left coordinate")
    right = _coordinate(b, "right coordinate")
    to_rad = math.pi / 180.0
    lat1 = left["latitude"] * to_rad
    lat2 = right["latitude"] * to_rad
    dlat = (right["latitude"] - left["latitude"]) * to_rad
    dlon = (right["longitude"] - left["longitude"]) * to_rad
    h = math.sin(dlat / 2) ** 2 + math.cos(lat1) * math.cos(lat2) * math.sin(dlon / 2) ** 2
    return _quantize(_EARTH_RADIUS_KM * 2 * math.atan2(math.sqrt(h), math.sqrt(max(0.0, 1.0 - h))), 6)


def _normalize_candidate(row: Mapping[str, Any], index: int = 0) -> dict[str, Any]:
    point = _coordinate(row, f"candidate[{index}]")
    try:
        score = float(row.get("score"))
    except (TypeError, ValueError) as exc:
        raise TypeError(f"candidate[{index}] score must be finite") from exc
    if not math.isfinite(score):
        raise TypeError(f"candidate[{index}] score must be finite")
    probability = row.get("probability")
    if probability is not None:
        try:
            probability = float(probability)
        except (TypeError, ValueError) as exc:
            raise TypeError(f"candidate[{index}] probability must be within [0,1]") from exc
        if not math.isfinite(probability) or probability < 0 or probability > 1:
            raise TypeError(f"candidate[{index}] probability must be within [0,1]")
    out: dict[str, Any] = {
        "sourceIndex": index,
        **point,
        "score": _quantize(score, 9),
    }
    if probability is not None:
        out["probability"] = _quantize(probability, 9)
    if row.get("id") is not None:
        out["id"] = _text(row.get("id"), 128)
    if row.get("label") is not None:
        out["label"] = _text(row.get("label"), 256)
    return out


def _normalize_candidates(rows: Sequence[Mapping[str, Any]] | None, max_candidates: int = 32) -> list[dict[str, Any]]:
    if not isinstance(rows, Sequence) or isinstance(rows, (str, bytes)) or not rows:
        raise TypeError("WG-GeoCLIP requires at least one geographic candidate")
    limit = max(1, min(64, int(max_candidates or 32)))
    parsed = [_normalize_candidate(row, index) for index, row in enumerate(list(rows)[:limit])]
    parsed.sort(key=lambda row: (-float(row["score"]), int(row["sourceIndex"])))
    out: list[dict[str, Any]] = []
    for index, row in enumerate(parsed):
        row = dict(row)
        row.pop("sourceIndex", None)
        out.append({"rank": index + 1, **row})
    return out


def _probability_entropy(candidates: Sequence[Mapping[str, Any]]) -> dict[str, float | None]:
    if len(candidates) < 2 or any("probability" not in row for row in candidates):
        return {"entropyNats": None, "normalizedEntropy": None}
    total = sum(float(row["probability"]) for row in candidates)
    if not total > 0:
        return {"entropyNats": None, "normalizedEntropy": None}
    probabilities = [float(row["probability"]) / total for row in candidates]
    entropy = -sum(p * math.log(p) for p in probabilities if p > 0)
    normalized = entropy / math.log(len(probabilities))
    return {
        "entropyNats": _quantize(entropy, 9),
        "normalizedEntropy": _quantize(_clamp(normalized, 0, 1), 9),
    }


def _maximum_pairwise_distance(candidates: Sequence[Mapping[str, Any]]) -> float:
    maximum = 0.0
    for i in range(len(candidates)):
        for j in range(i + 1, len(candidates)):
            maximum = max(maximum, wg_geoclip_haversine_km(candidates[i], candidates[j]))
    return _quantize(maximum, 6)


def _field_summary(candidates: Sequence[Mapping[str, Any]]) -> dict[str, Any]:
    entropy = _probability_entropy(candidates)
    first = candidates[0]
    top1 = {
        "latitude": first["latitude"],
        "longitude": first["longitude"],
        "score": first["score"],
    }
    if "probability" in first:
        top1["probability"] = first["probability"]
    return {
        "candidateCount": len(candidates),
        "top1": top1,
        "top1Top2Margin": _quantize(float(candidates[0]["score"]) - float(candidates[1]["score"]), 9) if len(candidates) > 1 else None,
        "probabilityEntropyNats": entropy["entropyNats"],
        "normalizedProbabilityEntropy": entropy["normalizedEntropy"],
        "maxPairwiseDistanceKm": _maximum_pairwise_distance(candidates),
    }


def _normalize_scale_diagnostics(rows: Any, final_top1: Mapping[str, Any]) -> list[dict[str, Any]]:
    if rows is None:
        return []
    if not isinstance(rows, list):
        raise TypeError("scaleDiagnostics must be an array")
    seen: set[int] = set()
    output: list[dict[str, Any]] = []
    for index, row in enumerate(rows):
        sigma = int(row.get("sigma"))
        if sigma not in WG_GEOCLIP_CAPSULE_SIGMAS:
            raise TypeError(f"scaleDiagnostics[{index}] sigma must be one of 1,16,256")
        if sigma in seen:
            raise TypeError(f"duplicate scale diagnostic sigma {sigma}")
        seen.add(sigma)
        candidates = _normalize_candidates(row.get("candidates"), max_candidates=16)
        top1 = candidates[0]
        output.append({
            "sigma": sigma,
            "embeddingDigest": _text(row.get("embeddingDigest"), 160) or None,
            "candidates": candidates,
            "field": _field_summary(candidates),
            "finalTop1DistanceKm": wg_geoclip_haversine_km(top1, final_top1),
            "interpretation": "experimental-scale-diagnostic",
            "independentWitness": False,
        })
    output.sort(key=lambda row: row["sigma"])
    return output


def _scale_summary(scale_diagnostics: Sequence[Mapping[str, Any]]) -> dict[str, Any]:
    sigmas = [int(row["sigma"]) for row in scale_diagnostics]
    all_present = all(sigma in sigmas for sigma in WG_GEOCLIP_CAPSULE_SIGMAS)
    maximum = 0.0
    for i in range(len(scale_diagnostics)):
        for j in range(i + 1, len(scale_diagnostics)):
            maximum = max(maximum, wg_geoclip_haversine_km(scale_diagnostics[i]["field"]["top1"], scale_diagnostics[j]["field"]["top1"]))
    return {
        "available": len(scale_diagnostics) > 0,
        "allScalesPresent": all_present,
        "sigmas": sigmas,
        "maxTop1SeparationKm": _quantize(maximum, 6) if len(scale_diagnostics) > 1 else None,
        "semanticsValidated": False,
        "interpretation": "diagnostic-only-until-validated",
        "countsAsIndependentWitness": False,
    }


def _normalize_model(model: Mapping[str, Any] | None) -> dict[str, Any]:
    model = dict(model or {})
    model_id = _text(model.get("modelId", model.get("id")), 256)
    revision = _text(model.get("revision"), 160)
    if not model_id:
        raise TypeError("WG-GeoCLIP modelId required")
    if not revision:
        raise TypeError("WG-GeoCLIP pinned model revision required")
    dtype = model.get("dtype")
    if isinstance(dtype, Mapping):
        dtype_value: Any = {_text(k, 64): _text(v, 64) for k, v in dtype.items()}
    else:
        dtype_value = _text(dtype, 64) or None
    return {
        "modelId": model_id,
        "revision": revision,
        "license": _text(model.get("license") or "MIT", 64),
        "runtime": _text(model.get("runtime") or "unknown", 128),
        "imageEncoder": _text(model.get("imageEncoder") or "", 256) or None,
        "locationEncoder": _text(model.get("locationEncoder") or "", 256) or None,
        "projectionDim": float(model.get("projectionDim")) if _finite(model.get("projectionDim")) else 512,
        "dtype": dtype_value,
    }


def project_wg_geoclip_evidence(input_data: Mapping[str, Any] | None = None) -> dict[str, Any]:
    source = dict(input_data or {})
    if source.get("schema") and source.get("schema") != WG_GEOCLIP_SCHEMA:
        raise TypeError(f"unsupported WG-GeoCLIP schema {source.get('schema')}")
    candidates = _normalize_candidates(source.get("candidates", source.get("topCandidates")))
    model = _normalize_model(source.get("model", source))
    image_digest = _text(source.get("imageDigest", source.get("imageContentDigest")), 160)
    image_embedding_digest = _text(source.get("imageEmbeddingDigest"), 160)
    gallery_digest = _text(source.get("galleryDigest", source.get("gpsGalleryDigest")), 160)
    if not image_digest:
        raise TypeError("WG-GeoCLIP imageDigest required")
    if not image_embedding_digest:
        raise TypeError("WG-GeoCLIP imageEmbeddingDigest required")
    if not gallery_digest:
        raise TypeError("WG-GeoCLIP galleryDigest required")
    field = _field_summary(candidates)
    scale_diagnostics = _normalize_scale_diagnostics(source.get("scaleDiagnostics"), field["top1"])
    return {
        "schema": WG_GEOCLIP_SCHEMA,
        "profile": WG_GEOCLIP_PROFILE,
        "authority": False,
        "neuralSelfAuthority": False,
        "epistemicStatus": "inferred",
        "memoryKind": "geographic-hypothesis",
        "model": model,
        "imageDigest": image_digest,
        "imageEmbeddingDigest": image_embedding_digest,
        "galleryDigest": gallery_digest,
        "candidates": candidates,
        "field": field,
        "scaleDiagnostics": scale_diagnostics,
        "scaleSummary": _scale_summary(scale_diagnostics),
        "provenance": {
            "source": "wg-geoclip-model-inference",
            "modelRevisionPinned": True,
            "galleryBound": True,
            "scaleDiagnosticsExperimental": len(scale_diagnostics) > 0,
        },
    }


def _normalize_witness(row: Mapping[str, Any], index: int) -> dict[str, Any]:
    point = _coordinate(row, f"independentWitnesses[{index}]")
    status_raw = str(row.get("epistemicStatus") or "reported").lower()
    epistemic_status = status_raw if status_raw in _VALID_EPISTEMIC else "uncertain"
    confidence = row.get("confidence")
    if confidence is not None:
        try:
            confidence = _clamp(float(confidence), 0, 1)
        except (TypeError, ValueError) as exc:
            raise TypeError(f"independentWitnesses[{index}] confidence must be finite") from exc
        if not math.isfinite(confidence):
            raise TypeError(f"independentWitnesses[{index}] confidence must be finite")
    out: dict[str, Any] = {
        "id": _text(row.get("id") or f"witness-{index + 1}", 128),
        "kind": _text(row.get("kind") or "geographic-evidence", 128),
        "sourceFamily": _text(row.get("sourceFamily") or row.get("source") or "", 128),
        "epistemicStatus": epistemic_status,
        "independent": row.get("independent") is True,
        "labelAuthority": row.get("labelAuthority") is True,
        **point,
    }
    if confidence is not None:
        out["confidence"] = _quantize(confidence, 9)
    if _finite(row.get("accuracyKm")):
        out["accuracyKm"] = _quantize(max(0.0, float(row.get("accuracyKm"))), 6)
    return out


def assess_wg_geoclip_evidence(input_data: Mapping[str, Any] | None = None, options: Mapping[str, Any] | None = None) -> dict[str, Any]:
    evidence = project_wg_geoclip_evidence(input_data)
    options = dict(options or {})
    max_corroboration_km = max(0.0, float(options.get("maxCorroborationKm", 50)))
    max_contradiction_km = max(max_corroboration_km, float(options.get("maxContradictionKm", 500)))
    max_field_dispersion_km = max(0.0, float(options.get("maxFieldDispersionKm", 1500)))
    min_score_margin = max(0.0, float(options.get("minScoreMargin", 0)))
    label_tolerance_km = max(0.0, float(options.get("labelToleranceKm", 5)))
    model_families = {str(value).lower() for value in ("geoclip", "wg-geoclip", evidence["model"]["modelId"])}
    witnesses = [_normalize_witness(row, index) for index, row in enumerate(options.get("independentWitnesses") or [])]
    assessed: list[dict[str, Any]] = []
    for witness in witnesses:
        top1_distance_km = wg_geoclip_haversine_km(witness, evidence["field"]["top1"])
        nearest_field_distance_km = min(wg_geoclip_haversine_km(witness, candidate) for candidate in evidence["candidates"])
        family = str(witness.get("sourceFamily") or "").lower()
        source_independent = bool(witness["independent"] and family not in model_families and "geoclip" not in family)
        corroborates = bool(source_independent and nearest_field_distance_km <= max_corroboration_km)
        contradicts = bool(source_independent and witness["epistemicStatus"] == "observed" and nearest_field_distance_km > max_contradiction_km)
        exact_label_match = bool(source_independent and witness["labelAuthority"] and witness["epistemicStatus"] == "observed" and top1_distance_km <= label_tolerance_km)
        assessed.append({
            **witness,
            "sourceIndependent": source_independent,
            "top1DistanceKm": top1_distance_km,
            "nearestFieldDistanceKm": nearest_field_distance_km,
            "corroborates": corroborates,
            "contradicts": contradicts,
            "exactLabelMatch": exact_label_match,
        })
    corroborating = [row for row in assessed if row["corroborates"]]
    contradictions = [row for row in assessed if row["contradicts"]]
    exact_labels = [row for row in assessed if row["exactLabelMatch"]]
    field_concentrated = evidence["field"]["maxPairwiseDistanceKm"] <= max_field_dispersion_km
    margin = evidence["field"]["top1Top2Margin"]
    margin_sufficient = margin is None or margin >= min_score_margin
    corroborated = len(corroborating) > 0
    contested = len(contradictions) > 0
    retention_promotion_eligible = corroborated and not contested and field_concentrated and margin_sufficient
    exact_location_promotion_eligible = len(exact_labels) > 0 and not contested
    reasons: list[str] = []
    if not corroborated:
        reasons.append("independent-geographic-witness-required")
    if contested:
        reasons.append("independent-observed-witness-contradiction")
    if not field_concentrated:
        reasons.append("candidate-field-dispersed")
    if not margin_sufficient:
        reasons.append("top-candidate-margin-below-threshold")
    if not exact_location_promotion_eligible:
        reasons.append("external-observed-location-label-required-for-exact-location")
    return {
        "schema": WG_GEOCLIP_GATE_SCHEMA,
        "evidenceSchema": WG_GEOCLIP_SCHEMA,
        "profile": WG_GEOCLIP_PROFILE,
        "authority": False,
        "neuralSelfAuthority": False,
        "exactLocationFactAuthority": False,
        "hypothesisStatus": "contested" if contested else ("supported" if corroborated else "inferred"),
        "memoryKind": "geographic-hypothesis",
        "retentionPromotionEligible": retention_promotion_eligible,
        "exactLocationPromotionEligible": exact_location_promotion_eligible,
        "exactLocationAuthoritySource": "external-observed-witness" if exact_location_promotion_eligible else None,
        "trainingLabelEligible": exact_location_promotion_eligible,
        "fieldConcentrated": field_concentrated,
        "marginSufficient": margin_sufficient,
        "corroborated": corroborated,
        "contested": contested,
        "corroboratingWitnessCount": len(corroborating),
        "contradictionCount": len(contradictions),
        "exactLabelWitnessCount": len(exact_labels),
        "thresholds": {
            "maxCorroborationKm": max_corroboration_km,
            "maxContradictionKm": max_contradiction_km,
            "maxFieldDispersionKm": max_field_dispersion_km,
            "minScoreMargin": min_score_margin,
            "labelToleranceKm": label_tolerance_km,
        },
        "scaleDiagnostics": {
            **evidence["scaleSummary"],
            "usedForPromotion": False,
            "usedAsIndependentWitness": False,
        },
        "witnesses": assessed,
        "reasons": reasons,
    }


# Compatibility aliases used by Python callers.
haversine_km = wg_geoclip_haversine_km
projectWgGeoClipEvidence = project_wg_geoclip_evidence
assessWgGeoClipEvidence = assess_wg_geoclip_evidence

# Canonical fixture digests mirror xavi-memory-js/src/core/utils.js for JSON-like values.
def _stable_digest_value(value: Any, depth: int = 0) -> Any:
    if value is None or isinstance(value, (str, bool)):
        return value
    if isinstance(value, (int, float)) and not isinstance(value, bool):
        number = float(value)
        if not math.isfinite(number):
            if math.isnan(number):
                return "[NaN]"
            return "[Infinity]" if number > 0 else "[-Infinity]"
        if isinstance(value, float) and value == 0:
            return 0
        if number.is_integer():
            return int(number)
        return value
    if depth >= 6:
        return "[max-depth]"
    if isinstance(value, (list, tuple)):
        return [_stable_digest_value(item, depth + 1) for item in list(value)[:64]]
    if isinstance(value, Mapping):
        keys = sorted(str(key) for key in value.keys())[:64]
        return {key: _stable_digest_value(value[key], depth + 1) for key in keys}
    return str(value)


def _canonical_digest_text(value: Any) -> str:
    import json
    return json.dumps(_stable_digest_value(value), ensure_ascii=False, separators=(",", ":"))


def _wg_digest(value: Any) -> str:
    import hashlib
    text = value if isinstance(value, str) else _canonical_digest_text(value)
    return "shake256-512:" + hashlib.shake_256(text.encode("utf-8")).hexdigest(64)


def project_wg_geoclip_fixture_manifest(fixture: Mapping[str, Any] | None = None) -> dict[str, Any]:
    fixture = dict(fixture or {})
    cases = fixture.get("cases") if isinstance(fixture.get("cases"), list) else []
    records: list[dict[str, str]] = []
    for row in sorted(cases, key=lambda item: str(item.get("id"))):
        case_payload = {
            "id": row.get("id"),
            "input": row.get("input"),
            "options": row.get("options"),
            "expectedEvidence": row.get("expectedEvidence"),
            "expectedGate": row.get("expectedGate"),
        }
        records.append({"id": str(row.get("id")), "caseDigest": _wg_digest(case_payload)})
    return {
        "schema": "xavi-wg-geoclip-fixture-manifest/v1",
        "profile": WG_GEOCLIP_PROFILE,
        "caseCount": len(records),
        "records": records,
        "authority": False,
    }


def digest_wg_geoclip_fixture_manifest(fixture: Mapping[str, Any] | None = None) -> str:
    return _wg_digest(project_wg_geoclip_fixture_manifest(fixture))


projectWgGeoClipFixtureManifest = project_wg_geoclip_fixture_manifest
digestWgGeoClipFixtureManifest = digest_wg_geoclip_fixture_manifest
