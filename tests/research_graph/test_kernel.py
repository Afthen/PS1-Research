"""Independent tests for the PS1 research graph kernel."""
from __future__ import annotations

import copy
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))

from research_graph import impact_report, load_json, validate_graph  # noqa: E402

FIXTURES = ROOT / "quality" / "fixtures"


def load_fixture(name: str):
    return json.loads((FIXTURES / name).read_text(encoding="utf-8"))


def set_dotted(record, dotted_path, value):
    parts = dotted_path.split(".")
    current = record
    for part in parts[:-1]:
        current = current[int(part)] if part.isdigit() else current[part]
    final = parts[-1]
    if final.isdigit():
        current[int(final)] = value
    else:
        current[final] = value


def apply_mutation(graph, mutation):
    target = graph[mutation["target"]]
    if mutation.get("operation") == "append":
        target.append(copy.deepcopy(mutation["value"]))
        return
    record = next(item for item in target if item.get("id") == mutation["match_id"])
    set_dotted(record, mutation["field"], copy.deepcopy(mutation["value"]))
    if "also_set" in mutation:
        set_dotted(record, mutation["also_set"]["field"], copy.deepcopy(mutation["also_set"]["value"]))
    if "also_mutate" in mutation:
        extra = mutation["also_mutate"]
        extra_record = next(item for item in graph[extra["target"]] if item.get("id") == extra["match_id"])
        set_dotted(extra_record, extra["field"], copy.deepcopy(extra["value"]))


class ResearchGraphTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.contract = load_fixture("domain-model-contract.json")
        cls.base = load_fixture("rq2-domain-model.json")
        cls.invalid_catalog = load_fixture("rq2-invalid-cases.json")

    def test_phase1_fixture_is_valid(self):
        diagnostics = validate_graph(self.base, self.contract)
        self.assertEqual([], diagnostics)

    def test_all_phase1_counterexamples_fail_for_the_declared_reason(self):
        for case in self.invalid_catalog["cases"]:
            with self.subTest(case=case["id"]):
                graph = copy.deepcopy(self.base)
                apply_mutation(graph, case["mutation"])
                diagnostics = validate_graph(graph, self.contract)
                codes = {item["code"] for item in diagnostics}
                self.assertEqual({case["expected_failure"]}, codes, diagnostics)


    def test_strict_json_loader_rejects_duplicate_keys_and_nonstandard_constants(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "invalid.json"
            path.write_text('{"schema_version":"0.1.0","schema_version":"99.0.0"}', encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Duplicate JSON object key"):
                load_json(path)
            path.write_text('{"numeric_value":NaN}', encoding="utf-8")
            with self.assertRaisesRegex(ValueError, "Non-standard JSON constant"):
                load_json(path)

    def test_human_impact_report_includes_relationship_path(self):
        completed = subprocess.run(
            [
                sys.executable,
                str(ROOT / "scripts" / "research-graph.py"),
                "impact",
                "--changed-id",
                "ps1-objective-0002",
            ],
            cwd=ROOT,
            text=True,
            capture_output=True,
            check=False,
        )
        self.assertEqual(0, completed.returncode, completed.stderr)
        self.assertIn(
            "ps1-objective-0002 -> ps1-objective-0003",
            completed.stdout,
        )
        self.assertIn("(depends_on)", completed.stdout)

    def test_missing_ids_and_malformed_types_are_reported_without_crashing(self):
        graph = copy.deepcopy(self.base)
        del graph["nodes"][0]["id"]
        graph["nodes"][1]["type"] = ["not", "a", "type"]
        graph["edges"][0]["type"] = ["not", "hashable"]
        diagnostics = validate_graph(graph, self.contract)
        codes = {item["code"] for item in diagnostics}
        self.assertIn("missing_node_id", codes)
        self.assertIn("unknown_node_type", codes)
        self.assertIn("unknown_relationship_type", codes)

    def test_unsupported_schema_version_is_rejected(self):
        graph = copy.deepcopy(self.base)
        graph["schema_version"] = "99.0.0"
        codes = {item["code"] for item in validate_graph(graph, self.contract)}
        self.assertIn("unsupported_schema_version", codes)

    def test_prohibited_dependency_cycle_is_rejected(self):
        graph = copy.deepcopy(self.base)
        provenance = [{"kind": "agent_proposal", "source_ref": "test://cycle"}]
        graph["edges"].append({
            "id": "ps1-edge-test-9001", "type": "depends_on",
            "from": "ps1-objective-0002", "to": "ps1-objective-0003",
            "lifecycle_status": "proposed", "provenance": provenance,
        })
        codes = {item["code"] for item in validate_graph(graph, self.contract)}
        self.assertIn("dependency_cycle", codes)

    def test_cycles_in_unconstrained_cross_links_are_not_rejected(self):
        graph = copy.deepcopy(self.base)
        provenance = [{"kind": "agent_proposal", "source_ref": "test://cross-link-cycle"}]
        graph["edges"].extend([
            {"id": "ps1-edge-test-9002", "type": "derived_from", "from": "ps1-objective-0002",
             "to": "ps1-objective-0003", "lifecycle_status": "proposed", "provenance": provenance},
            {"id": "ps1-edge-test-9003", "type": "derived_from", "from": "ps1-objective-0003",
             "to": "ps1-objective-0002", "lifecycle_status": "proposed", "provenance": provenance},
        ])
        self.assertEqual([], validate_graph(graph, self.contract))

    def test_impact_report_is_transitive_deterministic_and_read_only(self):
        graph = copy.deepcopy(self.base)
        before = copy.deepcopy(graph)
        graph["edges"].append({
            "id": "ps1-edge-test-9004", "type": "depends_on",
            "from": "ps1-method-0003", "to": "ps1-objective-0003",
            "lifecycle_status": "proposed",
            "provenance": [{"kind": "agent_proposal", "source_ref": "test://impact"}],
        })
        before_with_edge = copy.deepcopy(graph)
        first = impact_report(graph, self.contract, ["ps1-objective-0002"])
        second = impact_report(graph, self.contract, ["ps1-objective-0002"])
        self.assertEqual(first, second)
        self.assertEqual([
            {"id": "ps1-objective-0003", "depth": 1,
             "path": ["ps1-objective-0002", "ps1-objective-0003"],
             "relationships": ["depends_on"]},
            {"id": "ps1-objective-0004", "depth": 1,
             "path": ["ps1-objective-0002", "ps1-objective-0004"],
             "relationships": ["depends_on"]},
            {"id": "ps1-method-0003", "depth": 2,
             "path": ["ps1-objective-0002", "ps1-objective-0003", "ps1-method-0003"],
             "relationships": ["depends_on", "depends_on"]},
        ], first["dependents"])
        self.assertEqual(before_with_edge, graph)
        self.assertNotEqual(before, graph)  # The test's own edge addition is the only mutation.

    def test_impact_does_not_propagate_through_non_dependency_relationships(self):
        report = impact_report(self.base, self.contract, ["ps1-rq-0002"])
        self.assertEqual([], report["dependents"])

    def test_generated_from_is_an_explicit_impact_relationship(self):
        graph = copy.deepcopy(self.base)
        graph["nodes"].append({
            "id": "ps1-generated-0001", "type": "generated_artifact",
            "title": "Generated projection", "parent_id": "ps1-project-0001",
            "provenance": [{"kind": "derived_projection", "source_ref": "test://generated"}],
            "attributes": {}, "lifecycle_status": "proposed", "knowledge_status": "derived",
        })
        graph["edges"].append({
            "id": "ps1-edge-test-9005", "type": "generated_from",
            "from": "ps1-generated-0001", "to": "ps1-source-0003",
            "lifecycle_status": "proposed",
            "provenance": [{"kind": "agent_proposal", "source_ref": "test://generated-from"}],
        })
        self.assertEqual([], validate_graph(graph, self.contract))
        report = impact_report(graph, self.contract, ["ps1-source-0003"])
        self.assertEqual([{
            "id": "ps1-generated-0001", "depth": 1,
            "path": ["ps1-source-0003", "ps1-generated-0001"],
            "relationships": ["generated_from"],
        }], report["dependents"])

    def test_quantity_requires_measurement_plane_and_reason_for_null_value(self):
        graph = copy.deepcopy(self.base)
        quantity = next(node for node in graph["nodes"] if node["id"] == "ps1-quantity-0001")
        del quantity["attributes"]["measurement_plane"]
        del quantity["attributes"]["value_reason"]
        codes = {item["code"] for item in validate_graph(graph, self.contract)}
        self.assertIn("missing_required_measurement_plane", codes)
        self.assertIn("unresolved_quantity_without_reason", codes)

    def test_impact_rejects_unknown_changed_ids(self):
        with self.assertRaises(ValueError):
            impact_report(self.base, self.contract, ["missing-node"])

    def test_diagnostics_include_source_and_stable_json_paths(self):
        graph = copy.deepcopy(self.base)
        graph["nodes"][7]["parent_id"] = "not-present"
        first = validate_graph(graph, self.contract, "fixture.json")
        second = validate_graph(graph, self.contract, "fixture.json")
        self.assertEqual(first, second)
        diagnostic = next(item for item in first if item["code"] == "dangling_parent")
        self.assertEqual("fixture.json", diagnostic["source"])
        self.assertEqual("/nodes/7/parent_id", diagnostic["path"])
        self.assertEqual("ps1-variable-0001", diagnostic["entity_id"])

        source_index = next(
            index for index, node in enumerate(self.base["nodes"])
            if node["id"] == "ps1-source-0002"
        )
        malformed_access = copy.deepcopy(self.base)
        malformed_source = malformed_access["nodes"][source_index]
        malformed_source["provenance"][0]["access"] = "not-a-declared-state"
        access_diagnostic = next(
            item for item in validate_graph(malformed_access, self.contract)
            if item["code"] == "unknown_provenance_access"
        )
        self.assertEqual(
            f"/nodes/{source_index}/provenance/0/access",
            access_diagnostic["path"],
        )


if __name__ == "__main__":
    unittest.main()
