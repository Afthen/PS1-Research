"""Deterministic validator and dependency-impact helpers for the PS1 research graph.

The machine-readable contract lives in quality/fixtures/domain-model-contract.json.
This module intentionally uses only Python's standard library.
"""
from __future__ import annotations

import json
from collections import deque
from pathlib import Path
from typing import Any


def _pointer(*parts: object) -> str:
    """Build an RFC 6901 pointer, preserving an already-encoded parent pointer."""
    if parts and isinstance(parts[0], str) and parts[0].startswith("/"):
        prefix = parts[0].rstrip("/")
        remaining = parts[1:]
        suffix = "/".join(
            str(part).replace("~", "~0").replace("/", "~1")
            for part in remaining
        )
        return f"{prefix}/{suffix}" if suffix else (prefix or "/")
    return "/" + "/".join(
        str(part).replace("~", "~0").replace("/", "~1")
        for part in parts
    )


def _diagnostic(code: str, message: str, path: str, entity_id: str | None = None) -> dict[str, Any]:
    item: dict[str, Any] = {
        "severity": "error",
        "code": code,
        "message": message,
        "path": path,
    }
    if entity_id is not None:
        item["entity_id"] = entity_id
    return item


def _reject_json_constant(value: str) -> None:
    raise ValueError(f"Non-standard JSON constant {value!r} is not permitted.")


def _reject_duplicate_keys(pairs: list[tuple[str, Any]]) -> dict[str, Any]:
    """Reject duplicate object members instead of silently keeping the last value."""
    result: dict[str, Any] = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"Duplicate JSON object key {key!r} is not permitted.")
        result[key] = value
    return result


def load_json(path: str | Path) -> Any:
    """Load strict JSON; reject non-standard constants and duplicate object keys."""
    with Path(path).open("r", encoding="utf-8") as stream:
        return json.load(
            stream,
            parse_constant=_reject_json_constant,
            object_pairs_hook=_reject_duplicate_keys,
        )


def _is_nonempty_string(value: Any) -> bool:
    return isinstance(value, str) and bool(value.strip())


def _check_provenance(
    record: dict[str, Any],
    path: str,
    entity_id: str,
    schema: dict[str, Any],
    diagnostics: list[dict[str, Any]],
) -> None:
    provenance = record.get("provenance")
    if not isinstance(provenance, list) or not provenance:
        diagnostics.append(_diagnostic(
            "missing_provenance", "At least one provenance record is required.",
            _pointer(path, "provenance"), entity_id,
        ))
        return

    inaccessible = []
    for index, item in enumerate(provenance):
        item_path = _pointer(path, "provenance", index)
        if not isinstance(item, dict):
            diagnostics.append(_diagnostic(
                "invalid_provenance_record", "A provenance record must be an object.",
                item_path, entity_id,
            ))
            continue
        if item.get("kind") not in schema.get("provenance_kinds", []):
            diagnostics.append(_diagnostic(
                "unknown_provenance_kind", "The provenance kind is not declared by the contract.",
                _pointer(path, "provenance", index, "kind"), entity_id,
            ))
        if not _is_nonempty_string(item.get("source_ref")):
            diagnostics.append(_diagnostic(
                "missing_provenance_source", "A stable provenance source_ref is required.",
                _pointer(path, "provenance", index, "source_ref"), entity_id,
            ))
        access = item.get("access")
        if access is not None and access not in schema.get("access_states", []):
            diagnostics.append(_diagnostic(
                "unknown_provenance_access", "The provenance access state is not declared.",
                _pointer(path, "provenance", index, "access"), entity_id,
            ))
        inaccessible.append(access in ("inaccessible", "not_applicable"))

    if record.get("knowledge_status") == "verified" and inaccessible and all(inaccessible):
        diagnostics.append(_diagnostic(
            "unsupported_verified_state",
            "A verified record cannot rely exclusively on inaccessible or not-applicable provenance.",
            _pointer(path, "knowledge_status"), entity_id,
        ))


def _cycle_nodes(adjacency: dict[str, set[str]]) -> list[str]:
    """Return only vertices that belong to a directed cycle (iterative Kosaraju SCC)."""
    reverse: dict[str, set[str]] = {node: set() for node in adjacency}
    for source, targets in adjacency.items():
        for target in targets:
            if target in reverse:
                reverse[target].add(source)

    visited: set[str] = set()
    finish_order: list[str] = []
    for start in sorted(adjacency):
        if start in visited:
            continue
        stack: list[tuple[str, bool]] = [(start, False)]
        while stack:
            node, expanded = stack.pop()
            if expanded:
                finish_order.append(node)
                continue
            if node in visited:
                continue
            visited.add(node)
            stack.append((node, True))
            for target in sorted(adjacency[node], reverse=True):
                if target not in visited:
                    stack.append((target, False))

    visited.clear()
    cyclic: set[str] = set()
    for start in reversed(finish_order):
        if start in visited:
            continue
        component: set[str] = set()
        stack = [start]
        visited.add(start)
        while stack:
            node = stack.pop()
            component.add(node)
            for target in sorted(reverse[node], reverse=True):
                if target not in visited:
                    visited.add(target)
                    stack.append(target)
        if len(component) > 1 or start in adjacency[start]:
            cyclic.update(component)
    return sorted(cyclic)


