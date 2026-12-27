from __future__ import annotations

from xavi_memory.wg_geoclip import (
    WG_GEOCLIP_AUTHORITY_PROFILE,
    WG_GEOCLIP_CAPSULE_SIGMAS,
    WG_GEOCLIP_GATE_SCHEMA,
    WG_GEOCLIP_PROFILE,
    WG_GEOCLIP_SCHEMA,
    assess_wg_geoclip_evidence,
    digest_wg_geoclip_fixture_manifest,
    project_wg_geoclip_evidence,
    project_wg_geoclip_fixture_manifest,
    wg_geoclip_haversine_km,
)


def _input():
    return {
        "model": {
            "modelId": "wg-geoclip-test",
            "revision": "fixture-v1",
            "license": "MIT",
            "runtime": "synthetic",
            "imageEncoder": "clip-vit-large-patch14",
            "locationEncoder": "equal-earth-rff",
            "projectionDim": 512,
            "dtype": {"vision": "q4", "location": "int8"},
        },
        "imageDigest": "sha256:image",
        "imageEmbeddingDigest": "shake256:embedding",
        "galleryDigest": "sha256:gallery",
        "candidates": [
            {"id": "a", "latitude": 53.9171, "longitude": -122.7497, "score": 0.90, "probability": 0.70},
            {"id": "b", "latitude": 53.9500, "longitude": -122.8000, "score": 0.70, "probability": 0.20},
            {"id": "c", "latitude": 54.1000, "longitude": -123.0000, "score": 0.40, "probability": 0.10},
        ],
        "scaleDiagnostics": [
            {"sigma": 1, "embeddingDigest": "scale:1", "candidates": [{"latitude": 53.9171, "longitude": -122.7497, "score": 0.8, "probability": 1.0}]},
            {"sigma": 16, "embeddingDigest": "scale:16", "candidates": [{"latitude": 53.9172, "longitude": -122.7498, "score": 0.8, "probability": 1.0}]},
            {"sigma": 256, "embeddingDigest": "scale:256", "candidates": [{"latitude": 53.9170, "longitude": -122.7496, "score": 0.8, "probability": 1.0}]},
        ],
    }


def test_projection_is_evidence_only_and_scale_capsules_are_diagnostic_only():
    evidence = project_wg_geoclip_evidence(_input())
    assert evidence["schema"] == WG_GEOCLIP_SCHEMA
    assert evidence["profile"] == WG_GEOCLIP_PROFILE
    assert evidence["authority"] is False
    assert evidence["neuralSelfAuthority"] is False
    assert evidence["memoryKind"] == "geographic-hypothesis"
    assert evidence["scaleSummary"]["allScalesPresent"] is True
    assert evidence["scaleSummary"]["semanticsValidated"] is False
    assert evidence["scaleSummary"]["countsAsIndependentWitness"] is False
    assert tuple(evidence["scaleSummary"]["sigmas"]) == WG_GEOCLIP_CAPSULE_SIGMAS
    assert WG_GEOCLIP_AUTHORITY_PROFILE["exactLocationFactAuthority"] is False


def test_independent_nearby_witness_supports_hypothesis_but_not_exact_location_without_label_authority():
    gate = assess_wg_geoclip_evidence(
        _input(),
        {
            "independentWitnesses": [
                {
                    "id": "map-terrain",
                    "kind": "map-evidence",
                    "sourceFamily": "open-map-witness",
                    "epistemicStatus": "observed",
                    "independent": True,
                    "labelAuthority": False,
                    "latitude": 53.9180,
                    "longitude": -122.7500,
                }
            ]
        },
    )
    assert gate["schema"] == WG_GEOCLIP_GATE_SCHEMA
    assert gate["hypothesisStatus"] == "supported"
    assert gate["retentionPromotionEligible"] is True
    assert gate["exactLocationPromotionEligible"] is False
    assert gate["trainingLabelEligible"] is False
    assert gate["authority"] is False
    assert gate["scaleDiagnostics"]["usedForPromotion"] is False
    assert gate["scaleDiagnostics"]["usedAsIndependentWitness"] is False


def test_external_observed_label_witness_can_make_training_label_eligible_without_granting_model_authority():
    gate = assess_wg_geoclip_evidence(
        _input(),
        {
            "independentWitnesses": [
                {
                    "id": "survey-label",
                    "kind": "gps-label",
                    "sourceFamily": "survey-gps",
                    "epistemicStatus": "observed",
                    "independent": True,
                    "labelAuthority": True,
                    "latitude": 53.9171,
                    "longitude": -122.7497,
                    "accuracyKm": 0.01,
                }
            ]
        },
    )
    assert gate["hypothesisStatus"] == "supported"
    assert gate["exactLocationPromotionEligible"] is True
    assert gate["exactLocationAuthoritySource"] == "external-observed-witness"
    assert gate["trainingLabelEligible"] is True
    assert gate["exactLocationFactAuthority"] is False
    assert gate["authority"] is False


def test_geoclip_family_cannot_self_corroborate_and_distant_observed_witness_contests():
    self_gate = assess_wg_geoclip_evidence(
        _input(),
        {
            "independentWitnesses": [
                {
                    "id": "same-model",
                    "sourceFamily": "wg-geoclip",
                    "epistemicStatus": "observed",
                    "independent": True,
                    "labelAuthority": True,
                    "latitude": 53.9171,
                    "longitude": -122.7497,
                }
            ]
        },
    )
    assert self_gate["hypothesisStatus"] == "inferred"
    assert self_gate["corroborated"] is False
    assert self_gate["exactLocationPromotionEligible"] is False

    contested = assess_wg_geoclip_evidence(
        _input(),
        {
            "independentWitnesses": [
                {
                    "id": "distant-observation",
                    "sourceFamily": "external-camera-gps",
                    "epistemicStatus": "observed",
                    "independent": True,
                    "labelAuthority": True,
                    "latitude": 49.2827,
                    "longitude": -123.1207,
                }
            ]
        },
    )
    assert contested["hypothesisStatus"] == "contested"
    assert contested["retentionPromotionEligible"] is False
    assert contested["trainingLabelEligible"] is False


def test_haversine_and_fixture_manifest_are_deterministic_and_non_authoritative():
    assert wg_geoclip_haversine_km(
        {"latitude": 53.9171, "longitude": -122.7497},
        {"latitude": 53.9171, "longitude": -122.7497},
    ) == 0.0
    fixture = {
        "cases": [
            {
                "id": "one",
                "input": _input(),
                "options": {},
                "expectedEvidence": project_wg_geoclip_evidence(_input()),
                "expectedGate": assess_wg_geoclip_evidence(_input(), {}),
            }
        ]
    }
    manifest = project_wg_geoclip_fixture_manifest(fixture)
    assert manifest["schema"] == "xavi-wg-geoclip-fixture-manifest/v1"
    assert manifest["caseCount"] == 1
    assert manifest["authority"] is False
    assert manifest["records"][0]["caseDigest"].startswith("shake256-512:")
    assert digest_wg_geoclip_fixture_manifest(fixture).startswith("shake256-512:")
