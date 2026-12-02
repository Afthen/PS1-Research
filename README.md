

## Current gates requiring researcher action

- **Issue #15 — facility feasibility:** confirm the EARIST ME laboratory inventory/availability first; ITDI CED capability, fees, and timeline remain an alternative inquiry. No institution has been contacted and no facility has been confirmed.
- **Issue #22 — manuscript lock:** PDF page/layout review remains prohibited until the manuscript is declared final and explicitly locked. No visual review has been performed.
- **Issues #23/#24 — branch-inactivity notifier:** PR #24 has a no-blocking-findings code review comment and successful push-triggered runtime verification; it remains open and unmerged pending researcher-authorized merge. GitHub prevents the connected PR-author account from approving its own PR. The repository-wide five-minute scheduled scan is not active until merge to `main`.
- **Issue #28 — statistical framing:** researcher decision between a defensible inferential H0/H1 design and exploratory/descriptive framing remains open. No statistical test or sample-size approach has been imposed.
# PS1-Research

**Project Study 1 — WCO-fired steam-to-shaft power system**

A mechanical-engineering research proposal for a controlled experiment using one characterized waste-cooking-oil (WCO) feedstock.

## Dashboard

| Item | Current state |
|---|---|
| **Working branch** | `research-hardening` — not merged |
| **Master execution plan** | [Phase tracker, dependencies, and exit criteria](quality/master-execution-plan.md) |
| **Branch inactivity alerts** | [GitHub Actions workflow](.github/workflows/branch-inactivity.yml) — per-branch median of up to 20 recent positive inter-commit gaps; 2-minute floor, 5-hour cap, sparse-history fallback to the median of eligible branch medians. One rolling issue #23 comment is edited in place; a fresh `@Afthen` mention is added only when a branch/head newly crosses its threshold. No 👍/👎 feedback or per-alert comment spam. Push-triggered checks wait the derived cadence on branches containing the workflow; the final silent-body mention-removal fix is covered by the Node test job in [run 46909726502](https://github.com/Afthen/PS1-Research/actions/runs/46909726502), which passed. The PR-branch push-triggered runtime path passed its `test`, `wait-for-push`, and `notify-after-push` jobs in [run 46909726502](https://github.com/Afthen/PS1-Research/actions/runs/46909726502); the current working-branch wait is separate and still running. PR [#24](https://github.com/Afthen/PS1-Research/pull/24) received a no-blocking-findings code review comment, but GitHub prevents the connected PR-author account from approving its own PR. The 5-minute all-branch scan remains awaiting researcher-authorized merge to `main` and is best-effort rather than a guaranteed delivery SLA. |
| **Baseline** | `main`, PR [#1](https://github.com/Afthen/PS1-Research/pull/1) merged |
| **Manuscript** | [`manuscript/revised_proposal.typ`](manuscript/revised_proposal.typ) — working Chapters I–III proposal |
| **Latest PDF** | [Open compiled preview](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) |
| **Preview provenance** | The latest published preview was compiled from manuscript source commit `8f2232bee0363e11c7a1c6f5420f4d659096581f`; the `typst-preview` branch README records that exact source commit. Typst CI run [46932654933](https://github.com/Afthen/PS1-Research/actions/runs/46932654933) completed successfully: every Typst source compiled, the `typst-pdfs` artifact was uploaded, and the latest proposal PDF was published. The build includes M-125–M-139, including the explicit electrical-heater/external-thermal-utility boundary, steam-expander torque/speed measurement-method citation, and targeted theoretical-framework citations. No visual/layout review has been performed under issue #22. The workflow uses Node 24-compatible `actions/checkout@v5` and `actions/upload-artifact@v6`; audit/plan documents are not part of the submission PDF. Rebuilds automatically when `.typ` or `manuscript/**` files change. |
| **Research output** | Measured mechanical shaft power under a brake/dynamometer load; **no generator** |
| **Independent variable** | Measured WCO temperature immediately upstream of the atomizer |
| **Primary outcome** | Maximum sustained brake/shaft power across the same predeclared load sweep at each WCO temperature |
| **Secondary outcome** | Steady-state system-input-to-shaft efficiency at the corresponding maximum-power point, including all fuel, auxiliary electrical, and any external thermal input; use WCO-to-shaft/mixed-fuel fuel-to-shaft labels only when external thermal input is zero, otherwise total-input-to-shaft |
| **Core RRL** | 8 Philippine/local + 7 international core studies; 42 bibliography entries (including separately classified prior-art, methods, regulatory, LHV-basis, and workplace-safety sources) |
| **Hard budget** | ₱40,000 total; conservative 2× rule gives ≤₱20,000 base-case |
| **Facility status** | Unverified; EARIST inventory/access is the main researcher-side blocker |
| **Submission readiness** | **Not ready** — the manuscript now reflects the shaft-output contract, but facility access, apparatus feasibility, budget, regulatory review, and adviser approval remain unresolved |


## Current technical decisions and unresolved checks

- **M-01 — fuel-flow control:** candidate variable-speed positive-displacement pump with an isolated gravimetric weigh tank, filtered mass-slope feedback, no unaccounted return flow, and independent timed gravimetric verification at/near the burner inlet. Hardware selection and hot-WCO/pressure validation remain open.
- **M-02 — steam-quality measurement:** for wet steam, the candidate method is a representative separator followed by a throttling calorimeter. The throttled sample must be demonstrably superheated; Rozzia et al.'s ≥5 °C downstream value is a confidence reference only, not a boiler/expander setpoint. The actual acceptance margin depends on sensor uncertainty and operating range; facility, pressure-rated sampling hardware, and PME/DOLE validation remain open.
- **M-97 — WCO-property background citations:** the introduction's claims about property variability under repeated frying/storage and the theoretical viscosity–temperature relationship have verified supporting sources (Awogbemi & Von Kallon, 2024; Khalighi et al., 2025) in the internal evidence matrix, but they are not yet cited in the manuscript or bibliography. Add them in the post-Phase 03/04 substantive rewrite; keep them outside the 8/7 core RRL.
- **M-106 — nonlinear uncertainty propagation:** the manuscript now requires checking whether first-order linearization is adequate for efficiency and heating-value basis-conversion models; if nonlinearity is significant, use Monte Carlo propagation or higher-order Taylor terms under JCGM 100:2008/Amd.1:2026. Instrument-specific uncertainty and input distributions remain pending instrument selection and pilot data.
- **M-98 — LHV:** the working manuscript now includes basis-explicit as-received, dry, and dry-ash-free GCV/NCV conversions based on UK CHPQA Guidance Note 29 v3 (2026), with hydrogen/moisture/ash basis handling. The unsent ITDI inquiry asks the laboratory to confirm raw-WCO method suitability and exact reporting bases; elemental hydrogen/ash analysis remains unpriced. No institution has been contacted.
- **M-99 — startup fuel:** the recommended secondary outcome is steady-state system-input-to-shaft efficiency. Include every fuel, active external auxiliary electrical load, and any external thermal input in the synchronized denominator. When external thermal input is absent, label the result WCO-to-shaft only if WCO is the sole steady-state fuel; if pilot/co-fuel continues, include its energy rate and use mixed-fuel fuel-to-shaft terminology. When external thermal input is present, use total-input-to-shaft terminology regardless of fuel mix. Record startup-only inputs separately. Researcher/adviser confirmation of the actual startup procedure remains pending.
- **M-83 — closest boiler/brake-power lead:** public full-text retrieval is exhausted; the abstract does not identify the prime mover or brake-power measurement point. It remains internal-only and is not counted in the core RRL.
- **M-101 — USM 2017 steam-engine method precedent:** Full official project report verifies a small reciprocating steam engine tested with a leather rope-brake dynamometer and direct torque/rpm brake-power calculation. It is cited in Chapter III as a methods-only comparator (LPG-fired, not WCO), not core RRL or a pressure/output design target.
- **M-103 — brake-load protocol consistency:** The manuscript's repeated predeclared load sweep is now aligned across the shaft-power plan, methodology recommendations, gap audit, and researcher checklist. The sequence identifies the highest valid sustained power among tested points; it is not a second independent factor or a full engine map. Actual load points, dwell criteria, and brake hardware remain pending facility/expander review.
- **M-104 — characterization budget coverage:** The ₱13,248 trimmed allowance is not a complete feedstock-characterization package. It omits density and acid-value tests, does not price insoluble-solids determination, and leaves ash unpriced if a daf reporting basis is used. The ITDI inquiry draft and issue #15 now request itemized coverage; no inquiry has been sent.
- **M-105 — steam-side units:** The supporting steam enthalpy-rate equation now states the required kg/s × kJ/kg = kW convention and the kg/h-to-kW conversion. Direct shaft power remains the primary useful-output measurement.
- **M-111 — rotating-machinery safety:** the manuscript safety section now explicitly requires guarding, independent overspeed protection, secure mounting, conditional rotor/flywheel containment, brake thermal capacity/heat rejection, and stop/trip criteria. Device-specific design and PME review remain open; Typst CI run [46913205780](https://github.com/Afthen/PS1-Research/actions/runs/46913205780) passed and published the updated preview.
- **M-112 — preheater safety:** the manuscript now requires an independent overtemperature cutout separate from the normal controller, a fail-safe fuel shutoff, and stop/trip criteria for sensor failure or loss of fuel flow while heating. Hardware, setpoint, and PME/process-safety review remain open.
- **M-113 — shaft-driven auxiliary boundary:** if any process auxiliary is mechanically driven by the expander shaft, the brake must measure net output downstream of that takeoff or its shaft-power demand must be measured and subtracted from gross output. The final drivetrain/measurement plane remains unselected.
- **M-115 — temperature-treatment resolvability:** the manuscript now requires T1–T3 spacing to be sufficient relative to atomizer-inlet temperature uncertainty and achievable control variation; if not, widen the levels or improve the measurement/control chain before definitive trials. Actual levels remain unselected.
- **M-116 — quantitative treatment resolution:** for each adjacent pair, mean-temperature separation must exceed the expanded 95% uncertainty of the difference plus half the sum of the full 95% within-level control-band widths. Pilot data are required to calculate the criterion; it is not a statistical significance test.
- **M-117 — atomizing-air control and energy boundary:** if the selected atomizer is air-assisted, hold and record atomizing-air pressure/flow separately from combustion air and include compressor/booster or allocated facility-air energy. If not air-assisted, document the atomizer type and fuel/nozzle pressure. Atomizer selection remains open.
- **M-118 — expander exhaust/backpressure:** hold and record exhaust pressure; if a condenser is used, control and record cooling-water inlet temperature/flow. If atmospheric exhaust is used, document the fixed unobstructed discharge arrangement. The actual expander/condenser configuration remains a facility/design gate.
- **M-133 — calorimeter sample-flow correction:** place the main steam flow meter downstream of the quality-sample takeoff, or quantify and subtract the diverted sample flow from the same interval; do not assume it is negligible.
- **M-134 — external thermal-input quantification:** if external heat is supplied, calculate the net heat crossing the boundary using a calibrated heat meter or measured mass flow and the enthalpy rise/drop across the heater/utility; use one side only, include return-condensate state where applicable, and do not count both an electrically powered heater's measured auxiliary electricity and the same process-side heat duty.
- **M-135 — input-source classification:** distinguish external thermal utilities from electrically powered heaters in every research-plan/analysis statement; the former contribute measured `Q̇_ext`, while the latter contribute measured real power to `ΣP_aux` only. Apply total-input-to-shaft terminology only when external thermal input actually crosses the boundary; otherwise apply WCO-only/mixed-fuel labels according to steady-state fuels.
- **M-136 — explicit heater classification:** only external thermal utilities or injected auxiliary steam crossing the boundary contribute to `Q̇_ext`; an electrically powered heater inside the boundary is counted once by measured real power in `ΣP_aux`. Chapter III's boundary paragraph, instrument table, and procedure were clarified; Typst CI run [46930427479](https://github.com/Afthen/PS1-Research/actions/runs/46930427479) passed and published source commit `4e8c400d04153048f9c6e7b1155887bd789825cf`.
- **M-137 — thermal-utility measurement wording:** the heat-meter/enthalpy-rise procedure now applies only when an external thermal utility heats feedwater; electrically powered heaters inside the boundary are counted once in `ΣP_aux`, never again as `Q̇_ext`. The project context and engineering/methodology records now use the same explicit boundary. Typst CI run [46931851637](https://github.com/Afthen/PS1-Research/actions/runs/46931851637) passed and published source commit `ea4c59615c932dd8b3d94b55752b648f3282fb11`.
- **M-138 — steam-expander measurement precedent:** added Weerasinghe and Hounsham (2017) as a methods-only source for direct torque-transducer/encoder measurement and synchronized steam-state acquisition. It is cited in the Chapter II comparative synthesis and Chapter III method description, but remains outside the 8-local/7-international core RRL. Bibliography: 42 entries; Typst CI run [46932511954](https://github.com/Afthen/PS1-Research/actions/runs/46932511954) passed and published source commit `dade27533567f851f068a3e9e87d8531003226e3`.
- **M-139 — theory claim traceability:** added targeted citations for the viscosity trend, Hagen–Poiseuille relation, atomization groups, stoichiometric combustion/excess air, steam-state properties, and torque–angular-speed power relation. All six sources were already in the bibliography; 42 references and the 8/7 core RRL remain unchanged. Typst CI run [46932654933](https://github.com/Afthen/PS1-Research/actions/runs/46932654933) passed and published source commit `8f2232bee0363e11c7a1c6f5420f4d659096581f`.
- **M-132 — steam mass-flow plane:** measure flow at or immediately upstream of the expander inlet, or validate a mass balance reconciling an alternate plane to expander-inlet flow, including drains, vents, leakage, condensate capture, and inventory changes.
- **M-131 — steam-quality sampling plane:** if wet steam is possible, sample at or immediately upstream of the expander inlet, downstream of state-changing components; document sampling location and intervening heat/pressure loss.
- **M-130 — temperature-level uncertainty:** avoid counting repeatability/within-window control variation in both the empirical 95% within-level bands and U(ΔT,95); document which components are represented in each term.
- **M-129 — independent high-pressure shutdown:** require a high-pressure limit device separate from the normal pressure controller and mechanical relief valve, with fail-safe fuel shutdown and pre-firing function test. Setpoint/reset remain a PME/code design decision.
- **M-128 — conditional efficiency terminology:** the manuscript now uses steady-state system-input-to-shaft efficiency as the general metric. When external thermal input is zero, the result is WCO-to-shaft for WCO-only firing or mixed-fuel fuel-to-shaft when co-fuel continues; when external thermal input is nonzero, label it total-input-to-shaft regardless of fuel mix. Chapter I–III wording, research questions/objectives, operational definition, gap statement, and analysis language are now synchronized; no statistical-framing decision is made.
- **M-127 — boiler low-water protection:** require pressure-rated water-level indication and an independent low-water cutoff that fails safe to shut off fuel; verify function before firing. Hardware and setpoint remain subject to PME/manufacturer review.
- **M-126 — WCO thermal history:** use sealed, labelled aliquots for independent runs where practical; avoid repeated heat/cool cycles between treatments. If reuse is unavoidable, record and balance cycle count and cumulative hot-hold time at each treatment temperature.
- **M-125 — specific WCO consumption units:** use kg/h divided by kW for kg/kWh; if gravimetric mass flow is in kg/s, multiply by 3600 before division. This is a reporting-unit clarification only.
- **M-124 — external thermal input:** any externally supplied thermal energy crossing the boundary must be quantified and included once in the denominator; if nonzero, report total-input-to-shaft efficiency. An electrically powered feedwater/WCO heater is instead counted by its measured real electrical power in the auxiliary sum; do not add the same process-side heat duty again as external thermal input. If no external thermal energy crosses the boundary, document that condition and use WCO-to-shaft only for WCO-only steady-state firing or mixed-fuel fuel-to-shaft when co-fuel continues. Do not double-count internally recovered heat.
- **M-123 — steam/relief discharge safety:** route safety-valve discharge, expander atmospheric exhaust, blowdown, and vents away from personnel/occupied areas. PME/manufacturer must review line sizing, support, drainage, termination, and relief-device backpressure; final routing is equipment/site-dependent.
- **M-122 — steady-state acceptance:** before definitive runs, predeclare monitored channels, stabilization/dwell windows, allowable variation/trend limits, and out-of-tolerance handling. Set numerical limits from pilot repeatability, instrument uncertainty, system response, and the approved operating envelope; apply the same criteria across treatments/load points.
- **M-121 — powered draft/exhaust auxiliaries:** include the measured real power of any separate induced-draft/exhaust fan or powered furnace-draft control in the steady-state auxiliary boundary; do not double-count a blower already counted as the combustion-air blower. The actual burner/boiler fan arrangement remains unselected.
- **M-120 — absolute steam-pressure reference:** use absolute pressure for IAPWS-IF97 calculations; if gauge pressure is measured, record simultaneous local atmospheric pressure and convert. A condenser may require an absolute/vacuum transducer. The existing 0–20 bar gauge calibration fee does not cover this channel by assumption; actual condenser and instrument selection remain open.
- **M-119 — furnace draft/combustion-chamber pressure:** if the selected burner/boiler requires controlled or negative draft, maintain and record the manufacturer/PME-approved pressure band with a low-range differential-pressure instrument; stop on loss/reversal. Otherwise document the exhaust arrangement. No universal setpoint is assumed.
- **M-114 — combustion exhaust/workplace atmosphere:** require point-of-origin exhaust capture and safe discharge; indoor/near-occupied tests need OSH-approved ventilation and exposure monitoring, with calibrated CO/other contaminant measurement where warranted. DOLE OSH Rules 1076.02–1076.03 and 1077.03 support the control requirements; no numeric threshold or continuous-monitoring mandate is assumed.
- **M-110 — torque/speed measurement requirements:** corrected the standard-source attribution. PNS/BAFS PABES 302:2020 gives a 1% minimum scale of accuracy for torque and speed; PNS/BAFS 397:2024 contains no such accuracy values. The manuscript now uses 1% of reading or better as a provisional instrument-performance target and requires a separate full-chain uncertainty budget. Typst CI run [46912799946](https://github.com/Afthen/PS1-Research/actions/runs/46912799946) passed and published the updated preview.
- **M-66 — preheated WCO/diesel engine prior art (publisher-indexed retrieval refreshed):** Saputro et al. (2026) is cited as an abstract/introduction-level comparator; publisher-indexed text confirms 50–80 °C preheating, seven engine speeds, and three repeated torque measurements for D100/B25/B50 diesel/WCO blends. B25 at 50 °C reportedly matched diesel torque/power; the reported RSM optimum is D100 (pure diesel) at 1.07 °C, not a WCO blend, and conflicts with the stated treatment levels. Printed output units remain unreconciled. It is internal-combustion prior art, not the raw-WCO boiler/steam-expander configuration; full methods/tables remain inaccessible. It is included as a separately classified bibliography comparator, not a core RRL row.
- **Regulatory source check:** Rule 1160, D.O. 74-05, and RA 8495 source text have been verified. Apparatus classification, any exemption, jurisdiction, and facility-specific permit/inspection requirements still require DOLE and PME confirmation.

## Provisional research gap

Retain provisionally, without a “first-ever” or national-absence claim: under one traceable, characterized WCO feedstock and a controlled external-combustion boiler/steam-expander configuration, determine how measured WCO temperature immediately upstream of the atomizer affects direct brake/shaft power and steady-state system-input-to-shaft efficiency across the same predeclared brake-load sweep to identify maximum sustained shaft power, with WCO mass flow controlled and fuel chemical energy, active external auxiliary electrical input, and any external thermal input included in the synchronized window. When external thermal input is absent, use WCO-to-shaft terminology only if WCO is the sole steady-state fuel; if another fuel continues, include its chemical-energy rate and use mixed-fuel fuel-to-shaft terminology. When external thermal input is present, use total-input-to-shaft terminology regardless of fuel mix. The closest verified studies overlap only partially (preheated WCO/diesel engine torque-power; used-vegetable-oil boiler/steam output; WCO/kerosene mini-PLTU and patent disclosures). Inaccessible local/full-text leads prevent a final novelty claim. Reopen if an authenticated full text establishes the exact configuration or if facility/safety/budget feasibility fails; adviser approval remains required.

## Master-plan progress

| Phase | Status |
|---|---|
| 00–02 — Baseline, research contract, manuscript audit | In progress |
| 03 — Engineering feasibility | Blocked by facility/apparatus verification |
| 04 — Literature and evidence integrity | **Active** — claim checks and gap validation |
| 05–06 — Authorship and adversarial review | In progress; major findings remain |
| 07 — Final document production | Content synchronization active in Phase 04; visual/layout review deferred until the manuscript is final and locked |
| 08 — Integrated acceptance | Pending earlier gates |

Completed subitems are struck through in the [master execution plan](quality/master-execution-plan.md). No phase is marked complete until its exit criteria pass. Per issue [#22](https://github.com/Afthen/PS1-Research/issues/22), no further visual checks or layout fixes will be performed until the manuscript is final and explicitly locked.

## Decisions and constraints

- **Research approach:** one traceable, characterized WCO batch; controlled experiment; machine design may be adaptable, but untested capability must not be claimed.
- **System boundary:** WCO conditioning and metered delivery → atomization/combustion → pressure-rated boiler → steam expander → measured brake load. Steam is the working fluid, not the final useful output.
- **Sole experimental factor:** actual WCO temperature at the atomizer inlet. Control WCO mass flow and other operating conditions.
- **Energy accounting:** calculate shaft power from synchronized torque × speed; calculate steady-state system-input-to-shaft efficiency from all fuel chemical-energy rates, active external auxiliary electrical power, and any external thermal-energy input over the same window. Internal recovered heat is not double-counted.
- **Optimization:** maximize sustained shaft power only within a verified safe continuous operating envelope and the budget rule. The former 50 W / 50–90 W recommendation is superseded; no wattage target is frozen.
- **Safety:** no pressure-vessel fabrication, pressure testing, or firing before the applicable DOLE route and qualified PME review are established. Safety, inspection, calibration, and measurement validity are hard constraints.

## Budget snapshot

| Measure | PHP |
|---|---:|
| Absolute all-in ceiling | **₱40,000** |
| Base-case limit under 2× factor | **₱20,000** |
| Candidate trimmed characterization/calibration allowance | ₱13,248 |
| Three-point service allowance | ₱14,283 |
| Expanded calibration scenario | ₱22,994.25 — exceeds base-case limit |

The service figures are partial allowances, not complete project costs. The ₱13,248 trimmed candidate excludes density and acid-value tests, does not price insoluble-solids determination, and excludes ash analysis if a dry-ash-free laboratory basis makes ash necessary. It therefore does not cover the complete characterization scope currently listed in the manuscript. Current whole-project scenarios do not demonstrate compliance with the ≤₱20,000 base-case limit. A feasible route likely requires verified in-kind equipment and a minimum valid test package. Do not omit required measurements or safety work to force the budget. See [the detailed cost register](quality/research-cost-estimate.md).

## Literature and research-gap status

- The 8/7 local-majority and ten-year recency rules are satisfied by the current lean core RRL; do not pad the source list.
- Pre-cutoff patents by Bassett and Thillen disclose waste/food-oil-capable external-combustion steam-to-mechanical-power architectures. **The integrated architecture itself is not novel.**
- The remaining candidate contribution is narrower: controlled measured WCO inlet-temperature effects on directly measured brake/shaft power and system-input-to-shaft performance, with controlled fuel mass flow and full boundary accounting for fuel chemical energy, auxiliary electrical input, and any external thermal input.
- The gap remains provisional pending complete claim-to-source checks, closest-source retrieval, facility feasibility, and adviser review. Unauthenticated or abstract-only leads remain internal and are not counted in the core RRL. Official UNTAG Cirebon abstracts now confirm 2025 Indonesian WCO-preheater stove theses and gravity-assisted mini-PLTU prototypes (M-93/M-94); full texts and project-lineage overlap remain unresolved, and none of the abstracts establishes measured atomizer-inlet WCO temperature or torque-based shaft power.

See the [gap-validation audit](quality/gap-validation-audit.md), [RRL balance audit](quality/rrl-balance-audit.md), [claim–evidence matrix](quality/claim-evidence-matrix.md), and [source-search log](quality/source-search-log.md).

## Current priorities

1. **Phase 04 — evidence integrity:** the internal comparative synthesis (04.7) is complete and the narrow gap is provisionally retained (04.8). The Chapter I equation-level and regulatory-source checks are complete; M-97's two background-claim citations are source-verified but intentionally deferred to the post-gate rewrite. The M-106 nonlinearity-aware uncertainty-propagation instruction has been added to Chapter III. A bounded source-to-claim pass of the full Chapter II tables, comparative synthesis, and transparency note is complete; all 15 core rows and quantitative comparator statements align with the evidence/citation registers, and no further manuscript correction was identified. The Chapter III instruments/procedure/data-reduction text has received a bounded end-to-end review; M-02 steam-quality and M-106 nonlinear-uncertainty corrections are compiled. M-107 makes the synchronized instantaneous torque×speed averaging rule explicit, M-108 adds the conditional boiler-operating personnel gate, and M-109 makes cooling-water/condenser auxiliaries explicit in the energy boundary. Typst CI run [46906739896](https://github.com/Afthen/PS1-Research/actions/runs/46906739896) passed for M-108; M-109 was compiled and published in run [46912145700](https://github.com/Afthen/PS1-Research/actions/runs/46912145700); the subsequent M-110 build [46912799946](https://github.com/Afthen/PS1-Research/actions/runs/46912799946) also passed and includes the M-109 source change. M-111 rotating-machinery safeguards passed in run [46913205780](https://github.com/Afthen/PS1-Research/actions/runs/46913205780), M-112 preheater safeguards in [46913502006](https://github.com/Afthen/PS1-Research/actions/runs/46913502006), M-113 mechanical auxiliary accounting in [46914061779](https://github.com/Afthen/PS1-Research/actions/runs/46914061779), and M-114/M-115 in [46914813614](https://github.com/Afthen/PS1-Research/actions/runs/46914813614), source commit `11a05f79825dde1f25d123d7599ecbfdb3251f1a`; M-116's quantitative treatment-resolution rule compiled in [46916576342](https://github.com/Afthen/PS1-Research/actions/runs/46916576342), source commit `a755d71b5100adb238e3aceb99ccf70bd3cf7e9b`; M-117 atomizing-air controls and energy accounting compiled in [46917651273](https://github.com/Afthen/PS1-Research/actions/runs/46917651273), source commit `4bccd9303ac025c714eb8a6ef90350efd7dfae96`; M-118 expander exhaust/backpressure controls compiled in [46918169643](https://github.com/Afthen/PS1-Research/actions/runs/46918169643), source commit `18eab63132343c8fa68f8a48decfa13e831314ad`; M-119 furnace-draft/combustion-chamber pressure controls compiled in [46918971560](https://github.com/Afthen/PS1-Research/actions/runs/46918971560), source commit `8f6045db315419bd192f2e9aeb3a554d696de432`. M-120 now requires absolute pressure for steam-property calculations and suitable measurement of subatmospheric condenser exhaust; instrument selection/calibration remains open. M-121 adds any separate induced-draft/exhaust fan or powered draft-control device to the auxiliary-energy boundary, without double-counting the combustion-air blower. M-122 requires predeclared, pilot-based steady-state acceptance criteria at every treatment and load point. M-123–M-134 further close safe steam/relief discharge routing, external thermal input, SFC units, WCO thermal history, boiler safety trips, uncertainty-component double-counting, and expander-inlet steam quality/mass-flow measurement. The latest source remains unbuilt; issue #29 tracks the required Typst CI refresh. Continue remaining design, instrumentation, statistical, energy-boundary, and safety claims. Apparatus-specific acceptance, instrument ranges, and numerical uncertainty remain open. M-81's formal H0/H1 versus optional-inference inconsistency is tracked in [issue #28](https://github.com/Afthen/PS1-Research/issues/28). After the facility/independent-run feasibility and adviser/statistician gates, choose either an approved inferential design with a justified independent-run plan or a descriptive exploratory framing without formal significance claims.
2. **Facility/budget gate — issue [#15](https://github.com/Afthen/PS1-Research/issues/15):** verify EARIST inventory/access and whether ITDI CED can support a safe, affordable test. No inquiry has been sent.
3. **Phase 03 — engineering feasibility:** verify expander, brake/torque/speed measurement, fuel mass-flow control, steam state/flow, uncertainty, and the PME/DOLE route, including any boiler-operating personnel/qualification requirements after rated capacity and classification are known.
4. **Phase 05/06:** keep manuscript information content synchronized incrementally as evidence and decisions are verified; mark unresolved apparatus/lab/adviser details provisional. After the Phase 03/04 gates, perform the final coherence review and substantive adversarial review before lock. Per issue #22, perform no visual checks or layout fixes until the manuscript is final and explicitly locked; then run the single Phase 07 visual-verification pass.
5. **Notification activation — PR [#24](https://github.com/Afthen/PS1-Research/pull/24):** the reaction-based feedback has been removed and the PR now uses a per-branch median commit-cadence threshold with one rolling edited comment and fresh mention notifications. Unit tests pass; repository-wide scheduled coverage still requires merge to `main`. No merge has been performed.

The maximum-power objective and 2× budget interpretation are recorded in [issue #16](https://github.com/Afthen/PS1-Research/issues/16) (closed). The computation-first response to the statistics question is in [issue #19](https://github.com/Afthen/PS1-Research/issues/19) (answered and closed). Dashboard readability was improved in response to [issue #20](https://github.com/Afthen/PS1-Research/issues/20) (closed).

## Project records

| Purpose | Authoritative file |
|---|---|
| Current decisions and project state | [`PROJECT_CONTEXT.md`](PROJECT_CONTEXT.md) |
| Phase plan, status, exit criteria | [`quality/master-execution-plan.md`](quality/master-execution-plan.md) |
| Chronological work and verification | [`quality/progress-log.md`](quality/progress-log.md) |
| Candidate shaft measurement and energy boundary | [`engineering/shaft-power-measurement-plan.md`](engineering/shaft-power-measurement-plan.md) |
| Candidate methodology and measurement cautions | [`quality/methodology-recommendations.md`](quality/methodology-recommendations.md) |
| PHP budget and resource assumptions | [`quality/research-cost-estimate.md`](quality/research-cost-estimate.md) |
| Facility inquiry drafts (not sent) | [`quality/facility-inquiry-drafts.md`](quality/facility-inquiry-drafts.md) |
| Manuscript findings and acceptance issues | [`quality/manuscript-audit.md`](quality/manuscript-audit.md) |
| Citation metadata and source status | [`quality/citation-audit.md`](quality/citation-audit.md) |
| Authorship and prose review | [`quality/authorship-audit.md`](quality/authorship-audit.md) |
| Researcher/adviser verification checklist | [`quality/researcher-verification-notes.md`](quality/researcher-verification-notes.md) |

## Repository map

```text
.
├── README.md
├── PROJECT_CONTEXT.md
├── manuscript/revised_proposal.typ
├── engineering/shaft-power-measurement-plan.md
├── research/
│   ├── source-material/       # Original draft PDF and transcription
│   └── history/               # Historical discussion snapshots
├── quality/                   # Plans, evidence registers, audits, and logs
├── scripts/                   # Typst build and PDF-layout utilities
└── .github/
    ├── ISSUE_TEMPLATE/        # [AGENT INBOX] issue template
    └── workflows/             # branch-inactivity.yml; typst.yml
```

## Message the active agent through GitHub Issues

Create one coherent issue using the [Agent inbox template](.github/ISSUE_TEMPLATE/agent-inbox.md). Use the exact title format **`[AGENT INBOX] - <short topic>`**; the hyphen and topic are mandatory. The active agent polls before work and after each completed micro-step; when replying in an existing issue, it edits the latest `[AGENT REPLY]` comment instead of adding a duplicate. New requests are acknowledged and queued in the master plan unless they are blocking or explicitly reprioritized.

Issues are a durable queue, **not** a wake-up channel. They cannot wake a dormant ChatGPT session or guarantee background execution. See [the inbox protocol](quality/issue-inbox-protocol.md).

## Build

The repository pins Typst **0.15.1** in GitHub Actions. With Typst 0.15.1 installed locally:

```bash
bash scripts/check-typst.sh
```

On every push to `research-hardening` that changes a `.typ` source or anything under `manuscript/`, CI compiles every Typst source, uploads PDFs as workflow artifacts, and publishes the latest proposal preview to the orphan `typst-preview` branch. The README's **Latest PDF** link points to that branch. Source files remain authoritative; generated PDFs are not committed to the working branch. This is a build/publish step, not a visual-review step.

## Working rules

1. Read `PROJECT_CONTEXT.md` before changing research direction or manuscript scope.
2. Preserve original evidence and historical discussion; do not silently delete provenance.
3. Keep unresolved decisions explicitly unresolved.
4. Verify every substantive claim against its source.
5. Never describe design intent as fabricated, tested, certified, or demonstrated.
6. Do not claim emissions performance or pressure-equipment compliance without the required measurements and approvals.
7. Update the relevant audit records when evidence or decisions change.