def validate_graph(
    graph: Any,
    schema: dict[str, Any],
    source_path: str = "quality/fixtures/rq2-domain-model.json",
) -> list[dict[str, Any]]:
    """Validate graph records against the machine-readable Phase 1 contract."""
    diagnostics: list[dict[str, Any]] = []
    if not isinstance(graph, dict):
        diagnostic = _diagnostic("invalid_document", "The graph document must be a JSON object.", "/")
        diagnostic["source"] = source_path
        return [diagnostic]

    if graph.get("schema_version") != schema.get("schema_version"):
        diagnostics.append(_diagnostic(
            "unsupported_schema_version",
            f"Expected schema version {schema.get('schema_version')!r}; got {graph.get('schema_version')!r}.",
            "/schema_version",
        ))

    nodes = graph.get("nodes")
    edges = graph.get("edges")
    if not isinstance(nodes, list):
        diagnostics.append(_diagnostic("invalid_nodes_collection", "nodes must be an array.", "/nodes"))
        nodes = []
    if not isinstance(edges, list):
        diagnostics.append(_diagnostic("invalid_edges_collection", "edges must be an array.", "/edges"))
        edges = []

    node_types = set(schema.get("node_types", []))
    relationship_types = schema.get("relationship_types", {})
    lifecycle_statuses = set(schema.get("lifecycle_statuses", []))
    knowledge_statuses = set(schema.get("knowledge_statuses", []))
    all_ids: dict[str, tuple[str, str]] = {}
    node_records: dict[str, dict[str, Any]] = {}

    for index, node in enumerate(nodes):
        path = _pointer("nodes", index)
        if not isinstance(node, dict):
            diagnostics.append(_diagnostic("invalid_node_record", "A node must be an object.", path))
            continue
        node_id = node.get("id")
        if not _is_nonempty_string(node_id):
            diagnostics.append(_diagnostic("missing_node_id", "Every node requires a non-empty string id.", _pointer("nodes", index, "id")))
        else:
            if node_id in all_ids:
                diagnostics.append(_diagnostic(
                    "duplicate_id", f"ID is already used by {all_ids[node_id][0]}.",
                    _pointer("nodes", index, "id"), node_id,
                ))
            else:
                all_ids[node_id] = ("nodes", path)
                node_records[node_id] = node

        for field in schema.get("node_required_fields", []):
            if field not in node:
                diagnostics.append(_diagnostic(
                    "missing_required_field", f"Required node field {field!r} is missing.",
                    _pointer("nodes", index, field), node_id if _is_nonempty_string(node_id) else None,
                ))

        node_type = node.get("type")
        if not isinstance(node_type, str) or node_type not in node_types:
            diagnostics.append(_diagnostic(
                "unknown_node_type", f"Node type {node_type!r} is not declared.",
                _pointer("nodes", index, "type"), node_id if _is_nonempty_string(node_id) else None,
            ))
        if not isinstance(node.get("lifecycle_status"), str) or node.get("lifecycle_status") not in lifecycle_statuses:
            diagnostics.append(_diagnostic(
                "unknown_lifecycle_status", "Lifecycle status is not declared.",
                _pointer("nodes", index, "lifecycle_status"), node_id if _is_nonempty_string(node_id) else None,
            ))
        if not isinstance(node.get("knowledge_status"), str) or node.get("knowledge_status") not in knowledge_statuses:
            diagnostics.append(_diagnostic(
                "unknown_knowledge_status", "Knowledge status is not declared.",
                _pointer("nodes", index, "knowledge_status"), node_id if _is_nonempty_string(node_id) else None,
            ))
        if not isinstance(node.get("attributes"), dict):
            diagnostics.append(_diagnostic(
                "invalid_attributes", "Node attributes must be an object.",
                _pointer("nodes", index, "attributes"), node_id if _is_nonempty_string(node_id) else None,
            ))
        _check_provenance(node, path, node_id if _is_nonempty_string(node_id) else "", schema, diagnostics)

        if node_type in schema.get("quantity_node_types", []):
            attributes = node.get("attributes") if isinstance(node.get("attributes"), dict) else {}
            for field in schema.get("required_quantity_attributes", []):
                if not _is_nonempty_string(attributes.get(field)):
                    missing_code = "missing_required_unit" if field == "unit" else ("missing_required_measurement_plane" if field == "measurement_plane" else "missing_required_quantity_attribute")
                    diagnostics.append(_diagnostic(
                        missing_code,
                        f"Quantity nodes require a non-empty {field!r}.",
                        _pointer("nodes", index, "attributes", field),
                        node_id if _is_nonempty_string(node_id) else None,
                    ))
            value_field = schema.get("nullable_quantity_value_field")
            if value_field in attributes and attributes[value_field] is None:
                state_field = schema.get("quantity_value_state_field")
                reason_field = schema.get("quantity_value_reason_field")
                allowed_states = schema.get("unresolved_quantity_states", [])
                if attributes.get(state_field) not in allowed_states or not _is_nonempty_string(attributes.get(reason_field)):
                    diagnostics.append(_diagnostic(
                        "unresolved_quantity_without_reason",
                        "A null quantity value requires an explicit unresolved state and value_reason.",
                        _pointer("nodes", index, "attributes", value_field),
                        node_id if _is_nonempty_string(node_id) else None,
                    ))
            elif value_field in attributes and attributes[value_field] is not None and (
                isinstance(attributes[value_field], bool)
                or not isinstance(attributes[value_field], (int, float))
            ):
                diagnostics.append(_diagnostic(
                    "invalid_quantity_value", "A numeric quantity value must be a JSON number or null.",
                    _pointer("nodes", index, "attributes", value_field),
                    node_id if _is_nonempty_string(node_id) else None,
                ))

    # A shared namespace covers both node and edge identities.
    for index, edge in enumerate(edges):
        path = _pointer("edges", index)
        if not isinstance(edge, dict):
            diagnostics.append(_diagnostic("invalid_edge_record", "An edge must be an object.", path))
            continue
        edge_id = edge.get("id")
        if not _is_nonempty_string(edge_id):
            diagnostics.append(_diagnostic("missing_edge_id", "Every edge requires a non-empty string id.", _pointer("edges", index, "id")))
        else:
            if edge_id in all_ids:
                diagnostics.append(_diagnostic(
                    "duplicate_id", f"ID is already used by {all_ids[edge_id][0]}.",
                    _pointer("edges", index, "id"), edge_id,
                ))
            else:
                all_ids[edge_id] = ("edges", path)
        for field in schema.get("edge_required_fields", []):
            if field not in edge:
                diagnostics.append(_diagnostic(
                    "missing_required_field", f"Required edge field {field!r} is missing.",
                    _pointer("edges", index, field), edge_id if _is_nonempty_string(edge_id) else None,
                ))
        if not isinstance(edge.get("lifecycle_status"), str) or edge.get("lifecycle_status") not in lifecycle_statuses:
            diagnostics.append(_diagnostic(
                "unknown_lifecycle_status", "Lifecycle status is not declared.",
                _pointer("edges", index, "lifecycle_status"), edge_id if _is_nonempty_string(edge_id) else None,
            ))
        _check_provenance(edge, path, edge_id if _is_nonempty_string(edge_id) else "", schema, diagnostics)

    node_ids = set(node_records)
    parent_adjacency = {node_id: set() for node_id in node_ids}
    for index, node in enumerate(nodes):
        if not isinstance(node, dict):
            continue
        node_id = node.get("id")
        if not _is_nonempty_string(node_id):
            continue
        parent = node.get("parent_id")
        if parent is None:
            continue
        if not _is_nonempty_string(parent):
            diagnostics.append(_diagnostic(
                "invalid_parent_cardinality", "parent_id must be one node ID or null for a root.",
                _pointer("nodes", index, "parent_id"), node_id,
            ))
        elif parent not in node_ids:
            diagnostics.append(_diagnostic(
                "dangling_parent", f"Parent {parent!r} does not resolve to a node.",
                _pointer("nodes", index, "parent_id"), node_id,
            ))
        else:
            parent_adjacency[parent].add(node_id)
    structural_cycle = _cycle_nodes(parent_adjacency)
    if structural_cycle:
        diagnostics.append(_diagnostic(
            "structural_cycle",
            "Structural parent relationships contain a cycle involving: " + ", ".join(structural_cycle),
            "/nodes",
        ))

    relationship_adjacencies: dict[str, dict[str, set[str]]] = {
        name: {node_id: set() for node_id in node_ids}
        for name, rule in relationship_types.items() if rule.get("acyclic")
    }
    for index, edge in enumerate(edges):
        if not isinstance(edge, dict):
            continue
        edge_id = edge.get("id")
        relation = edge.get("type")
        rule = relationship_types.get(relation) if isinstance(relation, str) else None
        if rule is None:
            diagnostics.append(_diagnostic(
                "unknown_relationship_type", f"Relationship type {relation!r} is not declared.",
                _pointer("edges", index, "type"), edge_id if _is_nonempty_string(edge_id) else None,
            ))
            continue
        source_id = edge.get("from")
        target_id = edge.get("to")
        source_node = node_records.get(source_id) if _is_nonempty_string(source_id) else None
        target_node = node_records.get(target_id) if _is_nonempty_string(target_id) else None
        if source_node is None:
            diagnostics.append(_diagnostic(
                "dangling_edge", f"Edge source {source_id!r} does not resolve to a node.",
                _pointer("edges", index, "from"), edge_id if _is_nonempty_string(edge_id) else None,
            ))
        if target_node is None:
            diagnostics.append(_diagnostic(
                "dangling_edge", f"Edge target {target_id!r} does not resolve to a node.",
                _pointer("edges", index, "to"), edge_id if _is_nonempty_string(edge_id) else None,
            ))
        if source_node is not None and target_node is not None:
            source_type = source_node.get("type")
            target_type = target_node.get("type")
            allowed_sources = rule.get("source_types", ["*"])
            allowed_targets = rule.get("target_types", ["*"])
            valid_source = "*" in allowed_sources or source_type in allowed_sources
            valid_target = "*" in allowed_targets or target_type in allowed_targets
            if not (valid_source and valid_target):
                diagnostics.append(_diagnostic(
                    "invalid_relationship_endpoints",
                    f"{relation} does not allow {source_type} → {target_type}.",
                    _pointer("edges", index), edge_id if _is_nonempty_string(edge_id) else None,
                ))
            if rule.get("same_family"):
                families = schema.get("node_families", {})
                if families.get(source_type) != families.get(target_type):
                    diagnostics.append(_diagnostic(
                        "invalid_supersedes_family",
                        "supersedes must connect nodes from the same declared semantic family.",
                        _pointer("edges", index), edge_id if _is_nonempty_string(edge_id) else None,
                    ))
            if relation in relationship_adjacencies:
                relationship_adjacencies[relation][source_id].add(target_id)

    for relation, adjacency in relationship_adjacencies.items():
        cyclic = _cycle_nodes(adjacency)
        if cyclic:
            diagnostics.append(_diagnostic(
                "dependency_cycle",
                f"{relation} relationships contain a prohibited cycle involving: " + ", ".join(cyclic),
                "/edges",
            ))

    for item in diagnostics:
        item["source"] = source_path
    diagnostics.sort(key=lambda item: (
        item["source"], item["path"], item["code"], item.get("entity_id", ""), item["message"]
    ))
    return diagnostics


