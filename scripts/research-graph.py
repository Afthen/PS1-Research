#!/usr/bin/env python3
"""Command-line interface for the local PS1 research graph validator."""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from research_graph import impact_report, load_json, validate_graph

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_GRAPH = ROOT / "quality/fixtures/rq2-domain-model.json"
DEFAULT_CONTRACT = ROOT / "quality/fixtures/domain-model-contract.json"


def _parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description="Validate and inspect the PS1 research graph.")
    subparsers = parser.add_subparsers(dest="command", required=True)

    validate = subparsers.add_parser("validate", help="validate a graph document")
    validate.add_argument("--graph", type=Path, default=DEFAULT_GRAPH)
    validate.add_argument("--contract", type=Path, default=DEFAULT_CONTRACT)
    validate.add_argument("--json", action="store_true", dest="as_json")

    impact = subparsers.add_parser("impact", help="list dependents of changed node IDs")
    impact.add_argument("--graph", type=Path, default=DEFAULT_GRAPH)
    impact.add_argument("--contract", type=Path, default=DEFAULT_CONTRACT)
    impact.add_argument("--changed-id", action="append", required=True)
    impact.add_argument("--json", action="store_true", dest="as_json")
    return parser


def main(argv: list[str] | None = None) -> int:
    args = _parser().parse_args(argv)
    try:
        graph = load_json(args.graph)
        contract = load_json(args.contract)
    except (OSError, ValueError, json.JSONDecodeError) as error:
        print(f"input_error: {error}", file=sys.stderr)
        return 2

    diagnostics = validate_graph(graph, contract, str(args.graph))
    if diagnostics:
        if args.as_json:
            print(json.dumps({"valid": False, "diagnostics": diagnostics}, indent=2, sort_keys=True))
        else:
            for item in diagnostics:
                entity = f" [{item['entity_id']}]" if item.get("entity_id") else ""
                print(f"ERROR {item['code']}{entity} {item['source']}#{item['path']}: {item['message']}")
        if args.command == "validate":
            return 1
        print("Impact report withheld because graph validation failed.", file=sys.stderr)
        return 1

    if args.command == "validate":
        if args.as_json:
            print(json.dumps({"valid": True, "diagnostics": []}, indent=2, sort_keys=True))
        else:
            print(f"Valid graph: {args.graph}")
        return 0

    try:
        report = impact_report(graph, contract, args.changed_id)
    except ValueError as error:
        print(f"impact_error: {error}", file=sys.stderr)
        return 2
    if args.as_json:
        print(json.dumps(report, indent=2, sort_keys=True))
    else:
        print("Changed: " + ", ".join(report["changed_ids"]))
        if not report["dependents"]:
            print("No declared dependents.")
        for item in report["dependents"]:
            path = " -> ".join(item["path"])
            relationships = " -> ".join(item["relationships"])
            print(
                f"depth={item['depth']}  {item['id']}  "
                f"via {path} ({relationships})"
            )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
