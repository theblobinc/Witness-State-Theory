"""Schema validation for the vendored v1 contract schemas.

Two engines, selected at import time and NAMED in every validation result
so no record ever overstates what was checked:

1. ``jsonschema`` (Draft 2020-12) when the package is importable — the same
   engine the contract package's own tests/validate_package.py uses.
2. ``builtin-subset-v1`` — a stdlib-only validator covering exactly the
   keywords the five vendored schemas use: type (incl. type lists), const,
   enum, pattern, minLength, maxLength, minimum, maximum, required,
   properties, additionalProperties (false or a subschema), items,
   minItems, uniqueItems, allOf, if/then/else, and a date-time format
   sanity check.

NOT enforced by the builtin subset (recorded honestly, per the build
brief): $ref resolution (none of the vendored schemas use $ref),
propertyNames, contains, dependentRequired, unevaluatedProperties, and
format keywords other than date-time. Under the jsonschema engine,
``format`` is annotation-only unless a format checker is supplied — the
package validator does not supply one, so date-time is not enforced there
either; the builtin subset DOES sanity-check date-time. Everything else
in the vendored schemas is enforced by both engines.
"""
from __future__ import annotations

import re
from datetime import datetime

try:  # pragma: no cover - environment dependent
    import jsonschema as _jsonschema

    _HAS_JSONSCHEMA = True
except ImportError:  # pragma: no cover - environment dependent
    _jsonschema = None
    _HAS_JSONSCHEMA = False


def engine_name() -> str:
    if _HAS_JSONSCHEMA:
        version = getattr(_jsonschema, "__version__", "unknown")
        return f"jsonschema-{version}/draft2020-12"
    return "builtin-subset-v1"


def validate(instance, schema) -> list:
    """Return a list of violation strings ([] means valid)."""
    if _HAS_JSONSCHEMA:
        validator = _jsonschema.Draft202012Validator(schema)
        return [
            f"{err.json_path}: {err.message}"
            for err in sorted(validator.iter_errors(instance), key=lambda e: e.json_path)
        ]
    violations: list = []
    _validate_subset(instance, schema, "$", violations)
    return violations


# --------------------------------------------------------------------------
# Builtin subset validator (stdlib only)
# --------------------------------------------------------------------------

def _is_integer(value) -> bool:
    return isinstance(value, int) and not isinstance(value, bool)


def _is_number(value) -> bool:
    return (isinstance(value, (int, float)) and not isinstance(value, bool))


_TYPE_CHECKS = {
    "object": lambda v: isinstance(v, dict),
    "array": lambda v: isinstance(v, list),
    "string": lambda v: isinstance(v, str),
    "integer": _is_integer,
    "number": _is_number,
    "boolean": lambda v: isinstance(v, bool),
    "null": lambda v: v is None,
}


def _const_equal(instance, const) -> bool:
    # Keep booleans distinct from 0/1: False is not the integer 0 here.
    if isinstance(const, bool) or isinstance(instance, bool):
        return instance is const
    return instance == const


def _datetime_ok(value: str) -> bool:
    text = value
    if text.endswith("Z"):
        text = text[:-1] + "+00:00"
    try:
        datetime.fromisoformat(text)
    except ValueError:
        return False
    return True


def _validate_subset(instance, schema, path: str, violations: list) -> None:
    if not isinstance(schema, dict):
        return

    if "allOf" in schema:
        for idx, sub in enumerate(schema["allOf"]):
            _validate_subset(instance, sub, f"{path}.allOf[{idx}]", violations)

    if "if" in schema:
        cond: list = []
        _validate_subset(instance, schema["if"], path, cond)
        branch = "then" if not cond else "else"
        if branch in schema:
            _validate_subset(instance, schema[branch], path, violations)

    if "const" in schema and not _const_equal(instance, schema["const"]):
        violations.append(f"{path}: value {instance!r} != const {schema['const']!r}")
        return

    if "enum" in schema and not any(
        _const_equal(instance, choice) for choice in schema["enum"]
    ):
        violations.append(f"{path}: value {instance!r} not in enum {schema['enum']!r}")
        return

    declared_type = schema.get("type")
    if declared_type is not None:
        types = declared_type if isinstance(declared_type, list) else [declared_type]
        if not any(_TYPE_CHECKS[t](instance) for t in types):
            violations.append(
                f"{path}: expected type {declared_type!r}, got {type(instance).__name__}"
            )
            return

    if isinstance(instance, str):
        if "minLength" in schema and len(instance) < schema["minLength"]:
            violations.append(
                f"{path}: string length {len(instance)} < minLength {schema['minLength']}"
            )
        if "maxLength" in schema and len(instance) > schema["maxLength"]:
            violations.append(
                f"{path}: string length {len(instance)} > maxLength {schema['maxLength']}"
            )
        if "pattern" in schema and not re.search(schema["pattern"], instance):
            violations.append(
                f"{path}: string {instance!r} does not match pattern {schema['pattern']!r}"
            )
        if schema.get("format") == "date-time" and not _datetime_ok(instance):
            violations.append(f"{path}: string {instance!r} is not a valid date-time")

    if _is_number(instance):
        if "minimum" in schema and instance < schema["minimum"]:
            violations.append(f"{path}: {instance!r} < minimum {schema['minimum']!r}")
        if "maximum" in schema and instance > schema["maximum"]:
            violations.append(f"{path}: {instance!r} > maximum {schema['maximum']!r}")

    if isinstance(instance, list):
        if "minItems" in schema and len(instance) < schema["minItems"]:
            violations.append(
                f"{path}: {len(instance)} items < minItems {schema['minItems']}"
            )
        if schema.get("uniqueItems"):
            seen = set()
            for item in instance:
                key = repr(sorted(item.items())) if isinstance(item, dict) else repr(item)
                if key in seen:
                    violations.append(f"{path}: duplicate item violates uniqueItems")
                    break
                seen.add(key)
        item_schema = schema.get("items")
        if isinstance(item_schema, dict):
            for idx, item in enumerate(instance):
                _validate_subset(item, item_schema, f"{path}[{idx}]", violations)

    if isinstance(instance, dict):
        for key in schema.get("required", []):
            if key not in instance:
                violations.append(f"{path}: missing required property '{key}'")
        properties = schema.get("properties", {})
        for key, subschema in properties.items():
            if key in instance:
                _validate_subset(instance[key], subschema, f"{path}.{key}", violations)
        additional = schema.get("additionalProperties", True)
        if additional is False:
            for key in instance:
                if key not in properties:
                    violations.append(
                        f"{path}: additional property '{key}' is not allowed"
                    )
        elif isinstance(additional, dict):
            for key in instance:
                if key not in properties:
                    _validate_subset(
                        instance[key], additional, f"{path}.{key}", violations
                    )
