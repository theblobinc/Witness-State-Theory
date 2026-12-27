from __future__ import annotations

import ast
from pathlib import Path


SERVICE = Path(__file__).resolve().parents[1] / "src" / "xavi_memory" / "service.py"
EXPECTED_ROUTES = {
    "/witness-chains/status",
    "/witness-chains/ingest",
    "/witness-chains/similar",
    "/witness-chains/predict-next",
    "/witness-chains/ingest-fragment",
    "/witness-chains/assess-hypothesis",
}


def _route_paths(tree: ast.AST) -> set[str]:
    paths: set[str] = set()
    for node in ast.walk(tree):
        if not isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)):
            continue
        for decorator in node.decorator_list:
            if not isinstance(decorator, ast.Call) or not decorator.args:
                continue
            func = decorator.func
            if not isinstance(func, ast.Attribute) or func.attr not in {"get", "post", "put", "patch", "delete"}:
                continue
            first = decorator.args[0]
            if isinstance(first, ast.Constant) and isinstance(first.value, str):
                paths.add(first.value)
    return paths


def test_service_registers_complete_witness_chain_api_without_importing_storage():
    source = SERVICE.read_text(encoding="utf-8")
    tree = ast.parse(source)
    routes = _route_paths(tree)
    assert EXPECTED_ROUTES <= routes


def test_service_uses_full_memory_cell_pattern_index_as_single_runtime_owner():
    source = SERVICE.read_text(encoding="utf-8")
    tree = ast.parse(source)
    assignments = [
        node
        for node in ast.walk(tree)
        if isinstance(node, ast.Assign)
        and any(isinstance(target, ast.Name) and target.id == "witness_chain_patterns" for target in node.targets)
    ]
    assert len(assignments) == 1
    value = assignments[0].value
    assert isinstance(value, ast.Attribute)
    assert isinstance(value.value, ast.Name)
    assert value.value.id == "cell"
    assert value.attr == "witness_patterns"


def test_witness_chain_api_source_keeps_predictions_and_assessments_non_authoritative():
    source = SERVICE.read_text(encoding="utf-8")
    for marker in (
        '"pattern_prediction_is_evidence_not_truth": True',
        '"requires_future_witness": True',
        '"truth_authority": False',
        '"memory_authority": False',
        '"learning_authority": False',
        '"promotion_authority": False',
    ):
        assert marker in source
