#!/usr/bin/env python3
"""Validate guide front matter, source ledgers, and workflow files."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

try:
    import jsonschema
    import yaml
except ImportError as exc:
    print(
        "Missing validation dependency. Run: python -m pip install -r requirements.txt",
        file=sys.stderr,
    )
    raise SystemExit(2) from exc


ROOT = Path(__file__).resolve().parents[1]
FRONT_MATTER_RE = re.compile(r"\A---\s*\n(.*?)\n---\s*\n", re.DOTALL)


def load_json(path: Path) -> dict:
    return json.loads(path.read_text(encoding="utf-8"))


def load_yaml(path: Path) -> dict:
    with path.open("r", encoding="utf-8") as handle:
        data = yaml.safe_load(handle)
    if not isinstance(data, dict):
        raise ValueError(f"{path} did not parse to a mapping")
    return data


def validate_with_schema(path: Path, schema_path: Path) -> dict:
    data = load_yaml(path)
    schema = load_json(schema_path)
    jsonschema.Draft202012Validator(schema).validate(data)
    return data


def parse_front_matter(path: Path) -> dict:
    text = path.read_text(encoding="utf-8")
    match = FRONT_MATTER_RE.match(text)
    if not match:
        raise ValueError(f"{path} is missing leading YAML front matter")
    data = yaml.safe_load(match.group(1))
    if not isinstance(data, dict):
        raise ValueError(f"{path} front matter did not parse to a mapping")
    return data


def source_ids_from_metadata(value: str) -> set[str]:
    return {part.strip() for part in re.split(r"[;,]", value) if part.strip()}


def main() -> int:
    schema_dir = ROOT / "schemas"
    guide_schema = load_json(schema_dir / "guide-frontmatter.schema.json")

    errors: list[str] = []
    known_source_ids: set[str] = set()

    for source_path in sorted((ROOT / "sources").glob("*.yml")):
        try:
            data = validate_with_schema(source_path, schema_dir / "source-ledger.schema.json")
            for source in data["sources"]:
                if not source.get("url") and not source.get("path"):
                    errors.append(f"{source_path}: source {source['id']} needs url or path")
                known_source_ids.add(source["id"])
        except Exception as exc:  # noqa: BLE001
            errors.append(f"{source_path}: {exc}")

    for workflow_path in sorted((ROOT / "workflows").glob("*.yml")):
        try:
            data = validate_with_schema(workflow_path, schema_dir / "workflow.schema.json")
            known_source_ids.add(f"workflow-{data['id']}")
            for checkpoint in data["checkpoints"]:
                guide_path = ROOT / checkpoint["guide"]
                if not guide_path.exists():
                    errors.append(f"{workflow_path}: missing guide {checkpoint['guide']}")
                for failure in checkpoint["failure_states"]:
                    for source_id in failure["source_ids"]:
                        if source_id not in known_source_ids:
                            errors.append(
                                f"{workflow_path}: unknown source id {source_id} in checkpoint {checkpoint['id']}"
                            )
        except Exception as exc:  # noqa: BLE001
            errors.append(f"{workflow_path}: {exc}")

    validator = jsonschema.Draft202012Validator(guide_schema)
    for guide_path in sorted((ROOT / "docs").rglob("*.md")):
        try:
            metadata = parse_front_matter(guide_path)
            validator.validate(metadata)
            for source_id in source_ids_from_metadata(str(metadata["sources"])):
                if source_id not in known_source_ids:
                    errors.append(f"{guide_path}: unknown source id {source_id}")
        except Exception as exc:  # noqa: BLE001
            errors.append(f"{guide_path}: {exc}")

    if errors:
        print("Metadata validation failed:", file=sys.stderr)
        for error in errors:
            print(f"- {error}", file=sys.stderr)
        return 1

    print("Metadata validation passed.")
    print(f"Known source IDs: {len(known_source_ids)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

