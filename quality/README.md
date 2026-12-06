# Quality assurance

- `master-execution-plan.md`: canonical hierarchical research-development plan, phase status, exit criteria, and execution rules.
- `branch-reconciliation.md`: current branch/ref inventory, provenance, consolidation status, and separately approved retirement decisions.
- `branch-consolidation-matrix.md`: path-by-path disposition of the 32 differences between `main` and the legacy research source; separates content migration from workflow approval.
- `research-traceability-matrix.md`: maps the research problem/gap through questions, objectives, variables, apparatus, measurement, calculations, outputs, and external acceptance gates.
- `provenance-register.md`: inventories preserved original inputs, imported history, current research/design records, and evidence classes not yet generated; distinguishes extant provenance from future data/approval requirements.
- `researcher-verification-notes.md`: internal researcher/adviser decisions and verification checklist; deliberately excluded from the submission PDF.
- `facility-inquiry-drafts.md`: DOST-first next-semester restart sequence and ready-to-edit ITDI CED, OneLab, MIRDC, and alternative-host inquiry drafts; EARIST is excluded as an apparatus route, and drafts are not sent correspondence or evidence of access.

The manuscript source is now aligned with the approved shaft-output contract. This directory contains review records, not substitutes for the manuscript or source evidence.

- `citation-audit.md`: bibliographic existence, metadata, and source-verification register.
- `rrl-balance-audit.md`: Philippine/international source count, ten-year recency cutoff, source classifications, and evidence-tier limits.
- `issue-inbox-protocol.md`: GitHub Issues message queue and active-session polling rules.
- `manuscript-audit.md`: current prose, formatting, methodological, and adversarial review findings.

Findings should be updated in place when corrected. Every material finding should identify the affected manuscript location, severity, evidence, corrective action, and verification status.

- `claim-evidence-matrix.md`: what each source actually supports and what it does not establish.
- `gap-validation-audit.md`: falsifiable gap hypothesis, closest prior art, search protocol, stop rule, and pivot criteria; includes pre-cutoff prior art excluded from the RRL.
- `source-search-log.md`: dated exact queries, repositories/patents searched, outcomes, evidence levels, and remaining search limitations.
- `research-cost-estimate.md`: conditional PHP research budget under the researcher-set ₱40,000 all-in ceiling with a 2× budget safety factor (conservative base-case limit ≤₱20,000), EARIST and ITDI CED facility/MOA leads, price references, calibration/test fees, and pressure-equipment compliance costs. The output objective is maximum feasible sustained shaft power, not a fixed wattage target.

- `unverified-literature-leads.md`: potentially relevant grey-literature items that must be authenticated before citation.

- `methodology-recommendations.md`: selected measurement decisions, candidate control/analysis approaches, and standards-applicability cautions; final facility-specific implementation and qualified review remain pending.
- `../engineering/shaft-power-measurement-plan.md`: candidate shaft torque/speed measurement, brake-load, fuel-to-shaft energy boundary, expander-selection, and safety plan; not a final apparatus specification.
- `authorship-audit.md`: text-only prose-quality review and authorship-provenance requirements; it is not an AI-detector score.

- `progress-log.md`: chronological record of repository changes, verification, and next work.
- `../scripts/optimize-rrl-columns.py`: PDF-based three-column RRL optimizer; install `../scripts/requirements-layout.txt`, then run it against the latest compiled PDF (RRL page ranges are build-dependent; determine them from the current PDF before using `--start-page`/`--end-page`). Its output is a candidate; do not run visual/layout validation until the researcher declares the manuscript final and locked (issue #22), then include it in the single final-production visual pass.

