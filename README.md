# PS1-Research

Project Study 1 research repository for the design, fabrication, and experimental evaluation of an integrated WCO-fired steam-to-shaft power system.

## Current status

- **Default branch:** `main`
- **Merged baseline:** `main` contains the consolidated proposal from PR #1.
- **Current working branch:** `research-hardening` (expanded literature review, methodology corrections, and audits; not yet merged).
- **Current working manuscript:** [`manuscript/revised_proposal.typ`](manuscript/revised_proposal.typ)
- **Compiled PDF preview:** [Open the latest PDF in GitHub](https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf) (refreshed by successful Typst CI runs on `research-hardening`).
- **Project continuity:** [`PROJECT_CONTEXT.md`](PROJECT_CONTEXT.md)
- **Master execution plan:** [`quality/master-execution-plan.md`](quality/master-execution-plan.md) — durable phase hierarchy, exit criteria, current status, and execution rules.
- **Open researcher blocker:** [Issue #15 — EARIST facility inventory/access](https://github.com/Afthen/PS1-Research/issues/15). The shaft-power optimization decision in [issue #16](https://github.com/Afthen/PS1-Research/issues/16) is implemented and closed; its numerical maximum remains dependent on #15.
- **Agent inbox:** [Issue #19 — computation vs statistical inference](https://github.com/Afthen/PS1-Research/issues/19) has been answered; it remains open for researcher follow-up. Planning now treats calculated engineering outputs and measurement uncertainty as primary, with formal inference conditional.

- **Progress log:** [`quality/progress-log.md`](quality/progress-log.md)
- **Baseline consolidation:** [PR #1 — merged](https://github.com/Afthen/PS1-Research/pull/1)
- **Status:** Working Chapters I–III proposal; not a report of completed fabrication or experiments. The latest Typst build succeeds and the PDF preview is published to the dedicated `typst-preview` branch. The current Chapter II RRL contains 8 Philippine/local studies or reports and 7 international studies in the lean core RRL, with no RRL source dated 2016 or earlier. The manuscript bibliography contains 31 cited entries. **Researcher decision recorded:** issue #13 confirms mechanical shaft power under an applied load as the useful output; a generator is excluded. **Novelty restriction:** pre-cutoff patents Bassett US8344528B2/WO2011003032A2 and Thillen WO2012178081A1/US20130001957A1 disclose waste/food-oil-capable external-combustion steam-to-mechanical-power systems. The integrated architecture is not novel; the remaining candidate contribution is controlled measured WCO inlet-temperature effects on directly measured brake/shaft power and fuel-to-shaft performance with auxiliary energy included. The contract now uses brake/shaft power and fuel-to-shaft efficiency as primary outcomes. WCO conditioning is standardized as settling, decanting, staged filtration, and verified dehydration; full distillation is not a default step. Expander type, brake/dynamometer, operating point, and qualified pressure design remain open. **The current Typst manuscript still reflects the former steam-as-final-output scope and is not aligned with the revised contract; do not submit it until Phase 04 gap/feasibility gates pass and the manuscript is revised.**

**Researcher-set hard budget ceiling: ₱40,000 total** (₱10,000 × 4 members), with a newly specified **2× budget safety factor**. The agent-selected conservative working interpretation is **base-case all-in cost ≤₱20,000**, so a 2× cost overrun remains within the absolute ₱40,000 ceiling. The target is now to maximize sustained measured shaft power subject to that risk-adjusted cost limit and non-negotiable safety, inspection, calibration, and measurement requirements. The former 50 W minimum / 50–90 W envelope is superseded; no output target is frozen until actual in-kind equipment and quotations are verified. Current whole-project scenarios (₱25k–₱45k with a trainer; ₱40k–₱80k under-instrumented; ₱150k–₱300k+ without a permitted rig) do not presently demonstrate compliance with the new ≤₱20k base-case target. The ₱14,283 three-point characterization/one-channel service allowance leaves only ₱5,717 for all other costs; the ₱13,248 trimmed bundle leaves ₱6,752; the ₱22,994.25 expanded calibration package alone exceeds the base-case limit. Only a substantially lower verified in-kind scenario may proceed. Do not reduce safety, inspection, or calibration to force the design under budget. Issue [#15](https://github.com/Afthen/PS1-Research/issues/15) tracks the decisive EARIST inventory/access check. EARIST's FY2023 procurement plan lists a ₱12M Thermal Power Plant Trainer (including a ₱10M CHED grant) scheduled for Q2/Q3 2023, and the President's Corner confirms the grant; however, the current FY2023 Award Notice Abstract index exposes no award for this trainer, and no public contract/PO, delivery/acceptance, or commissioning record was located. This does not prove procurement failed; treat it as a funded/planned lead only. See `quality/research-cost-estimate.md`; the EARIST trainer/lab inventory check is tracked in issue #15. Do not buy pressure equipment before that check.

## Research budget dashboard

**Last price check:** 2 December 2026 · **Currency:** PHP

| Budget status | Amount |
|---|---:|
| Indicative WCO characterization tests (one sample bundle) | ₱7,490 |
| One temperature-probe/indicator calibration allowance | ₱3,250 |
| **Currently identifiable external-service subtotal** | **₱10,740** |
| Two additional viscosity-temperature points (provisional, 2 × ₱840) | ₱1,680 |
| **Three-point service subtotal** | **₱12,420** |
| 15% reserve on that subtotal only | ₱1,863 |
| **Partial three-point planning allowance** | **₱14,283** |

**Important:** This is a partial estimate, not the total prototype budget.
 
A narrower **candidate** characterization/calibration bundle removes density and acid-value tests (if gravimetric fuel delivery is used and acidity is not a study variable) while retaining three-point viscosity, moisture, flash point, HHV, CHN for LHV derivation, and the calibrated inlet-temperature channel. Its provisional partial allowance is **₱13,248 including a 15% reserve**, leaving **₱6,752** of the ₱20,000 base-case limit for every other apparatus, measurement, fabrication, inspection, transport, and facility cost. This is only a budget sensitivity case; ITDI must confirm method suitability and per-temperature fees. It still does not make a purchased pressure-system scenario feasible.


The ₱14,283 figure provisionally includes a three-point WCO-viscosity screening allowance; ITDI must confirm whether the ₱840 Brookfield fee is charged per temperature point. A conditional expanded calibration scenario adds ITDI NMD fees for one load cell/proving ring, pressure gauge, and tachometer to the temperature-channel allowance. Combined with the three-point characterization scenario, this gives a **₱22,994.25 partial service allowance** including a 15% reserve. The selected instrument types/ranges must be accepted by DOST before treating this as a quote; power-analyzer and flowmeter calibration remain unpriced. These figures exclude the apparatus itself.

**Conditional whole-project planning scenarios (not quotations):**

| Scenario | Estimated cost |
|---|---:|
| EARIST trainer and major instruments confirmed usable | ₱25,000–₱45,000 |
| Certified steam rig exists, but measurement/control package is incomplete | ₱40,000–₱80,000 |
| No usable permitted steam rig; pressure system must be sourced/commissioned | ₱150,000–₱300,000+ |
| **Researcher-set all-in ceiling** | **₱40,000 maximum** |

A high-priority EARIST asset lead exists: its FY2023 Annual Procurement Plan lists a **Thermal Power Plant Trainer** with ₱12,000,000 ABC (including a ₱10,000,000 CHED grant), scheduled for procurement/delivery milestones in Q2–Q3 2023. The President's Corner confirms the CHED grant, but the current FY2023 Award Notice Abstract index exposes no trainer award and no public contract/PO, delivery/acceptance, or commissioning record was located. This is not proof procurement failed, but it is not proof of delivery, commissioning, present serviceability, or BSME access. Issue [#15](https://github.com/Afthen/PS1-Research/issues/15) tracks the researcher's check. The full conditional assumptions are in the cost register.

The all-in cost remains conditional on the actual inventory, maximum feasible shaft-power operating point, and PME-approved pressure-system design. Under the 2× rule, the complete base-case estimate must be ≤₱20,000 and its risk-adjusted value ≤₱40,000; no scenario may exceed the absolute cap without explicit researcher revision. DOST-ITDI can be approached for WCO characterization and ITDI NMD/MIRDC for instrument calibration. A stronger facility lead now exists: ITDI's FY2025 procurement records, Notice of Award, and Notice to Proceed list a horizontal fire-tube steam boiler awarded to System Processor and Construction Corporation. CED offers external R&D technical services through MOA or standardized fees (including a published 20% student discount). A custom boiler/steam-expander test is not listed in the standardized-fee catalogue and likely needs a negotiated external-service/MOA scope; the 2025 Citizen's Charter lists 152 days total processing time (including 132 days for service execution), subject to scope modification. The separate internal CED facility/equipment-use service is G2G and restricted to ITDI employees/officials, so it is not a direct student access route. This is a major schedule risk. The boiler's current commissioning/serviceability, external access, expander/brake rig, complete test scope, and MOA cost remain unconfirmed. Treat ITDI CED as a high-priority alternative to EARIST, not as free in-kind equipment.

- **Facility outreach drafts:** [quality/facility-inquiry-drafts.md](quality/facility-inquiry-drafts.md) — lowest-friction EARIST inventory request first; ITDI CED capability/fee/timeline inquiry in parallel or as fallback. These drafts have not been sent.
- **Detailed line items and assumptions:** [quality/research-cost-estimate.md](quality/research-cost-estimate.md)
- **Inventory status:** EARIST's current ME laboratory inventory, calibration status, serviceability, and student access have not been publicly verified. The FY2023 Thermal Power Plant Trainer procurement is a high-priority asset lead, not proof of current availability; do not deduct it from the budget until the lab custodian confirms delivery, commissioning, and access.
- **Budget rule:** Treat confirmed EARIST facilities as in-kind resources only after written/recorded confirmation; replace estimates with dated quotations as the design and instrument specifications are fixed.
- **Expander sizing:** Issue [#16](https://github.com/Afthen/PS1-Research/issues/16) is closed after recording the objective as the **highest defensible sustained shaft power feasible under the budget**, with a 2× budget safety factor. The conservative interpretation is base-case all-in cost ≤₱20,000 and risk-adjusted cost ≤₱40,000. The earlier 50 W / 50–90 W recommendation is superseded. The numerical maximum remains blocked by issue [#15](https://github.com/Afthen/PS1-Research/issues/15): actual output must be derived from verified accessible expander/boiler/load equipment and a measured or manufacturer-supported steam-consumption map; if no safe compliant configuration exists, report infeasibility/pivot rather than compromise safety. The ISAT U measurement-apparatus catalogue leads were not pursued through researcher travel because the institution is in Iloilo and the group is in Manila; issue [#17](https://github.com/Afthen/PS1-Research/issues/17) is closed with no action. They remain catalogue-only and excluded from technical claims.


A newly identified 2024 Universitas Pancasakti Tegal Mechanical Engineering thesis describes an LPG-fired boiler/steam-generator design, but its abstract has unresolved 100 psi versus 17 psi pressure descriptions and does not establish code compliance; it is retained as internal Indonesian boiler-design context, not WCO prior art. Additional Indonesian mini steam-power prototypes (2017–2025) demonstrate that boiler–turbine–generator systems are established. The closest adjacent waste-burner system is the 2022 PNJ/Badak LNG cluster (Alit et al. proceedings and related thesis records): a paper-waste incinerator/steam generator/turbocharger-turbine system uses biodiesel at 1 L/h, paper waste at 15 kg/h, and reports 10 barg/0.886 g/s with 421 W calculated as steam mass flow × enthalpy drop—not measured shaft power. A related thesis abstract reports 37 W “actual power”, but its methods/results chapters are restricted. The cluster appears to include biodiesel produced from used cooking oil, not raw WCO direct firing. Do not claim first waste-burner steam-turbine generation or first WCO-derived-biodiesel steam-power system; the contribution must be narrower than simply building a mini PLTU. The proposed research gap remains provisional. Important prior art includes WCO preheat-temperature/pressure effects on atomization, pressurized WCO stoves, a used-vegetable-oil-fired 100 L boiler reporting steam output, a 2 bar boiler design listing WCO as an alternative fuel, a 2015 Polsri mini-steam-plant design thesis whose abstract reports a kerosene/WCO blend calculation (7.692 W; full method and measurement basis unavailable), plus multiple pre-cutoff patent disclosures. Bassett's US8344528B2 / WO2011003032A2 (priority 2009) defines food-industry vegetable oils within its waste-oil scope and discloses waste-oil atomization/preheating, Rankine/external-combustion mechanical-power conversion, condensate recirculation, and generator coupling. Thillen's WO2012178081A1 (priority 2011; US family US20130001957A1/US9488367B2) expressly lists WCO and describes a 120–160 °C fuel preheater, atomizer/compressor, coil steam generator, piston engine, crankshaft, condenser/recirculation, and shaft-coupled generator. Other disclosures include US6694928B2 (filtered WCO in an oxygen-enriched diesel engine with exhaust-to-boiler/steam-turbine recovery), JP2006097671A (thermally reformed WCO/waste-lubricant fuel for steam boilers/turbines), and JP2007291248A (separated/reformed WCO and waste-lubricant blend proposed for external steam-boiler systems). Together, these patents make the integrated waste/food-oil-fired steam-to-mechanical-power architecture non-novel; neither supplies WCO-specific controlled trials or a directly measured shaft-power curve. The only defensible candidate gap is a narrow empirical controlled-inlet-temperature/direct-shaft-measurement study with explicit auxiliary-energy accounting. A third-party March 2026 TUP–Visayas thesis copy also describes a rice-husk-fired Tesla steam turbine, but it has no authenticated institutional record and reports RPM rather than measured shaft torque/power; it is retained only as an internal Philippine prior-art risk, not an RRL source. Third-party 2024/2025 MMSU thesis copies also describe a local Prony-brake/load-cell dynamometer, but the final record is unauthenticated and contains torque-arm/calibration inconsistencies; it is likewise internal-only. Cho et al. (2018) adds an international WCO/diesel dynamometer-method comparator, but its reported torque and brake-power values do not reconcile; only its measurement approach is retained internally (M-78). Shukla et al. (2022) also reports engine brake-output curves for exhaust-preheated WCO/diesel blends, but does not vary preheat temperature or specify the injector-inlet/torque measurement chain; retain internally only (M-82). Saputro et al. (2026) directly varies preheat temperature and WCO/diesel blend composition against diesel-engine torque/power/BSFC, but the full tables remain inaccessible and its printed optimum/output values are implausible; it defeats generic preheat-to-engine-output novelty, not the raw-WCO steam-expander gap. The candidate distinction is a controlled measured burner-inlet WCO-temperature experiment with direct shaft-load measurement and a fuel-plus-auxiliary-energy boundary—not the generic construction of a WCO mini steam plant; see quality/gap-validation-audit.md and engineering/shaft-power-measurement-plan.md. **Data analysis:** brake power and fuel-to-shaft efficiency are computed from measured quantities; individual-run results, repeatability, and propagated measurement uncertainty are primary. Inferential statistics is optional only when justified by the final research question and independent-run design; no default ANOVA or generic power-analysis sample size. **Manuscript status:** the current Typst proposal still contains the previous steam-as-final-output contract; it is not ready for submission until Phase 04 gap/source verification and the Phase 05/06 gates pass and the shaft-output contract is fully incorporated. The lean-source audit is complete: 8 local and 7 international pursued studies form the core RRL; incomplete prior-art records are acknowledged briefly only when needed for transparency, and unverified leads remain internal. No citation padding. Full claim-to-source verification, adversarial review, and visual/typography validation remain open.

The current research direction uses one traceable, characterized WCO feedstock and studies burner-inlet fuel preheating temperature as the sole experimental factor. The entire batch is pre-conditioned using the same settling, decanting, coarse/fine filtration, and verified dehydration protocol; full oil distillation is not a default step. Steam is the working fluid; mechanical shaft power under a brake/dynamometer load is the useful output. See `PROJECT_CONTEXT.md` and `engineering/shaft-power-measurement-plan.md` for the research contract and candidate measurement plan.

## Repository map

```text
.
├── README.md
├── PROJECT_CONTEXT.md
├── .github/
│   ├── ISSUE_TEMPLATE/agent-inbox.md
│   └── workflows/typst.yml
├── manuscript/
│   └── revised_proposal.typ
├── engineering/
│   └── shaft-power-measurement-plan.md
├── scripts/
│   ├── check-typst.sh
│   ├── optimize-rrl-columns.py
│   └── requirements-layout.txt
├── research/
│   ├── source-material/
│   │   ├── original-draft.pdf
│   │   └── original-draft-transcription.md
│   └── history/
│       └── model-turn-01.md … model-turn-08.md
└── quality/
    ├── README.md
    ├── facility-inquiry-drafts.md
    ├── master-execution-plan.md
    ├── progress-log.md
    ├── issue-inbox-protocol.md
    ├── researcher-verification-notes.md
    ├── research-cost-estimate.md
    ├── methodology-recommendations.md
    ├── shaft-power-measurement-plan.md → ../engineering/
    ├── citation-audit.md
    ├── claim-evidence-matrix.md
    ├── gap-validation-audit.md
    ├── source-search-log.md
    ├── rrl-balance-audit.md
    ├── unverified-literature-leads.md
    ├── manuscript-audit.md
    └── authorship-audit.md
```

## Message the active agent through GitHub Issues

Use the [Agent inbox message issue template](.github/ISSUE_TEMPLATE/agent-inbox.md). Start the title with the exact prefix **`[AGENT INBOX]`**, followed by a short instruction or decision. Example: **`[AGENT INBOX] Make Philippine RRL sources outnumber international sources`**. Put one coherent request per issue; include links, constraints, and acceptance criteria where useful.

The active agent's polling/response procedure and its limits are documented in [`quality/issue-inbox-protocol.md`](quality/issue-inbox-protocol.md). While a session is actively running, the agent checks the inbox before work and after every completed micro-step. New issues are read and acknowledged, then classified and placed in the appropriate phase of the master execution plan; they do not automatically interrupt active work unless explicitly blocking or reprioritized by the researcher. Results and follow-up questions are recorded in the issue. **An issue does not wake a dormant ChatGPT session or provide guaranteed background monitoring**; it is a durable queue for an active or subsequent session to poll.

## Build

The repository pins Typst **0.15.1** in GitHub Actions.

With Typst 0.15.1 installed locally:

```bash
bash scripts/check-typst.sh
```

The script compiles every `.typ` source to a temporary output directory. CI uploads the compiled PDF as the `typst-pdfs` workflow artifact and publishes the latest `revised_proposal.pdf` to the orphan `typst-preview` branch. Generated PDFs are not committed to the source branch; source files remain authoritative.

## Working rules

1. Read `PROJECT_CONTEXT.md` before changing the research direction or manuscript.
2. Preserve original evidence and historical discussion; archive rather than silently delete provenance.
3. Keep unresolved decisions explicitly unresolved.
4. Verify every cited source and compare the cited claim with the source itself.
5. Do not describe design intent as fabricated, tested, certified, or demonstrated.
6. Do not claim emissions performance or pressure-equipment compliance without the required measurements and approvals.
7. Update the audit records when findings are corrected or new evidence is obtained.

## Important limitations

The proposal is not yet approved by the adviser, the test facility and WCO supplier are not confirmed, treatment temperatures remain to be established experimentally, and pressure-equipment requirements require qualified engineering determination. The manuscript's exact Arial Narrow formatting is also pending a properly licensed, embeddable font solution.
