# Project Context

> **Purpose:** This is the repository's maintained working context for future conversations and agents. It is a reconciled project-state document, **not a verbatim chat transcript and not an append-only history**. The latest explicit researcher decisions and verified repository artifacts take precedence over older discussion.

**Last reconciled:** 2026-12-07  
**Repository:** [Afthen/PS1-Research](https://github.com/Afthen/PS1-Research)  
**Active lifecycle development branch:** `research-hardening`; PR #61 integrated the post-integration audit at merge commit `6e6b8b331e6821ab6ff33493f51d73eb106ca495`. The branch retains the post-PR-55 defense integration and PR #58 documentation reconciliation. The defense source branch `defense-ready-chapters-123` is preserved at `e6fdb31e0610ec35c15b8da2c7da17e7a2273405`.  
**Baseline consolidation PR:** [PR #1 — merged](https://github.com/Afthen/PS1-Research/pull/1)  
**PR state at last inspection:** PR #1 is the consolidated research baseline; PR #38 synchronized the canonical `CORE_RULES.md` snapshot to `main` (merge commit `44def78a591027a3fe6931b0d5069bdaa221956f`); PR #55 merged the defense proposal into `research-hardening` (`ff8a74b...`); PR #58 refreshed its dashboard/context/branch audit (`bc85e7f...`); PR #61 integrated the post-integration branch audit (`6e6b8b...`); PR #48 merged the E-12 queue contract into `main` (`90a4cc5...`); and PR #63 corrected the default-branch dashboard (`67b59cc...`). `research-hardening` remains intentionally separate from `main` pending a selective integration review.  
**Merged baseline commit:** `55e6ad89fb5f1910f91196f1d268c1bac5e34870`

---

## Latest reconciliation — 7 December 2026

- **Branch integration:** PR #55 merged `defense-ready-chapters-123` into `research-hardening` at merge commit `ff8a74bdefdde5af478321f7e02559ffa0890d45`. Its first parent is the lifecycle base `4e13e9ab65c36c8d9cc197b97675c9cf47eb0a08`; its second parent is the defense source `e6fdb31e0610ec35c15b8da2c7da17e7a2273405`. PR #58 then merged the dashboard/context/branch-inventory reconciliation into `research-hardening` at `bc85e7f3611f20f9f66295ac6b399439a309b40b`. PR #48 merged the E-12 queue contract into `main` at `90a4cc50397d0f4014da42acab37bdbb829236ca`; PR #63 then merged the one-file default dashboard correction into `main` at `67b59cc7cb9827fc6123e701d0bba538b72617d7`. PR #61 merged the three-file branch audit into `research-hardening` at `6e6b8b331e6821ab6ff33493f51d73eb106ca495`. All source refs were restored at their exact pre-merge SHAs. `main` is now at `67b59cc7cb9827fc6123e701d0bba538b72617d7`.
- **Current manuscript/build:** the consolidated source manuscript blob is `07aeacd9431dc54432f56805ab3a38220694cc7b`. Pinned Typst 0.15.1 build [run 47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327) compiled every Typst source with `bash scripts/check-typst.sh`, uploaded artifact [15995509646](https://github.com/Afthen/PS1-Research/actions/runs/47669085327/artifacts/15995509646), and successfully published the generated preview. Artifact ZIP size: 368,199 bytes; digest `sha256:04ed42ba808cb3da003e9025f799af376e4f34fac798f74cbc18c720d391a838`.
- **Generated preview:** `typst-preview` is still an orphan/generated-only publication ref, not manuscript source. Its README now records source branch `research-hardening`, source commit `ff8a74bdefdde5af478321f7e02559ffa0890d45`, manuscript link, and workflow link. Preview PDF blob: `9707238bb45bd895e03ec5c7e378eb649ed031fa`. Do not claim visual review or institutional formatting compliance.
- **Governance queue:** [#47](https://github.com/Afthen/PS1-Research/issues/47) has no active integration candidate. PRs #55, #58, and #48 are merged. PR #48's source branch is preserved at `1fba113b3dbbf089c4dc32ab00245c474a8f9846`; the queue contract is now on `main`.
- **Defense handoff:** [Master Plan #49](https://github.com/Afthen/PS1-Research/issues/49) remains open because the 6 December 20:00 PHT handoff target elapsed without evidence of researcher receipt, manuscript lock, institutional template/rubric confirmation, or team comprehension. Build and study-guide existence do not prove those human gates.
- **Research lifecycle:** the central paper/machine boundary remains Approach A/Approach B, one traceable characterized WCO batch, atomizer-inlet WCO temperature as the sole candidate independent variable, direct mechanical shaft power as primary outcome, and system-input-to-shaft efficiency as secondary outcome. Facility access, WCO characterization, apparatus selection, calibration, safety review, fabrication, pilot testing, and regulatory approvals remain next-semester gates under issue #15 and the lifecycle plan.
- **Visual-review boundary:** no PDF page/layout inspection or visual correction was performed. The explicit researcher-controlled manuscript lock under issue #22 remains in force. Compilation and preview publication are not visual review, institutional-format acceptance, technical validation, or physical safety approval.
- **Branch accounting and promotion:** the live branch search returned 13 refs: ten retained project/provenance refs and three temporary documentation-execution refs (`docs/post-merge-reconciliation`, `docs/post-integration-branch-audit`, and `docs/main-dashboard-reconcile`). Exact retained heads and current comparisons are reconciled in `quality/branch-reconciliation.md`. At exact branch-head snapshot `0b7edbc86a7529f4d0b6b71680bccd7815660c21`, `research-hardening` compared with `main` at `67b59cc7cb9827fc6123e701d0bba538b72617d7` as 3036 ahead / 16 behind across 32 changed paths (merge base `c4e8afa4b15171b5da2e371f9a20043e3a433278`). Do not merge it wholesale: the delta mixes the proposal manuscript, engineering/quality records, scripts, dashboard/context, and a Typst workflow change. The recommendation is selective reviewed promotion after researcher confirmation of the proposal baseline; workflow changes remain a separate I-10 gate. Preserve all refs; no branch deletion/archive is authorized.

## Defense-source audit detail — 5 December 2026 (pre-integration snapshot)

- **December 9 defense deliverable:** The current-semester final exam requires a defensible, study-ready Project Study 1 proposal comprising Chapters I–III. This is distinct from final thesis/research acceptance: physical fabrication, facility access, instrument selection/calibration, commissioning, pilot operation, and experimental data belong to next semester. Chapters I–III remain a revisable proposal baseline. The focused execution root is [Master Plan #49](https://github.com/Afthen/PS1-Research/issues/49), with audit/build/study work items #50–#52 and lean presentation plan [#59](https://github.com/Afthen/PS1-Research/issues/59).
- **Defense branch:** `defense-ready-chapters-123` was created from `research-hardening` at `97a2fe2122cb933b7d35fcb915c240b9905c0347`. Its initial manuscript-alignment commit is `ab016f002fd711e60e21f3e08e968f624a7d7f5d`. It is a focused work branch and does not replace the lifecycle development branch or authorize merging.
- **Terminology and candidate apparatus:** The manuscript title and definition now identify the independent variable precisely as atomizer-inlet WCO temperature, measured immediately upstream of the atomizer. Proposal-level apparatus planning identifies a small single-cylinder reciprocating steam engine with a mechanical reaction-arm brake/dynamometer as the leading candidate, not a selected/available unit. An impulse turbine remains conditional on verified facility and supplier evidence. No pressure, steam rate, numerical power rating, or final component is assumed.
- **Current-source Typst verification (5 December 2026):** The latest defense-branch manuscript at commit `b28645eda8768dcca04e081f17e131fcf47d1fda` (manuscript blob `07aeacd9431dc54432f56805ab3a38220694cc7b`) compiled successfully with pinned Typst 0.15.1 in [run 47466693507](https://github.com/Afthen/PS1-Research/actions/runs/47466693507). Artifact `typst-pdfs` ID `15909167709` was uploaded ([artifact](https://github.com/Afthen/PS1-Research/actions/runs/47466693507/artifacts/15909167709)). The PDF metadata reports 55 A4 pages; PDF SHA-256 is `c91f13f8caf11fc2d7fada8a51e866b52b765898f3cd481fcc7b0ca53c7f82a4`. The build includes M-186's moisture-bound hydrogen correction and M-189's removal of unreconciled numeric outputs from the Saputro (2026) comparator. PyMuPDF and pypdf parse all pages, but pypdf/Poppler emit nonfatal xref/metadata diagnostics; qpdf validation was unavailable (M-190). The source uses normal word spacing (`text.spacing: 100%`); Typst's `text.spacing` controls word spacing, not line spacing. Official course/institution formatting requirements—especially line spacing, font, margins, cover layout and citation style—remain unconfirmed. Preview publication was skipped on this focused branch. No PDF page/layout review was performed; issue #22's explicit researcher manuscript-lock requirement remains controlling. This defense-branch build does not validate the distinct lifecycle M-184 source on `research-hardening`, whose current-source runner-allocation failure remains under issue #33.
- **Manuscript audit checkpoints:** M-179 completed the source/dependency inventory (single 833-line M-184 Typst file, 56 manually maintained references, no imported content or external image/figure directives). M-180 completed a bounded text-level structural review of all three chapters. M-181 completed a bounded dimensional/unit/assumption review of the manuscript equations. Issue #34 documents the bounded M-178 contract-alignment checkpoint. M-184 corrected Chapter I/II wording so the bounded gap is researcher-established and challenged at defense, not awaiting adviser pre-approval. M-183 and M-185 completed bounded source-text scans on the lifecycle manuscript. For the separate defense source, M-186 corrected the as-received hydrogen/LHV basis conversion; M-187 confirmed 56/56 bibliography entries have in-text use and all 56 have claim–evidence-matrix records; M-188 found no placeholders, obsolete steam-output framing, unqualified first-ever/facility-approval claims, or default inferential-statistics commitments. The defense source passed Typst 0.15.1 build verification at run 47466693507. M-189 removed unreconciled Saputro (2026) numeric outputs from the manuscript because the full methods/tables remain inaccessible. Phase 02.1, 02.3, 02.4, and 02.5 are complete only at their stated document-review level; Phase 02.2 parser-level extraction for the distinct lifecycle M-184 source remains open because its CI run failed before runner allocation; 02.6.2 remains a live semantic findings register. None of these audits verifies physical design or testing.
- **Provenance inventory:** `quality/provenance-register.md` now inventories the current Git tree's original draft PDF/transcription, eight historical discussion snapshots, current M-184 manuscript blob, engineering/design records, source audits, and decision trail. Phase 05.5.1 is complete for existing-artifact inventory. Phase 05.5.2 remains open for future genuine adviser/coauthor approvals, safety/facility/supplier documents, instrument/calibration records, sample/run records, and immutable experimental data/analysis; these do not yet exist and must not be represented as collected.
- **Adversarial challenge boundary:** M-182 split the document-level defense review from physical acceptance. Mechanical-concept challenge (06.1.1), measurement-plane/equation identifiability (06.4.1), and documentary safety/regulatory holdpoint challenge (06.5.1) are complete at proposal level. Actual component selection/numerical design (06.1.2), instrument-chain selection/calibration (06.4.2), and site-specific PME/DOLE/host safety approvals (06.5.2) remain open. Phase 06 is not passed and no S1 physical gate is cleared.
- **Literature/evidence completion boundary:** Phase 04's bounded accessible-source challenge, source authentication/limitations, lineage handling, comparative synthesis, and researcher-established gap disposition are complete. The 8-local/7-international core RRL and 56-entry bibliography remain unchanged; M-187 confirmed in-text use and evidence-matrix linkage for all 56 references in the defense source. This closes citation-presence only, not sentence-level source support. The bounded gap is the researchers' defended contribution, not a first-ever or national-absence claim; inaccessible, catalogue-only, abstract-only, patent, and adjacent sources remain qualified.
- **Scope of this reconciliation:** The defense branch now contains the M-186 LHV-basis correction, M-187 citation-presence/evidence-matrix cross-check, M-188 lexical regression scan, current Typst build, defense matrix, full study guide, and concise quick reference. The current defense manuscript source is commit `b28645eda8768dcca04e081f17e131fcf47d1fda`, blob `07aeacd9431dc54432f56805ab3a38220694cc7b`; run 47466693507 generated artifact 15909167709 (55-page A4 PDF, SHA-256 `c91f13f8caf11fc2d7fada8a51e866b52b765898f3cd481fcc7b0ca53c7f82a4`). No visual review was performed; issue #22's explicit researcher manuscript-lock requirement remains controlling, and official course formatting remains unconfirmed. The distinct lifecycle `research-hardening` M-184 source remains uncompiled due runner-allocation failure under issue #33. The lifecycle-development branch remains separate from `main`; the defense branch was integrated into `research-hardening` through PR #55 and is preserved as provenance. No outreach, purchase, fabrication, pressure test, firing, or apparatus operation was performed. Issue #15 remains open for next-semester facility/feasibility work.

## Latest reconciliation — 3 December 2026

- **Correspondence model:** GitHub issue bodies are the canonical current-state records; comments are incoming deltas. Reconcile bodies and the latest `[AGENT REPLY]` in place, while preserving superseded decisions and failures in the appropriate audit/progress records. See `quality/issue-inbox-protocol.md`.
- **Repository cleanup:** PR #35 was merged on 3 December 2026 as `341104185fd8512c6d370f36c82ca510934c5dd3`. The former workflow, implementation, and tests are absent from all seven current branch trees checked. The recovery branch's README, project context, master plan, and progress log were also reconciled; active/recovery progress logs now retain a consolidated retirement and infrastructure-failure record. One historical branch ref remains because branch deletion is not exposed by the connected GitHub actions; its current tree is inert and contains no implementation. Historical issue comments and commits remain as provenance rather than being rewritten.
- **Researcher clarification — EARIST apparatus and Typst workflow:** EARIST has no apparatus that the project can use. Do not treat the FY2023 Thermal Power Plant Trainer procurement/grant record as an available asset, do not continue planning around EARIST as the integrated test facility, and do not deduct any EARIST apparatus/instruments as in-kind resources. The experimental apparatus/facility must come from an external host, partner, rental/service arrangement, or a revised feasible research design; none is confirmed yet. Per the researcher’s direction in issue #15, defer external facility/provider outreach and quote collection until next semester while continuing non-host-dependent engineering and manuscript work. At restart, approach DOST-ITDI CED first for facility/technical capability, DOST OneLab separately for WCO characterization referral, and DOST-MIRDC for calibration after instrument ranges are selected; compare other hosts after the DOST response. OneLab is a laboratory referral network, not the integrated steam-expander host. ITDI CED’s published internal facility-use service is G2G and does not establish external-student access; a negotiated service/MOA and written scope/fee may be required. Keep issue #15 open for this deferred external feasibility gate, safety/PME/DOLE pathway, and complete cost assessment. Separately, the 3 December Typst build deferral was superseded by the researcher's 4 December authorization of all GitHub Actions. The M-184 push-triggered Typst CI run and failed-job reruns (attempts 2 and 3) all failed before runner allocation; no compiler command or diagnostic exists. Stop retrying until hosted-runner allocation is restored. The visual-review lock under issue #22 remains unchanged. This supersedes the prior build-deferral instruction; the separate external-facility outreach deferral under issue #15 remains active.

- **Engineering method and statistical design (M-81 / issue #28):** Backwards compatibility is not a design constraint. Choose the most mechanically rigorous path supported by first principles and actual evidence: derive the fuel/combustion/boiler/expander chain from verified properties and balances, directly measure loaded-shaft torque and speed, and build configuration-specific performance maps with propagated uncertainty. Replace legacy methods or assumptions whenever a more physically valid and useful engineering method is supported. Use a configuration-specific experimental performance map, not formal H0/H1 or population-level inference. Map measured shaft power and system-input-to-shaft efficiency across achieved WCO atomizer-inlet temperature and a common brake-load sequence. Define independent runs as separate startup–steady-state–shutdown cycles after documented reset conditions; repeated time samples are not replicates. Report complete load-response curves, individual run results, repeatability, propagated measurement uncertainty, and practical differences. No sample size, inferential test, or p-value is promised without a separately justified design.
- **WCO rheology (M-147 / issue #32):** Engineering decision: measure apparent dynamic viscosity versus shear rate and temperature. The specified method is temperature-controlled, steady-shear rotational rheometry using coaxial-cylinder/concentric-cylinder (cup-and-bob) geometry as the selected measuring geometry under ISO 3219-2:2021 and ISO 3219-3:2026. Use documented equilibration/pre-shear/rest, log-spaced increasing/decreasing sweeps, and report torque, stress, geometry/gap, rpm, calculated shear rate, actual temperature, conditioning, repeatability, and calibration. Require the provider to establish the upper laminar shear-rate limit at each temperature before secondary-flow/turbulence onset; if needed, use a validated narrower-gap/double-gap coaxial geometry and re-establish torque/rate coverage. Do not report post-onset values as absolute viscosity. Measure WCO density at the actual pump-inlet temperature and each actual treatment temperature using a calibrated pycnometer in a temperature-controlled bath or validated temperature-controlled density meter; if pump-inlet temperature coincides with a treatment temperature, do not duplicate the point. Convert gravimetric mass flow to volumetric flow with $Q = dot(m)/rho(T)$ before pump-sizing, shear-rate, Reynolds-number, and hydraulic calculations. Do not use ambient-temperature density. For straight circular lines in steady, fully developed laminar flow, estimate nominal apparent wall shear rate as $8V/D = 32Q/(pi D^3)$ and apply the Rabinowitsch–Mooney correction $dot(gamma)_w = ((3n' + 1)/(4n')) dot(gamma)_("app")$, where $n'$ is the local log-slope of the measured flow curve (Chhabra & Richardson, 1999). Use only for incompressible, time-independent, no-slip, axisymmetric, fully developed laminar tube flow; if up/down sweeps differ beyond the method's repeatability/measurement uncertainty, do not apply it as a steady constitutive correction. For a Newtonian plateau, $n'\approx1$. Calculate expected shear ranges from the actual pump passages and lines; obtain filter/nozzle ranges from geometry or pressure–flow characterization. Regardless of rheometer coverage, validate the actual pump/filter/line/nozzle circuit at each candidate temperature before combustion by measuring pump speed, pump-discharge/nozzle-inlet pressure, filter differential pressure, nozzle-inlet temperature, and gravimetric WCO mass flow while maintaining target mass flow with a predeclared pump-speed rule. If nozzle shear exceeds the validated rheometer range, do not extrapolate; use a suitable high-shear method or actual-circuit pressure–flow testing. Fit Cross/Carreau–Yasuda only if supported by data; otherwise bounded interpolation. Hagen–Poiseuille is quantitative only for demonstrated Newtonian/laminar flow. D445/Cannon-Fenske is not selected; the published Brookfield fee with ASTM D2564/1084 is not accepted as a validated WCO method. DOST OneLab is now the preferred single-inquiry referral route for the WCO test package; ITDI CED remains the direct boiler/steam-system contact. D&L Analytical and SGS Philippines are unpriced fallback leads only. Actual method capability/quote remains open under facility issue #15. Do not set T1–T3 before actual feedstock rheology, fuel-circuit validation, and safety review.
- **Cost:** Previous D445-based ₱10,500/₱12,075/₱13,050/₱15,007.50/₱13,972.50 figures are superseded. Known-price non-rheology services plus three M-145 paired moisture checks are provisionally ₱11,250 before reserve / ₱12,937.50 with 15% reserve. The required rheology service is unpriced; no all-in budget or budget-fit conclusion is available.
- **WCO metering pump (M-157, 3 December 2026):** The provisional architecture is an appropriately sized, variable-speed external-gear positive-displacement pump as the first candidate, with a progressing-cavity pump as fallback if measured WCO viscosity, solids, suction duty, or shear sensitivity exceed the gear-pump supplier's envelope. The accessible PIP REEP006:2013 copy supports the preliminary gear-versus-progressing-cavity comparison (low-viscosity slip, high-temperature clearance changes, stator/material and dry-run limits, and independent relief); Intertek identifies the 2013 edition as superseded by PIP REEP006:2020, whose full text has not been reviewed, so the 2013 clauses are background only and not a current compliance basis. DOE-HDBK-1018/1-93 confirms that positive-displacement pump slip reduces actual delivery as discharge pressure rises. The design therefore retains gravimetric mass-flow feedback; pump rpm is not a flow measurement. At low commanded speeds, slip can become a larger fraction of theoretical displacement, so the supplier must confirm stable minimum speed and volumetric efficiency at the required low-flow point. Provide an independent full-capacity relief path upstream of the first discharge isolation valve. Danfoss BFP 11 L3L product data specify kerosene/light oil, 1.3–12.0 cSt, 7–15 bar, and 0–70 °C; this is not a WCO suitability rating. No model, displacement, motor, pump location, operating speed, or pressure is frozen. The engineering plan now gives a parametric sizing sequence for required volumetric flow, PD displacement/slip, differential pressure, NPSH available versus supplier NPSH3, pump shaft power/drive duty, and full-capacity relief sizing; supplier NPSH3 curves are commonly water-tested, so a validated WCO viscosity correction or representative-fluid confirmation is required rather than assuming the water curve transfers unchanged. No numeric sizing is possible until measured WCO properties, nozzle pressure/flow, actual suction/filter/line losses, and supplier curves are available. Supplier performance/material confirmation at the measured WCO duty, cold-start/NPSH check, and approved relief design remain mandatory. See `engineering/shaft-power-measurement-plan.md`, M-157 in `quality/source-search-log.md`, and the updated Chapter III procedure.
- **Pump-inlet characterization point (M-158, 3 December 2026):** Apparent-viscosity flow curves and density must be characterized at the actual pump-inlet temperature for the selected pump location, in addition to T1–T3 if distinct. The provisional pump may be upstream of the preheater, so its suction/slip/displacement/hydraulic duty can occur at a different WCO temperature than the atomizer-inlet treatments. If pump-inlet temperature coincides with a treatment temperature, do not duplicate the point. The manuscript, cost register, OneLab inquiry, researcher notes, and engineering plan are aligned. Any extra temperature point remains unpriced; the pump location and actual inlet temperature must be confirmed before the provider's sample-temperature list is frozen.
- **Steam-side energy accounting (M-160/M-161, 3 December 2026):** M-160 limited ṁ_s(h_s-h_fw) to a conditional feedwater-to-expander-inlet enthalpy-rise indicator. M-161 corrected the general boiler-only control-volume equation: its main steam term must use boiler-outlet flow and enthalpy (ṁ_bo h_bo,out), not expander-inlet h_s when a steam line separates the planes. The balance includes all other boiler outlets, feedwater inlet enthalpy, and boiler water/metal inventory change. Reconcile boiler-outlet and expander-inlet flow across intervening drains, vents, leaks, sample branches, and line-inventory changes; if the planes coincide, one measured state may serve both. If required boiler-outlet states/flows or mass-balance closure are missing, omit the derived boiler water-side rate. This does not change direct torque × speed as shaft power or the system-input-to-shaft efficiency boundary.
- **Steam quality sampling planes (M-162, 3 December 2026):** Where wet/two-phase steam quality is needed for a boiler-only water-side balance, obtain a representative sample at or as close as practicable to the boiler steam-outlet plane so the result defines h_bo,out. Separately sample at or immediately upstream of the expander inlet when its state is needed for expander characterization. One valid sample may serve both only when the physical planes coincide; do not substitute a measured state across intervening piping or state-changing components. A separating/throttling calorimeter is a candidate at either plane only after qualified facility/PME confirmation of representativeness and suitability. If quality cannot be established at a required plane, omit the corresponding enthalpy-based calculation. This corrects the M-161 procedure's earlier detailed description, which had described the expander-inlet sample but not explicitly assigned the same candidate method to the boiler-outlet plane.
- **Expander inlet-state control (M-177, 3 December 2026):** The manuscript now distinguishes the common approved expander-inlet pressure/temperature/quality target (controlled within predeclared tolerances) from steam mass flow (measured as a process response, not assumed constant). Actual state deviations are recorded; if the common target cannot be maintained, the run cannot be represented as a like-for-like common-state comparison. This is a textual clarification only; the actual expander map, target tolerances, flow meter, and pilot acceptance criteria remain facility-dependent and unverified.
- **Acknowledgment provenance (M-178, 3 December 2026):** The manuscript no longer thanks prospective external partners or laboratory personnel before any contribution is confirmed. External contributors will be acknowledged only after their assistance is established; adviser identity and institutionally required wording remain for researcher confirmation.
- **Waste-edible-oil boiler prior art (M-159, 3 December 2026):** Ino's Japanese application JP2022141525A (published 29 September 2022; granted as JP7619847B2 on 22 January 2025) explicitly identifies waste edible oil among fuels for a boiler generating process steam. It discloses steam-heated fuel tanks/lines, two-stage fuel heating, recirculation/filtration, a temperature-sensor-controlled electric line heater/heater band, gas-pilot ignition, and conventional startup/shutdown fuel substitution. It reports no numerical WCO fuel-temperature setpoint or measured atomizer-inlet-temperature series. It is a patent system disclosure, not experimental validation; no steam expander, direct shaft torque/speed, controlled WCO temperature series, auxiliary-inclusive fuel-to-shaft efficiency, or uncertainty is reported. The manuscript and gap audit now acknowledge waste-edible-oil steam generation/fuel-conditioning as prior art; the bounded contribution remains the controlled measured atomizer-inlet-temperature/direct shaft-power relationship and synchronized energy boundary. It is not a core RRL study.
- **Last successful Typst preview:** Manuscript commit `fcff3330e169ed0752bbd3d55959b415745df58e`, manuscript blob `5358deca21a11107ce81a382fa534cd1737b3cb0`, passed [run 47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916); artifact `typst-pdfs` (ID `15676521834`) uploaded and `typst-preview` matches that older source. **Current manuscript source is newer and uncompiled:** commit `2f53c65e40ca10f5b9ae8f8cc3c762bbcc608690`, blob `954e70d76cca8b85e3c37b0b4565f52ab3d48768` (the M-174 source checked at issue #34). The last successful Typst build remains run [47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916) on the older source commit `fcff3330e169ed0752bbd3d55959b415745df58e`; no current PDF artifact exists. Per issue #33, do not compile or recover runners during substantive drafting; perform one deliberate validation after content completion. Track the runner-start failure in [issue #33](https://github.com/Afthen/PS1-Research/issues/33); do not treat the existing preview as current. No visual review has been performed; issue #22's final-lock requirement remains in force.
- **Remaining facility gate (issue #15):** EARIST has no apparatus the group can use; the FY2023 trainer procurement/grant record is historical context only and must not be counted as available or in-kind. No external inquiry or quote collection has been initiated; the researcher directed that this stage be deferred until next semester. At restart, DOST-ITDI CED is the first integrated facility/host capability inquiry, DOST OneLab is the separate WCO-characterization referral route, and DOST-MIRDC is the calibration route after instruments and ranges are selected. ITDI's boiler procurement/award/NTP records do not prove current commissioning, serviceability, expander/brake capability, or external academic access. Obtain written equipment, safety/permit, access, scope, fee, and timeline evidence; do not assume DOST can host the complete experiment. DLSU and other external hosts remain alternatives only after the DOST response. The hard all-in ceiling is ₱40,000 with a conservative ≤₱20,000 base-case target; no safe, fully costed configuration is yet established.
- **M-148 adjacent prior art (3 December 2026):** Full-text reviewed two Sanata Dharma InCASST 2024 papers on used-lubricating-oil burner/boiler modelling and burner operation. They do not use WCO or report direct steam-expander shaft output; keep internal to the gap audit, not the 8/7 core RRL or bibliography. They defeat broad used-oil burner/boiler-control novelty but do not defeat the bounded WCO temperature-to-shaft-output gap.
- **M-149 adjacent prior art (3 December 2026):** The 1980 U.S. EPA SW-892 report documents used crankcase/industrial oil blends fired in a 18,000 lb/h steam boiler with steam atomization. It is historical used-lubricant combustion/emissions evidence, not WCO or turbine/shaft performance. Keep internal to the gap/safety audit, not core RRL/bibliography; it defeats generic waste-oil boiler/steam-atomization novelty, not the bounded WCO temperature-to-shaft-output question.
- **M-150 unauthenticated lead (3 December 2026):** A Scribd copy of a 2025 Politeknik Hasnur used-oil mini-PLTU proposal/final report describes a small steam generator and claims electrical output, but no direct shaft measurement or official institutional record was found; fuel, pressure, output, and efficiency statements conflict. Keep unverified and internal-only; do not cite or benchmark.

---

## 1. How to use and maintain this file

This file is the canonical continuity layer for the project. The complete phase hierarchy and measurable exit criteria are maintained in [`quality/master-execution-plan.md`](quality/master-execution-plan.md); use this file for current project facts and decisions, and the plan for execution structure.

When a new conversation or work session adds information:

1. Read this file and inspect the relevant repository artifacts before making changes.
2. Compare the new information against the current decisions and evidence.
3. Update affected sections **in place**. Merge new facts, replace superseded decisions, and remove obsolete assumptions.
4. Preserve unresolved questions as unresolved. Do not turn suggestions, estimates, or proposed design features into confirmed facts.
5. Keep this file concise enough to serve as working context. Do not paste raw chat transcripts or append every assistant response.
6. Update the reconciliation date and the short **Latest reconciliation** section below. That section describes only the current reconciliation; it is not a running activity log.
7. Use Git commits and repository diffs as the durable record of what changed between versions of this file.

Older source records named `research/history/model-turn-01.md` through `model-turn-08.md` remain in the repository as imported discussion material. They are historical inputs, not independent current instructions. Their useful decisions and reasoning have been consolidated here. Do not delete those source files unless the user explicitly asks for their removal.

If a future discussion contradicts this document, distinguish a clear new user decision from an assistant suggestion. A clear new user decision supersedes the older state. Otherwise, investigate and record the discrepancy instead of silently choosing one.

---

## 2. Project identity and invariant

### Research invariant

> Convert locally available waste cooking oil into useful mechanical shaft work through an engineered, experimentally evaluated combustion, boiler, and steam-expander system.

The project is a mechanical-engineering investigation of an energy-conversion system. Waste cooking oil provides the alternative-fuel and waste-recovery motivation; fuel conditioning, controlled delivery, atomization, combustion, heat transfer, and steam generation form the engineering chain.

### What must remain true

- WCO is the primary fuel.
- The system must convert WCO heat into measurable mechanical shaft work through a steam expander/engine.
- Steam is the working fluid/intermediate energy carrier, not the final product; no electrical generator is included.
- The work must contain substantive mechanical-engineering design of the fuel system, burner/boiler integration, steam expander/load, and measurement arrangement.
- Performance must be experimentally measurable and reproducible.
- Pressure-equipment and combustion safety are engineering requirements, not afterthoughts.
- The study must distinguish demonstrated performance from design intent and future capability.

### Paper and machine are deliberately different in scope

The agreed split is **Approach A for the research paper and Approach B for the physical machine**.

| Dimension | Research paper — Approach A | Machine — Approach B |
|---|---|---|
| Feedstock | One traceable, characterized commercial WCO source/batch | Design may accommodate a broader range of WCO properties |
| Purpose | A controlled, defensible experiment | An adaptable engineered prototype |
| Evidence | Results from the one defined feedstock and tested conditions | Design provisions plus whatever adaptability is actually tested |
| Permissible claim | Performance under the study's stated conditions | Potential adaptability; do not claim universal compatibility without validation |

The machine may incorporate adjustable fuel preheating, replaceable filtration stages, controllable fuel delivery, and controllable combustion-air supply. These are design capabilities, not proof that every type of WCO has been tested successfully. The paper must not imply multi-feedstock validation when the experiment uses one controlled feedstock.

---

## 3. Current research direction

### Working title

**Design, Fabrication, and Experimental Evaluation of an Integrated Waste Cooking Oil-Fired Boiler–Steam-Expander System: Effect of Atomizer-Inlet WCO Temperature on Shaft Power**

This is the current working title. The manuscript has been incrementally revised to reflect the shaft-output research contract; the title and full proposal still require adviser approval.

### Central research question

How does the temperature of pretreated WCO immediately upstream of the burner atomizer affect brake shaft power and steady-state system-input-to-shaft efficiency of an integrated WCO-fired boiler/steam-expander system under a defined mechanical load and controlled fuel mass flow?

### Experimental factor

- **Sole independent variable:** WCO temperature measured immediately upstream of the burner atomizer.
- **Treatment levels:** Three levels, denoted `T1`, `T2`, and `T3`.
- Do not assign arbitrary numeric setpoints. Establish the feasible range only after feedstock characterization, viscosity–temperature assessment, preliminary operation, and safety review.
- Do not copy temperature values from studies using different fuels, atomizers, engines, or burner configurations.

### Outcomes

**Primary outcome**
- Maximum sustained brake/shaft power delivered by the steam expander across the same predeclared brake-load sweep at each WCO-temperature treatment.

**Secondary outcome**
- Steady-state system-input-to-shaft efficiency at the corresponding maximum-power point, including every steady-state fuel chemical-energy rate, every included external auxiliary electrical input, and any external thermal-energy input crossing the boundary over the same synchronized measurement window. When external thermal input is zero, label WCO-only firing WCO-to-shaft and continued co-firing mixed-fuel fuel-to-shaft; when it is nonzero, label the result total-input-to-shaft regardless of fuel mix.

**Supporting outcomes**
- Steam-generation/consumption rate and measured steam pressure, temperature, and state.
- Shaft torque and rotational speed (the measured quantities used to calculate brake power).
- WCO mass-consumption rate and specific fuel consumption (kg WCO/kWh shaft output).
- Objective combustion-stability indicators.
- Exhaust-gas temperature, measured at a consistent location.

Combustion stability should be recorded using defined observations such as total operating time, uninterrupted operating duration, flameouts, fuel-feed interruptions, and nozzle-clogging events. Avoid relying only on subjective descriptions such as flame colour or visual stability.

### Controlled conditions

Hold these as consistently as the apparatus allows, and record deviations:

- WCO source, batch, preparation, and handling.
- Burner and atomizer configuration.
- WCO mass-flow rate (not merely volumetric flow).
- Combustion-air supply.
- Feedwater inlet temperature and flow/measurement condition.
- Boiler/steam-expander operating condition and pressure setpoint.
- The same predeclared sequence of brake-load points and the same control/stabilization rule, applied at every WCO-temperature treatment; the sequence is an operating procedure, not a second independent factor.
- Start-up, stabilization, steady-state measurement interval, and shutdown procedure.

Temperature changes can alter density and viscosity. Measure WCO density at every candidate treatment temperature using a calibrated pycnometer in a temperature-controlled bath or validated temperature-controlled density meter. Convert gravimetric mass flow to volumetric flow using $Q=dot(m)/rho(T)$ for pipe shear-rate, Reynolds-number, and hydraulic calculations; ambient-temperature density is not a substitute. A fixed volumetric delivery setting does not necessarily maintain the same fuel mass-flow rate. Fuel delivery therefore needs gravimetric measurement or another validated mass-flow method.

---

## 4. Experimental and calculation framework

### Feedstock

Use one traceable commercial food-establishment WCO source for the paper's experiment. Select the supplier only after access, permission, quantity, and traceability are confirmed. Do not assume that Jollibee, KFC, or any other named establishment has agreed to supply oil.

Record source, collection date, original oil type if known, usage/handling history, and batch identity. Apply one standardized feedstock-preparation protocol to the entire experimental batch: controlled settling/gravity separation, decanting, coarse filtration, fine filtration selected from pump/nozzle requirements, controlled dehydration with safe vapor handling, homogenization, and sealed compatible storage. Record raw and conditioned batch mass, moisture, insoluble solids, and mass yield. Characterize relevant properties subject to laboratory capability, including density, viscosity over the actual operating-temperature range, moisture, insoluble solids, acid value, gross heating value (HHV), derived lower heating value (LHV), and flash point. Apply the identical preparation protocol to all trials; pre-processing is a controlled constant, not a second independent variable. Full oil distillation/refining is not included by default because the study is direct combustion, not biodiesel production; add targeted treatment only if a measured contaminant or pilot failure justifies it. An oxygen-bomb calorimeter ordinarily determines HHV; LHV must be derived using measured hydrogen content and moisture or another justified, laboratory-validated method. Do not label HHV as LHV. Filtration alone must not be treated as proof that water or dissolved contaminants have been removed.

### Trial structure

- Conduct preliminary tests to select safe and practical `T1`, `T2`, and `T3`.
- Verify instrument readings and confirm that fuel mass flow and air supply can be held sufficiently constant.
- Compute brake power and system-input-to-shaft efficiency for each independent run from measured quantities; propagate instrument uncertainty and summarize independent-run repeatability. Assess whether first-order linearization is adequate for each measurement model; if nonlinearity is significant, use Monte Carlo propagation or the higher-order Taylor terms specified by JCGM 100:2008/Amd.1:2026. Formal inference/sample-size power analysis is optional only if the final question requires population-level claims and the design supports it; no default ANOVA, Bonferroni, or fixed sample-size prescription.
- A three-to-five-run-per-level range is for preliminary shakedown only; it is not presumed statistically powered. If resource limits force a small final sample, report a configuration-specific measured performance map with individual runs, measurement uncertainty, and practical differences; do not infer population effects or treat nonsignificance as equivalence.
- Define an independent trial as a separate startup–steady-state–shutdown cycle after the apparatus returns to documented starting conditions. Randomize treatment order and block by day or WCO batch where material.
- Repeated sensor readings within one run are not independent experimental replicates.
- **M-81 decision (issue #28):** The engineering path is a configuration-specific experimental performance map. The manuscript removes formal H0/H1 and population-level significance claims. Define independent runs as separate startup–steady-state–shutdown cycles after documented reset conditions; repeated sensor readings within one run are not replicates. Report full load-response curves, independent-run observations, repeatability, measurement uncertainty, and practical differences. Restrict conclusions to the tested apparatus, WCO batch, operating envelope, and conditions.

### Measurement and data reduction

- Determine steam production by mass over a defined steady-state interval. Condensate mass may represent steam mass only after capture completeness and repeatability have been validated.
- Close a water/steam mass balance for each run, accounting for feedwater, recovered condensate, blowdown, venting/relief discharge, leakage, and change in boiler inventory. Flag runs with unquantified losses.
- Establish the steam thermodynamic state. Do not assume dry saturated steam or quality (x=1) without evidence.
- Determine WCO consumption gravimetrically using a candidate variable-speed positive-displacement pump with load-cell feedback; independently verify mass-flow across treatment temperatures and operating pressure.
- Measure real auxiliary electrical energy using a suitable true-power analyzer, including the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition system, controls, and other loads inside the declared boundary. Do not use nameplate ratings as measured energy.
- Use accepted steam tables or an accepted water/steam formulation for enthalpy values.

Core relationships for the revised candidate system:

```text
Steam-generation/consumption rate:
m_dot_s = m_s / t

WCO mass-consumption rate:
m_dot_f = (m_f,initial - m_f,final) / t

Brake/shaft power:
P_shaft = 2*pi*N*T / 60
where N is shaft speed in rpm and T is measured torque in N·m

Specific fuel consumption:
SFC = m_dot_f / P_shaft
(use a consistent energy or power basis, e.g. kg/kWh)

Steam-energy rate (supporting subsystem measurement):
Q_dot_s = m_dot_s (h_s - h_fw)

Steady-state system-input-to-shaft efficiency:
eta_ss = P_shaft / (sum_j m_dot_f,j * LHV_j + sum_k P_aux,k + Q_dot_ext) * 100%
where j includes every fuel consumed, k every active external electrical auxiliary, and Q_dot_ext is the measured external thermal-energy input rate crossing the boundary (zero when no external thermal utility or directly injected thermal stream crosses the boundary), all over the same synchronized steady-state window. When Q_dot_ext is zero, label the result WCO-to-shaft only for WCO-only steady-state firing or mixed-fuel fuel-to-shaft if another fuel continues; when Q_dot_ext is nonzero, label it total-input-to-shaft regardless of fuel mix.
```

All energy-rate terms must use compatible units. Include measured external auxiliary electricity for every included process device, including any cooling-water pump or condenser fan, and measure any external thermal-energy input crossing the boundary. A feedwater/WCO heater powered electrically within the boundary contributes its measured real electrical input to the auxiliary sum only; do not add its delivered process-side heat duty to external thermal input. If an external thermal utility heats feedwater, auxiliary steam is injected, or another thermal stream crosses the boundary, quantify its net thermal input and label the result total-input-to-shaft. If no external thermal utility or injected thermal stream crosses the boundary, document that external thermal input is zero and apply WCO-only/mixed-fuel labels according to the steady-state fuel mix. If recovered combustion heat is used for preheating, define the boundary so internal recovered heat is not double-counted.

### Statistical treatment

Calculate the primary and secondary outcomes for each independent run, then report individual values, descriptive repeatability (mean, standard deviation/range), and propagated measurement uncertainty. Plot outcomes against actual measured WCO inlet temperature and report absolute/percentage changes with uncertainty. Formal inference (regression or group comparison) is conditional, not mandatory: use it only if the final question requires population-level generalization and the number/design of independent runs support it. Do not prescribe ANOVA, multiplicity correction, or a generic power-analysis sample size before pilot data and the final design exist. If the run count is small, present an engineering characterization with explicit limitations rather than a p-value-driven conclusion.

---

## 5. Research gap and claim boundaries

The broad idea of burning WCO, preheating it to reduce viscosity, atomizing it, and integrating waste-oil combustion with steam-generation equipment is **not by itself a defensible novelty claim**. Related prior work already exists.

The expanded search confirms that the broad ideas of WCO combustion, WCO preheating, pressurized WCO stoves, waste-oil/steam-assisted combustion, and integrated boiler/burner systems are not new in isolation. The current source set includes:

- **Philippine WCO-stove precedents:** Namoco et al. (2017) modified a pressurized kerosene stove for restaurant-derived WCO; the 2024 ISAT U library catalogue records a BSME thesis titled *Pressurized Used Cooking Oil Stove* (Gaitan et al., 2024), but its full text is not yet available.
- **WCO preheating/burner studies:** Hernady et al. (2019) used direct and burner-heat preheating modes; Wirawan et al. (2017) examined WCO preheating and atomization; Pratama et al. (2025) varied burner air-hole geometry; Wibowo (2025) and Marwanto (2025) describe a UNTAG Cirebon WCO-preheater thesis cluster whose full texts and project relationship require review.
- **Steam-assisted waste-oil/WCO combustion:** Yulianto (2022) and the apparently related Wibowo et al. (2023) project used water steam to intensify a used-lubricating-oil flame; Nur Ichsan (2023) tested WCO and used oil with water-vapor assistance; Irawan et al. (2025) and Chamidy et al. (2025) also used steam as combustion assistance rather than a separately delivered product.
- **Other WCO/steam comparators:** Sudarno et al. (2025) measured WCO-stove steam production using a water-boiling-test vessel; Irawan et al. (2026) used WCO in a steam-pressurized incinerator burner; Fernanda et al. (2026) integrated a steam boiler with a waste-oil stove to generate combustion airflow; Asmoro et al. (2025) (international core RRL) measured WCO-stove electrical consumption separately from thermal efficiency and supports auxiliary-inclusive energy accounting; Simpao et al. (2026) studied WCO/waste-oil blends in a Philippine stove.
- **Adjacent waste-oil systems:** Sudarno et al. (2024), Anufriev et al. (2021, 2022), Gad et al. (2021), and other cited works provide burner, atomization, steam-burner, or boiler context.

The defensible contribution is therefore not “first WCO burner,” “first preheated WCO stove,” “first WCO steam generator,” or “first mini steam power plant.” The researcher has now selected a mechanical shaft load as the useful end-use and excluded a generator. The researcher-established bounded contribution is a controlled evaluation of how **measured atomizer-inlet WCO temperature** affects **brake/shaft power and steady-state system-input-to-shaft efficiency** at a defined mechanical load, while holding WCO mass flow and combustion-air conditions controlled and including every fuel chemical-energy input, active external auxiliary electrical input, and any external thermal input in the same synchronized boundary. When external thermal input is absent, label the result WCO-to-shaft only if WCO is the sole steady-state fuel; otherwise include co-fuel energy and use mixed-fuel fuel-to-shaft terminology. When external thermal input is present, use total-input-to-shaft terminology regardless of fuel mix. A 2015 Polsri thesis already reports a kerosene/WCO-blend mini steam power plant; the candidate gap must therefore be narrower than the general WCO/steam-power concept. The researchers own and defend this bounded gap from the documented prior-art audit. Its limits must be disclosed because several closest local records are not fully accessible: ISAT U Gaitan et al. (2024) is catalogue-only; the UNTAG Cirebon Wibowo/Marwanto/Purnomo cluster is abstract/index-only with possible shared project lineage; Nur Ichsan (2023) has restricted Chapters IV–V; and the USM micro-steam-generator lead could not be authenticated and is excluded from technical claims. Do not treat these access limitations as evidence of absence or require researcher outreach where it is not possible. Yulianto (2022) and Wibowo et al. (2023) appear to be one project lineage and must not be counted as independent studies without confirmation.

The current manuscript bibliography contains 56 entries (including the rheometry standards, geometry guidance, non-Newtonian-flow reference, pump-selection/protection references, Ino's waste-edible-oil boiler patent, Morimoto et al.'s Japanese patent disclosure, and Yudda's Polsri companion thesis); source existence is not the same as full claim verification. Several records are abstracts, catalogue entries, or theses with restricted chapters. The claim-evidence matrix and citation audit identify these limitations; the remaining source-by-source claim audit is still open.

### Explicit exclusions from the current study

- No electrical generator or grid-connected power-generation stage. The useful output is mechanical shaft power from a small steam expander/engine driving a measured brake/dynamometer load. The exact expander type remains to be selected after feasibility and prior-art review.
- No multi-feedstock comparison as an experimental factor.
- No fuel-air-ratio study as an independent factor; hold air supply consistently.
- No unsupported claims of toxic-emission reduction, complete combustion, or regulatory emissions compliance. Such claims require appropriate calibrated gas analysis and a defined protocol.
- No commercial-boiler comparison unless a valid comparative design is added.
- No assertion that the apparatus has been fabricated, tested, certified, or proven safe before that work is actually completed.

---

## 6. Safety and engineering constraints

The proposed system involves combustion and pressurized steam. The pressure-containing equipment must be designed, fabricated, inspected, commissioned, and tested with qualified engineering oversight and in accordance with the applicable codes and legal requirements determined for the actual project.

Before fabrication/operation, establish the design and operating pressures, capacity, materials, vessel calculations, joints, heat input, water-level controls, pressure relief, instrumentation, inspection and pressure-test requirements, operating procedure, and emergency controls. A homemade welded tank or an informal leak check is not evidence of boiler safety.

Testing must not proceed with missing, bypassed, or unverified safety devices. No code-compliance or safety-certification claim may be made without the required documented review and approvals.

**Boiler personnel cross-reference:** The 2001 Supreme Court E-Library Rule 1160 text points Rule 1162(7) to RA 8495 Section 34, while the OSHC-hosted consolidated OSH Standards PDF prints Section 36. RA 8495 identifies Section 34 as *Personnel Required in Mechanical Plant* and Section 36 as *Practice Not Allowed for Firms and Corporations*. The manuscript now states this discrepancy explicitly. The project's rated capacity/classification are unknown; obtain written DOLE clarification before operation and do not infer an operator requirement or exemption from the conflicting cross-reference alone.

---

## 7. Manuscript, formatting, and Typst workflow

### User-specified manuscript format

- Paper: A4.
- Margins: 2 cm on all sides.
- Typeface: **Arial Narrow**.
- Size: **12 pt throughout**.
- Line spacing: single.
- Paragraph alignment: justified.
- Base word-space width: equal to the measured height of the capital letter `I` at the specified font and size. This is a glyph-height requirement, not “200% word spacing.”

Justification may expand spaces to fill a line. Any implementation must distinguish the requested base inter-word spacing from additional spacing introduced by full justification. Measure the actual capital-I glyph in the final font/style; do not approximate it as a percentage of a normal space.

### Current implementation status

The current manuscript source has A4 paper, 20 mm margins, and justified paragraphs. Body text, headings, tables, captions, references, running headers, and footers now use 12 pt Libertinus Serif. Heading hierarchy is expressed through bold/italic weight and paragraph structure rather than larger point sizes.

The main equation font is explicitly set to New Computer Modern Math at 12.056 pt to match the visible lowercase x-height of 12 pt Libertinus Serif. The measured glyph bounds are 433/1000 em for Libertinus Serif and 431/1000 em for New Computer Modern Math; the scale is therefore 12 × 433/431 = 12.0557 pt. This is a visual-height match, not a claim that the math font's nominal point size is exactly 12.000 pt. Subscripts and nested subscripts retain normal mathematical script sizing.

Fractions are forced to display style with math.display; the two calorimeter quality fractions that were embedded in prose have been moved into centered display equations so their full height does not disrupt paragraph line spacing. A prior build and representative equation pages were visually checked before the current visual lock. No visual inspection has been performed since issue #22; defer all further page/layout inspection until the researcher declares the substantive manuscript final and explicitly locks it.

The exact Arial Narrow/capital-I-height specification is **still not implemented**. The source still uses spacing: 200%, which doubles normal word-space width rather than setting it to capital-I height. Do not describe the PDF as meeting all institutional typography requirements until the licensed Arial Narrow route and word-spacing requirement are resolved.

### Uploaded Arial Narrow archive assessment (2026-12-02)

The user uploaded `arial-narrow.zip`. It contains `Arial Narrow/Arial Narrow.ttf` and a generic download-site `readme.html`.

Font metadata inspection found:
- Family: Arial Narrow (also registered with typographic family Arial / subfamily Narrow).
- Face in the file: **Bold**, full name “Arial Narrow Bold” — not the regular face.
- OpenType `OS/2.fsType = 8`, indicating restricted-license embedding.
- The archive does not establish a Microsoft distribution licence or permission to redistribute/embed the font in the repository/CI.

**Decision:** do not commit this font asset, redistribute it, or embed it in the generated PDF. Obtain a properly licensed, embeddable font file/route for Arial Narrow before implementing it in CI. The Microsoft font-list page identifies the family but does not itself provide the font file. Do not substitute a visually similar condensed font without the user's approval.

### Typst build

- Manuscript: `manuscript/revised_proposal.typ`
- Workflow: `.github/workflows/typst.yml`
- Check script: `scripts/check-typst.sh`
- CI pins Typst compiler version `0.15.1`.
- Workflow compiles every `.typ` source and uploads generated PDFs as the `typst-pdfs` artifact for 14 days.
- Build script writes to `${RUNNER_TEMP}/ps1-research-typst` by default.

After any manuscript or formatting change:
1. Compile with the pinned Typst version.
2. Inspect compiler diagnostics and confirm the artifact is generated.
3. Confirm the artifact and record the source commit and workflow run.
4. Do not perform visual/page-layout inspection while the manuscript is still being developed. Under issue #22, visual review is deferred until the researcher declares the substantive manuscript final and explicitly locks it; then perform the single complete Phase 07 production review.
5. Do not claim visual verification unless the generated pages were actually inspected.

**Historical snapshot (superseded):** The preceding paragraph recorded the stale preview before the M-108, M-145, and M-146 updates. The current preview is now published from manuscript commit `e2a9cda17d2b84a66ee26fc316d292f2b7edf4a4` in [Typst CI run 47012350356](https://github.com/Afthen/PS1-Research/actions/runs/47012350356); all Typst sources compiled, artifact `typst-pdfs` ID `15675767891` uploaded, and the preview manuscript blob matches. No visual review has been performed under issue #22. Compilation success does not establish formatting compliance or technical correctness.

**Current status — 3 December 2026:** The current manuscript is commit `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`, blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`. The last successful build remains run [47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916), which compiled the prior source commit `fcff3330e169ed0752bbd3d55959b415745df58e`, uploaded `typst-pdfs` (artifact ID `15676521834`), and published the preview. The latest unsuppressed Typst run is [47026752695](https://github.com/Afthen/PS1-Research/actions/runs/47026752695), source `0354d9d0b2259b03fead9a2fbacec05e77a178bf`; job `143981443264` failed before runner allocation with runner ID 0, empty runner name, and no steps. This is not a Typst compiler diagnostic. The two subsequent M-162 manuscript commits `44d226561af71f1787de5051d38dbe5ddfbbcd2c` and `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0` include `[skip ci]`, which suppresses `push`/pull-request workflow runs; it does not suppress `workflow_dispatch`. The Typst workflow exists on the default branch with manual dispatch enabled. Its active-branch preview-publication step has now been adjusted to run for both push and manual dispatch on `research-hardening`.

GitHub Status reports Actions operational, and the Dec 2, 2026 Webhooks/Actions incident was resolved at 20:51 UTC. Later separate workflow jobs on Dec 3 at 04:21–04:22 UTC still failed before runner allocation, indicating the current issue is not isolated to the Typst YAML. The available run metadata does not identify whether the remaining cause is exhausted included compute/spending budget, repository/organization Actions policy, or runner allocation. The connected GitHub integration cannot inspect account billing or administrative Actions settings. The researcher has reported 100% Actions usage; no new hosted-runner attempt was dispatched.

The current runtime has no Typst 0.15.1 executable or cached package and cannot resolve GitHub to install one. Static workflow/shell checks are not a substitute for compilation. Do not mark the current source compiled or update the preview until a successful build, artifact upload, and source/blob parity check are verified. See [issue #33](https://github.com/Afthen/PS1-Research/issues/33).

---

## 8. Current repository artifacts

| Path | Role / authority |
|---|---|
| `README.md` | Repository entry point, status, and navigation |
| `PROJECT_CONTEXT.md` | Canonical reconciled project context |
| `quality/master-execution-plan.md` | Durable hierarchical execution plan, phase status, and acceptance criteria |
| `manuscript/revised_proposal.typ` | Current revised Chapters I–III proposal; primary manuscript source |
| `research/source-material/original-draft.pdf` | Original supplied PDF retained as primary historical source |
| `research/source-material/original-draft-transcription.md` | Text conversion of the original draft; contains source-conversion limitations |
| `research/history/model-turn-01.md` … `model-turn-08.md` | Historical discussion inputs, preserved for provenance; not current instructions |
| `quality/citation-audit.md` | Source-existence and bibliographic metadata audit |
| `quality/manuscript-audit.md` | Manuscript, formatting, and adversarial findings |
| `quality/claim-evidence-matrix.md` | Claim-level boundaries and limitations for cited studies |
| `quality/unverified-literature-leads.md` | Unauthenticated research leads requiring primary-source verification |
| `quality/methodology-recommendations.md` | Selected measurement decisions plus candidate control/analysis methods; provider capability, facility-specific implementation, and required qualified review remain pending |
| `quality/authorship-audit.md` | Text-only prose-quality and authorship-provenance review; not an AI-detector score |
| `.github/workflows/typst.yml` | Typst CI workflow |
| `scripts/check-typst.sh` | Compiles every tracked Typst source |

Generated PDFs are CI artifacts rather than committed source files. The original draft and historical discussion files are retained in their dedicated locations; no research history has been discarded.

The revised manuscript remains a working proposal. Its unresolved researcher-verification items are not evidence of completed fabrication, testing, code review, or safety approval.

---
 
## 9. Unresolved decisions and next actions

These remain open until confirmed by the researchers, relevant institutional authorities, qualified engineers, or available facilities:

- [ ] Any ordinary institutional/adviser approval of the revised research direction or title required by department procedure. This is distinct from a pre-defense adviser check of whether the research gap is established; the gap is the researchers' responsibility and is challenged at the defense.
- [ ] Verify the actual safe expander/boiler/brake/instrument inventory and derive the maximum sustained shaft-power operating point that fits the 2× budget rule (issue #15). The working cost rule is a complete base-case estimate ≤₱20,000 and a 2× risk-adjusted total ≤₱40,000.
- [ ] Confirmed fabrication/testing facility and site constraints.
- [ ] Replace the partial PHP research-cost allowance with a complete, quote-backed budget after the external host, apparatus, and provider scope are known; reconcile the manuscript's required feedstock properties with actual laboratory capability and cost, including insoluble-solids determination and ash if a daf reporting basis is used.
- [ ] One WCO supplier, permission, adequate quantity, collection traceability, and batch plan.
- [ ] Laboratory access and final list of fuel characterization tests, including the viscosity quantity/method decision in issue #32.
- [ ] Numeric treatment temperatures based on measured properties and preliminary safe operation.
- [ ] Demonstrated ability to hold and measure fuel mass-flow rate across temperature treatments.
- [ ] Validated steam mass measurement method and steam-quality/superheat determination.
- [ ] Qualified-engineer determination of applicable pressure-equipment rules, design, fabrication, inspection, testing, and safety devices.
- [ ] Final instrument selection, calibration/verification, measurement uncertainty, and data-acquisition plan.
- [ ] Feasible independent trial count, randomization/blocking, measurement-uncertainty budget, and computation-first data-reporting plan; formal inference only if justified by the final research question.
- [ ] Decision on whether emissions measurement is feasible; otherwise retain the current no-emissions-claim boundary.
- [ ] Exhaustive Philippine and international literature search, novelty validation, and source-by-source reference checking.
- [ ] Confirmation of institutional manuscript template and final front matter/acknowledgment details.
- [ ] Properly licensed and embeddable Arial Narrow regular/bold/italic faces, or an explicit user-approved alternative.
- [ ] Implement and verify 12 pt Arial Narrow, single spacing, justified text, and capital-I-height base word spacing.
- [ ] Remove researcher-verification notes from the submission copy only after each item is resolved and the manuscript is updated.

---

**2026-12-02 — HHV-to-LHV method clarification:** UK CHPQA Guidance Note 29 v3 (2026), GN29.12, provides a candidate basis-explicit NCV/LHV conversion for alternative solid/liquid fuels using measured dry-basis hydrogen and as-received moisture; if the laboratory reports hydrogen on an as-received basis, convert it to dry basis using moisture, and if it reports dry-ash-free hydrogen/heating value, measured ash is needed for conversion to dry basis; measured ash is additionally required if the laboratory reports a dry-ash-free value. GN29.13 uses as-fired GCV for CHPQA accounting, while this study's proposed NCV/LHV convention must be stated separately. The equation and basis conversions are recorded in `engineering/shaft-power-measurement-plan.md` and `quality/methodology-recommendations.md`; this is not a WCO-specific test standard, and the testing laboratory must confirm raw-WCO method suitability and report the exact calorimetry/elemental/moisture/ash-if-needed bases. No manuscript or bibliography change has been made.

**2026-12-02 — Historical efficiency-boundary recommendation (superseded):** The initial agent recommendation proposed a fuel-only steady-state efficiency metric with conditional WCO-only/mixed-fuel labels. Subsequent manuscript reconciliation replaced that narrower formulation with general steady-state system-input-to-shaft efficiency, including all concurrent fuel chemical-energy rates, included external auxiliary electrical inputs, and any external thermal input crossing the boundary. The current reporting labels are WCO-to-shaft for WCO-only firing or mixed-fuel fuel-to-shaft when co-fuel continues only when external thermal input is zero; when external thermal input is nonzero, use total-input-to-shaft regardless of fuel mix. The synchronized measurement window still excludes startup-only inputs only when they have ended before the window; cycle efficiency still requires complete-cycle accounting. This note is retained as decision history, not as the current metric recommendation.

## 10. Latest reconciliation

As of 7 December 2026, `research-hardening` remains the active lifecycle-development branch; PR #61's audit integration commit is `6e6b8b331e6821ab6ff33493f51d73eb106ca495`. PR #55 integrated the defense Chapters I–III proposal from `defense-ready-chapters-123` through a two-parent merge that preserves the lifecycle-only Phase 05.8 Classroom crosswalk and the full defense-source history. PR #58 reconciled the dashboard/context/branch inventory. The defense branch remains preserved at `e6fdb31e0610ec35c15b8da2c7da17e7a2273405`. The default branch `main` is at `67b59cc7cb9827fc6123e701d0bba538b72617d7` after PR #48 added the E-12 queue contract and PR #63 corrected the dashboard; the research-development branch remains unmerged to `main`.

The current consolidated manuscript is `manuscript/revised_proposal.typ`, blob `07aeacd9431dc54432f56805ab3a38220694cc7b`. Pinned Typst 0.15.1 workflow [run 47669085327](https://github.com/Afthen/PS1-Research/actions/runs/47669085327) completed successfully on the exact merge commit using `bash scripts/check-typst.sh`. It compiled every Typst source, uploaded artifact [15995509646](https://github.com/Afthen/PS1-Research/actions/runs/47669085327/artifacts/15995509646), and successfully published the generated PDF to `typst-preview`. The preview README records the exact source branch and commit and links the manuscript and workflow. Artifact ZIP digest is `sha256:04ed42ba808cb3da003e9025f799af376e4f34fac798f74cbc18c720d391a838`; preview PDF blob is `9707238bb45bd895e03ec5c7e378eb649ed031fa`. This verifies compilation and artifact generation, not visual layout, institutional format, technical correctness, or safety.

The canonical E-12 queue is [issue #47](https://github.com/Afthen/PS1-Research/issues/47): active integration slot is `None`; PRs #55, #58, and #48 are merged. The queue is not duplicated here. The repository has ten long-lived project refs plus temporary documentation execution refs; exact heads, comparison metadata, and provenance dispositions are reconciled in `quality/branch-reconciliation.md` and child #60.

The December 9 proposal-defense package is prepared, but [Master Plan #49](https://github.com/Afthen/PS1-Research/issues/49) remains open: actual researcher receipt, manuscript-lock declaration, official institutional template/course-rubric confirmation, individual contribution verification, and team comprehension are not evidenced. The explicit visual-review lock in issue #22 remains controlling; no PDF page/layout inspection has been performed.

The research lifecycle is not complete. Paper scope remains one traceable characterized WCO batch, atomizer-inlet WCO temperature as the sole candidate independent variable, direct mechanical shaft power as the primary outcome, and synchronized system-input-to-shaft efficiency as the secondary outcome; the prototype may be adaptable, but untested capabilities remain design intent. External facility access, feedstock characterization, supplier/instrument confirmation, all-in cost, qualified pressure-equipment review, calibration, fabrication, commissioning, and pilot testing remain deferred next-semester gates under issue #15 and the master execution plan. No physical feasibility, safety certification, code compliance, or experimental performance is claimed.

---

## 2026-12-02 — Persistent workflow and preview requirements

- Work is committed directly to `research-hardening` as each coherent change is completed; do not rely on a local working directory as the only copy.
- Keep this continuity file, audit records, and the progress log in GitHub. Chat status updates should remain brief; record technical detail in the repository.
- GitHub Pages is not a viable default for this private repository on GitHub Free. Do not change repository visibility to public merely to enable Pages.
- The Typst CI workflow publishes the successful `manuscript/revised_proposal.pdf` output to an orphan `typst-preview` branch. The branch is intentionally disposable/generated and contains only the latest PDF and its source-commit pointer. GitHub's PDF viewer is the intended preview interface.
- Preview URL: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf
- Verified first preview deployment: [Typst CI run 46784227041](https://github.com/Afthen/PS1-Research/actions/runs/46784227041) completed successfully. The `typst-preview` branch README records source commit `de3d069bc52f2636eb9b40e9d4848ff320bc9772`.


## 2026-12-02 — Preview pipeline verification and next priorities

- The automatic PDF preview pipeline is live and verified. Successful push builds on `research-hardening` publish the latest compiled PDF to `typst-preview`.
- The first deployment succeeded on run 46784227041. The preview branch README correctly records the source branch and source commit after a follow-up fix to shell-heredoc backtick expansion.
- The PDF preview is a generated GitHub file-viewer page, not a GitHub Pages website. It remains private with the repository.
- M-39 records the precise Typst typography defect: `text.spacing: 200%` doubles normal word-space width and does not implement the requested capital-I-height word gap. Fix only after the licensed required font and body size are available.
- Current build is verified. Research acceptance is not: source-to-claim verification, S1 methodology/safety findings, and full-text retrieval remain open.


### Fuel-flow control refinement (2026-12-02)
The working manuscript now proposes a WCO-compatible variable-speed positive-displacement pump with load-cell gravimetric feedback, a validated averaging interval, independent timed gravimetric verification at every treatment temperature and operating pressure, and a predeclared allowable deviation tied to repeatability, uncertainty, and practical effect size. Pump, seal, line, fitting, and pressure-relief/bypass suitability must be confirmed for actual hot-WCO service. This partially addresses M-01 conceptually; M-01 remains S1/open until a real pump/controller is selected, rated, calibrated, and experimentally validated.


## GitHub issue inbox

Use issue titles beginning with **`[AGENT INBOX]`** for new researcher instructions, corrections, and decisions. Route all project correspondence through GitHub Issues rather than the ChatGPT chat interface unless the researcher explicitly requests chat or the platform requires it. The issue template is `.github/ISSUE_TEMPLATE/agent-inbox.md`; the polling, prioritization, acknowledgement, and completion rules are in `quality/issue-inbox-protocol.md`. During an active agent session, check open inbox issues before starting and after every completed micro-step, process new messages at the next safe boundary, and comment with interpretation, affected files, commits, validation, and blockers. GitHub Issues do not wake a dormant session or guarantee background monitoring; a later active session must poll the inbox.

## Literature review requirements (researcher decision, 2026-12-02)

- Chapter II RRL must contain both Philippine/local and international literature.
- The count of distinct Philippine/local RRL studies must be **strictly greater** than the count of distinct international RRL studies. Report the counts explicitly in the literature audit; count a thesis and its derivative journal article as one research lineage, not two independent studies.
- No RRL source may be older than ten years relative to the proposal date. For this proposal dated 2 December 2026, use **2 December 2016** as the exact cutoff. Because references generally provide publication years rather than exact publication dates, include only sources dated **2017 or later** in the RRL unless an exact date proves the source was published on/after 2 December 2016. Remove older items from Chapter II's RRL discussion. Foundational textbooks, standards, laws, and measurement guidance may remain elsewhere in the manuscript where necessary, but must be clearly treated as theoretical/methodological/legal authorities and not counted as RRL studies.
- Local means the research was conducted in the Philippines or the work is a Philippine institutional/local-context study. Author nationality or a Filipino-sounding name alone does not make a study local.
- RRL count means distinct research works/lineages, not number of citations or bibliography entries. Classify each included study once as local or international and document its relevance and verification level.
- Keep local context sources distinct from direct technical comparators. Do not inflate the local count with sources that have no defensible connection to WCO feedstock, collection/management, characterization, conversion, burner/thermal systems, or the proposed engineering context.


### RRL requirements — researcher decision (2026-12-02)

Chapter II must include both Philippine/local and international literature, with the number of distinct Philippine/local works strictly greater than international works. No RRL source may predate 2 December 2016 (ten years before the proposal date); where only a year is known, use 2017 onward. Foundational textbooks, standards, laws, and metrology guidance may remain outside the RRL where needed but are not counted. Local classification is based on Philippine research setting/institution/context, not author identity. Count distinct studies and lineages, not duplicate thesis/article publications. Current revised Chapter II count: 8 local studies/reports vs 7 international studies, with one DOST project listing and one catalogue-only ISAT U thesis record displayed separately but not counted as completed studies. Magnaye et al. (2024) full text has since been inspected; its 55–60 °C preheat is for biodiesel-process feedstock preparation, not burner operation. Gaitan et al. (2024) remains catalogue-only and supports no technical claim.


The local-source search was expanded on 2026-12-02 with Catao et al. (2023), a University of Mindanao Chemical Engineering thesis (abstract only; full text restricted); Durante et al. (2023), a Quezon National Agricultural School WCO-vs-LPG modified-stove report (one-page abstract only, no numerical test data); and the DOST-PCIEERD-funded Xavier University–Ateneo de Cagayan waste-oil porous-media burner project (2023–2025, project objective listing only, no final results). These lower-evidence records were screened but excluded from the lean core RRL. The final pursued core RRL remains 8 local studies/reports to 7 international studies, as recorded in README.md and quality/rrl-balance-audit.md. The DOST-PCIEERD project listing, catalogue-only Gaitan et al. (2024) thesis record, and other abstract/catalogue-only leads are contextual records only and excluded from the completed-study count.

The MSEUF institutional catalogue identifies a 2024 WCO biodiesel conversion-machine project by Javier, Quito, and Tan; its public abstract describes a 30 L prototype and engine combustibility test, but the full report is restricted. This source was removed from the manuscript and bibliography under the lean-source rule and remains an internal lead only. An earlier intermediate count of 15 local records versus 11 international studies was superseded when non-study local records were separated from completed studies; the current substantive balance is 8 local studies/reports versus 7 international studies.

The 2023 Universitas Pancasakti Tegal Mechanical Engineering thesis by Deny Aditya Nur Ichsan was screened but removed from the core RRL because Chapters IV–V are restricted and the accessible abstract reports an efficiency above 100%. It remains an internal lead only; do not rely on its numerical claims.


### Additional thermodynamic measurement gates (2026-12-02)

Steam quality cannot be inferred from saturated pressure and temperature alone. The facility must provide a suitable calorimeter or validated mass/energy method if wet steam is possible; do not assume dryness fraction $x=1$. The manuscript now specifies a separator followed by a throttling calorimeter for wet-steam sampling; the throttled sample must be demonstrably superheated. Rozzia et al. (2011) gives at least 5 °C downstream superheat as a confidence reference, not a fixed boiler/expander setpoint; the project's acceptance margin must be set from sensor uncertainty and operating range. If downstream superheat cannot be demonstrated, the throttling result is invalid and quality remains undetermined unless another validated method is used. Also, deriving LHV from HHV requires measured hydrogen content and moisture, so the WCO feedstock characterization plan now includes elemental hydrogen analysis (CHNS/O or validated equivalent). These are S1 implementation gates pending laboratory and facility confirmation (M-52/M-53).


WCO flash point is a hazard-assessment input, not a standalone safe maximum preheat temperature. The final treatment range must be approved through qualified PME/process-safety review of vapor generation, hot surfaces, oxygen ingress, ignition sources, pressure, and material compatibility (M-54, S2).


### M-110 — Philippine torque/speed measurement-standard correction (2026-12-02)

A full-text recheck found that PNS/BAFS 397:2024 does not specify torque/speed accuracy values; the previous ±0.5% speed and ±1% torque attribution was incorrect. PNS/BAFS PABES 302:2020 Table 1 lists a 1% minimum scale of accuracy for both torque and rotational speed, but applies to four-wheel-tractor/PTO testing, not a steam expander. The manuscript uses 1% of measured value or better as a provisional instrument-performance target informed by PABES 302:2020 only. Instrument accuracy is distinct from combined measurement uncertainty; a complete-chain uncertainty budget remains required after actual instrument selection. Typst CI run 46912799946 compiled and published the corrected 41-entry manuscript preview at source commit 0beaeba6e94c66f80e5fc71718ed4d823a281933; no visual review was performed under issue #22.


### RRL readability decision (2026-12-02)

The researcher requires an at-a-glance RRL rather than long prose blocks. Chapter II uses compact comparative tables with columns for study/setting, actual method or reported evidence, and relevance/limitation, followed by a short synthesis, a brief transparency note, and a bounded gap statement. The final core RRL count is 8 Philippine/local studies/reports versus 7 international studies. Catalogue-only, abstract-only, and unverified leads are not counted or given full comparative rows. The latest manuscript commit `88f47ccebc1c4a3235ab9dd5b0aba17738268ead` passed Typst CI run `46807149613`; the resulting 32-page PDF has been checked on pages 8, 13, and 16, while full visual review of this exact build remains outstanding. The internal verification checklist is separate at `quality/researcher-verification-notes.md` and excluded from the submission manuscript.


### 2026-12-02 — Uniform 12 pt visual-equivalence typography

Issue #3 is implemented for the current fallback font: all ordinary manuscript text is 12 pt, with headings differentiated by weight/style. Main equation glyphs use 12.056 pt New Computer Modern Math to match the actual x-height of 12 pt Libertinus Serif (433/431 glyph-height ratio). Fractions use full display style; fractional calorimeter equations are separate centered display blocks. Typst CI run 46803350850 passed for commit 66ef0fe303b21ba60d04a39b161a00a4c85bfbcb and generated a 32-page A4 PDF. Pages 5–7 and 24–25 were visually inspected. Arial Narrow licensing and capital-I-height word spacing remain separate open requirements.

### 2026-12-02 — Research-content priority and formatting pause

The substantive paper is **not finished** and is not defense-ready. Phase 06 (adversarial thesis-panel examination) remains active and has not passed; unresolved S1 findings, full-text source retrieval, source-to-claim verification, research-gap validation, and engineering/methodology/safety determinations remain. The bounded 12 pt/equation task in issue #3 was completed because it was explicitly requested, but it does not mean the research content is complete. Phase 07 broad formatting and layout optimization are now parked until Phase 06 passes. Only narrow researcher-directed fixes or corrections needed to make substantive review legible may be made before then.

During the limited 32-page visual pass, missing repeated headers and split rows were found in methodology tables. All 10 tables now have repeated headers and table cells are non-breakable; CI passed on commit b5a0db049d9dbfaba5d2dc716b741507334b4c04 (run 46804327670). A reference entry split across pages 30–31 remains queued for Phase 07. No claim of complete institutional typography compliance is made.
### 2026-12-02 — Phase 04 source update

Hikmah (2022) remains in the lean core RRL as a full-text-pursued pressurized-WCO/preheating comparator. The current core RRL is 8 Philippine/local studies/reports to 7 international studies; the manuscript bibliography contains 38 entries. Abstract-only, catalogue-only, and non-tested design records are acknowledged briefly only when essential for transparency; unverified leads remain in internal audits. At the time of this source update, the candidate gap concerned pressurized steam generation. That formulation is **superseded by the later issue #13 researcher decision**: the current candidate is measured burner-inlet WCO temperature versus direct brake/shaft power and steady-state system-input-to-shaft efficiency in a WCO-fired boiler/steam-expander system, under controlled WCO mass flow and a synchronized boundary containing every concurrent fuel chemical-energy rate, included external auxiliary electrical input, and any external thermal input. When external thermal input is absent, use WCO-to-shaft only for WCO-only firing or mixed-fuel fuel-to-shaft if co-fuel continues; when it is present, use total-input-to-shaft regardless of fuel mix. The researchers establish and defend this bounded gap; inaccessible sources remain explicit evidence limitations.

Public-source retrieval for USM-KCC and ISAT U is exhausted: the USM lead is unauthenticated and excluded from citations; Gaitan et al. (2024) remains catalogue-only; Balandra et al. (2023) remains unclassified because its fuel type is unknown. Issues #9 and #10 are closed with no researcher contact requested. UNTAG Cirebon abstracts/indexes identify the WCO-preheater thesis cluster and three adjacent mini-PLTU records; possible lineage overlap and full-text access remain unresolved. Phase 04 source verification remains open; Phase 05/06 are not passed, and Phase 07 remains parked.


### Issue #13 — mechanical shaft output and WCO preparation decision (closed)

The researcher confirmed that the prototype's useful output should be mechanical shaft power from a steam expander under an applied brake/dynamometer load. No electrical generator is included. The research contract is now WCO conditioning → metered fuel delivery/atomization → combustion → boiler → steam expander → measured shaft load. The expander type, operating point, pressure/temperature envelope, brake architecture, torque/speed instrumentation, and qualified safety route remain open engineering decisions. The same standardized WCO preparation train is applied to the full experimental batch: settling/gravity separation, decanting, coarse/fine filtration selected for the pump/nozzle, controlled dehydration with safe vapor handling, homogenization, and sealed storage. Full oil distillation/refining is not a default step for direct combustion. See `engineering/shaft-power-measurement-plan.md` and `quality/methodology-recommendations.md`.


### Issue #14 — living PHP research budget and EARIST inventory (initial delivery complete; issue closed)

The earlier D445-based cost calculations are superseded. The selected method is temperature-controlled multi-speed rotational rheometry measuring apparent dynamic viscosity versus shear rate and temperature. The known-price non-rheology services plus three M-145 paired atomizer-inlet moisture checks are provisionally ₱11,250 before reserve / ₱12,937.50 with a 15% reserve. The required WCO rheology service remains unpriced; these figures are not a complete test package or all-in budget, and no remaining headroom under the ≤₱20,000 base-case limit can be claimed. Facility access, pressure equipment, burner, pump, expander, brake/dynamometer, instrumentation, fabrication, inspection/testing, consumables, and transport remain unpriced or unverified.

No current public EARIST ME laboratory inventory was found that verifies the presence, calibration status, serviceability, operating limits, or student access to the required instruments. Public procurement plans and BSME program standards are not treated as proof of current stock. The cost register contains an inventory checklist and must be updated as actual facilities and dated quotations are confirmed. Do not assume any tool is available or purchase-ready without the laboratory custodian's confirmation.


### 2026-12-02 — New adjacent preheating/shaft-performance prior art

Saputro et al. (2026), *Fuel* 416, 138536, DOI 10.1016/j.fuel.2026.138536, is a peer-reviewed four-stroke diesel-engine study testing D100/B25/B50 and 50–80 °C preheating against torque, power, and BSFC using RSM. It establishes prior art for the general relationship between preheating WCO-containing fuels and shaft-performance outcomes. It is not the proposed external-combustion pathway: diesel/WCO blend → internal-combustion engine, rather than raw WCO → burner/boiler → steam expander. Publisher-indexed result snippets show torque across seven engine speeds (1600–4000 rpm), three repeated measurements (SE 0.01–1.3 N·m), and B25 at 50 °C matching diesel torque/power. The abstract's RSM optimum is D100 (pure diesel) at 1.07 °C, not a WCO-containing blend, and conflicts with the stated 50–80 °C treatment levels; 4,489.51 kW and 1,612 N·m remain unreconciled. Full methods/tables remain inaccessible and no numerical output is adopted. It is separately classified in the then-current bibliography, not counted in the 8-local/7-international core RRL. Generic preheating-to-torque/power novelty is defeated; only the distinct external-combustion/steam-expander configuration remains under test.


Johari (2015), Universiti Teknikal Malaysia Melaka, is another pre-cutoff internal prior-art lead: the official institutional preview identifies a Mechanical Engineering (Thermal-Fluid) thesis whose abstract reports a single-cylinder diesel engine tested on preheated WCO at 176 °C, with torque/brake power measured under varying load. The available file is only a 24-page preview; the WCO preheat appears fixed, and the conversion pathway is internal combustion rather than a steam expander. It is recorded in the gap/citation/source-search audits and excluded from the current RRL and bibliography.


Additional adjacent burner prior art: Pratama et al. (2020), *Mekanika*, DOI 10.20961/mekanika.v19i2.42378, full text describes a pressurized used-lubricating-oil burner with compressor air and a K-type thermocouple; it reports unstable/noisy operation at 3.5 bar and uses aluminium melting (not water boiling) for its fuel comparison. It is not WCO or a steam system, and the 2.8 L tank versus 8 L reported consumption is inconsistent. Ramadhan & Basyirun (2020) and Hidayat & Basyirun (2020) are possible companion studies with overlapping authors/experimental context. The 2026 Polsri waste-oil forging-burner thesis lineage (Riswanto, Rahmadi Saputra, Rafif, Pangestu) is likewise Indonesian and appears to concern used lubricating oil, not verified WCO; it is one design/fabrication/testing lineage, with no boiler or shaft output. Both are internal adjacent prior-art references, not current core RRL sources.


The 2022 PNJ/Badak LNG waste-burner project cluster is another essential adjacent prior-art warning. Alit et al.'s full PNJ proceedings paper describes a paper-waste incinerator, steam generator/superheater, turbocharger turbine, and generator; biodiesel feed is 1 L/h, waste feed 15 kg/h, and the reported 10 barg/0.886 g/s condition yields 421.011 W calculated from ṁΔh—not measured shaft power. The related PNJ thesis abstract reports 37 W “actual power”, but chapters 2–4 are restricted. A related thesis record describes biodiesel produced from used cooking oil in the waste-burner hybrid steam-generator/steam-ejector project. Treat the records as one likely Badak LNG/PNJ project lineage, not independent replications. This defeats claims of first waste-burner steam-turbine generation or first WCO-derived-biodiesel waste-burner steam power, but does not establish raw WCO direct firing or direct brake/shaft measurement. See quality/gap-validation-audit.md.


Additional full-text adjacent prior art: Sumarna et al. (2026 online; AJARCDE Vol. 11 No. 1, 2027), DOI 10.29165/ajarcde.v11i1.1479, places a sealed steam-filled thermal core in a used-lubricating-oil pool-combustion flame and varies core pressure at 1.0, 1.5, and 2.0 bar. It reports flame/core temperature, burning rate, and qualitative flame stability, but explicitly uses used lubricating oil rather than WCO; it does not deliver steam to an expander or measure shaft output. Heat flux, temperature distribution, and transient thermal behavior were not measured, and the first pressure cell in Table 1 is blank. It is internal adjacent prior art only, excluded from the core RRL/bibliography; it defeats broad novelty claims about closed steam thermal cores in waste-oil combustion but does not change the WCO-fired steam-to-shaft gap candidate. See quality/gap-validation-audit.md.


Additional full-text used-lubricating-oil comparators reviewed 2026-12-02: Mafruddin et al. (2022) uses a 150 W blower and injected steam in a used-lubricant stove; Firiski et al. (2024; related 2025 UNESA D4 thesis record) uses used Honda AHM MPX2 10W-30 oil with a 2.5 bar steam line to assist combustion and reports an open-vessel 1 L water-boiling test; Hafid et al. (2026) varies fuel-valve opening in a three-burner SAE 10W-40 used-lubricant stove. None uses restaurant WCO or measures steam-to-shaft power. Firiski's paper has inconsistent boiling-time data and serious calculation/pressure-boundary errors; none of its design calculations or setpoints may be reused. These are internal prior-art/method comparators only and are excluded from the lean RRL/bibliography. See the gap-validation and claim-evidence audits.


### Issue #16 — constrained maximum shaft-power objective (closed; numerical maximum blocked by #15)

The selected rotational-rheology service is unpriced. The known-price non-rheology services plus three M-145 paired moisture checks are provisionally ₱11,250 before reserve / ₱12,937.50 with a 15% reserve; this is not an all-in budget and does not establish remaining headroom under the ₱20,000 base-case limit. Obtain the WCO-specific rheology quote and verify facility inventory/access before freezing boiler duty, pressure, expander, brake, or instrumentation. See engineering/shaft-power-measurement-plan.md and quality/research-cost-estimate.md.


A second, earlier patent is now verified: Bassett, *Waste oil electrical generation systems*, US8344528B2 (priority 2009-07-01; PCT family WO2011003032A2, published 2011). Its specification explicitly defines environmentally hazardous waste oils to include vegetable oils and similar oils used in the food industry and discloses atomized/preheated waste-oil combustion, a Rankine/external-combustion engine, mechanical work, condenser/recirculation, and generator coupling. It independently defeats system-architecture novelty, but reports no WCO-specific controlled test or measured torque/shaft-power curve. Both patents are internal prior art, not core RRL/bibliography. The remaining candidate gap is empirical: controlled measured WCO inlet temperature versus direct brake/shaft power and fuel-to-shaft performance with auxiliary energy included.

A closer pre-cutoff patent was added on 2026-12-02: Thillen/Phoenix Power Group, WO2012178081A1 (priority 2011-06-22; published 2012-12-27; US family US20130001957A1/US9488367B2), *External combustion steam engine electrical generator*. Its specification expressly lists WCO as a possible fuel and describes a fuel pump/filter/preheater (120–160 °C), atomizer/compressor, coil steam generator, multi-piston steam engine, crankshaft, condenser/recirculation, and generator/tachometer. This defeats integrated-system architectural novelty; it does not report WCO-specific controlled tests, torque/dynamometer data, a shaft-power curve, or auxiliary-inclusive efficiency. The remaining gap is empirical and narrow: controlled measured WCO inlet temperature versus direct brake/shaft power and fuel-to-shaft performance. It is internal prior art, not core RRL/bibliography. Panadare & Rathod (2015)'s citation to EP2159212A1 for this device is incorrect; that patent concerns glycerol purification.

Additional Japanese patent prior art was verified on 2026-12-02: JP2007186574A/JP4829617B2 (2007/2011) discloses WCO/fuel-oil blend heating at 50–120 °C to promote oxidation/polymerization, followed by filtration and diesel-engine use; JP2004144073A/JP3816890B2 (2004/2006) discloses flow-ratio-controlled waste-oil/diesel blending, emulsification, and diesel-engine/generator operation. Neither is an external-combustion steam-expander experiment. These pre-cutoff patent families are internal prior art only and are recorded in the gap, claim-evidence, and citation audits.


### Issue #15 — external facility, DOST route, and feasibility gate (open; outreach deferred until next semester)

**Researcher instruction:** For agent-raised questions, choose the easiest practical route rather than returning unnecessary decisions to the researcher.

**Superseded facility order:** The earlier EARIST-first plan is no longer applicable. Researcher confirms EARIST has no apparatus usable for this study; do not send an EARIST inventory request or count any EARIST equipment as in-kind. The researcher has directed that external outreach and quote collection be deferred until next semester. At restart, approach DOST-ITDI CED first for the technical/facility-host assessment, use DOST OneLab separately for WCO characterization referral, and ask DOST-MIRDC about calibration after actual instrument ranges are selected. Compare DLSU, UE Caloocan, TSU, and other external hosts after the DOST response. Drafts are retained in `quality/facility-inquiry-drafts.md`; no inquiry has been sent, no MOA/spending is authorized, and no access is assumed.

EARIST's FY2023 Annual Procurement Plan and President's Corner are historical procurement/grant context only. The researcher confirms no EARIST apparatus is usable for this study. Do not pursue the trainer as a facility lead, request access as a prerequisite, or count any EARIST equipment/instruments as in-kind.

ITDI has stronger procurement evidence for its horizontal fire-tube steam boiler: the FY2025 PMR records the procurement, and the official Notice of Award page lists the award to System Processor and Construction Corporation; the official Notice to Proceed page also lists supply, delivery, installation, and commissioning. These are award/NTP records, not proof of current installation, acceptance, commissioning, serviceability, exact pressure/capacity, or external-student access. CED works in alternative/renewable fuels, energy systems, and prototype development. The 2025 Citizen's Charter provides external CED R&D technical services via MOA or standardized fees; a 20% student discount is listed for MOA services. The standardized external-fee catalogue does not list an integrated boiler/steam-expander performance test. Importantly, the separate internal facility/equipment-use service is G2G and limited to ITDI employees/officials, so it is not a direct student access route. A custom external academic test likely requires a negotiated MOA/service scope; the published MOA workflow is 152 days and the actual fee depends on staff time, equipment, utilities, supplies, and remittances. No expander, brake/dynamometer, torque-speed chain, or integrated WCO-fired shaft test capability is verified.

The selected multi-speed rotational-rheology service remains unpriced. The known-price non-rheology services plus three M-145 paired moisture checks are provisionally ₱11,250 before reserve / ₱12,937.50 with a 15% reserve. These are not all-in costs and do not establish remaining headroom under the ≤₱20,000 base-case limit. External outreach and quote collection are parked until next semester by researcher direction; this does not close the feasibility gate. At restart, contact ITDI CED first, OneLab for rheology/property referral, and MIRDC for calibration after instrument selection. No pressure-system safety, inspection, calibration, or measurement-validity requirement may be removed to fit the budget; issue #15 remains open.

### Polsri 2015 mini steam-plant lineage

The official Politeknik Negeri Sriwijaya repository identifies one 2015 mini steam-power-plant project lineage: Erik Saputra's thesis (classified by Polsri under Chemical Engineering, not Mechanical Engineering) describes a literature-study/design method and kerosene/WCO blend scenarios (60:40, 70:30, 80:20; abstract reports 40.55% efficiency and 7.692 J/s), plus companion theses by Mulyati (boiler air/fuel ratio), Putri Mutiara (condenser exergy/fouling), Daneswari (plant/turbine configuration), Yudda (control-valve opening and generated power), and Maulia (furnace/flame temperature). Saputra's abstract ambiguously refers to a fixed 5 L diesel-fuel volume and does not establish a physical experiment or power-measurement point. This is a pre-cutoff Indonesian design/project lineage, not six independent plants. It defeats broad first-WCO-blend mini steam-plant/boiler–turbine integration claims, but does not establish raw-WCO-only firing, controlled burner-inlet temperature, direct brake/shaft measurement, or auxiliary-inclusive fuel-to-shaft efficiency. Full texts are partly restricted; no abstract-only power values are adopted as design benchmarks. Saputra (2015) is now cited in the Chapter I prior-research paragraph and transparency note as abstract-level, pre-cutoff design prior art, not as a core RRL source; the five companion thesis records remain internal-only.


### Issue #17 — ISAT U test-apparatus thesis retrieval (closed; no researcher action)

The official ISAT U catalogue lists Philippine-local BSME theses for diesel/gasoline engine-generator performance test apparatus (2019), diesel/gasoline engine test beds (2017), dead-weight tester (2018), Saybolt viscometer (2018), flash/fire-point apparatus (2018), and vacuum-gauge calibration apparatus (2019). Public abstracts/full texts were not located. The researcher confirmed that travel from Manila to Iloilo is impractical. Issue #17 was closed without researcher action. The records remain catalogue-only, excluded from the RRL/bibliography, and support no technical claims. They are not counted in the current 8-local/7-international core RRL until full text is reviewed.


Additional pre-cutoff Japanese patent publication JP2006097671A (2006; Takamine Tsukamoto) was reviewed. It describes temperature-controlled WCO/waste-lubricant blending, pyrolysis/gasification, catalytic reforming, condensation and impurity removal to produce reformed fuel for diesel engines, gas turbines, steam boilers, or steam turbines. This is conceptual prior art for WCO-derived fuel/steam power generation, but uses reformed WCO/lubricant blend rather than raw WCO and reports no controlled burner-inlet temperature or direct brake/shaft experiment.


Di Fraia et al. (2020), *Energy Conversion and Management* 211, 112763, DOI 10.1016/j.enconman.2020.112763, is adjacent prior art for straight waste-vegetable-oil internal-combustion engine performance and CHP integration. The experimental engine data are used to assess a real wastewater-treatment-plant CHP system; publisher snippets report higher specific fuel consumption than diesel and similar exhaust temperature at equal load. The full journal PDF is restricted, so no torque/power values or detailed test claims are adopted. It is not a WCO-fired boiler/steam-expander experiment and remains outside the core RRL pending full-text access.


### 2026-12-02 — TUP–Visayas adjacent steam-turbine lead

A third-party Scribd copy dated March 2026 describes *Development of a Steam Driven Tesla Turbine for Mechanical Engineering Laboratory* and states TUP–Visayas provenance. It describes a rice-husk rocket stove, copper-coil flash boiler, accumulators, and Tesla turbine; reports temperature, pressure, and RPM but no shaft torque, brake load, measured mechanical power, steam mass flow/quality, or fuel-to-shaft efficiency. The copy has program/author-name inconsistencies and no official institutional record was located. It is an unverified Philippine adjacent prior-art lead only: do not cite/count it in the RRL or claim its technical details as authenticated. It narrows generic local biomass-fired steam-turbine novelty but does not establish WCO firing or direct shaft-power measurement. See quality/unverified-literature-leads.md and issue-free internal audit M-74.

 
Hussain and Singh (2022), *Performance and emission analysis of diesel-fired boiler using biodiesel made from waste cooking oil*, *Journal of Biofuels*, 13(1), 28–38, DOI 10.5958/0976-4763.2022.00004.6, is a newly identified abstract-only adjacent lead. The publisher abstract describes WCO-derived biodiesel/petroleum-diesel blends (B10/B20) used in a boiler and mentions plant-efficiency-versus-load and load-versus-brake-power plots. The full apparatus and brake-power measurement point are unknown; do not infer a steam expander or direct shaft measurement. Keep it internal-only pending full-text retrieval. It does not change the 8-local/7-international RRL or 38-entry bibliography.


Pepito et al. (2026) is retained in the local core RRL as an ethanol-derived WCO-biodiesel/forced-draft burner and open-vessel WBT comparator, not as raw-WCO or steam-to-shaft evidence. Full text shows its reported 19.46% fuel-only thermal efficiency excludes the nominal 35.3 W blower input (actual power not measured); its SFC is energy per water volume, and zero HC does not establish complete combustion when CO is measurable and NOx/SOx were not tested. Do not use its efficiency as a validated benchmark (M-84).

Siricharoenpanich et al. (2026) remains direct used-vegetable-oil/crude-glycerol boiler steam-generation prior art. Full-text recheck found the WBT method's 3 kg initial water conflicts with 6 kg Table 6 mass totals; the table uses 100 °C saturation enthalpies alongside 112–115 °C reported steam temperatures without reporting pressure; and the stated 6.0–6.1 m³/min steam flow lacks a described measurement method. Blower electricity is excluded from thermal efficiency. Acknowledge the system's existence, but do not use its numerical steam state/flow/efficiency as validated benchmarks (M-85).

Simpao et al. (2026) remains in the local core RRL as raw-WCO/TOYA-burner/WBT prior art. Its CO sensor is specified at ±5% of a 2,000 ppm full scale (±100 ppm), while reported values are 8.4–16.2 ppm; its 15-minute PM samples are compared with 24-hour WHO values, and its 19.8% efficiency is misclassified against its own tier table. Do not use its CO reduction, WHO compliance, or tier claim as validated quantitative evidence (M-86).

Sudarno et al. (2024), *Journal of Applied Engineering Science*, DOI 10.5937/jaes0-48185, is an adjacent preheating study using filtered used motor-vehicle oil, not WCO. It compares conventional, ring, and ring-plus-spiral preheaters and reports 45.76%, 50.28%, and 55.52% efficiencies, but no numerical measured fuel-inlet temperature or temperature-controlled series. Its stated 9.76% improvement is a percentage-point difference. Keep internal-only, not in the core RRL (M-87).

Fernanda et al. (2026), *Indonesian Journal of Innovation Studies*, DOI 10.21070/ijins.v26i4.2128, describes a design-only 40 cm cubic used-motor-oil-fired boiler/steam-jet burner intended to induce combustion airflow. It is not WCO-specific and does not drive a shaft. The full issue PDF contains material inconsistencies: 2 bar design pressure vs 100 °C/1 atm assumption; ΔT stated as 75 °C but 25 °C used in heat calculations; 38.382 kW duty vs 1.2 kg/h fuel; and 2.14 mm calculated vessel thickness vs 2 mm specified plate using a cylindrical-shell formula for a cubic vessel. Treat as adjacent steam-jet prior art only, not validated design or safety evidence (M-88).

Sumarna et al. (2026 online; Vol. 11 No. 1, 2027), DOI 10.29165/ajarcde.v11i1.1479, reports used-lubricating-oil pool combustion with a sealed steam-filled thermal core tested at 1.0, 1.5, and 2.0 bar. It varies steam-core pressure, not WCO inlet temperature, and does not measure steam flow or shaft output. Heat flux, fuel-surface temperature, and transient behavior are not measured; pressure reference and instrument calibration are unclear. Keep as internal adjacent prior art only; do not adopt its 2 bar point as a safe/optimal design target (M-89).

Firiski et al. (2024), *Jurnal Rekayasa Mesin*, DOI 10.26740/jrm.v9i03.65130, and a matching 2025 UNESA D4 thesis are one project lineage. They describe a built used-motor-oil (Honda AHM MPX2 10W-30) stove with a sealed water/steam tube, pressure gauge, 2.5 bar stated pressure, and 8/9/10-hole nozzle WBT. The article has severe flow dimensional errors, contradictory boiler volumes (3.14 cm³ vs 31.4 L), a 5.64 µm wall-thickness result, and incorrect WBT means. It is prior art for a steam-pressure-assisted used-motor-oil burner, not WCO or shaft power; do not use its calculations or safety claims as benchmarks (M-90).

Nugroho, Rahayu, and Rubiandana (2021), *Jurnal Mesin Industri & Otomotif*, DOI 10.46365/jmio.v2i02.435, was screened as a possible international core replacement: it tests raw WCO and used motor oil in a preheated pressure-type stove with steam routed through a nozzle, varies nozzle diameter, and measures flame/WBT. A near-identical 2022 JUSTEK version is the same project lineage and has a placeholder DOI. The 2021 article has contradictory 7 mm WBT times and omits numeric preheat temperature, fuel/steam flow, steam pressure history, efficiency, and emissions; it also incorrectly says steam adds oxygen. After row-by-row utility comparison, it was not selected: steam is a combustion aid rather than measured useful steam, and its operating data are incomplete/inconsistent. Asmoro et al. (2025) remains in the 7-source international core because its measured auxiliary electrical consumption directly supports the revised auxiliary-inclusive energy boundary. The 8-local/7-international balance and 38-entry manuscript bibliography remain unchanged (M-91; two abstract-only transparency references were added later).

Hikmah/Wahab (2022) measures temperatures at the spuyer/nozzle, burner, burner tip, and flame tip while varying primary AFR. WCO is preheated through a kerosene-heated coil/stabilization chamber; the reported 224 °C maximum is a nozzle-region temperature, not a controlled WCO inlet-temperature treatment upstream of the atomizer. The gap must not claim no prior burner-temperature measurements; it is the controlled upstream WCO temperature factor and its relationship to useful output/overall efficiency that remains distinct (M-92).

**M-66 retrieval update — Saputro et al. (2026):** The publisher-indexed ScienceDirect record now exposes the full abstract/introduction, confirming D100/B25/B50, 50–80 °C preheating, engine-speed variation, and RSM optimization of torque/power/BSFC. This is direct prior art for preheated WCO-containing fuel and engine-performance optimization, but it is an internal-combustion diesel/WCO-blend study, not raw-WCO external combustion with a boiler/steam expander or auxiliary-inclusive WCO-to-shaft accounting. Its 1.07 °C optimum conflicts with the stated 50–80 °C treatments, and its printed 4,489.51 kW / 1,612 N·m values are unreconciled. Full methods/tables remain inaccessible; retain internally, not in the core RRL, and do not use its numbers as benchmarks. The bounded gap remains provisional.


**M-102 — manuscript scope synchronization (2 December 2026):** The working proposal has been incrementally aligned with the approved shaft-output contract. The primary response is maximum sustained direct brake/shaft power across the same prescribed load sweep at each measured WCO atomizer-inlet temperature; fuel-to-shaft efficiency at the corresponding maximum-power point is secondary. No generator is included. All steady-state fuels and included external auxiliary electrical inputs are counted; startup-only fuel is reported separately and any continuing co-fuel is included. Five separately classified references are present (Bassett 2013, Thillen 2012, Louis 2017, Saputro et al. 2026, and Department for Energy Security and Net Zero 2026); core RRL remains 8 local/7 international and current bibliography is 38 entries. The LHV section now includes basis-explicit GCV/NCV conversions for as-received, dry, and dry-ash-free results, with moisture/ash/hydrogen basis handling; raw-WCO laboratory suitability remains unverified. Typst CI run 46896950464 succeeded, publishing the current proposal PDF at source commit 8d3b6bbe055e48af5983ff0c129556cfb81d6c24. Research Question 1 distinguishes measured physical properties from determined calorific values; the fuel-energy calculation uses laboratory-determined or calculated as-fired NCV/LHV; the 2.442 MJ/kg-water correction is specified at 25 °C; and fuel-energy rates are converted to kW consistently. No visual review was performed. Facility, expander, pressure/safety design, budget, measurement calibration, and adviser/PME approvals remain open; continue incremental content updates and claim verification.


### M-111 — Rotating-machinery safety requirements (2 December 2026)

The manuscript safety section now explicitly covers guarding of the expander shaft, coupling, brake, and exposed rotating parts; independent overspeed protection; secure mounting; conditional containment if a flywheel/high-energy rotating mass is used; brake thermal capacity and heat rejection; and stop/trip criteria for overspeed, abnormal vibration, guard failure, loss of required cooling, and uncontrolled load/shaft behavior. The actual expander/brake/flywheel/cooling configuration and trip thresholds remain unselected and require qualified PME review before fabrication or operation. No apparatus safety approval is implied. Typst CI run 46913205780 compiled and published the revised proposal preview at source commit 319e558163a109fcf4ddf30fadb5a56bdd42222a; no visual review was performed under issue #22.


### M-112 — Independent preheater overtemperature protection (2 December 2026)

The manuscript now requires an independent preheater overtemperature cutout separate from the normal controller, a fail-safe fuel shutoff, and stop/trip criteria for sensor failure and loss of fuel flow while heating. This does not set a safe operating temperature. Actual cutout sensor, setpoint, reset logic, interlocks, heater/fuel-delivery architecture, and qualified PME/process-safety review remain open.


### M-113 — Mechanical auxiliary/shaft measurement-plane boundary (2 December 2026)

The manuscript now requires any mechanically shaft-driven process auxiliary to be reconciled with the brake measurement plane: measure net shaft output downstream of the auxiliary takeoff, or quantify and subtract the mechanical auxiliary demand from gross shaft power. Do not count mechanically consumed shaft power as useful output. No shaft-driven auxiliary is assumed; the final drivetrain and measurement plane remain equipment-dependent.


### M-115 — Temperature-treatment resolvability (2 December 2026)

The manuscript now requires adjacent WCO atomizer-inlet temperature treatments to be separated sufficiently relative to the combined measurement uncertainty and achievable control variation. If these are comparable to the level spacing, widen the treatments or improve the sensor/control chain before definitive trials. Sensor range, resolution, calibration, and response must suit the selected levels. Numerical T1–T3 remain pending feedstock characterization, equipment limits, and PME/process-safety approval.


M-134 specifies how to quantify any external thermal input: use a calibrated heat meter or measured mass flow and enthalpy change across the external heater/utility, including return/condensate state where applicable. Use only one side of a heat transfer to avoid double-counting; direct auxiliary-steam injection requires a consistent mass/enthalpy balance against a declared reference state. If an electrically powered heater's measured real power is included in the auxiliary electrical sum, count that input once and do not also add the same process-side heat duty to external thermal input. If the input cannot be quantified, do not use that configuration when reporting total-input-to-shaft efficiency. The cost register already treats a heat meter or calibrated flow/temperature measurement as conditional on external thermal input being used.

### 2026-12-03 — WCO mass-flow and LHV measurement-plane check (M-145)

The WCO fuel-energy rate must pair mass flow and NCV/LHV values for the same fuel stream and measurement plane. Because preheating may remove moisture, the proposal now requires a pilot comparison of conditioned-reservoir moisture with a representative atomizer-inlet sample at each treatment temperature. Reservoir mass loss may be paired with conditioned-batch NCV/LHV only if moisture is unchanged within measurement uncertainty and downstream gravimetric verification confirms delivery equivalence; otherwise use a matched atomizer-inlet sample and post-preheater mass flow or a reconciled mass balance. This is a quality-control check, not a second independent variable. The electrical preheater input is counted once in auxiliary power. No moisture loss is assumed.


M-145/M-147 budget reconciliation: the D445-based viscosity figures are superseded because multi-speed rotational rheology is the engineering-selected method. The known-price non-rheology services plus three paired atomizer-inlet moisture checks are provisionally ₱11,250 before reserve / ₱12,937.50 with a 15% reserve. The selected WCO rheology service remains unpriced; no remaining-budget or budget-fit claim is valid until ITDI or another qualified provider quotes a WCO-suitable protocol and all other project costs are included.


### 2026-12-03 — USM-KCC used-oil micro-steam-generator lead

A two-page third-party preview exposes a high-priority local lead: Churchill C. Lacumbo, BSEE, USM-KCC, *Design and Development of Used Oil-Powered Stove with Built in Off-Grid Micro Steam Generator*. The embedded title page names USM-KCC, while College Sidekick metadata says University of St Thomas; the 23-page copy may be a research outline, is unauthenticated, and only its first two pages are visible. The preview describes used engine oil and cooking oil, a boiler, micro-steam motor, and generator. The official USM library page lists an OPAC, but it was inaccessible in this check. Public-only retrieval remains exhausted; no researcher outreach is requested, per [issue #9](https://github.com/Afthen/PS1-Research/issues/9). Keep this as an internal prior-art risk only; do not cite or use performance claims until authenticated. No national-absence/firstness claim is allowed while unresolved.


### 2026-12-03 — M-146 Thillen patent preheat range made explicit

The manuscript now states that Thillen (2012) discloses a 120–160 °C liquid-fuel preheater to assist atomization. This is a design specification, not an experimentally validated WCO optimum or controlled temperature-response result. The thesis continues to disclaim novelty for WCO preheating and the integrated external-combustion steam-power architecture; its bounded contribution remains measured atomizer-inlet temperature versus direct sustained shaft power with matched fuel/auxiliary energy accounting. Thillen was already in the bibliography, so no new reference was added.


### 2026-12-03 — M-165 US4392820A used-crankcase-oil boiler/preheater prior art

Niederholtmeyer US4392820A (priority 29 December 1980; published 12 July 1983) discloses a waste-crankcase-oil boiler-feed arrangement with separate conventional and waste-oil paths, recovered-heat or electric-resistance fuel preheating with temperature sensing/control, filtration, pressure relief/return, and conventional fuel for startup/shutdown. The source identifies crankcase/vehicle waste oil, not WCO. The stated 180–230 °F embodiment is not a project operating target or safety limit. This is internal patent prior art only; it narrows generic used-oil boiler/preheater novelty but does not establish raw-WCO combustion, a controlled measured atomizer-inlet temperature, steam-expander shaft output, or a complete energy boundary. No manuscript or bibliography change was made. [Google Patents record](https://patents.google.com/patent/US4392820A/en).


### 2026-12-03 — Phase 04 late-source challenge (M-168/M-169)

Two further late-2026 WCO burner papers were screened against their official journal pages and downloadable PDFs. M-168 compares ambient-air, water-vapour and naphthalene-vapour supply for a raw-WCO flame, but the journal and PDF author/volume metadata conflict, its own table note says fuel consumption was not recorded, and it does not test useful boiler steam or shaft output. M-169 measures blower electrical power and WCO volume use on a WCO stove, but journal/PDF title and author order differ, fuel-energy uses literature density/LHV, no useful thermal load is measured, and repeat count/instrument uncertainty are undocumented. Both remain internal-only and are not added to the 8-local/7-international core RRL or 56-entry bibliography. They do not match the researcher-established bounded raw-WCO atomizer-inlet-temperature/direct steam-expander shaft-output/all-input-energy question. Unauthenticated/inaccessible local thesis leads remain disclosed evidence limitations; no first-ever/national-absence claim is permitted. See the M-168/M-169 entries in `quality/gap-validation-audit.md`, `quality/source-search-log.md`, and `quality/claim-evidence-matrix.md`.


### 2026-12-03 — Bounded Phase 04 closure, text-only revision, and panel challenge

- **Phase 04:** closed as a bounded accessible-source audit. The 8-local/7-international core RRL remains unchanged; each of the 56 bibliography entries has an in-text use and a claim–evidence matrix record. Chapter I theory/formula and Chapter III method, equipment, standards, measurement, uncertainty, and legal/safety sources are cross-referenced with support limits. M-168 and M-169 are late-2026 WCO burner papers screened internal-only due publisher/PDF metadata conflicts and method limitations. The researchers establish and own the bounded gap from the documented prior-art audit; the defense panel challenges it during the thesis defense. Inaccessible records remain evidence limitations, not evidence of absence; no first-ever/national-absence claim is permitted. See `quality/claim-evidence-matrix.md`, `quality/citation-audit.md`, and `quality/gap-validation-audit.md`.
- **Phase 05:** committed a focused text-only revision in `manuscript/revised_proposal.typ` (commit `da5f71f37476732ee234d1e1d46770be1b419d9a`). The Chapter I prior-art passage is separated into shorter paragraphs; the research question/objective/method now consistently name atomizer-inlet WCO temperature; the definition preserves the title's “burner-inlet” wording while explicitly locating the sensor immediately upstream of the atomizer; the Chapter III opener and facility placeholder are tightened. No technical scope, treatment setpoint, apparatus choice, source claim, or safety requirement changed. Source diff reviewed; PDF re-extraction is not performed because Typst was skipped and visual review remains blocked by issue #22. Coauthor comprehension/approval remains outstanding.
- **Phase 06:** added `quality/adversarial-defense-readiness.md`, with 27 likely panel questions, defensible answers, and explicit evidence requirements. The research logic, evidence limits, measurement logic, energy boundary, LHV/HHV treatment, steam-quality limitations, run definition, and no-emissions-claim scope have answerable text responses. Phase 06 is not passed: pressure-equipment design/approval, facility/expander availability, complete budget fit, validated fuel delivery, calibrated torque/speed chain, and conditional steam-state instrumentation remain S1 gates requiring actual evidence and qualified review.
- Dashboard links to the defense register; master plan and audit are synchronized. Open issue #15, issue #33, and issue #22 were not changed. `main` remains unchanged.


### 2026-12-03 — M-171 calculation chain and LHV conversion clarification

A final text-level calculation check covered the Chapter III torque, shaft-power, specific-consumption, fuel-input, auxiliary-power, system-input-to-shaft efficiency, NCV/LHV and steam-side balances. The equations are dimensionally consistent on their stated assumptions. Corrected the phrase implying that zero external thermal input reduces the measure to “fuel-to-shaft efficiency”: the denominator still includes active auxiliary electrical input. The project’s WCO/mixed-fuel qualifier describes the steady-state fuel mix only. The as-fired NCV conversion equations match GN29.12 of the current CHPQA Guidance Note 29 v3 (2026), page 4; this is not a WCO-specific lab-method validation. Numerical uncertainty and instrument validation remain pending actual equipment/provider/pilot evidence. See M-171 in `quality/manuscript-audit.md` and `quality/progress-log.md`.

### 2026-12-03 — M-172 covariance-aware shaft-power and efficiency uncertainty model

The manuscript now specifies the covariance-aware propagation model for reaction-arm/rope-brake torque, synchronized torque-times-speed shaft power, every fuel-energy input, the complete system-input-to-shaft denominator, and the efficiency ratio. It requires averaging instantaneous synchronized shaft power rather than multiplying separate mean torque and speed unless covariance is negligible. Shared calibration covariance must be retained in treatment comparisons. Neighboring candidate load-point maxima whose uncertainty overlaps materially are reported as unresolved rather than a unique optimum. The same model is aligned in `engineering/shaft-power-measurement-plan.md` and `quality/methodology-recommendations.md`. Symbolic sensitivity-coefficient checks passed. No numeric uncertainty, calibration adequacy, treatment difference, or equipment performance is claimed; those require actual instruments and pilot data. Typst compilation and visual review were not performed. The manuscript commit `9fee0ad0c2d4e2564ce74b61dde6c90b0110c3af` automatically triggered Typst CI run [47042783465](https://github.com/Afthen/PS1-Research/actions/runs/47042783465); job `144035053260` failed before runner allocation with no logs or steps, so the new source remains uncompiled.

### 2026-12-03 — M-173 evidence-led boiler and combustion thermal sizing

The Chapter III design-review procedure now requires an evidence-led sizing sequence: verified facility/expander capability and steam-consumption data first; boiler-outlet control-volume duty next; basis-matched measured as-fired WCO NCV/LHV and applicable burner/boiler performance data for fuel input; then validated supplier/design methods for burner, combustion-air, and heat-transfer selection. A supporting parametric basis is recorded in engineering/boiler-thermal-sizing-basis.md. No generic boiler efficiency, arbitrary shaft-power target, pressure, steam rate, heat duty, burner rating, or dimensions are assumed. Manuscript commit 4dedcaff75ba56155380f6ae9500baa6dc4d9201 has blob b5e9b99c76295afad101d8cb21c17f100231cc01 and used [skip ci]; no new Typst run or PDF was produced. Numerical sizing remains blocked by actual facility/expander, feedstock, supplier, and PME/DOLE evidence. The adversarial defense register's question 19 was aligned with this sizing sequence; its S1 facility/expander gate remains open.


- **M-174 (3 December 2026) — pump-inlet density table correction:** The manuscript feedstock-property table now explicitly requires density at the actual pump-inlet temperature and each candidate treatment temperature when distinct; coincident temperatures are not duplicated. This aligns the table with the research question, Phase 2 procedure, M-158 decision, and researcher verification notes. This is a text consistency correction only. Pump location, actual property values, provider method/capability, quote, and uncertainty remain unverified under issue #15. Manuscript commit: `c9b13ab077f5ad8b015dd853d86b2779587f1f8b`; manuscript blob: `b3043a102e66ba6248b7019b2292bef76af61d2f`. Typst compilation remains deliberately deferred under issue #33.

 
### 2026-12-04 — M-184 researcher-owned gap and GitHub Actions authorization

The bounded working research gap is established and owned by the researchers from the documented prior-art audit. The defense panel challenges it during the thesis defense; no separate pre-defense adviser gap-acceptance gate is assumed. Inaccessible/unauthenticated local leads remain evidence limitations and do not support a national-absence claim. Reopen the gap only if authenticated exact prior art or a material scope change defeats the distinction. Facility/expander access, safety, calibration, pilot limits, and budget are separate experiment-execution gates.

The current manuscript is M-184: source commit `b39279ff992a6877a9e500798d324158a9c8cf4f`, manuscript blob `ea5193bf167aea10b31e6c265aada94f6dfd789e`. The researcher authorized all GitHub Actions on 4 December. The push-triggered Typst CI run [47230565883](https://github.com/Afthen/PS1-Research/actions/runs/47230565883) and failed-job rerun attempts 2 and 3 all failed before runner allocation (runner ID 0, empty runner name, no steps). No Typst compiler command or diagnostic exists; no current PDF, artifact, or preview was produced. Stop retries until hosted-runner allocation is restored. The active Typst workflow is enabled. The connected GitHub toolset exposes push-triggered runs and failed-job reruns but no workflow-dispatch action; the owner can use Actions → Typst CI → Run workflow on `research-hardening` when hosted-runner allocation is available.

Visual review remains separately locked until the researcher explicitly declares the manuscript substantively final (issue #22). External facility/provider outreach and quotations remain deliberately deferred until next semester (issue #15).

