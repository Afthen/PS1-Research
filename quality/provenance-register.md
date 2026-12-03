# Research provenance register

**Repository:** Afthen/PS1-Research  
**Working branch:** `research-hardening`  
**Last inventoried:** 4 December 2026  
**Purpose:** Record which research inputs and development artifacts actually exist, where they are preserved, and which evidence classes have not yet been generated. This register is an index, not a substitute for the primary artifact.

## 1. Existing preserved source material

| Artifact | Current path | Current Git blob | Role and limit |
|---|---|---|---|
| Original researcher-supplied proposal PDF | `research/source-material/original-draft.pdf` | `4ad5adcdf371f9b329d9b82c3d5434be88d1e961` | Primary immutable starting source. Use the PDF itself whenever the transcription is incomplete, ambiguous, or omits visual material. |
| Original draft text transcription | `research/source-material/original-draft-transcription.md` | `0e801e6ce7fe197d0a121a3cd98220410652b265` | Searchable working transcription; not a replacement for the PDF. Its conversion notes identify limitations. |
| Imported discussion snapshots | `research/history/model-turn-01.md` through `model-turn-08.md` | Eight separate blobs recorded in the repository tree | Preserved historical reasoning and earlier decisions. These are not current instructions; the current researcher decision in the issue/context/plan prevails. |
| Current proposal source | `manuscript/revised_proposal.typ` | `954e70d76cca8b85e3c37b0b4565f52ab3d48768` | Current M-178 editable submission source. It has not been compiled at this revision; the published preview is stale. |
| Engineering calculation/design bases | `engineering/boiler-thermal-sizing-basis.md`; `engineering/shaft-power-measurement-plan.md` | Current files tracked on `research-hardening` | Parametric thermal-sizing sequence, shaft measurement architecture, measurement planes, balances, and assumptions. They are proposal/design calculations, not signed construction drawings or validated equipment designs. |
| Source-search and source-to-claim records | `quality/source-search-log.md`; `quality/citation-audit.md`; `quality/claim-evidence-matrix.md`; `quality/gap-validation-audit.md`; `quality/rrl-balance-audit.md`; `quality/unverified-literature-leads.md` | Current files tracked on `research-hardening` | Record search routes, bibliographic checks, source-access limitations, claim support, lineage deduplication, and gap constraints. A catalogue, abstract, patent, or unauthenticated copy is never treated as full-text experimental evidence. |
| Manuscript/decision audit trail | `quality/manuscript-audit.md`; `quality/progress-log.md`; `quality/researcher-verification-notes.md`; `PROJECT_CONTEXT.md`; Git history | Current files and commit history | Records manuscript findings and corrections, researcher decisions, current verification requirements, and superseded decisions/failures. Use issue bodies as canonical current-state records and retain comment/commit history as provenance. |
| Method and acceptance records | `quality/methodology-recommendations.md`; `quality/adversarial-defense-readiness.md`; `quality/research-traceability-matrix.md`; `quality/authorship-audit.md` | Current files tracked on `research-hardening` | Records intended method, known panel objections, problem-to-measurement traceability, and text-only prose/authorship limitations. They do not demonstrate human coauthor approval or experimental execution. |
| Facility and cost planning | `quality/facility-inquiry-drafts.md`; `quality/research-cost-estimate.md`; issue #15 | Current files and canonical issue body | Draft inquiries and provisional cost allowances. No message has been sent, no quote/access has been confirmed, and no planning allowance is a supplier quotation. |

## 2. Evidence classes not yet available

| Evidence class | Current state | Capture rule when it becomes available |
|---|---|---|
| Adviser comments and ordinary institutional approval | No current signed/dated adviser approval artifact was identified in the repository inventory. Any ordinary adviser feedback, title/proposal approval, or institutional approval required by department procedure remains to be captured. The bounded research gap is established by the researchers and challenged at the thesis defense; no pre-defense adviser gap-acceptance artifact is required or presumed. | Preserve the original message/file and date; record the exact decision, scope, conditions, and resulting manuscript change. Do not reconstruct or paraphrase an approval as if signed. |
| Coauthor comprehension and substantive contributions | Not yet evidenced. Agent text review is not author approval. | Each named author records their genuine contribution and confirms understanding/approval of methods, equations, assumptions, limitations, and sources. Do not assign contributions or attestations on another author's behalf. |
| Institutional ethics, safety, PME, DOLE, host approvals | Not obtained. | Preserve official correspondence, approval identifiers, responsible professional, equipment/rating scope, conditions, expiry, and the exact activity authorized. A draft inquiry is not approval. |
| Supplier data and facility operating maps | No confirmed facility, expander, pump, burner, boiler, or supplier operating map has been accepted. | Store manufacturer-controlled source, exact model/revision, rated operating envelope, material compatibility, performance curves, correspondence, and the conditions to which the data apply. |
| Instrument specifications and calibration records | No final instrument chain is selected or calibrated. | Preserve model/serial, range, resolution, accuracy, calibration certificate, traceability, uncertainty, due date, calibration configuration, and channel mapping. |
| Pilot observations and raw experimental data | No apparatus operation or experimental trial has been performed. | Preserve immutable raw files per independent run, sample/batch ID, timestamp/time zone, instrument/channel metadata, calibration status, operator, setup, deviations, exclusions, and checksums. Never replace raw observations with cleaned or averaged data. |
| Analysis scripts and derived datasets | No experimental dataset exists yet. | Version-control scripts and environment/dependency versions; link every derived value to raw inputs, transformation, units, and analysis commit. |
| Meeting records and author contribution statements | No complete meeting/minutes or signed contribution register was identified in the current source inventory. | Preserve dated originals and identify participants, decisions, action owner, and affected requirement. Keep institution-required disclosure wording as a human confirmation item. |

## 3. Integrity and update rules

1. Preserve original supplied artifacts unchanged. Corrected transcriptions, annotated copies, derived tables, and revised proposal versions are separate artifacts with explicit parent/source links.
2. Never invent or backdate adviser approval, instrument calibration, facility access, meeting attendance, experiment observations, author contributions, or AI-assistance disclosure.
3. Every experimental raw-data record must be traceable to one WCO batch, independent run, apparatus configuration, sensor/channel map, and current calibration record.
4. Preserve superseded versions and failed verification attempts where they explain a decision; update the current index instead of erasing provenance.
5. When external or experimental evidence arrives, append the artifact's exact path, source, date, revision/blob, scope, and limitation here, then update the relevant issue, plan, and manuscript crosswalk.
6. The current repository contains proposal/design and literature evidence only. It must not be represented as containing a built machine, approved pressure boundary, calibrated measurement chain, pilot dataset, or experimentally validated result.

## 4. Current acceptance boundary

**Existing-artifact preservation inventory:** complete for the current repository tree.

**Prospective research-trail collection:** remains open. The absent evidence classes above are expected future deliverables or human approvals, not gaps that can be filled by agent-authored prose. Phase 05.5 must remain open until all required evidence that the project actually generates has been captured and coauthor/provenance requirements have been met.
