from __future__ import annotations

import ast
from pathlib import Path


def test_canonical_memory_api_exposes_verified_duo_segmentation_admission() -> None:
    path = Path(__file__).resolve().parents[1] / "src/xavi_memory/api.py"
    tree = ast.parse(path.read_text())
    source = path.read_text()
    assert '"/duo/law-segmentation/admit"' in source
    assert "duo_law_segmentation_memory_observation_kwargs" in source
    assert "authority.step(**kwargs)" in source

    functions = {node.name: node for node in ast.walk(tree) if isinstance(node, ast.FunctionDef)}
    fn = functions["admit_duo_law_segmentation"]
    calls = [node for node in ast.walk(fn) if isinstance(node, ast.Call)]
    names = {
        node.func.id
        for node in calls
        if isinstance(node.func, ast.Name)
    }
    assert "duo_law_segmentation_memory_observation_kwargs" in names
    step_calls = [
        node for node in calls
        if isinstance(node.func, ast.Attribute) and node.func.attr == "step"
    ]
    assert len(step_calls) == 1
    assert any(keyword.arg is None for keyword in step_calls[0].keywords)
