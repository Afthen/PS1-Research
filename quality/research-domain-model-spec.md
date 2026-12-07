<!-- authored-by:assistant -->

# PS1 Research domain model and information contract

**Status:** Approved Phase 1 domain-model contract; Phase 2 graph-kernel implementation is tracked in [#127](https://github.com/Afthen/PS1-Research/issues/127). This approval does not authorize production migration or manuscript decomposition.  
**Workstream:** [#109](https://github.com/Afthen/PS1-Research/issues/109)  
**Candidate plan:** [#118](https://github.com/Afthen/PS1-Research/issues/118)  
**Phase 0 audit / ADR-001:** [#117](https://github.com/Afthen/PS1-Research/issues/117)  
**Pilot:** RQ2 / Objectives 3–4 — atomizer-inlet WCO temperature to measured shaft-power response; Objective 2 is a separate enabling design prerequisite.

## 1. Purpose and boundaries

This specification defines a recursive, typed information model for traceable research content. It is intended to make important facts, claims, engineering parameters, methods, evidence, and deliverables addressable and connected without turning the manuscript into generated prose or forcing all domain objects into one flat record.

The model is a semantic layer, not a document format, database, project-management replacement, or engineering approval system.

The first pilot models the **proposed** research chain only:

Research question → Objectives 3 and 4 → independent variable and controls → temperature/torque/speed measurement requirements → direct shaft-power calculation → primary outcome. Objective 2 is represented as an enabling design/fabrication prerequisite because the test objectives require a system to test; that dependency is an explicit agent-derived modeling relation, remains proposed, and is not presented as a separately approved change to the research scope. RQ3 / Objective 6 and the secondary efficiency outcome are outside this first pilot.

It must not create actual facility, apparatus, instrument, calibration, run, observation, or performance-result records where those things do not yet exist. Unknown and unselected values remain explicit.

### Non-goals

- No bulk manuscript decomposition or rewriting.
- No automated generation of interpretive prose, conclusions, or researcher decisions.
- No graph database, cloud service, network dependency, telemetry, or account-based runtime.
- No change to the approved research question, WCO batch scope, independent variable, outcomes, energy boundary, budget, facility route, or safety requirements.
- No inference that graph validity establishes dimensional correctness, engineering adequacy, statutory compliance, inspection, calibration, or physical safety.

## 2. Architectural layers

1. **Authoritative content:** researcher decisions, source material, manually authored narrative, engineering records, and structured entities each retain a clearly defined authoritative home.
2. **Structured semantic records:** stable entities and typed relationships are stored in version-controlled, human-reviewable files. Files are divided by bounded domain; do not create one unreviewable monolithic graph.
3. **Independent validation:** a local validator checks identity, schema, provenance, ownership, references, and dependency rules independently of document generation.
4. **Projection/rendering:** Typst remains the document composition and rendering layer. It may consume structured records, but layout code is not the domain model.
5. **Generated outputs:** PDFs, tables, indexes, diagrams, and impact reports are disposable projections with source-commit/toolchain provenance. They never become editable authorities.

Interpretive narrative remains manually authored. Structured entities may be cited or linked from prose, but the model must not paraphrase or replace authorial argument.

## 3. Recursive node contract

Every modeled entity is a node. Common fields are deliberately small:

| Field | Requirement | Semantics |
|---|---|---|
| `id` | Required, globally unique within the model namespace | Durable identity, independent of title, path, line number, rendered page, or wording |
| `type` | Required, from a declared type registry | Domain meaning and type-specific validation |
| `title` | Required where a human-readable label is useful | Mutable display label; never identity |
| `parent_id` | Required field; nullable only for a root | Exactly one structural parent, or explicit root; never encode cross-links here |
| `lifecycle_status` | Required | Draft/proposed/approved/active/completed/superseded/withdrawn state |
| `knowledge_status` | Required | Known/assumed/unresolved/unknown/inaccessible/derived/measured/verified/contradicted/not-applicable state |
| `provenance` | Required, one or more records | Where the node came from, who/what authored it, when, and with what limitations |
| `attributes` | Type-specific object | Typed domain fields; units and reference conditions travel with quantities |
| `notes` | Optional | Human explanation that does not replace typed fields |

A node may recursively own child nodes of any permitted type. The type registry controls which child types are meaningful; recursion does not imply that every type may contain every other type.

### Identity

- IDs are assigned once from a repository-wide namespace and are never recycled.
- IDs must not be generated from a title, filename, path, chapter number, line number, or list position.
- A human-readable type prefix is acceptable; the identity suffix is opaque and stable.
- Renames and moves update labels/locations while preserving the ID.
- Splitting or merging entities creates new IDs and explicit `supersedes` / `derived_from` lineage; do not silently reuse an old ID for a changed meaning.
- Duplicate IDs are fatal validation errors. References must resolve to exactly one node.

### Structural ownership and cross-links

- Each non-root node has exactly one `parent_id`.
- Structural containment is represented by `parent_id`, not duplicated as an ordinary relationship edge.
- Structural parent-child relationships must form a directed acyclic graph (a forest if multiple roots exist).
- Cross-cutting links are separate typed edges and do not confer ownership.
- A node may have many non-owning incoming/outgoing edges.
- A dependency cycle is evaluated according to the semantics of that relationship type; do not incorrectly reject legitimate mutual support/correlation as if it were structural containment.

## 4. Domain-specific entity families

The common node contract is shared, but type-specific fields preserve domain meaning.

| Family | Representative types | Required semantic distinctions |
|---|---|---|
| Research structure | project, chapter, section, research_question, objective, scope_item | Authored question/objective versus derived summary; current versus superseded scope |
| Knowledge and evidence | claim, source, evidence_item, citation, assumption, decision | A source is not the same as an evidence passage; support, contradiction, limitation, access, and confidence remain explicit |
| Engineering | subsystem, component, interface, parameter, equation, constraint, design_candidate | Units, dimensions, reference frame, boundary/measurement plane, assumptions, validity range, uncertainty, and selected/unselected state |
| Method and experiment | method, procedure, variable, control_condition, measurement_requirement, instrument, calibration, feedstock_batch, sample, run, observation, deviation | Planned requirement versus actual instrument/calibration/run/observation; independent run versus repeated time sample |
| Analysis and outcomes | calculation, analysis, metric, outcome, result | Formula and inputs versus calculated value; predicted/derived versus measured; primary versus supporting outcome |
| Deliverables | document, document_fragment, figure, table, presentation_slide, coursework_output, generated_artifact | Manually authored narrative versus derived projection; source dependencies and generated-from lineage |

This list is a type vocabulary proposal, not a requirement to instantiate every type in the first pilot. Add a type only when a real entity requires it and its invariants can be stated.

## 5. Typed relationship contract

Relationships are explicit records with their own identity, provenance, and status where the relation itself is uncertain or time-bounded.

| Relationship | Allowed source → target | Directional meaning |
|---|---|---|
| `supports` | source/evidence_item → claim, objective, variable, measurement_requirement, parameter, method, outcome, or design_candidate | Evidence/source supports the target within stated scope and limitations |
| `contradicts` | source/evidence_item/claim → claim/evidence_item | Evidence or a claim conflicts with the target; preserve the exact scope of contradiction |
| `derived_from` | derived node → one or more input nodes | The source node is the derived entity/value; targets are its identified inputs |
| `measures` | measurement_requirement/instrument → variable/parameter | A measurement requirement or instrument measures a defined quantity at a defined plane |
| `constrains` | constraint/control_condition/measurement_requirement → parameter/design_candidate/method | Requirement or condition limits a parameter, design, method, or operating domain |
| `implements` | component/procedure → subsystem/interface/method/design_candidate | Component or procedure realizes a specified function or method |
| `cites` | claim/document_fragment → source/citation | Authored passage or claim cites a source |
| `appears_in` | entity → document_fragment/figure/table/presentation_slide | Entity is represented in an authored document fragment or output |
| `generated_from` | generated_artifact → source entity/document_fragment | Projection/artifact is generated from identified source entities and toolchain |
| `depends_on` | node → prerequisite node; type-specific rules apply | A node requires another node for its validity or execution |
| `supersedes` | new node → superseded node of the same semantic family | New node replaces an older meaning/version without erasing history |
| `answers` | objective/method/result → research_question | Objective, method, or result addresses a research question |
| `varies` | method → variable | A controlled experimental factor is deliberately varied by a method |
| `controls` | method → control_condition | A condition is held within a declared target/band or monitored as a control |
| `calculates` | equation/calculation → parameter/metric/outcome | An equation/calculation produces a derived quantity or metric |
| `validates` | evidence_item/run/observation/result → measurement_requirement/claim/design_candidate | Independent evidence/test checks a specified requirement or claim |

Unknown relationship types, invalid endpoint types, missing endpoints, and structurally misused edges are validation errors. The edge vocabulary is extensible only through a reviewed type definition that states domain, direction, endpoint constraints, and cycle semantics.

For the Phase 2 pilot registry, `depends_on` and `generated_from` are explicitly acyclic and participate in change-impact traversal. A `depends_on` edge runs from dependent to prerequisite; impact from a changed prerequisite follows the reverse edge to its dependents. A `generated_from` edge runs from generated artifact to source; impact from a changed source follows the reverse edge to the generated artifact. Other relationship types do not propagate impact and are not assumed acyclic unless a reviewed contract entry says otherwise.

## 6. Provenance and state

Provenance is not a free-text citation field. Each record should capture, as applicable:

- origin kind: owner_decision, researcher_authored, external_source, measurement, calculation, agent_proposal, or derived_projection;
- stable source reference: issue/PR/commit, repository path and section, external DOI/URL, instrument record, or raw-data record;
- author/actor and date/version;
- access state (full text, abstract only, catalogue only, inaccessible, internal, or not applicable);
- source limitations, uncertainty, and validity range;
- the exact evidence passage, data location, or derivation reference when the claim requires it.

Keep lifecycle and epistemic state in separate fields; never overload one status field with unrelated meanings. At minimum, distinguish:

- **Lifecycle:** draft, proposed, approved, active, completed, superseded, withdrawn.
- **Knowledge/evidence:** known, assumed, unresolved, unknown, inaccessible, derived, measured, verified, contradicted, not_applicable.

A node can be proposed but unresolved, or measured but not independently verified. These are not contradictions. A node cannot be marked verified when every supporting provenance record is inaccessible or otherwise incapable of substantiating the assertion. Domain-specific state transitions must be explicit; for example, an instrument requirement does not become an actual selected instrument merely because it has a model field.

## 7. Quantities, equations, and engineering semantics

Any physical quantity or engineering parameter must preserve:

- quantity kind and symbol;
- numeric value only when actually established;
- unit and unit system;
- reference state/temperature/pressure where relevant;
- physical location or measurement plane;
- boundary conditions and operating domain;
- uncertainty and source/derivation;
- status distinguishing required, assumed, selected, calculated, and measured values.

An unresolved quantity may have a null value only when paired with an explicit unresolved/unknown state and a reason. Never interpret null as zero, unconstrained, ambient, safe, or approved.

Equations are entities with named variables, dimensional expectations, assumptions, validity conditions, and source/derivation. A dimensionally consistent equation is not automatically semantically valid.

## 8. Versioning, serialization, and migration

- Every model document declares a schema version.
- Schema changes are explicit and reviewable; validators must reject unsupported versions rather than guessing.
- IDs remain stable across serialization changes.
- Renames/moves preserve identity; semantic splits/merges record lineage.
- Migrations are deterministic, reversible where practical, and accompanied by old/new reconciliation.
- Human-readable diffs are a requirement, not an optional convenience.
- The model is local and version-controlled. No hosted database or external runtime is assumed.
- **Pilot serialization decision: JSON.** The same RQ2 fixture is parsed by Python's standard-library `json.tool` in `scripts/check-typst.sh` and loaded by the pinned Typst renderer through `json()` in `quality/fixtures/rq2-domain-model-probe.typ`. Both checks passed in exact-head Typst CI run [#47818321301](https://github.com/Afthen/PS1-Research/actions/runs/47818321301) at exact candidate head `96265d95fde783b2b0638b9c6393343ed9164a5f`; the probe also confirms JSON `null` maps to Typst `none` for root/unresolved values. This is a pilot-level choice, not a universal lock-in.
- **TOML alternative:** Typst 0.15.1 also has a native `toml()` data loader ([Typst data-loading reference](https://typst.app/docs/reference/data-loading/toml/)); Python's `tomllib` is standard-library support from Python 3.11 onward. TOML comments improve hand-authored files, but TOML has no null value: root parents and unresolved quantities must be represented through omitted keys plus explicit state fields. The workflow does not pin Python's minor version, so relying on `tomllib` would also make the parser baseline less explicit.
- **Typst-native alternative:** direct import and rendering are natural, but independent Python validation would require a Typst parser or a second exported representation, reintroducing source-text coupling.
- **Machine-readable type/relationship registry:** `quality/fixtures/domain-model-contract.json` records the node vocabulary, endpoint constraints, status/provenance enums, quantity requirements, and explicitly acyclic/impact-propagating relationship types used by the Phase 2 validator. Its definitions must remain semantically aligned with Sections 3–7 of this specification; update both in the same reviewed change when the contract evolves.
- **JSON tradeoff:** no comments and comparatively verbose nested records; keep explanatory prose in this specification and split future model data by bounded domain. JSON preserves explicit nulls and is supported by Python's standard-library parser across the workflow's possible Python versions; the same file is consumed directly by the pinned Typst renderer.
- Markdown remains the narrative/evidence explanation layer, not the sole graph store. No hosted database or external runtime is assumed.

## 9. Pilot fixture contract

The RQ2 / Objectives 3–4 fixture must represent:

1. The authored RQ2 and separate Objective 3 / Objective 4 nodes. Objective 2 remains a distinct gated system-design prerequisite linked by `depends_on`; it is not merged into the direct response objectives.
2. The proposed independent variable: measured bulk WCO temperature immediately upstream of the atomizer.
3. Controlled conditions: one traceable batch, WCO mass-flow target, combustion-air condition, fixed burner/atomizer configuration, common approved expander-inlet state target, common brake-load sequence, and steady-state rules.
4. The temperature measurement requirement at the actual atomizer-inlet plane, while leaving sensor selection and treatment levels unresolved.
5. Torque and rotational-speed measurement requirements at the shaft, with actual instrument selection/calibration unresolved.
6. The derived relation (P_b = \tau \omega) and the primary outcome: maximum sustained measured shaft power over the common brake-load sweep. RQ3 / Objective 6 and the secondary system-input-to-shaft efficiency outcome are deliberately excluded from this first bounded pilot.
7. Evidence/source links and the intended manuscript/traceability/presentation projections.

The fixture is proposal-level. It must not contain invented temperature setpoints, pressure/steam ratings, instrument models, facility access, calibration results, measured observations, or performance values.

## 10. Independent validation requirements

The Phase 1 fixtures must include a valid example and deliberately invalid counterexamples for:

- duplicate IDs;
- dangling node/edge references;
- unsupported node or relationship types;
- multiple structural parents;
- structural cycles;
- invalid endpoint-type combinations;
- unresolved provenance incorrectly promoted to verified/approved;
- a quantity missing its unit or measurement plane where the type requires one.

Expected failures must be specified independently of the parser/validator implementation. A generator must not certify itself by checking only its own output shape.

## 11. Pilot acceptance and stop condition

The pilot passes only when:

- candidate representations are assessed against the same semantic requirements, and the selected pilot representation preserves the fixture's meaning and reviewable diffs;
- the chosen representation is consumed by the pinned Typst renderer and independently parsed/validated by the local Python toolchain without network services;
- valid and invalid fixtures demonstrate the required invariants;
- one controlled source change yields an exact, bounded impact report and updates only declared dependent projections;
- a human reviewer can inspect the source diff and trace every pilot fact to its authority/provenance;
- narrative authorship and the current research/safety boundaries remain unchanged.

Do not expand to the manuscript, citation corpus, engineering model, or experimental data until this pilot passes. Pause is valid if the format comparison reveals that no candidate satisfies the semantic, authoring, and validation requirements without disproportionate complexity.