def impact_report(
    graph: dict[str, Any],
    schema: dict[str, Any],
    changed_ids: list[str],
) -> dict[str, Any]:
    """Return deterministic dependents and edge paths through declared impact relationships."""
    nodes = graph.get("nodes", [])
    edges = graph.get("edges", [])
    node_ids = {node.get("id") for node in nodes if isinstance(node, dict)}
    missing = sorted(set(changed_ids) - node_ids)
    if missing:
        raise ValueError("Unknown changed node ID(s): " + ", ".join(missing))

    adjacency: dict[str, set[tuple[str, str]]] = {node_id: set() for node_id in node_ids}
    rules = schema.get("relationship_types", {})
    for edge in edges:
        if not isinstance(edge, dict):
            continue
        relation = edge.get("type")
        rule = rules.get(relation, {}) if isinstance(relation, str) else {}
        if not rule.get("impact"):
            continue
        dependent = edge.get("from")
        prerequisite = edge.get("to")
        if dependent in node_ids and prerequisite in node_ids:
            adjacency[prerequisite].add((dependent, relation))

    starts = sorted(set(changed_ids))
    paths: dict[str, tuple[list[str], list[str]]] = {
        node_id: ([node_id], []) for node_id in starts
    }
    queue = deque(starts)
    while queue:
        current = queue.popleft()
        current_path, current_relationships = paths[current]
        for dependent, relation in sorted(adjacency[current]):
            if dependent not in paths:
                paths[dependent] = (
                    current_path + [dependent],
                    current_relationships + [relation],
                )
                queue.append(dependent)

    dependents = []
    for node_id, (path, relationships) in paths.items():
        if len(path) > 1:
            dependents.append({
                "id": node_id,
                "depth": len(path) - 1,
                "path": path,
                "relationships": relationships,
            })
    dependents.sort(key=lambda item: (item["depth"], item["id"], item["path"], item["relationships"]))
    return {
        "changed_ids": starts,
        "dependents": dependents,
        "relationship_types": sorted(
            name for name, rule in rules.items() if rule.get("impact")
        ),
    }
