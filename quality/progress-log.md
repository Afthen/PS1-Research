# Research progress log

This file is the durable, chronological record of meaningful repository work. Keep entries concise but reproducible. Each entry should state what changed, where it changed, the verification performed, and what remains open. Do not use this file as a substitute for source evidence or the detailed audit registers.

## 2026-12-02 — Repository baseline and manuscript hardening

- Consolidated the initial project baseline into `main` through merged PR #1.
- Continued substantive research and manuscript work on `research-hardening`; do not merge this branch until its acceptance gates are met.
- Expanded the literature register to 39 entries and extended the claim-evidence matrix. Identified likely overlap between Yulianto (2022) and Wibowo et al. (2023); treat them as one project lineage pending full-text comparison.
- Hardened candidate methodology requirements: a priori sample-size/power analysis, independent trial definition, water/steam mass-balance closure, measured auxiliary electrical loads, fuel mass-flow control, and HHV/LHV separation. These remain proposals pending laboratory/adviser/PME confirmation.
- Added a text-only authorship/prose audit. No AI-detector score is claimed; authorship must be established through the actual research and drafting trail.
- Added an automated GitHub PDF preview publisher to `.github/workflows/typst.yml`. On successful pushes to `research-hardening`, the workflow compiles all Typst sources, uploads workflow artifacts, and force-updates the generated `typst-preview` orphan branch with the latest proposal PDF.
- Verified successful preview publication: [GitHub Actions run 46784227041](https://github.com/Afthen/PS1-Research/actions/runs/46784227041). Preview: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf
- Fixed the preview README metadata after detecting shell command substitution caused by Markdown backticks in the unquoted heredoc. The current preview branch correctly records source commit `de3d069bc52f2636eb9b40e9d4848ff320bc9772`.
- Added M-39: Typst `text.spacing: 200%` doubles the default word-space width; it does not set the word gap equal to the capital-I height. Resolve after the licensed font and actual body size are available.

## 2026-12-02 — M-99 efficiency-boundary recommendation

- Reviewed the startup/pilot-fuel accounting gap against the one-factor steady-state experiment and the requirement to include auxiliary electrical energy.
- Recommended **steady-state net WCO-to-shaft system efficiency** as the primary metric, with a predeclared WCO-only steady-state integration window. Brake power, WCO chemical input, and auxiliary electrical input must use the same synchronized interval.
- Startup/pilot fuel and its chemical energy are to be recorded per independent run and excluded from the primary steady-state denominator only if fully shut off before the window; any pilot fuel continuing during the window must be included. A start-to-stop cycle efficiency is optional only with complete-cycle input accounting.
- Updated `engineering/shaft-power-measurement-plan.md`, `quality/methodology-recommendations.md`, `quality/manuscript-audit.md`, `quality/master-execution-plan.md`, and `PROJECT_CONTEXT.md`. This is an agent recommendation pending researcher/adviser confirmation, not a frozen decision.
- No manuscript source was edited, no build was run, and no visual/layout inspection was performed.

## 2026-12-02 — M-98 basis-explicit HHV-to-LHV method

- Retrieved the official UK Government CHP Quality Assurance Programme *Guidance Note 29 v3 — Alternative Fuels: Energy Inputs* (2026), GN29.12. It provides a dry-basis to as-received NCV/LHV conversion using measured hydrogen, moisture, and the 25 °C latent heat of vaporization.
- Recorded the candidate equations and strict basis requirements in `engineering/shaft-power-measurement-plan.md` and `quality/methodology-recommendations.md`; added the source to `quality/citation-audit.md`, `quality/claim-evidence-matrix.md`, and `quality/source-search-log.md`; updated M-98 and the master plan/project context.
- The guidance is not a WCO-specific test standard. The testing laboratory must confirm raw-WCO sampling, calorimetry, elemental-hydrogen, and moisture-method suitability and state the exact basis. If the lab reports dry-ash-free heating value, measured ash is required for conversion to dry basis; the current fee bundle does not include ash analysis. GN29.13's CHPQA accounting uses as-fired GCV, whereas this study's proposed efficiency uses as-fired NCV/LHV and must state that convention without claiming CHPQA compliance. No literature hydrogen assumption or double moisture correction is permitted.
- No manuscript or bibliography edit was made, no build was run, and no visual/layout inspection was performed.

1. **Phase 04.6 — claim-to-source verification:** Complete the claim-by-claim audit for all 51 current manuscript bibliography entries and the short prior-art transparency note. Verify each substantive statement against the relevant source passage/table/figure; distinguish full text, abstract-only, catalogue-only, restricted, and patent disclosure. Do not treat metadata existence as claim support.
2. **Closest-source retrieval:** M-83 (Hussain & Singh, 2022) public-only retrieval is exhausted; reopen only if a new authenticated lawful full-text copy appears. The 3 December UNTAG Cirebon refresh recovered no complete thesis: Marwanto/Wibowo/Wiguna/Subagja remain abstract-only; Komaruddin exposes only abstract, Chapter I, and bibliography while the full report is restricted. Continue public-only retrieval of any newly indexed Polsri/PNJ records only when a specific technical detail could change the gap or apparatus decision. No researcher travel or institutional contact is assumed. Do not infer apparatus or power-measurement details from abstracts.
3. **Phase 04.8 — final gap decision:** Reassess the narrow candidate against raw-WCO direct firing, controlled measured burner-inlet temperature, a steam expander, direct torque × speed/brake measurement, controlled WCO mass flow, and auxiliary-inclusive fuel-to-shaft efficiency. Broad system-architecture novelty is already defeated by pre-cutoff patent disclosures; no “first system” claim is permitted.
4. **Phase 03 external facility/budget gate — issue #15:** EARIST has no apparatus usable for this study. Obtain an external host/partner capability, access, scope, safety, timeline, and cost response; determine separately whether ITDI CED can support the integrated experiment and whether OneLab can route WCO characterization. No inquiry has been sent yet. Apply the ≤₱20,000 base-case / ≤₱40,000 risk-adjusted rule and do not assume in-kind equipment.
5. **Phase 03 engineering validation:** Verify the pump/mass-flow-control chain, expander operating map, brake/torque/speed instrumentation, steam mass/state measurement, auxiliary-power boundary, uncertainty budget, and the PME/DOLE pressure-equipment route. Candidate methods are not approved apparatus specifications.
6. **Phase 05/06 manuscript revision and adversarial review:** Only after the Phase 04 gap/source and Phase 03 facility/feasibility gates, reconcile the manuscript from steam-as-final-output to measured shaft output as one coherent change. Then resolve S1 findings, rebuild, and inspect the complete PDF. The manuscript is not submission-ready.
7. **Typography and visual validation:** Obtain licensed Arial Narrow regular/bold/italic or an approved alternative, implement the agreed typography, inspect the complete current PDF and all RRL table pagination, and verify the generated preview after each source change.
8. **Repository dashboard readability — issue #20:** Replace the README's long narrative blocks with a compact dashboard while preserving the detailed evidence in linked registers. Queued after the active Phase 04 source-verification microtask; see quality/master-execution-plan.md 00.9.

## 2026-12-02 — Fuel mass-flow control specification

- Strengthened the Phase 3 procedure in `manuscript/revised_proposal.typ`: candidate variable-speed positive-displacement pump with load-cell gravimetric feedback; validated averaging interval; independent timed gravimetric verification at each temperature and operating pressure; predeclared allowable deviation based on repeatability, uncertainty, and practically meaningful effect; pump/line/seal/relief compatibility check.
- Clarified the controlled-variable table to require a predeclared tolerance, not merely a nominally constant volumetric pump setting.
- Updated M-01 to partially addressed but still S1/open: no pump/controller has yet been selected or validated. The method is a candidate, not a confirmed apparatus capability.
- Next verification: obtain actual pump curve/material/temperature/pressure ratings, load-cell capacity and resolution, controller response, and bench-test data before claiming fuel mass-flow control is achieved.

## 2026-12-02 — Remove contradictory fixed replicate target

- Found and corrected a stale Research Design paragraph that still prescribed at least three trials per temperature and preferred five, contradicting the later power-analysis requirement.
- The definitive replicate count is now exclusively determined by an a priori power analysis using pilot variance, a pre-specified practically meaningful effect, three treatment groups, and adjustment for two primary outcomes.
- Independent trial definition now explicitly requires a separate startup–steady-state–shutdown cycle after documented return to starting conditions. Repeated readings within a run are not independent replicates.
- Updated M-04. It remains S1/open until pilot variance, practical effect size, final power calculation, and adviser/statistician approval are available.

## 2026-12-02 — Power-analysis consistency correction

- A cross-section consistency check found a stale Chapter III Research Design statement prescribing at least three definitive trials per temperature and preferring five. This contradicted the updated power-analysis method elsewhere in the chapter.
- Removed the fixed replicate target. Definitive sample size now depends on an a priori power analysis using pilot variance, a practically meaningful effect, three treatment groups, and adjustment for two primary outcomes.
- Defined a definitive independent trial as a separate startup–steady-state–shutdown cycle after return to documented starting conditions.
- Typst CI passed after this manuscript correction: [run 46784731983](https://github.com/Afthen/PS1-Research/actions/runs/46784731983).
- The automatic PDF preview refreshed and now points to source commit `fdf85658cbd0000a759c4d3957fe2ccb172fa993`: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf

## 2026-12-02 — Literature synthesis prose revision

- Rewrote the two consecutive synthesis paragraphs in Chapter II to remove repeated source-by-source descriptions and distinguish the nearest comparators by experimental factor, useful output, and energy boundary.
- Preserved the key evidence: Sudarno et al. (2025) is the closest WCO/preheating/steam-generation comparator but uses a water-boiling-test vessel and fuel-type comparison; multiple steam-assisted systems use steam for combustion/incineration; Asmoro et al. (2025) reports auxiliary electricity separately from thermal efficiency.
- The resulting gap is stated as a bounded, provisional question, not a first-ever claim. Full ISAT U/USM thesis comparison and final apparatus approval remain prerequisites.
- Typst CI passed for manuscript commit `06b538a10328e46d1777e0fa2ecef88d477f9c9f`: [run 46784859254](https://github.com/Afthen/PS1-Research/actions/runs/46784859254). The refreshed preview branch README points to that commit: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.

## 2026-12-02 — Full-text recheck of the closest WCO/steam comparator

- Reopened the publisher PDF for Sudarno et al. (2025) and checked the experimental method and results directly (pp. 180–183).
- Confirmed the WCO condition reports 1.697 g/s steam production, 0.213 g/s fuel consumption, and 54.51% WBT thermal efficiency. The study used household-derived WCO, a ring-plus-spiral preheater, and an open-vessel water-boiling test; its factor was fuel type, not measured burner-inlet WCO temperature.
- Clarified the key limitation: this is water heating/evaporation in a WBT vessel, not pressurized steam delivery from a boiler. Its efficiency equation uses fuel energy and does not show external blower electricity in the denominator.
- Recorded an author-name metadata conflict: PDF byline “Rahmatulloh” versus publisher HTML “Ramatulloh.” The manuscript currently follows publisher metadata pending author/ORCID confirmation.
- Updated the citation audit and claim-evidence matrix, and added finding M-40 to the manuscript audit. No manuscript wording was changed because the existing synthesis already acknowledges WCO steam production and the WBT limitation.
- Sources inspected: https://ojs.ummetro.ac.id/index.php/turbo/article/download/4106/pdf/10467 and https://ojs.ummetro.ac.id/index.php/turbo/article/view/4106/.
- Remaining: resolve the byline spelling from an author-controlled record; continue claim-by-claim checks and retrieval of restricted/local theses.

## 2026-12-02 — Regulatory applicability review for the pressurized-steam concept

- Rechecked the official Supreme Court E-Library text of DOLE Rule 1160 and Department Order No. 74-05.
- Rule 1161(1) defines a steam boiler as a closed vessel intended to generate steam/vapor above atmospheric pressure using fire, combustion products, electricity, or another heat source. Rule 1162(1) states that no boiler may be installed or operated without a permit; Rule 1162(3) provides for locally fabricated boiler applications with design drawings, calculations, and specifications; Rule 1162.01 adopts the latest revision of listed standards including ASME BPVC.
- The proposed combustion-heated closed vessel for pressurized steam appears to fall within the definition on its face. The 2005 Department Order amends the inspection/testing provision, so the 2001 text must be read with that amendment.
- Added M-41 (S1) and a mandatory regulatory hold point to the methodology recommendations. This is a documentary interpretation, not a binding DOLE determination or PME approval.
- No fabrication, pressure test, or firing trial should proceed until the DOLE Regional Office and a licensed PME establish the classification, permit, code, inspection, and testing route. Do not assume a small-scale or academic exemption.
- Official texts: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/39869 and https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/11/52457.

## 2026-12-02 — Reference-list ordering correction

- Audited the manuscript reference section against its 39-entry citation register. The entries were not in alphabetical order despite the manuscript using APA-style author-date citations.
- Reordered all 39 bibliography entries alphabetically by first author/organization, with same-author entries ordered by year. Preserved all entry text and verified the count remained 39.
- Pushed the manuscript change as commit 63a7ba4f2e7e12e25785f701a3bdff4cb1e9c103. Typst CI run 46787109586 was in progress at the time of this log update; build and preview verification remain pending.
- This is a formatting consistency correction, not confirmation that every citation has been checked against its source. The author-name discrepancy for Sudarno et al. (2025) remains open as M-40.

## 2026-12-02 — Alphabetized bibliography build and preview verified

- Typst CI run 46787109586 completed successfully for manuscript commit 63a7ba4f2e7e12e25785f701a3bdff4cb1e9c103.
- Verified the generated preview branch README now points to that exact source commit. Preview: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- Build success confirms compilation only; the PDF still requires full visual inspection, and the Arial Narrow 12 pt/capital-I-height typography blocker remains open.

## 2026-12-02 — Resolved Sudarno et al. (2025) author spelling and traced thesis lineage

- Located the official University of Muhammadiyah Ponorogo repository record for the 2024 undergraduate thesis by Arya Eka Rahmatulloh: https://eprints.umpo.ac.id/14757/.
- The official repository record/front matter identifies the author as Arya Eka Rahmatulloh. This resolves the byline conflict in favor of the article PDF and thesis identity; the publisher HTML/Crossref metadata spelling “Ramatulloh” is a metadata error.
- The thesis abstract and 2025 journal article describe the same spiral-preheated stove and three-fuel comparison with matching WCO efficiency result (54.51%). Treat them as one study lineage, not two independent experiments. Thesis Chapters II–V remain restricted; only metadata, abstract, front matter, and Chapter I are accessible.
- Corrected the manuscript reference to “Rahmatulloh, A. E.” and updated the citation audit, manuscript audit, and literature leads.
- Remaining: obtain restricted chapters if detailed methodology comparison is required; continue claim-to-source verification.

## 2026-12-02 — Full-text adversarial review of Fernanda et al. (2026) design lineage

- Retrieved the full 13-page 2025 UMSIDA preprint linked to Fernanda et al. (2026): https://archive.umsida.ac.id/index.php/archive/preprint/view/8151.
- Confirmed it is a design/calculation/CFD study that recommends future physical testing, not a physical performance test. It describes a 2-bar planned steam boiler used to inject steam into a waste-oil combustion system; it does not establish restaurant-derived WCO or steam as final useful output.
- Identified a material fuel-energy inconsistency: 38.382 kW divided by 50,445 kJ/kg and 60% efficiency gives approximately 4.56 kg/h, not the reported 1.2 kg/h. The text also states a separate assumed heating value of 38 MJ/kg, which would imply approximately 6.06 kg/h.
- Identified a steam-rate state mismatch: the reported 0.0170 kg/s is calculated using 2257 kJ/kg latent heat at 100 °C/1 atm despite the planned 2-bar operating pressure; gauge/absolute basis is not clear.
- Identified a pressure-boundary calculation limitation: a cylindrical thin-wall formula using a 20 cm radius is applied to a 40 × 40 × 40 cm cubic vessel. This does not establish the strength of the flat panels. The 0.0170 kg/s and 531 m/s nozzle values are CFD outputs, not validated measurements.
- Expanded M-19 to S1 and added M-43. Updated the citation audit and claim-evidence matrix. The article and preprint are treated as one research lineage; do not count them as independent studies or use their numerical values/design claims as benchmarks.
- This is an adversarial reading of the source, not an assessment of its authors or an alternative certified design. The proposed project must independently satisfy the applicable code and PME/DOLE review.

## 2026-12-02 — Corrected bibliography rebuild verified

- Typst CI run 46787271841 completed successfully for manuscript commit f03102aed7e8f9c5e2126c5b23a49f724f121580 after correcting the Sudarno coauthor spelling.
- Verified the generated preview branch README points to that exact commit: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- This confirms compilation and preview publication, not full visual review or typography compliance. Arial Narrow 12 pt and capital-I-height word spacing remain unresolved.

## 2026-12-02 — Confirmed Yulianto (2022)/Wibowo et al. (2023) lineage and checked source data

- Inspected the official UPS thesis record and full publisher PDF for Wibowo et al. (2023).
- Confirmed the 2023 paper lists Aries Yulianto as a coauthor and shares the thesis's 1/2/3 mm nozzle configurations and matching pressure/time results. Treat the thesis and article as one project lineage, not independent studies.
- Found an internal data discrepancy: the article abstract and thesis abstract state T1=103.5 °C for the 1 mm nozzle, but the article's three table readings (109.7, 109.0, 109.8 °C) average to 109.5 °C, matching the table's mean. Recorded as M-44 (S2).
- The article method uses one litre of water and one litre of used lubricating oil, with a small amount of gasoline added for ignition; temperatures were measured with an infrared thermometer and pressure with a gauge. It reports no fuel mass-flow rate or complete system-efficiency balance. Steam is used to intensify the flame.
- Updated citation audit, claim-evidence matrix, M-38/M-44, and manuscript synthesis to avoid double-counting the thesis/article lineage.
- Sources: https://repository.upstegal.ac.id/5890/ and https://engineering.upstegal.ac.id/index.php/Jureng/article/view/39.

## 2026-12-02 — Asmoro et al. (2025) full-text data consistency check

- Rechecked the publisher PDF for the Prototype-2 WCO gasification stove. Confirmed it reports 54.4% WBT thermal efficiency and 430.1 W electrical consumption; the electrical input is separate from, and not included in, the WBT efficiency denominator.
- Found a material internal fuel-data inconsistency: Table 1 reports 1.0 L initial and 0.7 L final fuel volume over 1.95–2.32 min. Taken literally, that implies 7.76–9.23 L/h, not the reported 0.40–0.47 L/h FCR. The described solenoid schedule (6.5 mL each minute) implies about 0.39 L/h and is much closer to the reported FCR.
- Added M-45 (S2), updated the claim-evidence matrix and citation audit, and qualified the corresponding manuscript synthesis. Do not use the paper's table fuel-volume change or FCR as a benchmark until resolved; retain the electrical-consumption finding as a useful energy-boundary precedent.
- Source: https://rem.umsida.ac.id/index.php/rem/article/view/1779 and full PDF https://rem.umsida.ac.id/index.php/rem/article/download/1779/2057/11192.

## 2026-12-02 — Full-text adversarial review of Irawan et al. (2026)

- Inspected the full publisher PDF (Jurnal Polimesin 24(2), pp. 346–353): https://e-journal.pnl.ac.id/polimesin/article/download/8631/5953.
- Confirmed it uses used motor oil and WCO in a steam-pressurized incinerator burner; steam is used as a combustion aid, and the independent factor is two-stage air velocity, not WCO preheating temperature or steam output.
- Found three material internal inconsistencies: methods specify a 300 mL fuel charge per test but Table 6 reports 0.9–2.0 L consumption; abstract assigns 70% thermal efficiency to WCO while detailed results/conclusion assign 70% to used oil and 42% to WCO; the printed efficiency equation contains an undefined time factor in its denominator and does not establish a dimensionless energy ratio.
- Added M-46 (S1), updated the citation audit and claim-evidence matrix, and qualified the manuscript synthesis. Do not use the paper's numerical efficiency or fuel-consumption values as benchmarks.

## 2026-12-02 — Full-text audit of Irawan et al. (2025)

- Inspected the full publisher PDF for the natural-convection steam-assisted incinerator study (Jurnal Polimesin 23(3), pp. 258–261): https://e-jurnal.pnl.ac.id/polimesin/article/download/P6932-25/4978.
- Confirmed the apparatus uses used motor oil and WCO, with generated steam assisting incinerator combustion rather than being delivered as useful steam. The independent factors are natural-convection air-hole configurations and fuel type.
- Found a 100-fold flow inconsistency: abstract reports 0.75 kg/h water-vapor flow; methods state 75 kg/h.
- Found a dimensional issue in the printed efficiency equation: fuel volume (m³) × HHV (J/kg) × time is used as denominator without density or a clear volumetric-flow definition, despite nomenclature defining volume rather than flow rate. The reported 87% and 35% efficiencies cannot be accepted as validated system-efficiency figures.
- Added M-47 (S1), updated citation audit, claim-evidence matrix, and manuscript synthesis. Do not use the paper's steam flow or efficiency values quantitatively until corrected.

## 2026-12-02 — GitHub Issues inbox interface established

- Added `.github/ISSUE_TEMPLATE/agent-inbox.md` with the required title prefix `[AGENT INBOX]` and structured fields for message, context, scope, priority, acceptance criteria, and agent response.
- Added `quality/issue-inbox-protocol.md`: while an agent session is active, poll before work and after each completed micro-step; interrupt at the next safe boundary to process new messages; acknowledge, record commit/build evidence, and close only when complete.
- Updated README and PROJECT_CONTEXT with the exact title convention and links to the template/protocol.
- Explicit limitation recorded: GitHub Issues are a durable queue, not a wake-up channel. An issue cannot independently wake a dormant ChatGPT session or guarantee continuous background execution; a live session or later session must poll it.

## 2026-12-02 — RRL recency and Philippine-majority requirements implemented

- Applied the researcher's requirements: both local and international literature; local count strictly greater; no RRL sources older than ten years.
- Defined the cutoff from the proposal date (2 December 2026): exact cutoff 2 December 2016; year-only sources must be 2017 or later. Foundational theory, standards, laws, and metrology references may remain outside the RRL and are not counted.
- Rebuilt Chapter II into Philippine/local and international sections. The current RRL register counts 11 Philippine/local works and 9 international works, after counting the Sudarno thesis/article and Fernanda preprint/article as one lineage each.
- Added six Philippine studies: Balaria et al. (2021), Bitang et al. (2021), Magnaye et al. (2023), Magnaye et al. (2024), Beron et al. (2024), and Pepito et al. (2026). Their relevance is bounded: several concern biodiesel conversion rather than raw-oil combustion; the Gaitan et al. (2024) thesis remains catalogue-only.
- Removed Pugazhvadivu and Jeyachandran (2005) from the RRL and bibliography. Older theoretical references remain only where used for theory, not as RRL studies.
- Added M-48 (S1) to keep the balance and date cutoff as explicit acceptance conditions. The Magnaye 2024 full text and Gaitan thesis still require retrieval; broader Philippine repository searching remains open.
- Manuscript change commit: 7b17066de4d7ddab4734ba5791afb82fcacc8140.

## 2026-12-02 — RRL compliance and bibliography reconciliation

- Rechecked the revised Chapter II by source/work rather than unique surname: 11 Philippine/local works (including two distinct Magnaye et al. papers) and 9 international works (including two distinct Irawan et al. studies). The local majority is two works, not one, and remains after deduplicating the Sudarno thesis/article and Fernanda preprint/article lineages.
- Confirmed no RRL source dated 2016 or earlier remains in Chapter II. The Pugazhvadivu and Jeyachandran (2005) study was also removed from the Chapter I background and bibliography. Older sources retained in the bibliography are legal, standards, metrology, or foundational theory authorities outside the RRL.
- Removed obsolete citation-audit wording that claimed 39 bibliography entries; the revised bibliography now contains 44 entries. Re-alphabetized all 44 entries.
- Updated the source matrix to reflect full-text findings for Irawan et al. (2025) and (2026), replacing outdated statements that their full texts were unavailable or their numerical results could be used as comparators.

## 2026-12-02 — RRL manuscript build and PDF preview verified

- Typst CI run 46789321179 completed successfully for manuscript commit 7c1b75c260f54899c831550279bb067e714ebaf7.
- Verified the `typst-preview` branch README points to that exact source commit and the generated PDF preview is published: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- The build validates compilation only; the PDF still needs visual inspection, and the existing Arial Narrow 12 pt/capital-I-height word-spacing issue remains open.

## 2026-12-02 — Finalized current RRL count and pruned uncited bibliography entries

- Added Asmoro et al. (2025) to the international RRL because its separately measured 430.1 W electrical load is directly relevant to the proposed full-system energy boundary. Its fuel-volume/FCR inconsistency remains qualified under M-45.
- The Chapter II balance is now 11 Philippine/local works to 10 international works. Local literature remains the majority after deduplicating research lineages.
- Removed 12 bibliography entries that were no longer cited after Chapter II was narrowed, including old or less relevant burner/steam studies not discussed in the final review. Their earlier source-verification notes remain in the audit trail; excluded sources are not counted as RRL or included in the submission reference list.
- The manuscript bibliography now contains 32 entries, alphabetized. Current manuscript commit: 51fe12dbe618d29bc9f3981fadb08acb3d49bf79.

## 2026-12-02 — Removed final uncited bibliography entry

- Rechecked the manuscript reference list against in-text citations after the RRL restructuring. Removed the remaining uncited Nur Ichsan (2023) reference from the submission bibliography; its source evaluation remains in the claim-evidence audit as a screened comparator, but it is not discussed/cited in the revised manuscript.
- The current bibliography now contains 31 entries. The source audit retains records of excluded candidates separately from the manuscript's cited reference list.

## 2026-12-02 — Latest bibliography/Chapter II build verified

- Typst CI run 46789749551 succeeded for manuscript commit 727bdfb772c221d74bc2ec6dcd763618a6f6d394 after removing the last uncited reference.
- Verified `typst-preview` points to the exact same source commit and has been regenerated: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- The current Chapter II balance is 11 Philippine/local works to 10 international works; the 10-year cutoff is applied. The current bibliography has 31 cited entries.
- CI success does not replace visual inspection of the full PDF. Typography compliance remains unresolved pending a licensed font solution and exact word-spacing implementation.

## 2026-12-02 — Expanded Philippine RRL with two additional studies and a funded burner project

- Added Catao et al. (2023), a University of Mindanao Chemical Engineering thesis on WCO biodiesel synthesis with durian-peel biochar catalyst. Repository abstract verified; full text is restricted.
- Added Durante et al. (2023), a Quezon National Agricultural School report comparing WCO and LPG in a modified household stove. Only a one-page abstract is public; no numerical efficiency or method detail is available, so it is explicitly low-evidence grey literature.
- Added the DOST-PCIEERD-funded Xavier University–Ateneo de Cagayan project to design/fabricate/test a waste-oil-fired porous-media burner for Crystal Lake Food Industries. The official 2024 project list gives the 2023–2025 duration and project objective, but not final results. Treat it as a local R&D precedent, not a completed experimental result.
- Revised Chapter II local count to 14 Philippine/local works and project records versus 10 international works. The local majority is now four, without counting any inaccessible report as a technical result.
- Added M-49 (S2), citation-audit entries, and claim-evidence limits. Manuscript commit: 3cd26a25b27ad6260e9f9c52d69de9f43997ca27.

## 2026-12-02 — Local-majority RRL evidence count reconciled

- Counted the Chapter II sources by individual record: 13 Philippine/local studies or reports plus one DOST-PCIEERD funded project listing, versus 10 international studies. The chapter's local side therefore has 14 literature records, but the DOST listing is not a completed experimental paper and is labelled as a project record rather than evidence of measured performance.
- Confirmed all 14 local entries and all 10 international entries appear in Chapter II; no RRL source is dated 2016 or earlier.
- The current bibliography contains 34 entries after adding Catao, Durante, and DOST-PCIEERD sources. All three have explicit evidence limitations in the text/audits.

## 2026-12-02 — Expanded Philippine RRL build and preview verified

- Typst CI run 46790304377 succeeded for manuscript commit 36c39806352e1b647611f322e5df1d4f4e15c84c after adding the Catao/Durante studies and DOST-PCIEERD funded burner-project record.
- Verified `typst-preview` points to that exact source commit and the generated PDF has been republished: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- The current Chapter II balance is 14 Philippine/local literature records (13 studies/reports plus one funded R&D project listing) versus 10 international studies. The 10-year cutoff remains satisfied.
- The manuscript compiles; visual review and typography compliance remain open.

## 2026-12-02 — Added MSEUF WCO conversion-machine project to local RRL

- Located a completed 2024 MSEUF institutional engineering project, *Modification Design of Used Cooking Oil Biodiesel Conversion Machine*, by Mark Edgar Javier, Jay Prince Quito, and Deo Angelo Tan.
- The public institutional abstract describes used coconut cooking oil converted to biodiesel, a prototype stated to have 30 L capacity, and an engine combustibility test. The full report is available only by request; no detailed performance or emissions claim is adopted.
- Added the source to Chapter II and the bibliography as local WCO-processing equipment context. The revised balance is 15 Philippine/local literature records (14 studies/reports plus one funded project listing) versus 10 international studies. Manuscript commit: 3a4efe04f2e8f4862e116d0e3eb8ff79546a9306.

## 2026-12-02 — MSEUF local RRL build and preview verified

- Typst CI run 46790595249 succeeded for manuscript commit 3a4efe04f2e8f4862e116d0e3eb8ff79546a9306 after adding the MSEUF WCO biodiesel conversion-machine project.
- Verified the `typst-preview` branch README points to the exact source commit and the latest PDF has been published: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- Chapter II currently contains 15 Philippine/local literature records (14 studies/reports plus one DOST-PCIEERD project listing) and 10 international studies. The local majority is five records.
- The MSEUF report is abstract-only and its full text remains request-restricted; no detailed design or emissions claims are made from it.

## 2026-12-02 — Current bibliography and RRL baseline

- Current manuscript bibliography: 35 cited entries, alphabetized.
- Current Chapter II: 15 Philippine/local literature records (14 studies/reports plus one funded project listing) and 10 international studies. No RRL source dated 2016 or earlier remains.
- This supersedes earlier interim progress-log counts of 31 or 34 references and 11/9, 11/10, or 14/10 local/international RRL records.

## 2026-12-02 — Added Nur Ichsan (2023) close WCO/steam-assisted burner comparator

- Retrieved the official UPS Tegal repository record and accessible Chapters I–III PDF for Deny Aditya Nur Ichsan's 2023 Mechanical Engineering thesis, *Analisis Alat Pembakar Sampah Berbahan Bakar Oli Bekas Minyak Jelantah dan Uap Air*.
- Confirmed the jet stove uses used lubricating oil, WCO, or a blend; water is boiled in a vessel and steam is routed into the flame to intensify combustion. The abstract reports WCO 1 L water evaporation time 8.75 min, fuel consumption 0.17 mL/s, stove power 248.23 W, and efficiency 0.36. It also reports used-oil efficiency 1.01 (>100%), which makes the efficiency calculation suspect.
- Chapters IV–V are restricted, so detailed results and equations cannot be independently checked. Added as a close international configuration precedent, not as a validated useful-steam system or quantitative benchmark.
- Chapter II international count increased to 11; local remains 15 (including one DOST project listing), so local literature still outweighs international literature by four records. Manuscript commit: d296ea1435f3421c3eda4be5e5254924d2ac1e81.

## 2026-12-02 — Close Indonesian WCO/steam-assisted thesis build verified

- Typst CI run 46791044242 succeeded for manuscript commit d296ea1435f3421c3eda4be5e5254924d2ac1e81 after adding Nur Ichsan (2023), a close WCO/steam-assisted jet-stove comparator.
- Verified `typst-preview` points to that exact commit and the latest PDF was regenerated: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- Chapter II now contains 15 Philippine/local literature records (14 studies/reports plus one DOST-funded project listing) and 11 international studies. Local literature remains ahead by four records. No RRL source dated 2016 or earlier remains.
- The 2023 thesis is included with caution: its steam is injected into the flame, not delivered as final useful output; its abstract reports used-oil efficiency of 1.01 (>100%), and the detailed results/calculations chapters are restricted. Do not use its efficiency figures as quantitative benchmarks.
- Current manuscript bibliography: 36 cited entries. CI success does not replace full PDF visual inspection.

## 2026-12-02 — Closed two thermodynamic measurement gaps in Chapter III

- M-52 (S1): Clarified that pressure and temperature at saturation cannot determine wet-steam quality. Added requirement for a suitable calorimeter or validated mass/energy method if wet steam is possible; prohibited assuming $x=1$. If unavailable, the energy-efficiency claim must be explicitly limited or the measurement method redesigned.
- M-53 (S1): Added elemental hydrogen content (CHNS/O analysis or validated equivalent) to the WCO characterization plan because the proposed LHV calculation from HHV requires hydrogen content and moisture. No assumed literature hydrogen value may substitute for feedstock measurement.
- Updated `quality/methodology-recommendations.md` and Chapter III. Both findings remain implementation gates pending facility/laboratory confirmation.

## 2026-12-02 — Steam-quality and LHV characterization build verified

- Typst CI run 46791444865 succeeded for manuscript commit 9029c9da732fce5ddcd0e8e381eb6f9cf59109b9.
- Verified `typst-preview` points to the same source commit and the PDF was regenerated: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf.
- Corrected two S1 measurement gaps in Chapter III: wet-steam quality cannot be inferred from saturated pressure/temperature alone, and LHV calculation from HHV requires measured hydrogen content and moisture. Added calorimeter/validated quality measurement and CHNS/O elemental analysis requirements.
- M-52 and M-53 remain implementation gates pending confirmation of laboratory/facility capabilities; compilation does not establish instrument availability or method validation.

## 2026-12-02 — Clarified flash point is not the safe maximum preheat limit

- Added M-54 (S2): flash point is a test-specific flammability indicator and cannot alone establish the safe maximum WCO preheat temperature.
- Updated the feedstock-property table and temperature-selection procedure to require qualified PME/process-safety review of vapor generation, hot surfaces, oxygen ingress, ignition sources, pressure, and material compatibility.
- Added the explicit prohibition against setting the maximum preheat temperature solely by choosing a value below the measured flash point.

## 2026-12-02 — WCO preheat safety clarification build verified

- Typst CI run 46791850552 succeeded for manuscript commit 0c60a6f111c1aa43d13db4d791bdea2b9fd2b921.
- Verified the `typst-preview` branch README points to that exact source commit and the PDF has been regenerated.
- Added M-54 (S2): flash point informs the hazard assessment but is not itself a safe maximum WCO preheat temperature. The operating envelope must be established through qualified PME/process-safety review.

## 2026-12-02 — Completed full-text verification of Magnaye et al. (2024)

- Retrieved and inspected the publisher PDF for Magnaye et al. (2024), pp. 45–55: https://ojs.batstate-u.edu.ph/index.php/IRJIEST/article/download/115/97/472.
- Confirmed selected palm, vegetable, and coconut WCOs were preheated at 55–60 °C and filtered before aeration-assisted transesterification. The experiment varied catalyst concentration and reaction time; the reported preheat is for biodiesel processing, not a raw-WCO burner.
- Updated Chapter II, citation audit, RRL balance audit, and M-55. This closes the Magnaye 2024 full-text retrieval item, but the Gaitan et al. (2024) thesis remains catalogue-only.

## 2026-12-02 — Magnaye 2024 full-text update build verified

- Typst CI run 46792176723 succeeded for manuscript commit 6aa3f2dbe3b18f13ef9a8f88b9030698f61bbd7e.
- Verified `typst-preview` points to that exact source commit and the PDF has been regenerated.
- The Magnaye et al. (2024) publisher PDF is now inspected; its 55–60 °C WCO preheat is for biodiesel-process pretreatment, not burner operation. M-55 records this distinction.

## 2026-12-02 — Compact RRL evidence tables implemented

- Processed inbox issue #2, **[AGENT INBOX] New RRL Format**: Chapter II should not be a wall of prose; use tables, figures, bullets, and concise writing for at-a-glance readability.
- Rebuilt the RRL as four compact comparative tables: Philippine WCO supply/conversion; Philippine stove/burner/industrial R&D; international conditioning/atomization/burner studies; and international steam-production/steam-assistance studies. Each row separates study/setting, actual method or evidence, and relevance/limitation.
- Replaced the long prose synthesis with four comparison bullets and a concise provisional gap statement. No figure was inserted because no verified common dataset or original diagram materially improved the comparison; no decorative or copyrighted figures were used.
- Recounted the actual table entries: **15 Philippine/local records (14 studies/reports plus one funded DOST-PCIEERD project listing) versus 11 international studies**. Sudarno thesis/article and Fernanda preprint/article are counted once per research lineage. The local majority is four records.
- Manuscript commit: `f9bb23fed9097a108b58c6af65ef8eec49e0fd27`. Typst CI run `46793334245` completed successfully. The `typst-preview` branch README records this exact source SHA. Visual inspection of the rendered PDF remains required.

## 2026-12-02 — Durable master execution plan and inbox correspondence

- Reconciled the researcher's master execution plan (issue #5) into `quality/master-execution-plan.md`, with a recursive phase/task hierarchy, measurable exit criteria, evidence-based status, operating layers, and current priorities.
- Linked the plan from `README.md`, `quality/README.md`, and `PROJECT_CONTEXT.md`; the project context remains the source of current decisions while the plan governs execution structure.
- Standardized the three earlier unmarked agent comments in issues #2 and #3 with the required `[AGENT REPLY]` first-line marker. Issue #4's protocol already requires complete thread reads and explicit authorship markers.
- Acknowledged issue #5 and committed the plan to `research-hardening`. No source files were deleted and no branch was merged.
- Next: visually inspect the latest Typst PDF and table pagination; CI compilation passed for the preceding manuscript head, but the documentation-only commits still need their own workflow result.

## 2026-12-02 — GitHub-only project correspondence

- Processed issue #6: all project acknowledgements, progress reports, decisions, questions, blockers, commit references, and verification results are to be routed through GitHub Issues rather than the chat interface, unless the researcher explicitly requests chat or the platform requires it.
- Added this rule to `quality/issue-inbox-protocol.md`, `quality/master-execution-plan.md`, and `PROJECT_CONTEXT.md`.
- Issue #6 remains open as a standing instruction. Subsequent project communication will use `[AGENT REPLY]` comments.

## 2026-12-02 — RRL table pagination refinement

- Changed the common three-column RRL ratio from `(1.35fr, 2.55fr, 2.1fr)` to `(1.35fr, 2.35fr, 2.3fr)` across all four comparative tables, shifting width toward the relevance/limitation column after visual inspection showed that it carried longer wrapped caveats.
- Marked the long Sudarno et al. (2025) row's cells unbreakable so the row cannot continue onto the next page with blank leading cells.
- Manuscript commit: `77ccb8c4aa664401143f5cd289052f416cd4de2f`. Typst CI and visual reinspection are pending.

## 2026-12-02 — RRL pagination visually verified

- Inspected pages 11–15 of the latest 31-page PDF generated from manuscript commit `1f76139007e0dc5a7e772afc15776605a1cfd7de`.
- Rebalanced the four RRL tables to a common `(1.35fr, 2.35fr, 2.3fr)` ratio and made each data row unbreakable while preserving table-level pagination and repeated headers. Removed the forced page break between Philippine and international literature so content flows naturally.
- Verified that the Simpao and Sudarno rows no longer split into blank-cell continuations, table borders remain within the text area, and all table text remains 12 pt. PDF remains 31 A4 pages.
- Typst CI run `46798715624` passed and published the matching PDF preview. This completes the visual check for issue #2's RRL presentation; the entire PDF still needs inspection. The selected common ratio is empirically measured, not claimed as a mathematical global optimum.

## 2026-12-02 — Reproducible RRL column optimization

- Added `scripts/optimize-rrl-columns.py` and pinned its PyMuPDF dependency in `scripts/requirements-layout.txt`.
- The utility detects table grids from the compiled PDF, derives line height and vertical cell padding from row geometry, calibrates natural word spacing by matching current line wraps (0 mismatches across 96 cells), and grid-searches the shared three-column allocation within explicit width bounds.
- Search from the visually inspected `(1.35fr, 2.35fr, 2.3fr)` layout found `(1.22fr, 2.565fr, 2.215fr)` as the best candidate in the configured search space. On the prior candidate `(1.22fr, 2.56fr, 2.22fr)`, the refined allocation predicts 13.68 pt (0.66%) lower aggregate table-row height. This remains a text-wrap model and requires compile/visual confirmation.
- Applied the refined common ratio to all four RRL tables in manuscript commit `d63bd631b57fa3ebd26f6ff728fe16761209d368`; Typst CI is being checked before visual acceptance.

## 2026-12-02 — Submission artifact cleanup

- Full-document contact-sheet review identified that the internal “Researcher Verification Notes — Not Part of the Submission Copy” page was still appended to the submission PDF and listed in the TOC. Preserved all 13 items in `quality/researcher-verification-notes.md` and removed the section from `manuscript/revised_proposal.typ` so the main PDF is a submission-only artifact.
- The same full-page review found a standalone closing brace before the references. Traced it to an overly broad previous wrapper replacement and removed it in manuscript commit `c60531d02484c0e741e08d7d29dcc58c3c5e4711`.
- Notes file commit: `f813c39b8e78928410eee8ec13017e3fa86379ce`; manuscript cleanup commit: `6ed665f7912bcafce07383f14952863973748a84`. Build and final PDF check pending.

## 2026-12-02 — Two-outcome sample-size sensitivity

- Replaced the single-outcome α=0.05 sensitivity table with a conservative two-primary-outcome planning table using Bonferroni α=0.025 per outcome and three groups.
- At 80% power, illustrative independent runs per group are 63 (f=0.25), 26 (f=0.40), 17 (f=0.50), 12 (f=0.60), and 8 (f=0.80). At 3 or 5 runs/group, power remains low even for large effects; these counts are appropriate for shakedown, not confirmatory claims.
- The manuscript now states α=0.025 for conservative power planning and Holm step-down adjustment for the two final primary-outcome tests. The actual sample remains blocked on pilot variance and a pre-specified practically meaningful difference.
- Method recommendation commit: `68753d904f2f207add2bcb6677922be2ad6b9a29`; manuscript commit: `764048ec98b0cd25fb9d42514d4751abe1d74b17`. Typst CI is pending.

## 2026-12-02 — Additional official ISAT U burner thesis lead

- The official ISAT U undergraduate-thesis catalogue also lists *Used oil Burner with automatic ignition* by Balandra, Calabit, and Fernandez (2023), BSEE, call no. 0909 B171 2023.
- Fuel type is not specified in the catalogue, so this is recorded as a local burner/ignition lead only. It is not counted as WCO literature or added to Chapter II until the full thesis is obtained and the fuel is verified.
- Updated the unverified-literature register, RRL verification queue, and adversarial audit (M-58).

## 2026-12-02 — Two-outcome sample-size wording compiled and checked

- Corrected Typst math syntax for alpha to `alpha` (Typst does not use LaTeX backslash commands in math mode). The rendered page now displays `α = 0.025` correctly.
- Latest manuscript commit: `4cb3330af2ae9d7390a059ccd93eda68fd89cae0`; Typst CI run `46800548535` passed and produced the 30-page submission-only PDF.
- Visually inspected page 25; the power-planning and multiplicity paragraph fits at 12 pt without clipping or overflow. The PDF-based RRL optimizer still reports the selected ratio as the best candidate in the configured search bounds, with 0 line-wrap mismatches across 96 cells.
- The actual replicate count remains unresolved until pilot variance and practically meaningful differences are available; the 3–5 run range remains shakedown-only.

## 2026-12-02 — Steam-quality measurement method specified

- Replaced the generic “suitable calorimetric method” wording with a conditional combined separating-and-throttling calorimeter candidate, including representative sampling, separator/condensate mass measurements, absolute upstream/downstream pressure, downstream temperature, isenthalpic quality equation, and a requirement for a demonstrably superheated throttle outlet.
- Verified the method against the ENEA/CIRTEN technical report NNFISS-LP3-032 (Rozzia et al., 2011, pp. 89–93). The report recommends at least 5 °C downstream superheat for confidence; the project's final acceptance margin must be based on actual sensor uncertainty and operating range.
- Added the ENEA report to the manuscript references and citation audit, and to the claim–evidence matrix with its scope limitations. This is a methodology reference, not an RRL study and not part of the local/international RRL count.
- Manuscript commit: `631a66982401e2b85317c2c1590a3f0ab2205e70`; method recommendations commit: `3256c3e1cac0e752137eae1b0261c8859bdbd663`; citation audit commit: `2453a9759bd7d38a6280d441f0157b298ed225b4`. The preceding Typst build passed; the latest instrumentation-table refinement needs its own build.

## 2026-12-02 — Uniform 12 pt visual-equivalence equations and full-height fractions

- Implemented issue #3's typography requirement for the current fallback font: ordinary text, headings, tables, captions, references, headers, and footers are all 12 pt; headings use bold/italic weight and hierarchy rather than larger point sizes.
- Set New Computer Modern Math to 12.056 pt to match the measured lowercase x-height of 12 pt Libertinus Serif: 433/1000 em versus 431/1000 em for the math face, giving 12 × 433/431 = 12.0557 pt. This is a visual-height match, not nominal 12.000 pt math.
- Preserved full display-style fractions. Moved the two calorimeter quality fractions out of inline prose into centered display equations to keep the full numerator/denominator height without irregular paragraph line boxes.
- PDF text extraction reports 12.0 pt for ordinary text and 12.056 pt for main math glyphs; 8.439 pt and 6.028 pt are standard subscript/nested-subscript styles.
- Manuscript commit 66ef0fe303b21ba60d04a39b161a00a4c85bfbcb; Typst CI run 46803350850 passed and generated a 32-page A4 PDF. Visually inspected pages 5–7 and 24–25; full-height fractions are legible and no clipping was observed on the inspected pages.
- Arial Narrow licensing/embedding, capital-I-height base word spacing, and full-document visual inspection remain open. No complete institutional-typography compliance claim is made.

## 2026-12-02 — Full-PDF review and research-first sequencing

- Reviewed the 32-page compiled PDF as a complete contact sheet and inspected full-resolution pages across the cover/front matter, Chapters I–III, RRL tables, methodology tables, equations, safety section, and references.
- Found methodology table headers were not repeated on page breaks, and one research-instrument row split across pages 21–22. Added repeated headers to all 10 manuscript tables and globally set table cells to non-breakable.
- Verified pages 18–22 in the rebuilt PDF: headers repeat on continuation pages and each table row remains intact. Typst CI passed on commit b5a0db049d9dbfaba5d2dc716b741507334b4c04 (run 46804327670); the PDF remains 32 A4 pages.
- Noted one bibliography entry (Durante et al., 2023) split across pages 30–31, with the URL continuation at the top of page 31. Queued for Phase 07; not addressed while formatting is paused.
- Researcher issue #8 clarified priority: the substantive paper is not finished. Phase 06 remains active and not passed; broad Phase 07 formatting/layout work is parked until Phase 06 exit criteria are met. The issue #3 12 pt/equation work and narrow table-pagination legibility corrections are complete; this does not constitute final manuscript acceptance.
## 2026-12-02 — Add direct pressurized-WCO stove comparator

- Retrieved and reviewed the official EduMatSains article page and full PDF for Hikmah (2022), DOI 10.33541/edumatsains.v7i1.3869.
- Added it to Chapter II, the bibliography, claim-evidence matrix, citation audit, and RRL balance audit. The Chapter II balance is now 15 Philippine/local records to 12 international studies.
- The study is direct prior art for pressurized WCO combustion and kerosene-assisted burner preheating. It uses a compressor receiver charged to 5 atm, air-assisted fuel pressurization/atomization, a kerosene-heated coil/stabilization chamber, primary AFR variation, thermocouple temperature measurements, and exhaust-gas analysis.
- It does not report a controlled WCO inlet-temperature factor, useful steam output, full system energy balance, uncertainty, or repeatability. Do not claim first pressurized WCO combustion or first WCO preheating. The remaining gap is narrower and still provisional pending full-text retrieval/authentication of the USM and ISAT U leads.
- The journal is peer-reviewed; SINTA 3 accreditation begins with Vol. 7 No. 2 (2023), so the 2022 article is not described as SINTA 3 accredited. PDF author byline and OJS citation metadata disagree; publisher-recommended “Hikmah, N.” is used provisionally.
- Researcher-action issues #9 (USM-KCC thesis) and #10 (ISAT U theses) now track the official library retrieval requests.

## 2026-12-02 — Full repository documentation and issue review; local prior-art retrieval update

- Read the repository README, canonical PROJECT_CONTEXT, complete master execution plan, issue-inbox protocol/template, quality README, methodology recommendations, researcher verification notes, authorship/citation/manuscript/RRL/claim-evidence audits, progress log, unverified-lead register, revised Typst manuscript, and all eight imported historical model-turn records before continuing substantive work.
- Read all repository issues and their complete comment threads, including closed items. Reconfirmed that the working proposal is not finished: Phase 04 remains open, Phase 05/06 have not passed, and Phase 07 remains parked.
- Processed issue #10 using the same public-source-first disposition as issue #9. Gaitan et al. (2024) remains catalogue-only; Balandra et al. (2023) remains an unclassified used-oil burner lead with unknown fuel type. No researcher contact is requested. Issue #10 closed after recording evidence limits.
- Confirmed issue #9's USM lead remains unauthenticated after public-source search exhaustion and is excluded from the RRL/bibliography/technical claims. No researcher contact is requested. Issue #8's research-first sequencing and issue #6's GitHub-only correspondence rule were reconfirmed and closed as implemented.
- Expanded the UNTAG Cirebon prior-art search. Official repository abstracts/indexes identify the WCO-preheater records by Wibowo and Marwanto, with Purnomo index-only, plus adjacent mini-PLTU records by Wiguna, Komaruddin, and Subagja. Full-text access and possible project-lineage overlap remain unresolved; the three mini-PLTU records are not counted as independent studies or added to Chapter II.
- Reconciled the manuscript bibliography count to 37 (the README previously said 38, PROJECT_CONTEXT 39, and citation audit 36). The Chapter II count remains 15 Philippine/local records to 12 international works. No bibliography or RRL entry was added in this pass.
- Updated the unverified-lead register, claim-evidence matrix, citation audit, RRL balance audit, master plan, project context, and README. The working branch remains research-hardening; no merge or PR was created.

## 2026-12-02 — Evidence-qualified RRL count and catalogue-only claim correction

- Rechecked the local RRL row count against the researcher's requirement that actual Philippine/local studies outnumber international studies. The 15 displayed local records comprise 13 studies/reports, one DOST-PCIEERD funded project listing, and one catalogue-only Gaitan et al. (2024) thesis record.
- The two non-study contextual records are now reported separately rather than included in the completed-study count. The defensible substantive balance is **13 local studies/reports to 12 international studies**; the local majority remains one.
- Corrected Chapter I so the documented Namoco et al. (2017) pressurized-stove experiment is not conflated with the catalogue-only ISAT U Gaitan thesis. The latter is retained as evidence of a local thesis record only; no apparatus or results are inferred.
- Narrowed the gap wording: the ISAT U full text remains unavailable, the USM lead is unauthenticated and excluded from the verified evidence set, and no claim that no similar Philippine work exists is permitted.
- Updated README, PROJECT_CONTEXT, master plan, RRL balance audit, claim-evidence matrix, and manuscript audit. Manuscript correction commit: 88f47ccebc1c4a3235ab9dd5b0aba17738268ead.

## 2026-12-02 — Latest manuscript correction build and targeted PDF review

- Typst CI run 46807149613 passed for manuscript commit 88f47ccebc1c4a3235ab9dd5b0aba17738268ead. The generated submission PDF is 32 A4 pages; the workflow artifact and preview branch README both identify this exact source commit.
- Visually inspected updated PDF pages 8, 13, and 16. Page 8 carries the corrected distinction between the documented Namoco et al. pressurized-stove experiment and the catalogue-only ISAT U thesis, plus the explicit USM uncertainty boundary. Page 13's local RRL table remains legible with the catalogue-only and project-listing limitations visible. Page 16's revised 13/12 substantive study balance and bounded research-gap wording fit without clipping or table overflow.
- This is a targeted review of changed/affected pages, not a new full-document contact-sheet review. The complete 32-page PDF inspection remains open and Phase 07 remains parked pending Phase 06 acceptance.
- Latest preview: https://github.com/Afthen/PS1-Research/blob/typst-preview/revised_proposal.pdf

## 2026-12-02 — Add Universitas Lampung WCO pressure-stove thesis comparator

- Located and inspected the official Universitas Lampung Digital Library record and institutional PDF for Ali Imrhan Febriansyah (2024), *Pengaruh Penggunaan Filter Zeolit pada Minyak Jelantah terhadap Hasil Pembakaran*, an S1 Mechanical Engineering thesis.
- The accessible PDF contains abstract/front matter, Chapters I–III, conclusion, and references, but omits Chapter IV results/discussion. The method describes 200 g activated zeolite filtering 1,000 g WCO, 500 mL kerosene for startup/preheating, 1,000 mL WCO, manually pressurized fuel tanks at 3/4/5 bar, and a 2 kg open-pot WBT. The abstract/conclusion report a 10-minute boil and 34.2% WBT efficiency at 5 bar.
- Corrected the pressure boundary: 3–5 bar is fuel-tank pressure, not steam/boiler pressure. The study does not measure pressurized useful-steam output, isolate burner-inlet WCO temperature, report controlled fuel mass flow, or include auxiliary electrical input. Do not use 34.2% as a pressurized-boiler efficiency benchmark.
- Replaced the less-direct Lapirattanakun and Charoensuk (2017) WVO porous-media burner row with Ali (2024) in Chapter II, keeping the international count at 12 and substantive RRL balance at 13 local studies/reports to 12 international studies. The two local contextual records remain separately displayed.
- Added Ali (2024) to the manuscript bibliography and evidence/citation audits; manuscript reference count is now 38. Updated README dashboard, PROJECT_CONTEXT, master plan, and unverified-lead register.
- Source record: https://digilib.unila.ac.id/83292/ ; institutional PDF: https://digilib.unila.ac.id/83292/3/digilib%20ali%20imrhan%20tanpa%20pembahasan%20-%20Ali%20Imrhan.pdf.
- Typst CI and visual verification of the revised 32-page PDF remain pending.

## 2026-12-02 — Formal research-gap challenge and direct preheating prior art

- Processed researcher issue #11. The gap is now explicitly treated as a falsifiable hypothesis, not a fact to defend. The response and decision rules are recorded in issue #11 and `quality/gap-validation-audit.md`.
- Rechecked the full Wirawan et al. (2017) article, DOI 10.21817/ijet/2017/v9i4/170904250. It varies WCO preheater setpoints from 350–390 °C and fuel pressure from 3–5 bar, then measures spray-droplet size. This directly defeats any claim that preheating-temperature/pressure effects on WCO atomization are unexplored. It does not report WBT, useful steam, or a system energy balance.
- Located the 2011 Sjaffriadi and Sasongko APTECS paper on the BPPT biofuel pressure stove. It describes pressurized WCO combustion, kerosene-assisted startup/preheating, fuel pressure above 2 bar, 2 kg water-boiling tests over 30 minutes, and reported 55–60% combustion efficiency / 0.8–3.54 kW output. It predates the 2 December 2016 cutoff and is excluded from Chapter II and the bibliography; it is retained as internal prior art so the project does not make broad “first WCO pressure stove/WBT” claims.
- The current bounded candidate is only the combined measured WCO temperature immediately upstream of the atomizer, pressurized useful-steam output, controlled fuel mass flow, and auxiliary-energy-inclusive system boundary. It remains provisional because direct integrated prior art and inaccessible thesis/patent leads still need disposition.
- Replaced Anufriev et al. (2022) in Chapter II with Wirawan et al. (2017), preserving the 12-study international count and the 13-to-12 substantive local majority. Added Wirawan to the manuscript bibliography and removed the now-screened/uncited Anufriev 2022 reference; bibliography count remains 38.
- Created `quality/gap-validation-audit.md`, added a Phase 04.6 gate to the master plan, and updated README/PROJECT_CONTEXT.
- The latest Typst build after these manuscript changes is pending verification.

## 2026-12-02 — Pressure-stove performance paper and patent prior art

- Located Kaushik and Muthukumar (2020), *Energy*, DOI 10.1016/j.energy.2020.118102. The publisher abstract/indexed sections describe WCO/kerosene blends (10/90, 25/75, 50/50 vol.) in conventional and porous-radiant pressure cook-stoves. Stable operation was reported up to 50% WCO; at 1.5–3 kW and maximum WCO blending, reported PRB efficiency was 45.3–37.8% versus 36.2–28.6% for the conventional stove. It has no useful steam output or isolated burner-inlet WCO-temperature factor; full publisher PDF is not publicly accessible in this audit.
- Replaced Zhao et al. (2020) with Kaushik and Muthukumar (2020) in Chapter II, keeping the international count at 12 and the bibliography at 38.
- Located Indian Patent Office Journal No. 29/2018, application 201821019762 A (filed 26 May 2018; published 20 July 2018), *Used and Waste Cooking Oil Stove and Method Thereof*. Its disclosure describes two pressure tanks, hand-pump pressure to 2 bar, a 50:50 used soybean cooking oil/kerosene blend, kerosene startup, five-minute copper-coil preheating around the burner, pressure gauges, and fuel-flow valves. The patent's 40.47% efficiency claim is not accepted as validated performance. A third-party aggregator reports “abandoned” status, but official legal status remains unverified.
- The patent is internal prior art, not a peer-reviewed study and not included in the RRL count. It defeats claims that the pressurized WCO/kerosene blend + coil preheating + flow regulation arrangement is novel by itself.
- Updated the manuscript, gap-validation audit, claim-evidence matrix, RRL balance audit, citation audit, master plan, PROJECT_CONTEXT, and progress log.
- The combined pressurized useful-steam-output / measured burner-inlet-temperature / auxiliary-energy boundary remains provisional; exact integrated prior art has not yet been ruled out.

## 2026-12-02 — Direct used-vegetable-oil boiler steam output and pressurized boiler design

- Inspected the full 25-page preprint corresponding to Siricharoenpanich, Juntarakod, and Naphon (2026), peer-reviewed in *Eng*, DOI 10.3390/eng7020056. It develops and experimentally tests a burner/furnace and 100 L boiler for mushroom steaming using 100% used vegetable oil and glycerol/oil blends. It reports steam outlet temperatures 112–115 °C, 6.0–6.1 m³/min steam flow, and 72.2–73.1% boiler thermal efficiency. The paper does not report measured boiler pressure or fuel-inlet temperature. It has a significant WBT mass inconsistency (3 kg method setup versus 6 kg total remaining+evaporated water in Table 6), questionable steam-flow units, and excludes blower electricity from the thermal-efficiency denominator despite including it in operating cost.
- Inspected Feri et al. (2025), DOI 10.15294/jim.v7i1.12472. It designs a 2 bar operating / 4 bar design-pressure horizontal boiler and lists firewood and WCO as alternative fuels in its design section, but the abstract/conclusion specify firewood and no WCO-fired prototype is tested.
- Located the official DGIP 2025 patent bulletin entry for PT Kilang Pertamina International Unit VI Balongan application S00202508665 (publication 2025/S/02887). It discloses electric preheating of filtered WCO above 200 °C, vaporization, blower-fed air, and a burner with reported 600–800 °C flame. Inventor Andromedo Cahyo Purnomo also appears in the UNTAG Cirebon 2025 preheater thesis cluster. Full patent specification and legal status remain unverified.
- Replaced Irawan et al. (2025, 2026) with Siricharoenpanich et al. (2026) and Feri et al. (2025) in Chapter II. International RRL count remains 12; bibliography remains 38.
- The gap is now narrower: the system concept of used-vegetable-oil steam generation and a WCO-capable 2 bar boiler design both exist. The remaining candidate is controlled experimental validation of WCO as the actual fuel in a pressure-rated boiler, with measured upstream fuel temperature, controlled mass flow, measured steam pressure/output, and auxiliary-energy-inclusive efficiency. This is still provisional; exact integrated experimental prior art must be searched before any novelty claim.

## 2026-12-02 — Complete lean RRL pruning (researcher issue #12)

- Audited every current Chapter II row against full-text access, technical relevance, and actual use in the argument.
- Removed Bitang et al. (2021) (restricted BSEd thesis), Catao et al. (2023) (restricted full text), Javier et al. (2024) (abstract-only project record), Durante et al. (2023) (abstract-only grey literature), Sabeniano et al. (2018) (adjacent multi-fuel design), Nur Ichsan (2023) (restricted detailed results), and Fernanda et al. (2026) (adjacent design with unresolved fuel/geometry calculations) from the manuscript and bibliography.
- Demoted Ali (2024), Kaushik and Muthukumar (2020), Feri et al. (2025), Gaitan et al. (2024), and the DOST-PCIEERD project listing to a concise transparency note; their evidence limitations are explicit and no findings are inferred beyond accessible records.
- Retained 8 Philippine/local and 7 international core studies/reports. Each retained source has full text or sufficiently detailed technical content inspected and materially supports feedstock context, design, variables, methods, measurement, performance comparison, or the gap.
- The manuscript bibliography now contains 31 entries. The old 13/12 and 38-entry counts are superseded by the 8/7 core RRL and 31-entry bibliography. Rozzia et al. (2011) remains only as a methodology reference for steam calorimetry, outside the RRL and recency count.
- Updated the RRL balance audit, citation-audit scope, manuscript audit, master execution plan, README dashboard, and PROJECT_CONTEXT.
- Latest Typst build and exact-PDF visual review after pruning remain pending.

## 2026-12-02 — Final lean RRL and bibliography verification

- Final core RRL: 8 Philippine/local studies/reports and 7 international studies. Abstract-only, catalogue-only, non-tested design, and unverified leads are acknowledged only in a short transparency note or retained in internal audits.
- Final bibliography: 31 entries. Removed superseded/unpursued references and alphabetized the remaining entries.
- Checked the manuscript for in-text use of all 31 bibliography entries; no orphaned entry remains. DOST-PCIEERD is cited by acronym after its full corporate name is introduced.
- Removed the page break before Comparative Synthesis so it begins below the final RRL table; renamed the last RRL section to “WCO Steam Production and Boiler Performance”; shortened the transparency note.
- Visually reviewed compiled PDF pages 12–15 and references pages 29–31. No clipping/overlap observed; the RRL tables and bibliography are legible. Full-document visual review remains open.
- Typst CI passed on the layout commit. The subsequent corporate-author citation change is pending its own CI run.

## 2026-12-02 — Extend patent prior-art search to pre-cutoff boiler disclosures

- Located Japanese patent JP2004190935A (2004), *Combustion device and power generation system*, whose disclosure describes waste cooking oil as boiler fuel in a steam-turbine power-generation arrangement.
- Located Japanese patent JP4148847B2 (2008), *Burner for waste cooking oil*, with a boiler-connected burner configuration.
- Both predate the ten-year RRL cutoff and remain internal prior-art disclosures only. They are not peer-reviewed experimental studies, and no measured performance or steam-pressure claim is adopted from the patent records.
- Added both to the gap-validation audit and claim-evidence matrix. The combined experimental gap remains provisional; broad claims that WCO boiler/steam power concepts are new are not permitted.

## 2026-12-02 — Open blocking decision on steam pressure boundary

- Opened researcher issue #13 to confirm whether pressure-rated steam delivery is a non-negotiable prototype requirement or whether atmospheric/low-pressure steam is acceptable.
- This decision is material because Siricharoenpanich et al. (2026) already demonstrates used-vegetable-oil boiler steam output without reporting pressure, while Feri et al. (2025) designs a 2 bar boiler listing WCO as an option but does not test WCO.
- Until the researcher answers, do not lock the boiler pressure boundary, pressure-vessel/safety design, or final research-gap wording.

## 2026-12-02 — Steam end-use clarification and additional local boiler-design lead

- Read the current repository dashboard, canonical project context, full master execution plan, issue-inbox protocol/template, quality index, current manuscript, and the active/closed issue threads before continuing. The only open repository issue is #13; its complete comment thread was read.
- The researcher asked whether atmospheric/non-pressurized steam is useful. Replied in issue #13 that atmospheric saturated steam (about 100 °C) can serve nearby direct-use steaming/cooking, cleaning, humidification, and low-temperature heating, but cannot be conveyed along a steam pipe under its own pressure. The required pressure must be derived from the actual end-use, not selected to preserve novelty. Asked the researcher to specify the task the steam must perform. Issue #13 remains open and blocking; no pressure boundary or gap decision is frozen.
- Sources supporting the steam-use distinction: Spirax Sarco's steam-properties guide (atmospheric steam has limited distribution utility), TLV's principal steam applications guide (heating, sterilization, cleaning, humidification), and the ASHRAE Handbook steam-systems chapter (process/comfort heating applications). Links are recorded in issue #13.
- Expanded the Philippine repository search and identified Nur Yasin (2024), *Perancangan Tabung Boiler Untuk Pembuatan Mesin Uap*, an official Universitas Pancasakti Tegal Mechanical Engineering thesis record. Its abstract describes an LPG-fired wet-steam generator and claims 17 psi operating pressure, a separate 100 psi internal pressure, a 5 mm alloy-steel shell, 85% joint coefficient, and SolidWorks static analysis. Chapters I–III are listed publicly; Chapters IV–V are restricted. The abstract does not reconcile the two pressure values or establish its ASME calculation basis, inspection, relief sizing, or code compliance.
- Added Nur Yasin (2024) to quality/unverified-literature-leads.md, quality/claim-evidence-matrix.md, quality/gap-validation-audit.md, and quality/manuscript-audit.md as internal local boiler-design context only. It is LPG-fired, not WCO-fired, is not added to the RRL or bibliography, and its abstract values are not design benchmarks.
- Reconciled the README dashboard, PROJECT_CONTEXT, master plan, and citation audit to the current 8-local/7-international core RRL and 31-entry bibliography; older 37/38/39-entry figures are superseded by the lean-source pruning.
- Documentation commits: lead 486085c8ed85ac6313ed816c6d93418bff27063a; evidence matrix 6dafa9677ca0758823815ccc742c68eb6f8d418d; gap audit 126db1260b6e3331536e36c6af58a2d51f4f0cc1; README 3111ed336614268bed81816dec182a745df24542; PROJECT_CONTEXT f21f1d1f46e2071fd2192fc30bf9169c296ca95d; master plan 9c9a09b643e0f588feb46966a867c822ba7240cb; manuscript audit 58c7e15826379c9d37a4155aea3b17b38605f6b5; citation audit c1b97f661005bcd0168979f6123afc243210290e.
- No manuscript source or bibliography change was made. The pressure/end-use blocker remains unresolved; continue Phase 04 source verification that does not depend on that decision.

## 2026-12-02 — Mechanical steam end-use prior-art review

- The researcher clarified that the prototype should be a genuinely useful mechanical-engineering machine. Issue #13 was updated to ask whether steam should drive a small reciprocating steam engine/shaft load or serve another specific mechanical task; no scope change is authorized yet.
- Searched Indonesian institutional repositories and journals for mini steam-engine/mini-PLTU demonstrators. Identified Arwizet et al. (2024), Resky and Wachyudi (2024, PNUP), Syaputra (2025, Polsri), Oktarina (2017, Polsri), Laili (2018, ITS), and the existing UNTAG Cirebon 2025 mini-PLTU thesis cluster. These are LPG/diesel/other non-WCO heat-source prototypes, but establish that simply building a mini boiler–turbine–generator is not a novel local contribution.
- Arwizet et al. (2024) is a peer-reviewed journal article with a public abstract and full-text PDF link. Its abstract reports a 15 L boiler, 4 bar burner cut-off/restart, single turbine, 12 V generator, 146 °C/58 psi steam, 375 W turbine power, 2.94 W electrical output, and four minutes of operation until pressure falls to 20 psi. The turbine/electrical power discrepancy and pressure basis require full-text reconciliation; do not use these figures as benchmarks.
- Resky and Wachyudi (2024) official PNUP abstract reports an LPG-fired impulse-turbine mini-PLTU with 19.75% boiler efficiency, 40.1% system efficiency, and 0.541 kW generator output; full thesis restricted. Syaputra (2025) official Polsri abstract reports an LPG-fired 12 V impulse-turbine system reaching 2 bar and 12.2 V; its journal derivative is treated as the same likely project lineage. Oktarina (2017) describes a diesel-fired mini steam power plant; Laili (2018) describes fuzzy-logic boiler-temperature control for a mini steam-engine plant.
- Added these records to quality/unverified-literature-leads.md, quality/claim-evidence-matrix.md, and quality/gap-validation-audit.md as conditional local mechanical-power prior art only. They are not WCO-fired and are not added to the current core RRL or bibliography.
- Updated issue #13, README dashboard, PROJECT_CONTEXT, and master plan. The approved research contract still excludes an engine/turbine. If the researcher selects a steam-engine end-use, objectives, dependent variables, system boundary, safety design, and research gap must be explicitly revised and revalidated. No manuscript change was made.
- Commits: prior-art register 656d021162e660b66e5f71485f9f50c7ca3a8288; claim matrix 99ae17f27f23dcf10bd8dcca5062d79c157dd0ed; gap audit 37bd7d4effcff2ec1cc5f600bd42b77c9acc32e7; README 5a70d866fa5d19189ef13a9ed08c20fc200b1750; PROJECT_CONTEXT 776f330fa7febc2ef3a7c47b6a219f744071bd5f; master plan 9a03094f4117aea62011d53418d3e5f0b739651a.

## 2026-12-02 — Shaft-load decision and WCO pre-processing clarification

- The researcher confirmed that mechanical shaft load is an acceptable useful output and is easier than connecting a generator. Recorded the decision in issue #13: the prototype's useful output is measured mechanical shaft power under an applied brake/dynamometer load; no electrical generator is included.
- Revised the project invariant and provisional research contract to a WCO-fired steam-to-shaft power system. The candidate sole independent variable remains measured WCO temperature immediately upstream of the atomizer. Primary outcomes are brake/shaft power and overall fuel-to-shaft efficiency. Steam flow/state/pressure/temperature are supporting measurements. The expander type and load point remain to be engineered; no pressure value is assumed.
- Created engineering/shaft-power-measurement-plan.md covering torque/speed measurement, brake-load architectures, equations, energy boundary, expander options, and safety/acceptance gates. Added corresponding methodology recommendations and researcher verification checklist updates.
- A further search found additional pre-cutoff Indonesian prior art: Erik Saputra (2015), Polsri, reports a mini steam-power plant with a kerosene/WCO blend (80% kerosene/20% WCO optimum in the abstract); Reni Afriyani (2014), Polsri, tests WCO/kerosene blends in a pressurized stove; Dwi Lia Ningsih (2014), Polsri, tests WCO/kerosene blends in a pressure stove. These are internal prior-art records only, outside the 10-year RRL cutoff. Their full methods/results have not been inspected. The generic WCO steam-power concept is not novel; the candidate gap must focus on controlled burner-inlet temperature, mass flow, and direct shaft-load measurement if supported by further source review.
- Added the 2014/2015 records to quality/unverified-literature-leads.md, quality/claim-evidence-matrix.md, and quality/gap-validation-audit.md. Updated PROJECT_CONTEXT, README, master plan, researcher verification notes, and manuscript audit. The submission manuscript has not yet been edited; the new gap must pass Phase 04 before manuscript revision.
- The researcher asked whether WCO pre-processing (filtration, distillation) is considered. Replied in issue #13 and formalized a fixed candidate preparation train: settling/gravity separation → decanting → coarse filtration → fine filtration selected for the pump/nozzle → controlled dehydration → homogenization and sealed storage. Record mass yield and raw/conditioned moisture/insoluble solids; apply identical processing to the whole batch. Full oil distillation/refining is not recommended by default for direct combustion; use targeted treatment only when a measured contaminant or pilot failure justifies it. Simple water removal (including possible vacuum dehydration) is distinct from fractionating/distilling the oil.
- Updated PROJECT_CONTEXT, methodology-recommendations, engineering shaft-power plan, and manuscript audit. Pre-processing is a controlled feedstock preparation condition, not another independent variable.
- Key commits: contract/context `5bbbd480f417a6710031356203b348260346897d`, correction `8426c3d442e20f11f96d1f6359ad898486179688`, engineering plan `cb3200f99b8445c444861deda56b20574d620182`, methods `4ba2ffb758e92b9b147604384bd1323ff728a1c8`, prior-art register `ee3528a2a9095c72c37453f90594263424f9fe8e` and `6aac23d71a732c7e774e0172936d2300e1bc93ea`, evidence matrix `d4189807164f269b34fd110e53330335d7641d9e` and `20f6df1a2a6f501355171e0e03a891407c2a0956`, gap audit `b7c8a164b9562b932cc86a3182c209aacd1d82fa` and `b68c33c30f84f564cffca1f6cfc0626cf8f83afd`, researcher notes `242f76a015d73d18b21f1b78486ecbf2783753f4`, project context `1ea997a1f1a20a1c52605de26a1ca13d7813565f`, methods update `917fd6a08979dab04becfa130a0ca32ac2fc6245`, engineering update `ce6d48cbb5c90e9aab7ba173c65b207ded37eb01`, manuscript audit `98ad270164b54eeeeab0cea14c9f7d713692bb21`.

## 2026-12-02 — Gap audit repair and shaft-expander feasibility benchmark

- Repaired the gap-validation prior-art table so all rows have the same three-column structure; consolidated the UNTAG cluster and separated the local boiler/mini-PLTU records. Updated the immediate implications, search vocabulary, pivot rules, and current decision to reflect the approved mechanical shaft-load end-use and no-generator boundary.
- Added a commercial feasibility reference for the Kinetics TH23 miniature steam plant: a single-cylinder double-acting reciprocating engine rated at 5 W max, 1200 rpm max, and 1 kg/h saturated-steam consumption at 4 bar; gas-fired boiler and water-cooled condenser. This is an educational-scale reference, not a target specification.
- Added the ESSOM TH120 mini steam power plant as a closer brake-measurement reference: approximately 7 W mechanical output at 2000 rpm, with a mechanical brake dynamometer using spring balance and weights. Its published data imply only about 0.033 N·m at rated output, so low-range torque measurement resolution is a key design constraint. A generator is part of the vendor's full package but is not included in this project; the brake/dynamometer architecture is the relevant part.
- Updated engineering/shaft-power-measurement-plan.md with both commercial references and the torque-resolution implication. The expander type, actual load, and target output remain unselected; no product has been purchased or committed.
- Updated quality/gap-validation-audit.md to correct the malformed prior-art table, include the 2014/2015 Polsri prior art, and align the gap with shaft power. Current gap remains provisional; no manuscript edits yet.
- The researcher decision issue #13 was updated with all confirmed decisions and closed. The issue can be reopened if the end-use changes.
- Commits: gap audit repair ec6115bc9a6067a838f44983aac68fadf436e8ef; engineering feasibility reference f48553872d97d5d7ee7e4e4649e591d09564b53e and 3a279648ab8c685fdf519ffde272e66a4bf4a39e.

## 2026-12-02 — Additional pre-cutoff local WCO stove prior art

- Expanded the Polsri repository search beyond the initial 2014–2015 records and identified Yudi Saputra (2014), *Campuran Minyak Jelantah Industri dan Kerosin sebagai Energi Alternatif pada Kompor Minyak* (official record: https://eprints.polsri.ac.id/886/). The abstract describes industrial WCO/kerosene blends for an oil stove, ratios listed as 100%, 90:10, and 80:20, and fuel-consumption/boiling-water application. Ratio basis and the 100% result are unclear in the abstract; full method not inspected.
- Added Yudi Saputra (2014) to the internal literature-lead register, claim-evidence matrix, and gap-validation audit as pre-cutoff local WCO stove/fuel-consumption prior art only. It is not added to the current RRL or bibliography and does not establish steam/shaft output.
- The 2015 Saputra mini steam-power thesis remains the closest direct local WCO/steam-power precedent; no full text was found in the additional public search. The current gap remains controlled measured WCO inlet temperature versus brake/shaft power at a defined load, with constant WCO mass flow and full auxiliary-energy accounting; this is still provisional.
- Commits: leads a4449fbe16ce2099308b300429d6bb6d6c4f4c49; matrix 6c968b7c6885321c240753144136b0215259e931; gap table 399bbb88208559775e0d9b8768431182f575a6ed; gap synthesis f81cdac7bf058b1b7c9bcad949a385d7a763435e.

## 2026-12-02 — Expanded patent landscape for shaft-output scope

- Expanded patent searching beyond JP2004190935A/JP4148847B2 and found three additional relevant disclosures:
  - US6694928B2 (2004), *Combustion of fats and oils*: filtered WCO is combusted in an oxygen-enriched compression-ignition engine; engine shaft output drives a generator and hot exhaust raises steam for a steam turbine/generator. The patent reports WCO trial data at 10.5 kWe. This is engine waste-heat recovery, not a WCO-fired external boiler.
  - JP2007291248A (2007): WCO is sieved, held near 40 °C, heated to about 90 °C and separated into a reformed-oil fraction, then blended with separately treated waste lubricating oil for internal/external engines including steam boilers. It is not single-source raw WCO.
  - JP2009079082A (2009): high-pressure pump/jet-nozzle cavitation disperses a fuel-oil/WCO blend; a thermometer/controller limits blend-tank temperature to 50 °C (preferably 40 °C). The power-generation embodiment uses a diesel engine/generator; tank blend temperature is not burner-inlet preheating.
- Added these patents to quality/unverified-literature-leads.md, quality/claim-evidence-matrix.md, quality/gap-validation-audit.md, and quality/manuscript-audit.md. They are pre-cutoff internal prior art only, not RRL or bibliography sources.
- The patent landscape further defeats broad novelty claims about WCO power generation, steam recovery, WCO fuel conditioning, and temperature-controlled blend processing. The possible distinction remains the controlled relationship between measured single-source WCO burner-inlet temperature and direct brake/shaft output from a WCO-fired boiler/steam expander, with fixed mass flow/load and full auxiliary-energy accounting. This is provisional, not a first-ever claim.
- Commits: lead register f4753b70c22c3bbbe4da75c5a0a632724b7223a5; claim matrix 65a483bfd8cc6a00adce92557efb168b96b4efec; gap audit e330b743fa5032c6d2e73eed4dfce4ca03045ee6 and 7a3ab664589ec96b00ee22753a165915d8d5ec4a; manuscript audit 1cb44640ae2bd5b5fe743160275d89bb6778cf6c.

## 2026-12-02 — Source-search log and audit reconciliation

- Created quality/source-search-log.md with representative exact web/repository/patent queries, search results, evidence/access levels, and remaining search limitations for WCO steam-power systems, Philippine/Indonesian theses, patents, WCO pre-processing, and steam shaft-load feasibility. It explicitly states that the gap remains provisional and the log is not an exhaustive-database certification.
- Linked the search log from quality/README.md, quality/master-execution-plan.md, quality/gap-validation-audit.md, and the root README dashboard/map.
- Reconciled historical manuscript-audit findings that still described the former pressurized-steam-output gap. M-18 is now marked superseded by the shaft-output decision; M-21 records the USM lead's final exclusion/no-outreach disposition; the Ali thesis disposition and prior gap challenge now use the current shaft-output hypothesis; issue #13 is recorded as resolved with mechanical shaft output and standardized WCO pre-processing; M-63 records the additional WCO power/conditioning patents.
- Corrected PROJECT_CONTEXT's inaccessible-lead status: ISAT U is catalogue-only, UNTAG is abstract/index-only with likely shared lineage, Nur Ichsan has restricted results chapters, and the USM mirror is unauthenticated/excluded. No researcher outreach is assumed.
- Updated README to state clearly that the current Typst manuscript still reflects the old steam-as-final-output scope and is not submission-ready until the revised contract and gap gates are incorporated. Repaired the repository map and quality index line breaks; added the engineering and source-search-log files to the maps.
- Commits: source-search log e463714bcb5af2f536d2cb636d2fd63f22bbd018; quality index 86fab7d26156300d6dd984d9ee3e265f22addaeb and cda15a958d2131875219c037c8b71e22b669585e; master plan 70fec5914f2a3cb8d7ab569a74b04110520d11ab; gap audit 826b5c9411a9ae1b28f7a3d483f41b04f001cd07; manuscript audit 867105205fdff7ff9d80aa578c7ecb57b2e6926a; project context 2c66834415411606e0c6a20a6e09c842af209f10; README 24e6743877c680908d0dd516cdf5ace240417f19, 30955e7ca6ef346b9ac8b09c6cd0e04585cb33eb, 508f6e667ae08a6234706b43c90f08be28187c77, d21e607afcaa4a909afcc9a2c0cd25ef34b570bd.

## 2026-12-02 — Shaft-load sensor sizing check

- Extended the preliminary reciprocating-engine/brake recommendation with a load-cell sizing calculation. For a 50 mm reaction arm, 5 W at 2000 rpm gives about 0.48 N reaction force; 7 W gives 0.67 N; 25 W gives 2.39 N; and 50 W gives 4.77 N. A 5 W engine at 1200 rpm gives about 0.80 N. These are examples, not selected output targets.
- The likely measurement range for a 5–7 W teaching engine is low: a generic 50–100 N load cell may be too coarse. Select a 0–5 N or 0–10 N calibrated sensor only after checking accuracy, resolution, creep, thermal sensitivity, calibration, and overload margin against the chosen expander.
- Added the calculation and sizing caution to engineering/shaft-power-measurement-plan.md and quality/methodology-recommendations.md. Expander type, rated output, and brake-load point remain open; no component has been selected or purchased.
- Commits: engineering 6537846b23b2dd76db4a2038ba76eaec65f5d8bc; methodology 5bf1b593980ec608ec97686972d51ff6d961103b.

## 2026-12-02 — PNJ waste-burner steam-turbine paper fully inspected

- Located the official PNJ repository record for Mpu Alit (2022), *Perancangan Sistem dan Optimasi Penyerapan Panas yang Hilang pada Waste Burner Menggunakan Konversi Uap Air Bertekanan Menjadi Penggerak Turbin Sebagai Penghasil Daya Listrik*, and its related full proceedings paper by Alit, Rahman, and Ibrahim (2022), *Pengaruh Nilai Bukaan Valve Terhadap Daya Yang Dihasilkan Oleh Turbin Uap Dalam Waste to Heat Energy System*, Prosiding Seminar Nasional Teknik Mesin, 12(1), 1223–1232. Full paper: https://prosiding.pnj.ac.id/index.php/sntm/article/view/174. Official thesis record: https://repository.pnj.ac.id/id/eprint/9228/.
- The paper describes a paper-waste incinerator/waste burner, 15 barg-design steam generator/superheater, and turbocharger used as a steam turbine. It measures steam pressure/temperature before/after the turbine and mass flow, then calculates turbine power as m_dot*(h_in-h_out). The peak calculated value is 421.011 W at 10 barg, 0.886 g/s, and 481 °C. The associated thesis abstract separately reports 37 W actual power; the accessible proceedings paper does not explain direct torque/speed or brake measurement. Do not conflate the steam-side calculated power with measured shaft output.
- This is a strong local Mechanical Engineering comparator for waste-burner → boiler/superheater → steam-turbine conversion. Fuel is paper waste with biodiesel auxiliary fuel, not WCO; the independent variable is turbine valve opening, not WCO temperature. The full thesis chapter PDF is restricted, but the conference paper is publicly accessible and fully inspected.
- Added Alit et al. (2022) to the claim-evidence matrix, gap-validation audit, source-search log, manuscript audit, and engineering/methodology reasoning. Added it as a candidate international addition for the revised Chapter II in quality/rrl-balance-audit.md, but did not change the current 8-local/7-international count or 31-entry bibliography because the manuscript has not yet been revised to the new shaft-output contract. Count the proceedings article and thesis as one project lineage.
- This source reinforces the need to directly measure shaft torque and speed. A steam enthalpy-drop calculation is not a measured shaft output. The project should not repeat the 421 W vs 37 W ambiguity; its primary result must come from a calibrated brake/dynamometer or torque transducer.
- Commits: matrix 77283443fcc4383eb2d7b4b69eafd98370176904; gap 0462073643d4397ba734b161f067348d6318b25c and 616f824d0f93d551c4cf9ae09a156c6889b55856; source-search log a21c872f30cdf9c9b08e35c7a2d80d89ba94cc76; RRL balance fbebad6e42dd215db3e818b86cadba2647ef79c8; engineering 07e643056a99692b44551c911e3b3cc9e8b1154b; manuscript audit 41afa92207d58ae502281bb396f0122988935617; context c658d77fe96fd9be3a39f90585fafa82fcab7992; master plan 21a650e6e717fdb119171eb35cfe7ca41687b73f.

## 2026-12-02 — International small steam-expander dynamometer comparator

- Located and fully inspected Weerasinghe and Hounsham (2017), *Small Engines as Bottoming Cycle Steam Expanders for Internal Combustion Engines*, Journal of Combustion, Article ID 1742138, DOI https://doi.org/10.1155/2017/1742138.
- The open-access paper tests small reciprocating and Wankel engines as steam expanders using a custom table-top dynamometer. It directly measures torque with an inline transducer, speed/crank angle with an optical encoder, steam inlet/outlet/cylinder pressure and temperature, and condensate mass/time. A reheater-based analyzer is used because exhaust steam is wet and P/T alone cannot establish quality. Tests use an industrial steam supply at 10–15 bar; these are not design targets for this project. The paper describes reciprocating expanders as relatively simple/high-torque but notes small-engine endurance limitations.
- Added this source to the claim-evidence matrix, gap-validation audit, source-search log, methodology recommendations, engineering plan, manuscript audit, and the candidate revised RRL list. It is an international mechanical-engineering/steam-expander comparator, not WCO combustion. It has not yet been added to the current manuscript or counted in the 8-local/7-international balance.
- The source supports the preliminary reciprocating-engine preference and, more importantly, direct torque/speed measurement. The project must report actual shaft power from a dynamometer/torque transducer, not equate steam enthalpy-drop calculations with shaft output.
- Commits: matrix 7bf7db4f71f5358d076a27da532533e59c0bf75b; gap 7348f3332f0318c0728da4ba2cec92cead16be72; RRL balance 35256a104b552721b42e628987d23d5f6b98d3da; engineering a03c5a0dfeb439745e684fcd4b58ade3f662d084; source log 9c5bbea447bb3b915440985c5ee0831c8974acf1; manuscript audit 4e7b673e8ecde1755f935a724e63cc837f862476; methodology 3f801376256334a6d982ab613127c40906fbf277; context 63c4982f85ef1c4c9767cb134df68747e7bbad0a; master plan 22a1e60212d14ea3a315aae271e94268a4394159.

## 2026-12-02 — Research budget dashboard and EARIST inventory uncertainty (issue #14)

- Added `quality/research-cost-estimate.md` and linked it from `README.md` and `quality/README.md`.
- The dashboard currently identifies ₱7,490 for one indicative WCO characterization bundle using published DOST-ITDI test fees, plus ₱3,250 for one temperature probe/indicator calibration allowance using published DOST-MIRDC rates. The identifiable subtotal is ₱10,740; a 15% reserve on that subtotal gives a **partial planning allowance of ₱12,351**.
- Explicitly excluded all unquoted prototype costs: boiler/pressure boundary, burner, WCO pump, steam expander, brake/dynamometer, pressure/flow/power instrumentation, fabrication, inspection/testing, transport, and consumables. The ₱12,351 figure is not an all-in budget.
- Public EARIST records show laboratory rehabilitation and planned equipment procurement but do not establish the current ME lab inventory, calibration status, serviceability, operating limits, or student access. CHED BSME laboratory requirements are not proof of current EARIST equipment. The cost register therefore includes an inventory checklist and marks availability unknown.
- Reconciled `PROJECT_CONTEXT.md` with the closed issue #13 decision: measured mechanical shaft power is the useful output; no generator; the WCO preparation train is fixed; full oil distillation is not a default process. The manuscript remains out of alignment and must be revised only after the gap/feasibility gates.
- Added issue #14 to Phase 00/03 of the master plan as an ongoing cost/inventory task. The estimate must be replaced by dated quotations and updated as actual institutional resources and design specifications are verified.
- Sources used: DOST-ITDI test fees (https://itdi.dost.gov.ph/technical-services-fees/testing-and-analysis/), DOST-MIRDC calibration fees (https://mirdc.dost.gov.ph/in-house-testing-services-2/), EARIST FY2026 Indicative APP (https://earist.edu.ph/wp-content/uploads/Indicative-Annual-Procurement-Plan-2026.pdf), EARIST 2020 annual report (https://earist.edu.ph/wp-content/uploads/annual_final2020.pdf), and CHED BSME PSG (https://www.cmu.edu.ph/wp-content/uploads/2023/07/CMO-PSG.-COE-Bachelor-of-Science-in-Mechanical-Engineering.pdf).
- **Verification:** Source links and arithmetic were checked against the published fee tables; no complete apparatus quote or current EARIST inventory was available. Issue #14 remains open pending inventory confirmation and full cost reconciliation.

## 2026-12-02 — New 2026 WCO-preheating / shaft-performance prior art

- Identified Saputro et al. (2026), *Fuel* 416, 138536, DOI 10.1016/j.fuel.2026.138536. The peer-reviewed paper tests D100/B25/B50 in a four-stroke diesel engine with preheating levels of 50–80 °C and analyzes torque, power, and BSFC using RSM.
- This is adjacent prior art for the general effect of preheating WCO-containing fuel on shaft-performance outcomes. It uses diesel/WCO blends and an internal-combustion engine, not raw WCO in an external-combustion boiler/steam-expander chain.
- The accessible publisher abstract has apparent anomalies: it reports an optimum of 1.07 °C despite the 50–80 °C treatment levels and values of 4489.51 kW/1612 Nm as printed. Full text/tables were not accessible; no numerical results are adopted.
- Updated the gap-validation audit, claim-evidence matrix, citation audit, source-search log, RRL balance audit, master execution plan, and manuscript audit. It is not counted in the current 8-local/7-international core RRL or 31-entry manuscript bibliography.
- **Disposition:** Generic novelty around preheating WCO-containing fuels to improve torque/power is defeated. The candidate gap must be restricted to the distinct external-combustion/boiler/steam-expander system, direct brake measurement, single-source raw WCO, and complete auxiliary-energy boundary, subject to full-text review and feasibility.

## 2026-12-02 — Refine partial budget for viscosity-temperature screening

- Rechecked the live DOST-ITDI test-fee listing and DOST-MIRDC calibration fee listing / Citizens Charter.
- Added sample-volume requirements to the cost register. The base ₱10,740 external-service subtotal contains one measurement per test and one temperature probe/indicator calibration allowance; it is not a complete characterization plan.
- Added a provisional three-point viscosity-screening scenario: two additional Brookfield measurements at ₱840 each (₱1,680 assumed add-on), producing a ₱12,420 service subtotal and ₱14,283 after a 15% reserve. The ₱840 per-temperature-point assumption requires ITDI confirmation; the fee listing specifies 1 L for Brookfield. The Cannon-Fenske alternative is listed at ₱600/200 mL, but raw-WCO method suitability and ASTM D445 scope require confirmation.
- Updated README dashboard, PROJECT_CONTEXT, and master execution plan; posted the refinement to issue #14. Both partial estimates still exclude all apparatus and unquoted equipment/fabrication/safety costs.
- **Sources:** https://itdi.dost.gov.ph/technical-services-fees/testing-and-analysis/ ; https://mirdc.dost.gov.ph/in-house-testing-services-2/ ; https://mirdc.dost.gov.ph/wp-content/uploads/2025/06/MIRDC_Citizens_Charter.pdf#page=62.

## 2026-12-02 — UTeM 2015 preheated-WCO engine thesis located

- Located the official UTeM institutional PDF preview for Fatin Afiqah Binti Johari (2015), *Prestasi dan Emisi Enjin Diesel Menggunakan Minyak Masak Terpakai Pra-Pemanasan Sebagai Bahan Api*, BME (Thermal-Fluid), Universiti Teknikal Malaysia Melaka.
- The abstract reports a single-cylinder diesel engine tested with preheated WCO at 176 °C; torque and brake power are measured under varying load, with BSFC and emissions. The WCO preheat appears fixed rather than varied during performance testing.
- The file is a 24-page preview, not the full thesis; it is pre-cutoff internal prior art and is not added to the current RRL or bibliography. It reinforces that preheated WCO has been used in engine experiments with measured brake output, but the conversion pathway is internal combustion rather than an external-combustion boiler/steam expander.
- Added to the gap audit, claim-evidence matrix, citation audit, and source-search log.

## 2026-12-02 — Conditional project budget and EARIST trainer discovery

- Consolidated the cost estimate in quality/research-cost-estimate.md (the duplicate quality/cost-estimate.md summary was removed). The current conditional estimate is ₱25k–₱45k if the full EARIST thermal-power trainer and key instruments are available; ₱40k–₱80k if a certified steam rig exists but instrumentation is incomplete; ₱150k–₱300k+ if no permitted pressure-rated steam rig is available. Working planning figure: ₱60k–₱90k pending equipment inventory. The ₱12,351 external-service baseline remains explicitly partial, not total project cost.
- Discovered EARIST's FY2023 Annual Procurement Plan, page 54, which lists a Thermal Power Plant Trainer for the Engineering Laboratories with ₱12,000,000 ABC including a ₱10,000,000 CHED grant and Q2/Q3 2023 procurement/delivery/acceptance schedule. The President's Corner also reports the ₱10M grant. Public records reviewed do not establish award, acceptance, commissioning, current operation, specifications, or BSME access; this is a potential asset only.
- Added public price references for pressure transmitters/gauges, industrial thermocouples, low-range force gauges, steam safety valves, DOST-ITDI WCO characterization fees, and ITDI NMD calibration fees. Added DOLE OSH Standards 2020 Rule 1160 boiler permit/design requirements and the safety-valve price risk. Pressure vessel, expander, installation, inspection, and permit costs remain quote-required.
- Added issue #15 to verify the EARIST trainer's status/access/specifications and the ME laboratory inventory. Added Phase 03.9 cost/equipment feasibility gate to the master execution plan. Closed issue #14 after posting the estimate and linking the remaining inventory blocker to #15.
- Updated README dashboard and quality index to point to the canonical research-cost-estimate.md. Deleted duplicate cost-estimate.md to avoid two competing budget sources.
- Commits: detailed cost estimate 2d41298303b20c76c1d981752667730c76ca46fe; README dashboard 1866a1936f6dc42e0b12e203c8519fe6e24bfb2e and cd2accf717c120ca8e670b8fa8159806262a201c; quality index ba9e91bc0056e1c58326894c56f2d3fb9ecb06e2; duplicate deletion b18c70d43b0f03ed2f5cf2e20653979c0c6a43f9; master plan 144245d692a46cfafb41cb1050adcd5cf8ccbe9d.

## 2026-12-02 — Polsri 2026 waste-oil forging-burner lineage identified

- Located four official Politeknik Negeri Sriwijaya Mechanical Engineering repository records: Riswanto (design), Rahmadi Saputra (fabrication), Alwan Hibrizi Rafif (testing), and Pandu Pangestu (used-oil/biosolar blend thermal performance).
- The abstracts describe one forced-draft, gravity-fed used-oil burner project for forging AISI 1018/ST41 steel. The test abstract reports 3 L, 30-minute runs, 2-minute infrared temperature readings, and ~896 °C maximum; the blend study reports 909.3 °C maximum for 70% used oil/30% biosolar.
- The feedstock is termed used oil; exact grade/source is not established as WCO. It is treated as adjacent waste-lubricant burner context, not WCO prior art. Four records are one lineage, not independent studies; no steam expander or shaft output is reported. Full texts were not retrieved.
- Added to unverified literature leads, gap-validation audit, claim-evidence matrix, source-search log, and manuscript audit. Excluded from core RRL and bibliography.

## 2026-12-02 — Cost evidence and EARIST asset lead indexed

- Expanded quality/source-search-log.md with the EARIST FY2023 Thermal Power Plant Trainer procurement-plan record, CHED grant announcement, public-status limitations, DOST-ITDI test fees, ITDI NMD calibration fees, and catalogue price checks.
- Updated quality/research-cost-estimate.md with the Rule 1160 permit/design implications, industrial steam safety-valve price references, ITDI NMD calibration fees, and conditional project-cost scenarios. Clarified that the ₱12,351 figure is a partial external-service allowance only; it is not the project total. The all-in budget remains dependent on the EARIST asset audit and PME-reviewed pressure/expander design.
- Updated README to link issue #15 for the EARIST trainer/lab inventory blocker. The canonical cost file is quality/research-cost-estimate.md; duplicate cost-estimate.md has been deleted.
- Commits: research cost estimate 2d41298303b20c76c1d981752667730c76ca46fe and 73a4f028c17e2b65e6a4f376a1885dde78840436; source log 88691e7bcfc0143bd58b575164f2c1d9a3eb6de4; README 4c5b642b0081d75effe1aa7bf771155ca84761e8; progress log 9debe514afdc38ab87d592b1d2bb6454e5272f55.

## 2026-12-02 — Full-text review of UNNES 2020 used-lubricant burner study

- Inspected Pratama et al. (2020), *Mekanika* 19(2), 95–103, DOI 10.20961/mekanika.v19i2.42378. The paper describes a pressurized used-lubricating-oil burner with compressor air, 0–4 bar gauge, K-type thermocouple, brass nozzle/jet, and a 2.8 L body/tank.
- The paper reports a 3.5 bar/1127 °C maximum but also says 3.5 bar is noisy and unstable; the aluminium-melting comparison used 1.5 bar, 22 kg aluminium, and 8 L oil in 57 minutes. It calls the test a WBT but substitutes aluminium melting for water boiling. The 2.8 L tank versus 8 L consumed and other pressure/temperature statements require caution.
- The fuel is used automotive/industrial lubricating oil, not WCO. The article is adjacent burner engineering context, not WCO/steam/shaft evidence. Companion Ramadhan & Basyirun (2020) and Hidayat & Basyirun (2020) papers may overlap in dataset/lineage; do not count as independent studies without verification.
- Added to gap validation, claim-evidence matrix, source-search log, and manuscript audit; excluded from the core RRL.

## 2026-12-02 — Shaft-power scale benchmark and blocking target decision (issue #16)

- Compared published miniature steam-expander specifications: Kinetics TH23 (5 W, 1200 rpm, ~1 kg/h saturated steam at 4 bar); ESSOM TH120 (~7 W reciprocating engine with mechanical brake); ESSOM TH130 (~10 W impulse turbine with mechanical brake); and ESSOM TH135/TH136 (~0.5/1.0 kW turbine trainers with ~100/200 kg/h boiler steam capacity).
- Found a 2022 PhilGEPS procurement notice for Aurora State College of Technology listing an approved budget of ₱9,523,809.52 for a complete thermal power plant with steam-engine trainer. This is a procurement ceiling for a full laboratory trainer, not an awarded price or comparable component quotation.
- These sources establish a large scale gap between 5–10 W miniature demonstrators and 0.5–1.0 kW trainer systems. None is a confirmed EARIST asset or current supplier quote.
- Opened issue #16 to ask whether 5–10 W is acceptable, whether a practical shaft load/minimum target is intended, or whether the agent should derive a technically justified target range. The target blocks expander/boiler/brake/instrument sizing and the full budget.
- Updated the cost register, README dashboard, PROJECT_CONTEXT, master execution plan, and shaft-power measurement plan. No manuscript/Typst source changed.
\n\n## 2026-12-02 — Expanded Japanese waste-oil fuel/power patent search\n\n- Inspected JP2007186574A / JP4829617B2 (2007/2011): WCO/fuel-oil blend heated at 50–120 °C to accelerate oxidation/polymerization, filtered to remove polymerized impurities, then used in a diesel engine. This is blend reforming/pre-treatment, not burner-inlet temperature testing or steam-expander output.\n- Inspected JP2004144073A / JP3816890B2 (2004/2006): waste-oil (edible/insulating/machine) plus diesel blend with flow-ratio control, emulsification, storage, and switching to a diesel engine/generator. It is not an external-combustion steam system and the waste-oil type is broad.\n- Added both patent families to the claim-evidence, gap-validation, and citation audits. They remain pre-cutoff internal prior art, not RRL sources.\n

## 2026-12-02 — Add Philippine 90 W steam-engine trainer benchmark

- Verified PhilGEPS Bid Notice 8555570 (Aurora State College of Technology, 2022). The single equipment set is a complete two-cylinder steam-engine trainer rated approximately 90 W at 2000 rpm, with band-brake dynamometer, digital torque/speed/power display, thermocouples, pressure gauges/transducers, throttling calorimeter, electrical power meter, DAQ, and condensate measurement. Boiler experiment pressure is approximately 350 kPa with a 400 kPa relief valve.
- The listed Approved Budget for Contract is ₱9,523,809.52 for the complete set; the notice is marked awarded, but the ABC is not the actual awarded price or a component quote. It is not an estimate for this student-built prototype.
- Added the 90 W benchmark to issue #16, the cost register, shaft-power measurement plan, PROJECT_CONTEXT, and master plan. This gives the researcher a Philippine institutional scale reference between 5–10 W miniature kits and 0.5–1.0 kW trainer plants.
- Source: https://notices.philgeps.gov.ph/GEPSNONPILOT/Tender/PrintableBidNoticeAbstractUI.aspx?refid=8555570.

## 2026-12-02 — MMSU localized dynamometer thesis lead and cost caution

- Found a third-party copy of a 2025 MMSU BSME thesis by Bacunot, Bregaña, Dela Cruz, and Galicia on a localized motorcycle dynamometer using a roller, Prony brake, load cell/HX711, RPM sensor, Arduino, and Excel logging.
- The copy lists ₱24,355 in materials/equipment cost, including a ₱1,200 load cell, ₱550 Arduino, ₱150 RPM sensor, and ₱100 HX711. This is not a quote or verified final expenditure and is not included in the project budget.
- The official MMSU OPAC record was not located. The third-party copy contains reviewer comments and unsigned approval dates; the Arduino code uses a 0.20 m torque arm while the results text describes a 1.0 m arm, an unresolved fivefold geometry discrepancy. The load-cell calibration factor is a placeholder.
- Added to unverified-literature-leads.md and research-cost-estimate.md as an internal Philippine-local design/cost lead only. Do not cite it in the RRL or adopt its cost until the final approved thesis and measurement geometry/calibration are authenticated.

## 2026-12-02 — Philippine torque/speed standards reviewed

- Reviewed PNS/BAFS PABES 302:2020 (four-wheel tractor methods of test) and PNS/BAFS 397:2024 (internal-combustion engine methods of test) as local measurement-quality benchmarks.
- PABES 302:2020 lists Prony brake as a dynamometer option, requires calibration by the official testing agency, and gives 1% measured-value accuracy for torque/speed and 1 °C for temperature. PNS/BAFS 397:2024 gives torque ±1% and speed ±0.5% accuracy. Neither standard applies directly to a steam expander.
- Added to shaft-power measurement plan, methodology recommendations, and source-search log. Adopt only as a target benchmark if feasible; do not claim formal compliance.

## 2026-12-02 — DOST testing/calibration route and EARIST trainer procurement lead

- Confirmed DOST-ITDI's Organic Chemistry Section tests fuels/petroleum products and its Physical and Performance Testing Laboratory performs product performance/load testing. A custom WCO-fired steam-expander performance test is not explicitly listed; capability must be confirmed in writing.
- Confirmed ITDI National Metrology Division published calibration fees for load cells/proving rings below 5 kN (₱5,800/direction), 0–20 bar pressure gauges (₱975), non-contact tachometers (₱800), and temperature devices. DOST-MIRDC's accredited scope includes torque transducers/meters, speed, pressure, force, weight, thermometry, and electrical instruments; it also offers in-plant calibration. DOST calibration/testing does not replace DOLE boiler permit/inspection or PME review.
- Found EARIST FY2023 APP p. 54: Thermal Power Plant Trainer for Engineering Laboratories, ₱12M ABC including ₱10M CHED grant, with Q2/Q3 2023 procurement/delivery milestones. No award/acceptance/commissioning evidence or technical specification was found in the public disclosures reviewed. It is a high-priority potential asset, not confirmed inventory. Researcher checking via issue #15.
- Updated cost register with conditional whole-project scenarios: ₱25–45k if trainer/instruments are usable; ₱40–80k if the steam rig exists but measurement package is incomplete; ₱150–300k+ if no permitted steam rig exists; working figure ₱60–90k pending inventory. Partial external-service estimates range ₱14,283–₱22,994.25 depending on required calibration. All are planning scenarios, not quotations.
- Responded to the researcher's question in issue #15 with the DOST capability split and the EARIST asset lead.

## 2026-12-02 — Expanded Polsri 2015 WCO mini steam-plant prior-art lineage

- Identified six official Politeknik Negeri Sriwijaya repository theses from one integrated 2015 mini steam-power-plant project: Erik Saputra (kerosene/WCO fuel blend), Mulyati (boiler air/fuel ratio), Putri Mutiara (condenser exergy/fouling), Daneswari (plant/turbine configuration), Yudda (turbine control-valve opening), and Maulia (furnace/flame temperature).
- Saputra's abstract tests kerosene/WCO ratios 60:40, 70:30, and 80:20 and reports 80:20 optimum, 40.55% efficiency, and 7.692 J/s power. Yudda reports max generated power 1.321/1.031/0.767 kW at 90/60/30% valve opening; whether this is shaft or generator/electrical output is unclear. Other theses use diesel and examine subsystems of the same plant.
- This is a pre-cutoff Indonesian project lineage, not six independent prototypes. It defeats broad claims of first WCO-blend mini steam plant or first boiler–turbine integration, but does not establish raw-WCO-only firing, controlled burner-inlet temperature, direct brake/shaft measurement, or auxiliary-inclusive efficiency. Full texts are partly restricted.
- Added to unverified-literature-leads, gap-validation, claim-evidence, citation, source-search, and manuscript audits; not included in current RRL/bibliography.

## 2026-12-02 — ISAT U local measurement-apparatus catalogue cluster identified

- The official ISAT U undergraduate-thesis catalogue lists 2017 diesel/gasoline engine test beds, 2019 diesel/gasoline engine-generator performance test apparatus, 2018 dead-weight tester, 2018 Saybolt T-second viscometer, 2018 flash/fire-point apparatus, and 2019 vacuum-gauge calibration apparatus.
- These are strong Philippine-local candidates for Chapter III measurement and apparatus context, but only catalogue records were found; no public abstracts/full texts were located. No technical claims are attributed and they are not counted in the core RRL.
- Added to unverified-literature-leads, claim-evidence matrix, RRL balance audit, source-search log, PROJECT_CONTEXT, and researcher verification checklist. Issue #17 tracks optional retrieval if the researcher has access.
\n\n## 2026-12-02 — JP2006097671A reformed WCO/lubricant power-generation patent reviewed\n\n- Inspected full Google Patents publication JP2006097671A (published 13 April 2006; inventor Takamine Tsukamoto). It describes temperature-controlled blending of WCO and waste lubricating oil, pyrolysis/gasification, catalytic reforming, condensation and impurity removal to produce a reformed fuel. The publication expressly names steam boilers and steam turbines as possible power-generation prime movers.\n- This is pre-cutoff patent disclosure, not experimental validation. It uses a reformed WCO/lubricant mixture rather than raw WCO and reports no controlled burner-inlet temperature, direct brake/shaft measurement, or fuel-to-shaft efficiency results.\n- Added to claim-evidence, gap-validation, citation, and manuscript audits as conceptual prior art.\n\n\n## 2026-12-02 — Di Fraia 2020 straight-WVO CHP/engine prior art located\n\n- Verified publisher and institutional records for Di Fraia et al. (2020), *Energy Conversion and Management* 211, 112763, DOI 10.1016/j.enconman.2020.112763. The paper uses straight WVO after mechanical pretreatment in an internal-combustion engine campaign and uses those data to assess CHP for a real wastewater treatment plant.\n- Publisher snippets report higher specific fuel consumption than diesel and similar exhaust temperature at equal load. The full journal PDF is restricted; no torque/power values or unverified test details are adopted.\n- Added as adjacent WVO-to-engine/CHP prior art in gap validation, claim-evidence, source-search, and manuscript audits; not included in core RRL because full-text claim inspection is unavailable and it is not an external-combustion steam-expander system.\n

## 2026-12-02 — Derive minimum shaft-power target (issue #16)

- Researcher selected option 3: derive a technically justified target range rather than selecting a commercial trainer rating by default.
- Compared the Kinetics TH23 5 W reciprocating engine (1200 rpm; stated 1 kg/h steam at 4 bar), ESSOM TH120 7 W reciprocating engine (2000 rpm; mechanical spring-balance brake), ESSOM TH130 10 W impulse turbine, and ASCOT's PhilGEPS 90 W/2000 rpm steam-engine trainer specification with band-brake/torque-speed instrumentation.
- Recommended 50 W minimum sustained brake power and a 50–90 W design/validation envelope, pending researcher approval and verification of an actual expander/facility. At 1000–2000 rpm, the range requires approximately 0.24–0.86 N·m; with a 100 mm reaction arm this corresponds to approximately 2.4–8.6 N. A calibrated 0–20 N force sensor with ≤0.01 N resolution is a plausible starting range, not a selected instrument.
- Explicitly rejected linear steam-consumption extrapolation as a boiler design basis: TH23's 1 kg/h at 5 W gives only a rough 10–18 kg/h screening extrapolation, while TH120's 7 kg/h is boiler equivalent evaporation/capacity, not a stated engine consumption rate. Actual expander steam map or qualified pilot measurement is required before boiler-duty/fuel-rate selection.
- No component or operating pressure selected. Vendor pressures are reference conditions only. The DOST/PME/DOLE and EARIST inventory dependencies remain.
- Sources: Kinetics TH23 specification; ESSOM TH120 official page; PhilGEPS ASCOT Ref. 8555570. No manuscript source was changed; Typst CI was not required for this engineering-plan update.

## 2026-12-02 — TUP–Visayas Tesla-turbine adjacent prior-art lead

- Exact-title and TUPV-domain searches located only a third-party Scribd copy of a March 2026 thesis titled *Development of a Steam Driven Tesla Turbine for Mechanical Engineering Laboratory*; no official institutional repository record/full text was located.
- The copy describes a rice-husk rocket stove, copper-coil flash boiler, accumulators, and Tesla turbine; reports pressure, temperature, and RPM over three runs, but no shaft torque, brake/dynamometer load, measured mechanical power, steam mass flow/quality, or fuel-to-shaft efficiency. The copy contains program/author-name inconsistencies.
- Recorded as an unverified Philippine adjacent prior-art lead in the unverified-literature register, gap audit, source-search log, claim-evidence matrix, and manuscript audit M-74. Excluded from RRL and bibliography; no technical claim treated as authenticated. Do not use the reported transient 60 psi as a pressure-design benchmark.
- Gap implication: do not claim no local student biomass-fired steam-turbine prototype exists; the remaining proposed contribution is WCO-specific and depends on controlled inlet temperature, mass flow, and directly measured brake/shaft output.

## 2026-12-02 — Researcher sets ₱50,000 hard budget ceiling

- Researcher instructed that total project budget must not exceed ₱50,000 (issue #16). Until clarified, the cost model conservatively treats this as an all-in cap including tests, calibration, transport, consumables, fabrication, inspection, and safety-related services.
- Superseded the former ₱60,000–₱90,000 working planning figure. The only presently plausible scenario is an approved, operational institutional steam rig, expander, brake/dynamometer, and major instruments supplied in-kind; partial-instrument and no-rig scenarios must be reduced to ≤₱50,000 or rejected.
- The 50 W minimum / 50–90 W target recommendation is conditional on this in-kind facility and remains pending researcher approval. If safe pressure equipment and measurement cannot be provided within the cap, return a feasibility/pivot decision; do not compromise safety, inspection, or calibration.
- ITDI's official service description confirms physical/performance testing and load testing of construction/heavy equipment, and MIRDC confirms calibration services for torque, force, pressure, speed, temperature, and electrical instruments. Neither published scope expressly confirms an integrated WCO-fired steam-expander performance test; a written capability assessment is required before budgeting it as a DOST-hosted test.

## 2026-12-02 — Researcher reduces hard budget ceiling to ₱40,000

- Researcher clarified the total available budget is ₱10,000 per member × four members = **₱40,000 maximum**. This supersedes the earlier ₱50,000 ceiling.
- Treat ₱40,000 as an all-in ceiling, including testing, calibration, transport, fabrication, consumables, inspection, and safety services unless explicitly clarified otherwise.
- The earlier ₱25,000–₱45,000 best-case scenario is only partly compatible; actual dated quotes must prove a complete all-in total ≤₱40,000. The ₱40,000–₱80,000 under-instrumented scenario has no headroom and is not accepted as-is. A new pressure-system build is infeasible under the cap.
- The 50 W minimum / 50–90 W target remains conditional on in-kind access to a permitted rig and measurement chain. If the safe integrated test cannot be achieved under the cap, return a feasibility/pivot decision instead of exceeding the budget or compromising safety.

## 2026-12-02 — Replace fixed shaft-power target with 2× budget-constrained maximization (issue #16)

- Researcher instruction: target the highest possible sustained shaft power allowed by the budget, with a budget safety factor of 2.
- Pending clarification, interpreted the rule conservatively as a **₱20,000 maximum base-case all-in estimate**, multiplied by 2 to remain within the **₱40,000 absolute all-in ceiling**. Applied the factor to the complete project cost, including testing, calibration, transport, fabrication, consumables, inspection, and safety services.
- Superseded the prior 50 W minimum / 50–90 W envelope. It remains historical screening work only and is no longer a target or minimum.
- The provisional three-point characterization + one temperature-channel allowance is ₱14,283 including its 15% reserve, leaving ₱5,717 within the base-case ceiling for all other costs. The expanded calibration scenario of ₱22,994.25 already exceeds the base-case ceiling; it cannot be used without in-kind calibration or a reduced, validated service package.
- Updated README dashboard, cost register, engineering shaft-power plan, PROJECT_CONTEXT, master execution plan, and researcher verification notes. No manuscript/Typst source changed.
- The new output target must be derived from a verified in-kind expander/boiler/brake/instrument chain, its actual steam-consumption map or qualified pilot data, safe continuous operation, direct torque/speed measurement, and a complete risk-adjusted bill of materials. No linear scaling from miniature trainer ratings and no assumed free EARIST equipment.
- Remaining blockers: issue #15 facility/inventory verification; confirmation that the intended safety-factor interpretation is correct; actual quotations and the PME/DOLE pressure-equipment route. If no safe configuration fits the ≤₱20,000 base estimate, return an explicit infeasibility/pivot recommendation rather than compromising safety or measurement validity.

Commits: README `b3d95967055d4b034574dc1243bc68c1bcb8eb0f`; cost register `ebb869d437ebba8e6a9770f9f2df4d460f265958`; engineering plan `4087824b25b0af1262834627bc1576d8e97d62e1`; project context `632ff9d8351d6daf1b5b530bba9c2c15047325be`; master plan `47d30c9e2ffa0326b6d4fa57acbbe96435bdb2f5`; researcher verification notes `7b3e44b7b6acc426874271d14e683bcb30ce1898`.

## 2026-12-02 — DOST calibration alternatives checked under the 2× budget rule

- Checked the current official ITDI NMD and MIRDC calibration/service pages.
- ITDI NMD lists ₱1,300 comparative calibration for push-pull gauges/dynamometers/low-accuracy force transducers below 0.2 kN, compared with ₱5,800 per direction for an ISO 376 load cell/proving ring below 5 kN. The low-cost category is explicitly low-accuracy and is not assumed adequate for the expected low brake-reaction forces; exact sensor/range/uncertainty acceptance must be confirmed.
- MIRDC lists ₱1,950 for a single-direction torque meter, ₱700 for a tachometer, ₱1,450 for a 0–200 °C thermocouple probe/wire, and ₱1,800 for a temperature indicator. These are alternative fee references, not proof that every torque transducer/load cell is covered.
- MIRDC in-plant calibration requires customer-provided air-conditioned transport for staff and standards plus a competent operator; published in-plant fees include ₱2,000 within Metro Manila and ₱3,000 outside Metro Manila. For removable instruments, compare lab drop-off with on-site service.
- Updated cost register and source-search log; added the findings to issue #15. No calibration category was selected without the actual sensor specification and uncertainty requirement.
- Sources: ITDI NMD fees https://itdi.dost.gov.ph/technical-services-fees/nmd-calibration-fees/ ; MIRDC in-house https://mirdc.dost.gov.ph/in-house-testing-services-2/ ; MIRDC in-plant https://mirdc.dost.gov.ph/in-plant-services/.

## 2026-12-02 — Sumarna et al. (2026) closed-steam thermal-core study inspected

- Located and inspected the publisher PDF for Sumarna, Ramadhoni, Ramadhanis, Bramanduta, and Ausnah (2026 online; AJARCDE Vol. 11 No. 1, 2027), DOI 10.29165/ajarcde.v11i1.1479.
- The paper explicitly identifies its fuel as used lubricating oil, not WCO. It varies pressure in a sealed steam-filled thermal core positioned in a pool-combustion flame (1.0, 1.5, 2.0 bar) and reports flame/core temperature, 120 g fuel burn time, burning rate, and qualitative flame stability.
- It does not generate/deliver useful steam, drive a steam expander, measure shaft torque/speed/power, or evaluate fuel-to-shaft efficiency. The authors state that heat flux, temperature distribution, and transient thermal behavior were not measured. Table 1 has a blank first pressure cell despite text identifying 1.0 bar; no uncertainty/calibration analysis is provided in the inspected methods/results.
- Gap effect: this is adjacent prior art for a closed steam thermal core in waste-lubricating-oil combustion, not WCO-fired boiler-to-shaft performance. It does not change the configuration-specific candidate gap. Its pressure/temperature values are not design guidance.
- Kept out of the lean RRL and manuscript bibliography; added to the claim-evidence matrix, gap-validation audit, citation audit, and source-search log as full-text internal prior art. No manuscript source changed.
- Official sources: publisher page https://ajarcde-safe-network.org/index.php/index.php/ajarcde/article/view/1479 ; PDF https://ajarcde-safe-network.org/index.php/index.php/ajarcde/article/download/1479/1164/6130 ; SINTA profile https://sinta.kemdiktisaintek.go.id/journals/profile/9181.

## 2026-12-02 — Full-text review of three used-lubricating-oil steam/flow-control papers

- Inspected Mafruddin et al. (2022), DOI 10.24127/trb.v11i2.2336: waste motor-vehicle lubricating oil, 150 W blower, heated-water steam injection, and varied air velocity/steam-hole count. It reports 605.6 °C and 10.91% stove efficiency at 10 m/s and 10 holes. Steam is a combustion aid, not useful steam output; no WCO or shaft output.
- Inspected Firiski et al. (2024), DOI 10.26740/jrm.v9i03.65130, plus the related 2025 UNESA D4 thesis record. The article explicitly uses used Honda AHM MPX2 10W-30 lubricating oil. A water-filled L-pipe supplies 2.5 bar steam through 8/9/10 holes to assist combustion; a 1 L open-vessel boiling test is reported. No WCO or useful steam-to-shaft output. The PDF contains inconsistent replicate averages/abstract/graph/conclusion, unit/arithmetic errors, and an unreliable pressure-vessel thickness calculation. Do not use its pressure or calculations as design guidance.
- Inspected Hafid et al. (2026), DOI 10.37373/jttm.v7i1.2094: SAE 10W-40 waste lubricating oil, three-burner stove, 150 W blower, valve openings 30°/35°/40°, volumetric fuel-consumption measurement, and K-type temperature measurement. The study reports over-fueling/soot/unstable flames at 40° and a practical compromise at 35°. AFR is inferred, HHV assumed, and no uncertainty/calibration analysis is reported.
- All three are full-text internal adjacent prior art, not WCO studies and not steam-to-shaft systems. They are excluded from the lean core RRL/bibliography. Their relevance is limited to steam-assisted combustion, fuel-flow control, and over-fueling hazards.
- Added to claim-evidence matrix, gap-validation audit, source-search log, and citation audit. No manuscript source changed.

## 2026-12-02 — ITDI CED boiler and external MOA route verified

- Found ITDI's FY2025 1st-semester Procurement Monitoring Report entry for a horizontal fire-tube steam boiler: ₱1,500,000 ABC and ₱1,075,000 contract cost. The official ITDI Notice to Proceed page lists the supply, delivery, installation, and commissioning of the boiler by System Processor and Construction Corporation. Its exact pressure/capacity specification, current commissioning/serviceability, and outside-student access remain unverified.
- ITDI Citizen's Charter 2025 confirms that CED offers external R&D technical services through MOA and standardized fees; standardized services include academe and all customer types. MOA fees depend on personnel hours, equipment depreciation/maintenance, utilities, supplies, and remittances; the schedule lists a 20% student discount.
- CED's official expertise includes alternative/renewable fuels, energy systems, and equipment prototypes for scale-up. CED contact: local 2216, ced@itdi.dost.gov.ph.
- This makes ITDI CED a high-priority alternative to EARIST for boiler/combustion-side collaboration, but it does not establish a steam expander, brake/dynamometer, torque-speed instrumentation, or permission for the integrated test.
- Added the route and formal inquiry questions to issue #15; updated cost register, source-search log, README dashboard, PROJECT_CONTEXT, and researcher verification notes. No outreach was made and no ITDI asset is treated as free/in-kind.
- Official sources: FY2025 PMR https://itdi.dost.gov.ph/images/BidsandAwards/ProcurementMonitoringReport/2025/ITDI-Submission_of_FY_2025_1st_Sem_PMR.pdf ; NTP https://itdi.dost.gov.ph/work-with-us/bids-and-awards/notice-to-proceed/ ; Citizen's Charter 2025 https://itdi.dost.gov.ph/images/CitizenCharter/ITDICC03262025.pdf ; CED contact https://itdi.dost.gov.ph/what-we-do/research-and-development-2/chemicals-and-energy-2/cae-contact-us/.

## 2026-12-02 — ITDI CED MOA timeline/scope risk verified

- Read the CED external-services workflow in ITDI Citizen's Charter 2025, pp. 302–307.
- CED MOA services are available to individuals, academe, NGOs, and other customers. The process requires a letter of intent and six original MOA copies, a scope meeting, proposal/MOA preparation and review, signing, payment, notarization, and service execution.
- The published total processing time is 152 days (e-payment/manual), including 132 days for service conduct; the service activity can be modified by agreed scope/client request. This is a substantial schedule risk and requires a scope-specific timeline from CED.
- The standardized-fee CED route is open to academe/all customers but does not list a boiler/steam-expander performance test. A custom integrated test likely requires an MOA. The fee formula includes staff hours, equipment depreciation/maintenance, utilities, supplies, a 15% direct charge on client direct cost, and 12.5% ITDI remittances; a 20% student discount is listed.
- Updated issue #15 and the cost/source-search records. ITDI remains a potential high-value facility partner, not a confirmed or free resource. The base-case ≤₱20,000 / risk-adjusted ≤₱40,000 budget and schedule feasibility remain unresolved.

## 2026-12-02 — Mini steam-engine power/torque literature audit

- Reviewed Yani et al. (2018), TURBO 7(1), DOI 10.24127/trb.v7i1.711: LPG-fired mini boiler/piston engine/generator; reports 0.15 W electrical and 60 psi, but no torque, steam flow, heat input, or energy balance; pressure-temperature and load/no-load reporting are inconsistent.
- Reviewed Chore et al. (2017), IJAIE 7(6): modified stepper/Tesla-style mini turbine, tabulated 39.52 W brake power at 2,000 rpm and 31.16 kg/h steam, but abstract claims 0.217 N·m at 30,000 rpm (~681 W); design flow 2 g/s conflicts with test data and a 3 kW heater cannot sustain the stated steam enthalpy flow. Additional unit/calculation inconsistencies make the source low-confidence; do not use its power as a target.
- Reviewed Marbun et al. (2025), SINTA 4, DOI 10.56862/irajtma.v4i2.204: Robinson engine at 0.5–2.5 bar; reports 6.1 W electrical at 975.6 rpm, but no torque, direct shaft power, steam flow, or fuel/heat input.
- Gap effect: miniature steam expanders and low-pressure steam-to-electricity systems are prior art. The available small-scale literature does not provide a reliable continuous shaft-power map for the intended integrated WCO system. Do not claim first miniature steam plant/steam engine/shaft power measurement. The maximum output must come from the verified accessible expander's actual rated map or qualified direct test.
- Added to the claim-evidence matrix, gap-validation audit, source-search log, and citation audit; reported to issue #16. No wattage target was selected.

## 2026-12-02 — PNJ/Badak LNG waste-burner steam-turbine system audited

- Retrieved the official full proceedings paper by Alit, Rahman & Ibrahim (2022), Prosiding Seminar Nasional Teknik Mesin PNJ, pp. 1223–1232, on valve-opening optimization in a waste-to-heat steam-turbine system.
- The system uses a paper-waste incinerator/furnace, steam generator, superheater, turbocharger-based steam turbine, and generator. Design parameters: 15 barg steam-generator pressure, 4 L batch water, 15 kg/h paper/waste feed, and 1 L/h biodiesel feed. Valve tests report 7–11 barg inlet, 398–515 °C, 0.742–0.902 g/s; the optimum 10 barg/0.886 g/s condition is reported as 421.011 W.
- The 421.011 W is calculated from mass flow × enthalpy drop, not measured shaft torque × rpm. The proceedings paper reports no dynamometer/torque/rpm or measured electrical output. A related PNJ thesis abstract reports 37 W “actual power” at the same condition, but technical chapters are restricted and its measurement method is unverified.
- A related PNJ thesis describes a waste-burner hybrid steam generator/steam ejector using biodiesel produced from used cooking oil. The Alit/Raden/Jerry records likely form one Badak LNG/PNJ project lineage; do not count them as independent replications until the apparatus/data lineage is authenticated.
- Gap effect: waste-burner steam-turbine generation and valve/steam-flow optimization are prior art, as is WCO-derived-biodiesel use in a waste-burner hybrid steam generator. Do not claim first waste-burner steam turbine or first WCO-derived-biodiesel steam-power system. The candidate contribution remains raw WCO direct firing, controlled measured WCO inlet temperature, direct brake/shaft measurement, and auxiliary-inclusive fuel-to-shaft efficiency.
- Added to the claim-evidence matrix, gap-validation audit, source-search log, citation audit, README, PROJECT_CONTEXT, and issues #11/#16. No manuscript source changed.

## 2026-12-02 — Facility-route decision and ITDI boiler award cross-check

- Rechecked ITDI's official procurement pages. The Notice of Award page lists the horizontal fire-tube steam boiler awarded to System Processor and Construction Corporation; the Notice to Proceed page lists the supply, delivery, installation, and commissioning. This strengthens the procurement record beyond the previously noted PMR/NTP evidence, but does not prove present commissioning, serviceability, rated pressure/capacity, or external-student access.
- Checked the ITDI Citizen's Charter distinction between external CED services and internal facility use. The internal facility/equipment-use service is G2G and limited to ITDI employees/officials. The standardized external CED fee list does not include an integrated boiler/steam-expander test; a custom academic test likely needs a negotiated external service/MOA, with a published 152-day workflow and scope-dependent fees.
- Applied the researcher's instruction to choose the easiest practical route: EARIST internal ME-lab inventory check first (potential in-kind access), ITDI CED initial email inquiry as parallel/fallback before any formal MOA.
- Prepared ready-to-edit EARIST and ITDI inquiry drafts in `quality/facility-inquiry-drafts.md`; added the file to the README and quality index. No email or formal request was sent, and no facility is treated as available.
- Updated issue #15 with the selected route and new procurement evidence. Updated issue #16 to make the final optimization objective authoritative: maximize measured sustained shaft power under the ₱40,000 all-in ceiling and conservative 2× rule (base-case ≤₱20,000). The former 50 W/50–90 W target is superseded.
- Budget feasibility remains unproven: the ₱14,283 partial service allowance leaves ₱5,717 for every other base-case cost; the ₱22,994.25 expanded service scenario exceeds the base-case limit. A numerical maximum shaft power cannot be selected until a safe accessible expander/boiler/brake chain and its continuous torque-speed/steam-consumption envelope are verified.

## 2026-12-02 — Shaft-power optimization decision closed

- Formalized the researcher's instruction as a constrained optimization in `engineering/shaft-power-measurement-plan.md`: maximize sustained brake power over the verified continuous expander/load envelope, subject to base-case all-in cost ≤₱20,000 (2× risk-adjusted ≤₱40,000), calibrated torque/speed measurement, brake heat rejection, institutional permission, and PME/DOLE safety constraints.
- Specified synchronized instantaneous torque × speed calculation before run averaging; multiplying separate mean torque and mean speed can be biased when both channels fluctuate.
- The numerical maximum remains unidentifiable until issue #15 verifies the actual boiler/expander/brake/instrument chain and its continuous torque-speed/steam-consumption envelope.
- Cost sensitivity: a trimmed candidate characterization/calibration allowance is ₱13,248 including a 15% reserve, leaving ₱6,752 for all other base-case costs. It remains a partial allowance and does not make a purchased pressure-system configuration feasible.
- Updated the engineering plan, cost register, README dashboard, and PROJECT_CONTEXT. Issue #16 is closed as the optimization objective and derivation method are now recorded; issue #15 remains the sole open researcher-side facility blocker.

## 2026-12-02 — Major pre-cutoff WCO steam-engine patent located

- Targeted patent searching located Thillen/Phoenix Power Group, WO2012178081A1 (priority 2011-06-22; published 2012-12-27), *External combustion steam engine electrical generator*, with US family US20130001957A1/US9488367B2.
- The specification expressly lists WCO as a possible fuel and describes a pump/filter/preheater (120–160 °C), atomizer/compressor, combustion chamber, coiled steam generator, multi-piston steam engine, crankshaft, condenser/working-fluid recirculation, and shaft-coupled generator/tachometer.
- This is a strong architectural prior-art disclosure, but not experimental proof: no WCO-specific controlled trials, measured torque/dynamometer shaft-power curve, repeatability, uncertainty, or auxiliary-inclusive energy balance. Patent assertions of ≥6 kW and 200–300 psi / 450–600 °F are not accepted as validated performance data.
- Cross-check exposed a material miscitation in Panadare & Rathod (2015): the review cites EP2159212A1 (Rohm and Haas, 2010) for the external-combustion WCO generator, but that patent is for glycerol purification. The review's descriptive passage appears to correspond to WO2012178081A1; the primary patent is used for the audit.
- The integrated WCO-capable external-combustion steam-engine architecture is not novel. The remaining candidate contribution is a narrow empirical experiment on controlled measured WCO inlet temperature versus direct brake/shaft power and fuel-to-shaft performance with auxiliary energy accounted for. No first-system claim is permissible.
- Added the patent and review miscitation to gap-validation, claim-evidence, citation, source-search, and manuscript audits; updated PROJECT_CONTEXT, master execution plan, and README dashboard. Manuscript remains unchanged because its steam-as-final-output scope is still inconsistent and facility feasibility remains open.

## 2026-12-02 — Earlier waste-oil Rankine patent cross-check

- Followed patent citations and located Bassett, *Waste oil electrical generation systems*, US8344528B2 (priority 2009-07-01; published 2013-01-01), with PCT family WO2011003032A2 (published 2011-01-06).
- Its specification defines environmentally hazardous waste oils to include vegetable oils and similar oils used in the food industry. It discloses atomization/preheating, working-fluid vaporization, Rankine/external-combustion heat engine, mechanical work output, condenser/condensate recirculation, and generator coupling; dependent claims include steam turbine and piston/crankshaft prime movers.
- No WCO-specific controlled trial, direct torque/dynamometer data, measured shaft-power curve, uncertainty, or auxiliary-inclusive fuel-to-shaft balance is reported.
- Together with WO2012178081A1, this makes the integrated waste/food-oil-fired steam-to-mechanical-power architecture unequivocally pre-disclosed. The candidate research gap is only empirical controlled WCO inlet-temperature effects on direct brake/shaft power and fuel-to-shaft performance. Both patents remain internal prior art, not core RRL/bibliography.
- Updated gap, claim-evidence, citation, source-search, manuscript, project-context, master-plan, and README audits. The manuscript remains unchanged pending facility and Phase 04 gates.

## 2026-12-02 — Adjacent 2026 preheated WCO/diesel engine study screened

- Located Saputro et al. (2026), *Fuel* 416, 138536, DOI 10.1016/j.fuel.2026.138536, a peer-reviewed study of D100/B25/B50 in a four-stroke diesel engine with 50–80 °C preheating and RSM analysis of torque, power, and BSFC.
- Full text was not accessible. The abstract contains apparent inconsistencies (1.07 °C optimum despite 50–80 °C treatments; 4489.51 kW / 1612 Nm at 2779.57 rpm). No numerical results are repeated.
- It is an adjacent internal-combustion/blended-fuel methodology comparator, not raw-WCO external combustion/steam-expander prior art. Retained outside the core RRL pending full-text inspection and comparison; it does not close the narrowed gap.
- Added to source-search, claim-evidence, and gap audits.

## 2026-12-02 — WCO-to-shaft prior-art and dynamometer-method follow-up

- Inspected the full open-access article by Cho, Fukushima, Kim, Wang, and Sato (2018), *Environmental Systems Research*, 7, Article 1, DOI 10.1186/s40068-017-0104-7. It tests diesel with 15% waste rapeseed cooking oil/additive on a Yanmar L40ASS engine with a Toyodenki MB302/5-BD dynamometer; speed is held near 3600 rpm, load is manually controlled, torque and speed are measured, and one-minute samples are recorded over 90-minute runs.
- Recomputed the paper's reported mean torque and brake-power values. The printed 48.5 N·m and 31.8 N·m at 3600 rpm imply 18.28 kW and 11.99 kW, respectively, not the reported 0.93 kW and 0.61 kW. The torque unit/scale or reporting basis is unresolved; numerical results are not adopted. Added M-78 (S2) and recorded it only as an internal qualitative dynamometer-method comparator, not a core RRL study.
- Rechecked the *Fuel* publisher page for Saputro et al. (2026). Search-indexed publisher excerpts add that B25 at 50 °C reportedly matched diesel torque/power, preheating above 80 °C reportedly reduced performance due to early ignition, and torque error bars reflect three repeated measurements. The full article PDF/figures/tables remain inaccessible; the 1.07 °C optimum and 4489.51 kW / 1612 N·m values remain unusable pending full-table verification.
- Updated quality/claim-evidence-matrix.md, quality/citation-audit.md, quality/gap-validation-audit.md, quality/manuscript-audit.md, quality/rrl-balance-audit.md, quality/source-search-log.md, quality/master-execution-plan.md, and the README dashboard. The 8-local/7-international core RRL count and manuscript were not changed.
- Sources: Cho et al. (2018), https://link.springer.com/article/10.1186/s40068-017-0104-7 ; Saputro et al. (2026), https://doi.org/10.1016/j.fuel.2026.138536.

## 2026-12-02 — Polsri 2015 design thesis and WCO steam-recovery patent audit

- Re-verified the official Politeknik Negeri Sriwijaya record for Erik Saputra (2015), eprints.polsri.ac.id/1990. The repository classifies it under Chemical Engineering, not Mechanical Engineering. The abstract describes the method as literature study and design, compares kerosene/WCO blend scenarios 60:40, 70:30, and 80:20, and reports 40.55% efficiency and 7.692 J/s for the 80:20 kerosene/WCO case. It also ambiguously refers to a fixed 5 L diesel-fuel volume. This is design/calculation-level prior art; the abstract does not establish a physical experiment, direct shaft measurement, or validated output value.
- Confirmed the distinction between Yudi Saputra (2014), a WCO/kerosene oil-stove thesis, and Erik Saputra (2015), the mini-steam-plant design thesis. They are separate records and must not be conflated.
- Inspected US6694928B2 full text: filtered mixed-origin WCO is trialled in an oxygen-enriched compression-ignition engine at 10.5 kWe/5% oxygen enrichment; the disclosed system uses engine exhaust to raise steam for a steam turbine/generator (claims 15–16). This is a strong WCO-to-power/steam-recovery prior-art boundary, but not a WCO-fired external burner/boiler-to-expander experiment.
- Inspected JP2006097671A and JP2007291248A full texts. Both are distinct pre-cutoff applications by Takamine Tsukamoto: one thermally reforms WCO/waste-lubricant blends by pyrolysis/gasification/catalytic reforming; the other sieves/separates WCO near 90 °C and blends it with separately treated waste lubricant. Both propose external steam-boiler/steam-turbine power-generation use; neither reports the proposed raw-WCO inlet-temperature/direct shaft-brake experiment.
- Updated M-63, M-71, the claim/evidence matrix, gap audit, citation audit, unverified leads, source-search log, master execution plan, and README dashboard. No current RRL rows or manuscript content were changed.
- Official source records: https://eprints.polsri.ac.id/1990/ ; https://patents.google.com/patent/US6694928B2/en ; https://patents.google.com/patent/JP2006097671A/en ; https://patents.google.com/patent/JP2007291248A/en .

## 2026-12-02 — Researcher challenge to default statistics plan (issue #19)

- Researcher asked why statistics were being used to answer the research question when the outcomes are computable. Clarified that brake power and fuel-to-shaft efficiency are computed from measured torque/speed, fuel mass flow, LHV, and auxiliary power; ANOVA does not calculate these quantities.
- Separated engineering calculations from optional inferential analysis. Primary reporting is now per-run calculated outputs, individual run values, descriptive repeatability, propagated measurement uncertainty, response plots against actual measured WCO inlet temperature, and absolute/percentage changes with uncertainty.
- Formal inference (regression/group comparison) is conditional only if the final question requires population-level generalization and independent-run replication/design supports it. Removed default ANOVA, Bonferroni/Holm, and generic power-analysis/sample-size requirements from the planning recommendation. Repeated sensor readings within one run remain non-independent.
- Recorded M-81: the existing manuscript still contains outdated steam-generation-rate hypotheses and an overprescriptive statistical section tied to the former scope. It will be revised as one coherent scope/method change after Phase 04 and facility gates, not patched in isolation.
- Updated quality/methodology-recommendations.md, PROJECT_CONTEXT.md, quality/master-execution-plan.md, quality/manuscript-audit.md, and the README dashboard. The current Typst manuscript was not edited.

## 2026-12-02 — Shukla et al. (2022) WCO preheat/engine-output prior-art review

- Located and inspected the publisher record and author-uploaded full text for Shukla, Dutta, Bardalai, and Dutta (2022), DOI 10.4273/ijvss.14.2.04. The study uses Tezpur University canteen WCO, overnight settling/filtration, 10/20/30% diesel blends, and an exhaust-gas shell-and-tube heat exchanger designed for ~90 °C preheating. It reports brake-power and torque curves versus engine speed.
- The preheat temperature is not varied as an experimental factor; comparisons are by blend percentage and engine speed. No measured injector-inlet WCO temperature or torque/dynamometer calibration chain is specified. A 0.14 kg/s WCO flow in one table conflicts with later 0.1–0.5 kg/s and is implausible for the stated 6.5 kW engine. Numerical flow/heat values are not adopted.
- Added M-82 (S2) as internal adjacent prior art. It defeats generic claims that preheated WCO-containing blends have never been assessed alongside brake output, but does not close the raw-WCO external-combustion/steam-expander gap. It is not counted in the core 8-local/7-international RRL.
- Updated the claim/evidence matrix, gap-validation audit, manuscript audit, RRL balance audit, source-search log, master execution plan, and README dashboard. The manuscript and core RRL were not changed.

## 2026-12-02 — Budget headroom clarified for issue #15

- Reconciled the 2× rule against the actual partial service estimates. The base-case ceiling is ₱20,000 (absolute risk-adjusted ceiling ₱40,000).
- The ₱14,283 three-point characterization plus one temperature-channel allowance leaves only ₱5,717 for every other cost. A trimmed ₱13,248 laboratory bundle leaves ₱6,752. The ₱22,994.25 expanded calibration scenario already exceeds the entire base-case limit by ₱2,994.25.
- Updated issue #15 and the README dashboard. These are partial service allowances, not complete quotations; only verified in-kind equipment/services and a minimum valid test package could make the project feasible. No safety or measurement requirement may be omitted to fit the cap.

 
## 2026-12-02 — Abstract-only WCO-biodiesel boiler/brake-power lead screened (M-83)

- Located the publisher record for Hussain and Singh (2022), *Journal of Biofuels*, 13(1), 28–38, DOI 10.5958/0976-4763.2022.00004.6.
- The abstract says WCO-derived biodiesel was blended with petroleum diesel (B10/B20) and used in a boiler; it mentions plant-efficiency-versus-load, load-versus-brake-power, and BSFC plots.
- The complete article was not accessible. The abstract does not identify the prime mover, applied load, power-measurement location, or whether any steam expander/dynamometer was used. Do not infer a boiler-to-shaft system; fuel is biodiesel/diesel blend, not raw WCO.
- Added M-83 to the manuscript audit, gap validation, claim-evidence matrix, citation audit, and source-search log. Kept it out of the core RRL and bibliography pending full-text retrieval. No manuscript source changed.
- Publisher record: https://indianjournals.com/article/jbf-13-1-004.

## 2026-12-02 — README dashboard condensed (issue #20)

- Replaced the long narrative dashboard with a compact status table, concise research-contract and safety bullets, a short PHP budget snapshot, a bounded research-gap summary, current priorities, and links to the authoritative evidence/cost registers.
- Preserved the key current decisions: shaft output/no generator, measured WCO atomizer-inlet temperature, 8-local/7-international core RRL, 31 bibliography entries, ₱40,000 ceiling with the conservative ≤₱20,000 base-case rule, facility blocker, and manuscript scope mismatch.
- Moved detailed source-by-source prior-art discussion out of the README; the evidence remains in the gap, citation, claim-evidence, and source-search registers.
- Verified the updated README links and dashboard content. No manuscript source changed; no Typst build was required.

 
## 2026-12-02 — Pepito et al. (2026) full-text and auxiliary-energy audit (M-84)

- Inspected the full open-access USTP publisher PDF for the ethanol-derived WCO biodiesel forced-draft burner study.
- Confirmed it is a 1 L open-vessel WBT comparator using biodiesel rather than raw WCO; no steam delivery or shaft output is measured.
- Found that the reported 19.46% thermal efficiency excludes the nominal 35.3 W blower electrical load (12 V × 2.94 A); actual blower power was not measured. The 1.48 MJ/L “SFC” is energy input per volume of water boiled, not conventional fuel-specific consumption.
- Qualified the article's zero-HC/complete-combustion statement because CO is 22.3 ppm and NOx/SOx were not measured. The reported crude biodiesel mass exceeds the oil input due to residual ethanol; density exceeds the cited ASTM D6751 range.
- Updated the citation audit, claim-evidence matrix, RRL balance audit, manuscript audit, gap audit, and source-search log. The source remains in the 8-local core RRL as local burner/WBT context. The manuscript RRL row now labels 19.46% as fuel-only efficiency and notes that blower electricity is excluded. Typst CI run 46860261455 compiled all .typ sources and published the refreshed PDF preview successfully.
- Source: https://ie.rlsociety.org/index.php/ie/article/download/44/24.

 
## 2026-12-02 — Siricharoenpanich et al. (2026) full-text consistency audit (M-85)

- Rechecked the peer-reviewed article and accessible preprint as a direct used-vegetable-oil/crude-glycerol steam-generation comparator.
- Identified a 2× WBT mass discrepancy: method states 3 kg initial water; Table 6 totals 6 kg remaining plus evaporated water in each test.
- Identified a steam-state inconsistency: Table 6 uses saturated enthalpies corresponding to about 100 °C while reporting 112–115 °C, without reporting pressure.
- The stated 6.0–6.1 m³/min steam flow has no described measurement method or enough information for mass-flow reconciliation. Blower electricity is included in cost, not thermal efficiency.
- Added M-85 to manuscript audit, gap audit, citation audit, claim-evidence matrix, and source-search log. The manuscript's Chapter II comparison row now explicitly qualifies the 3 kg/6 kg WBT discrepancy, 100 °C enthalpy versus 112–115 °C reported steam, missing pressure, unexplained volumetric flow method, and excluded blower input. The study remains acknowledged as direct used-oil steam-generation prior art, but its quantitative values are not adopted as validated benchmarks. Typst CI run 46860696755 compiled all .typ sources and published the refreshed PDF preview successfully.
- Sources: https://doi.org/10.3390/eng7020056 ; https://www.preprints.org/manuscript/202512.0307.

 
## 2026-12-02 — Simpao et al. (2026) full-text instrumentation audit (M-86)

- Inspected the full USeP E3S Web of Conferences article on raw WCO, waste engine oil, and their 50:50 blend in a TOYA burner.
- Found that CO sensor accuracy is ±100 ppm, while reported values are 8.4–16.2 ppm; the claimed CO reduction/WHO threshold comparison is not instrument-resolved.
- Found 15-minute PM sampling compared directly with 24-hour WHO guideline values, a GACC tier misclassification (19.8% below the paper's own Tier 2 threshold), and an estimated rather than measured blend HHV.
- Added M-86 to the manuscript audit, gap audit, citation audit, claim-evidence matrix, and source-search log. The Chapter II table now identifies the CO readings as below the stated sensor accuracy and the 15-minute PM samples as incomparable with 24-hour WHO limits. Retain the study as local raw-WCO burner/WBT prior art, but do not rely on its emission/tier claims as quantitative benchmarks. Typst CI run 46861037672 compiled all .typ sources and published the refreshed PDF preview successfully.
- Source: https://doi.org/10.1051/e3sconf/202669102005.

 
## 2026-12-02 — Sudarno et al. (2024) preheating prior art screened (M-87)

- Retrieved and inspected the full *Journal of Applied Engineering Science* paper (DOI 10.5937/jaes0-48185).
- Confirmed that its fuel is used motor-vehicle oil, not WCO. It compares preheater geometries rather than measured fuel-inlet-temperature levels; no numerical inlet-temperature series is reported.
- Reported efficiency improvement of 9.76 is a percentage-point difference (55.52% − 45.76%), not a relative 9.76% increase.
- Recorded M-87 in manuscript audit, gap audit, citation audit, claim-evidence matrix, and source-search log. Kept internal-only; no core RRL or manuscript change.
- Source: https://doi.org/10.5937/jaes0-48185.

 
## 2026-12-02 — Fernanda et al. (2026) steam-jet waste-oil design screened (M-88)

- Inspected the full 14-page issue PDF for the design of a used-motor-oil-fired steam-jet burner intended to induce combustion airflow.
- Classified it as design/calculation work, not experimental validation; fuel is used motor oil, not WCO, and the steam jet does not drive a shaft.
- Found major inconsistencies in saturation pressure/temperature, heat-transfer ΔT, fuel-rate/heat-duty balance, and rectangular-vessel wall-thickness method/specification. The 531 m/s nozzle velocity is simulation-only.
- Added M-88 S1 to manuscript audit, gap audit, citation audit, claim-evidence matrix, and source-search log. Retain as adjacent prior art; do not use its design calculations or safety claims as validated evidence.
- Source: https://doi.org/10.21070/ijins.v26i4.2128.

 
## 2026-12-02 — Sumarna et al. (2026 online) closed-steam thermal-core study screened (M-89)

- Inspected the full 7-page PDF for a used-lubricating-oil pool-combustion experiment with a sealed steam-filled thermal core at 1.0, 1.5, and 2.0 bar.
- Confirmed it varies steam-core pressure and reports triplicate flame/core temperatures and 120g burn-time data, but does not use WCO, measure WCO inlet temperature, produce steam flow, or drive a shaft.
- Recorded missing heat-flux/fuel-surface/transient measurements, unclear pressure reference/instrument calibration, and n=3 without uncertainty. Publisher HTML has unrelated injected spam links; metadata cross-checked with official SINTA/GARUDA records.
- Added M-89 as internal S2 prior art only; no core RRL or manuscript change.
- Source: https://doi.org/10.29165/ajarcde.v11i1.1479.

 
## 2026-12-02 — Firiski et al. (2024) built steam-pressure stove audited (M-90)

- Inspected the full UNESA *Jurnal Rekayasa Mesin* article and the repository thesis record. The article and 2025 D4 thesis are one project lineage.
- Confirmed a built/tested used-motor-oil burner with sealed water/steam tube, pressure gauge, 2.5 bar stated pressure, 8/9/10-hole nozzles, and a 1 L WBT.
- Found severe dimensional, mass-flow, boiler-volume, wall-thickness, and raw-trial-average inconsistencies. The paper also incorrectly says steam increases oxygen.
- Added M-90 to manuscript audit, gap audit, citation audit, claim-evidence matrix, and source-search log. Treat as steam-pressure-assisted used-motor-oil burner prior art, but not a valid WCO/pressure-vessel/shaft-power benchmark.
- Source: https://doi.org/10.26740/jrm.v9i03.65130.

 
## 2026-12-02 — Nugroho et al. raw-WCO steam-assisted burner screened (M-91)

- Inspected full 2021 JMIO paper and near-identical 2022 JUSTEK version. Treat as one lineage; the 2022 record has a placeholder DOI, so cite the valid 2021 JMIO version only.
- Confirmed raw WCO and used motor oil are tested in a preheated, steam-assisted pressure-type stove; nozzle diameter and 1 L WBT are measured.
- Found conflicting reported WBT times for the 7 mm nozzle (abstract/conclusion 3.27/3.21 min versus discussion 5.4/5.35 min), and no numerical preheat temperature, fuel/steam flow, pressure history, no-steam control, efficiency, or emissions.
- Added M-91 as a candidate international RRL replacement; no core count or manuscript change yet.
- Sources: https://doi.org/10.46365/jmio.v2i02.435 ; 2022 duplicate version https://journal.ummat.ac.id/index.php/justek/article/download/6223/pdf.

## 2026-12-02 — Issue #19: engineering outputs are computed; inference is conditional

- Researcher challenged the default statistical treatment, correctly noting that the primary engineering outputs are directly computable.
- Clarified that brake power is calculated from synchronized torque and speed, and fuel-to-shaft efficiency from measured brake power, WCO mass flow, characterized LHV, and measured auxiliary electrical input. ANOVA does not calculate either quantity.
- Primary analysis is now per-run calculated outputs, individual run values, descriptive repeatability, propagated measurement uncertainty, response plots against actual measured WCO inlet temperature, and absolute/percentage changes with uncertainty.
- Inferential analysis is optional only if the final question requires population-level generalization and the independent-run design supports it. Removed default ANOVA, Bonferroni/Holm, generic power-analysis table, and fixed sample-size requirements from active planning recommendations. Repeated sensor samples within one run are not independent replicates.
- Updated the methodology recommendations, master execution plan, manuscript audit, project context, and README status. The manuscript itself remains untouched pending the complete shaft-output scope/method rewrite gate.
- Issue #19 closed as answered; closure does not mean the manuscript rewrite or Phase 04/03 gates have passed.

## 2026-12-02 — M-91 source-set decision finalized: Nugroho replaces Asmoro

- Replaced Asmoro et al. (2025) with Nugroho, Rahayu, and Rubiandana (2021) in the 7-source international Chapter II core. Nugroho is a closer direct comparator because it combines raw WCO, preheating, and steam-assisted pressure-stove operation; its numerical and measurement limitations remain explicit.
- Moved Asmoro out of the manuscript RRL and bibliography. Its gasification-only study is retained in internal notes as an auxiliary-energy example but is not counted in the core RRL.
- The 2022 JUSTEK Nugroho version is treated as the same project lineage and is not separately cited; use the valid 2021 JMIO DOI only.
- Updated the manuscript synthesis/table/gap statement, bibliography, RRL balance audit, claim-evidence matrix, citation audit, manuscript audit, gap audit, master plan, and project context.
- Preserved 8 Philippine/local + 7 international core RRL studies and the 31-entry manuscript bibliography. No new international row was added. Typst CI run 46863274505 compiled every .typ source successfully and published the refreshed proposal PDF to the typst-preview branch.

## 2026-12-02 — Additional steam-engine brake-method search

- Targeted English and Indonesian searches for raw-WCO/used-cooking-oil steam turbines, steam engines, dynamometers, and shaft torque did not surface a new authenticated raw-WCO steam-to-shaft experiment.
- Screened Abdul Aziz et al. (2024), a UNIKL MIMET technical bulletin describing a propane-fired ~2 bar boiler, steam motor, and spring-scale/poly-brake load. It is not WCO-related and is retained only as an internal methods comparator.
- Audited its load/torque arithmetic: 50 g at 56 mm implies approximately 0.02746 N·m, not the reported 27.44 N·m; the 20 g case similarly differs by approximately 1000×. Do not use its numerical torque/power results.
- Recorded the source and limitation in the claim-evidence matrix, citation audit, and source-search log. Weerasinghe and Hounsham (2017) remains the stronger steam-expander measurement reference.

 
## 2026-12-02 — Hikmah (2022) temperature measurement position clarified (M-92)

- Rechecked the full publisher PDF and confirmed four temperature positions: spuyer/nozzle, burner, burner tip, and flame tip.
- The study varies primary AFR, not WCO inlet temperature. Its reported 224 °C maximum is nozzle-region temperature, not a controlled WCO inlet treatment upstream of the atomizer.
- Updated the claim-evidence matrix, citation audit, manuscript audit, gap audit, and source-search log. The Chapter II Hikmah row now distinguishes nozzle-region temperature from a controlled WCO inlet-temperature factor. No RRL count or bibliography change. Typst CI run 46863756828 compiled all .typ sources and published the refreshed proposal PDF preview successfully.
- This prevents overclaiming that no previous WCO burner study measured temperature at any location.

## 2026-12-02 — Correction to M-91 source-set selection

- The initial M-91 entry recorded Nugroho et al. (2021) as a proposed replacement for Asmoro et al. (2025). A subsequent row-by-row utility comparison reversed that provisional selection before any manuscript change: Nugroho's steam is a combustion aid rather than measured useful steam, and its operating data are incomplete/inconsistent. Asmoro's measured 430.1 W auxiliary electrical consumption more directly supports the revised auxiliary-inclusive fuel-to-shaft boundary.
- Final disposition: retain Asmoro in the 7-source international core; keep Nugroho internal-only. The 8-local/7-international balance and 31-entry bibliography remain unchanged. No manuscript citation or bibliography entry was changed in this comparison.
- Reconciled the README-referenced project context, master plan, RRL balance audit, claim-evidence matrix, citation audit, gap audit, and manuscript audit. The earlier M-91 progress entry remains as a historical record of the provisional decision; this correction is the final status.

## 2026-12-02 — Implemented final international RRL source selection in manuscript

- Reconciled the provisional M-91 decision. Nugroho et al. (2021) remains an internal prior-art comparator, not a core RRL source; its steam is a combustion aid and its operating data are incomplete/inconsistent.
- Restored Asmoro et al. (2025) to the international core and manuscript. Its reported 430.1 W auxiliary electrical consumption, reported separately from fuel-only WBT efficiency, directly supports the revised auxiliary-inclusive system-boundary discussion. Its FCR inconsistency is explicitly qualified; no reported efficiency/FCR is adopted as a design benchmark.
- Replaced the Nugroho row in the manuscript's international combustion table with an Asmoro row, updated the introduction and comparative synthesis, removed the Nugroho reference, and inserted the full Asmoro citation. The bibliography remains exactly 31 entries; the core balance remains 8 local / 7 international. Verified programmatically from the manuscript source: Asmoro present, Nugroho absent.
- Reconciled the RRL balance audit, claim-evidence matrix, citation audit, gap audit, manuscript audit, project context, and master plan to the final selection.
- Typst CI for manuscript commit 65b3e70e8ce4309238318fd4c643bb61a5cda45f completed successfully. This was an RRL/source-set correction only; the manuscript's old steam-as-useful-output scope remains a known submission blocker pending the full shaft-output rewrite gate.

## 2026-12-02 — 31-entry citation/reference consistency pass

- After the RRL source swap, counted 31 bibliography entries in the current Typst manuscript and checked in-text citations against the references, including institutional aliases (DOLE, DOST-PCIEERD, IAPWS, JCGM), grouped citations, and multi-author works.
- All 31 reference entries have corresponding in-text use; no missing bibliography entry or uncited reference was identified in this pass. This verifies citation presence only; technical claim-to-source verification remains open.
- Recorded the check in quality/citation-audit.md.

## 2026-12-02 — UNTAG Cirebon Indonesian prior-art refresh

- Retrieved official repository abstracts for Marwanto (2025) and Wibowo (2025), both local WCO-preheated-stove theses. Marwanto reports ~450 °C combustion-chamber temperature after ~9 minutes and 2 L WBT in 21 minutes; Wibowo reports an ambiguous 315–330 °C “flash point” phrase and ~450 °C combustion temperature. Neither abstract establishes measured WCO temperature at the atomizer, fuel mass flow, steam, shaft output, or an auxiliary-inclusive boundary. Do not interpret chamber temperature or the ambiguous “flash point” as fuel-inlet setpoints.
- Located an additional Purnomo (2025) WCO-preheated-furnace title in the official year index, but no individual record/abstract; project overlap is unresolved.
- Located official abstracts for Subagja (2025), Wiguna (2025), and Komaruddin (2025) mini-PLTU/steam-system theses. They are local steam-system prior art but do not identify WCO as boiler fuel or establish torque-based shaft power; prototype lineage remains unresolved.
- Updated quality/unverified-literature-leads.md, quality/gap-validation-audit.md, and quality/source-search-log.md. No source was added to the 8-local/7-international core RRL or the 31-entry bibliography.

## 2026-12-02 — Screened full-text Suwarno et al. (2024) WCO stove study

- Retrieved and inspected the six-page SENAPAS proceedings paper on a WCO stove with blower/PWM control and water-heating tests.
- It reports 500 mL water heating from 30 °C to 100 °C in 8–9 minutes (~270 W water-heating rate), ~100 mL WCO per hour, and tissue/spiritus startup tests. The blower/controller intermittently stops.
- It does not measure WCO temperature at an atomizer inlet, controlled fuel-temperature levels, blower electrical power, a complete energy balance, steam pressure/flow, or shaft power. Its 270 W is calculated water-heating rate, not burner/shaft output; the 100 mL/h and thermal-efficiency claims lack a transparent fuel-energy calculation.
- Logged as internal-only in the claim-evidence matrix, gap audit, and source-search log; no core RRL or bibliography change.

## 2026-12-02 — Add two UNTAG abstract-only WCO-preheater records to transparency note

- Added official UNTAG Cirebon records for Marwanto (2025, eprint 243) and Wibowo (2025, eprint 280) to the manuscript's concise prior-art transparency note and bibliography. They remain abstract-only and are not counted in the 8-local/7-international core RRL.
- Limited the manuscript statements to the abstracts' reported WCO-preheater stove, chamber/tungku temperatures, and water-boiling tests. Explicitly state that they do not establish measured atomizer-inlet WCO temperature, fuel mass flow, steam/shaft output, or auxiliary-inclusive efficiency.
- Bibliography count increased from 31 to **33**. Rechecked all 33 references against in-text use, including the new records and institutional aliases; all 33 have an in-text use, with no uncited or missing reference found.
- Core RRL remains 8 Philippine/local + 7 international. Full-text access and possible Marwanto/Wibowo/Purnomo project-lineage overlap remain unresolved; do not count them as independent core studies.
- A fresh Typst CI run and final reference-page visual review are required because the two references may change pagination.

## 2026-12-02 — Inbox #21/#22 and bounded Phase 04.6.1 traceability pass

- Added a direct master execution plan link and concise phase-status overview to the README dashboard. The master plan now contains an at-a-glance phase tracker; completed subitems are struck through, while no phase is marked complete unless its exit criteria pass.
- Applied the researcher's instruction in issue #22: no further manuscript visual checks, PDF contact-sheet reviews, page-layout inspections, or visual/layout fixes until the manuscript is substantively final and the researcher explicitly locks it. Phase 07 is deferred to one complete final-production pass after lock. Non-visual source/build diagnostics remain permissible when needed; compilation is not visual acceptance.
- Cross-checked all 15 current Chapter II core RRL rows against the claim–evidence matrix: all 8 local and 7 international sources have matching evidence records, and the manuscript's reported methods/results and limitations are represented. No missing matrix entry or unsupported numerical benchmark was found in this bounded row-level pass. This does not complete the sentence-level claim audit across Chapters I–III.
- Corrected the citation-audit scope statement from 31 to 33 references; the manuscript's 33-entry bibliography and 8/7 core RRL balance remain unchanged.
- No manuscript source or PDF was changed, and no visual inspection was performed.
- Commits: README dashboard `e249e21fc288940eeafe6c0ed4a6c4827a3f739c`; master plan `75c75f856145d53d5c989165d60b2913d458e2ed`; citation audit and traceability update recorded in subsequent commits.

## 2026-12-02 — Phase 04.6.2 WCO-property claim-source check

- The Chapter I introduction's WCO variability statement and the theoretical section's temperature-dependent WCO viscosity statement currently lack direct in-text citations.
- Verified Awogbemi & Von Kallon (2024) as a review source for repeated-heating/contamination-driven WCO property changes and Khalighi et al. (2025) as a full-text experimental source measuring raw-WCO viscosity over 298–373 K.
- Added both to the claim–evidence matrix and source-search log as supporting background/methods sources, not core Chapter II additions. The 8-local/7-international RRL balance is unchanged.
- Added manuscript audit finding M-97. Citation insertion is deferred to the substantive rewrite after the Phase 03/04 gates; no manuscript or PDF was changed.

## 2026-12-02 — Phase 04.6.3 LHV claim/method consistency finding

- The manuscript calls LHV “measured” in its theory/research questions, but Chapter III actually proposes measuring HHV and deriving LHV from measured hydrogen content and moisture. No conversion equation, reference basis, or HHV/H/moisture reporting basis is specified.
- Added M-98 to the manuscript audit and made explicit in the remaining Phase 04.6.3 task. In the post-gate rewrite, state the validated laboratory method, basis, equation, reference conditions, and uncertainty; do not label HHV as LHV or assume an unmeasured hydrogen fraction.
- No manuscript edit was made.

## 2026-12-02 — Closest prior-art retrieval and candidate citation register reconciled

- Targeted raw-WCO/steam-expander/shaft-torque searches found no new directly matching full-text experimental study. The closest adjacent fuel-temperature/torque comparator remains Saputro et al. (2026) M-66 (diesel/WCO blends, internal-combustion engine); the search outcome is recorded without treating it as proof of absence.
- Rechecked Erik Saputra's Polsri (2015) mini steam-power thesis page. The official page lists Chapters I, II, and V as downloadable but Chapters III (methodology) and IV (results/discussion) as restricted; the PDF files could not be retrieved, so the technical evidence remains abstract-level. Updated the source lead, gap audit, and M-71 access note.
- Added Awogbemi & Von Kallon (2024) and Khalighi et al. (2025) to the internal claim-evidence matrix for M-97. Added a separate note in the citation audit confirming they are candidate support sources, not yet cited and not part of the current 33-entry bibliography or 8/7 core RRL.
- No manuscript source was edited; no visual inspection was performed.

## 2026-12-02 — M-99 startup/pilot-fuel energy-boundary audit

- The proposed fuel-to-shaft efficiency denominator accounts for WCO chemical input and external auxiliary electricity but does not yet define treatment of ignition, startup, warm-up, or pilot fuel.
- Added M-99. If the experiment uses kerosene/LPG/diesel/biomass for startup, a start-to-stop cycle efficiency must include that fuel's chemical energy. If the primary metric is steady-state WCO-to-shaft efficiency, the integration window must begin after defined WCO-only steady state and startup fuel/energy must be reported separately.
- Updated the engineering shaft-power plan and methodology recommendations; added the decision to Phase 04.6.3. No manuscript edit was made.

## 2026-12-02 — M-83 public full-text retrieval exhausted

- Rechecked the IndianJournals.com publisher record for Hussain and Singh (2022), DOI 10.5958/0976-4763.2022.00004.6. The public page exposes metadata and abstract only; no lawful full-text PDF was found.
- NIT Srinagar's official faculty profile confirms a matching M.Tech dissertation supervision record for Nasir Hussain (joining November 2020; awarded December 2022), but no thesis file is exposed. Exact-title/DOI, institutional-domain, author, and PDF searches did not locate an authenticated public full text.
- The abstract's mention of load-versus-brake-power plots remains ambiguous: no prime mover, load definition, dynamometer, or torque × speed measurement point is identified. Do not infer a steam expander or boiler-to-shaft configuration. A similar Scribd thesis was rejected as a different title/apparatus.
- Updated `quality/gap-validation-audit.md`, `quality/source-search-log.md`, and `quality/master-execution-plan.md`. M-83 remains internal-only and outside the core RRL/bibliography; public retrieval is closed unless a new authenticated source appears.
- No manuscript or bibliography edit was made; no build or visual/layout review was performed.

## 2026-12-02 — Philippine boiler-rule and PME-responsibility source check

- Cross-checked Rule 1160 against the Supreme Court E-Library and official DOLE OSHC 2020 OSH Standards PDF. Verified the boiler definition, permit/application provisions, and Rule 1162.01 standards-adoption text.
- Verified that D.O. 74-05 specifically amends Rule 1162.02; the 2001 text reproduced in the 2020 OSHS PDF must not be used alone for amended inspection/test requirements. The BWC-hosted inspection manual found in this pass is dated 2004 despite a 2024 upload path, so it is not described as a 2024 revision.
- Verified the DOLE BWC page lists separate boiler fabrication/installation applications and checked RA 8495 Sections 33(a) and 35 for PME responsible-charge and signature/seal requirements.
- Updated `quality/citation-audit.md`, `quality/source-search-log.md`, and `quality/master-execution-plan.md`. The source text is verified; apparatus classification, exemptions, jurisdiction, and the applicable facility-specific permit/inspection pathway remain for DOLE and a licensed PME to confirm.
- No manuscript change or legal conclusion was made; no build or visual/layout review was performed.

## 2026-12-02 — M-98 elemental hydrogen basis completion

- Completed the basis chain for the candidate GN29.12 conversion: dry-basis hydrogen is required. If CHN reports hydrogen as-received, convert using measured moisture; if it reports hydrogen or heating value on a dry-ash-free basis, measure ash and convert to dry basis before applying the NCV equations.
- Updated the methodology recommendation, engineering measurement plan, cost-register method warning, M-98 audit disposition, claim-evidence matrix, and project context. The preferred laboratory report is dry-basis GCV and dry-basis hydrogen including ash, plus as-received moisture, to avoid an additional ash-analysis cost where possible.
- Ash testing is not included in the current ₱7,490 characterization bundle and must be quoted separately if a daf-to-dry conversion is required. Raw-WCO method suitability remains unconfirmed; no manuscript or bibliography change was made.

## 2026-12-02 — Prior-art table deduplication

- Removed a duplicated JP2009079082A row from the patent prior-art table in `quality/gap-validation-audit.md`; retained one row with the full patent title and the existing technical limitation/disposition.
- The surrounding narrative and patent-source link remain unchanged. No prior-art conclusion or manuscript content changed.

## 2026-12-02 — Provisional gap decision and comparative synthesis status

- Completed the internal comparative synthesis across the closest WCO preheating/engine torque-power, used-vegetable-oil boiler/steam, WCO/kerosene mini-PLTU, and patent prior-art records. The comparison is maintained in `quality/gap-validation-audit.md` and `quality/claim-evidence-matrix.md`; Chapter II integration remains deferred until the single post-gate manuscript rewrite.
- **Decision:** provisionally retain the narrow, configuration-specific question: measured burner-inlet WCO temperature versus direct brake/shaft power and fuel-to-shaft efficiency in an external-combustion boiler/steam-expander system, with one characterized WCO source, controlled mass flow, defined brake load, and all external auxiliary electrical input included.
- This is not a final novelty claim. Saputro et al. (2026), Siricharoenpanich et al. (2026), Saputra (2015), patents, and incomplete local records establish substantial partial overlap. No “first-ever” or national-absence claim is permitted. Reopen if an authenticated full text reveals an exact comparator or if facility/safety/budget feasibility fails; adviser approval remains mandatory.
- Updated `quality/gap-validation-audit.md`, `quality/master-execution-plan.md`, `README.md`, and `PROJECT_CONTEXT.md`. No manuscript content was changed.

## 2026-12-02 — Phase 04.5/04.8 status reconciliation

- Marked the current public-only retrieval pass for the UNTAG Cirebon 2025 WCO-preheater/mini-PLTU cluster as exhausted: publisher/institutional records remain abstract/index-only, and the Wiguna file surfaced is abstract pages rather than a full thesis. Reopen only if an authenticated lawful full text appears.
- Reconciled the Phase 04.5.5 prior-art gate with the 04.8 provisional retention decision: no exact match was found in verified accessible sources, but inaccessible UNTAG/ISAT U/USM records and unresolved facility/expander feasibility prevent a final novelty or national-absence claim.
- Updated `quality/master-execution-plan.md`. No manuscript changes were made.

## 2026-12-02 — Chapter I formula-level audit

- Checked the current manuscript's kinematic-viscosity relation, Hagen–Poiseuille equation, Reynolds/Weber/Ohnesorge definitions, idealized C/H/O complete-oxidation balance, and first-law steam enthalpy-rate equation. All are algebraically correct under the stated assumptions.
- Confirmed the steam-energy efficiency and kg-WCO/kg-steam SFC are dimensionally interpretable but are tied to the superseded steam-as-final-output contract; the approved end-use requires measured brake power, fuel-to-shaft efficiency, and kg WCO/kWh shaft output in the single post-gate rewrite.
- Confirmed torque-arm and shaft-power equations in the internal engineering plan are dimensionally consistent. The formula check does not validate atomizer sizing, pressure-vessel design, or apparatus safety.
- Added the audit to `quality/manuscript-audit.md` and updated `quality/master-execution-plan.md`. No manuscript edit was made.

## 2026-12-02 — ITDI inquiry draft aligned with LHV basis requirements

- Updated the unsent ITDI CED capability inquiry to request a raw-WCO-suitable fuel-testing method and exact reporting bases for GCV/HHV, moisture, and CHN hydrogen (dry, as-received, or dry-ash-free).
- Added questions about direct validated NCV/LHV determination, ash testing if the laboratory reports dry-ash-free results, sample preparation/quantity, fees, and turnaround time. The draft remains unsent; no institution has been contacted.

## 2026-12-02 — M-99 startup electrical-energy accounting

- Clarified that startup-only electrical energy (ignition and auxiliary loads used only before steady state) must be recorded separately per run, just like startup/pilot fuel. Exclude those startup-only inputs from the primary steady-state denominator only when they end before the measurement window; include any load that continues during steady state.
- A start-to-stop cycle efficiency must integrate all fuel and auxiliary energy from startup through shutdown. Updated the methodology recommendation, shaft-power measurement plan, M-99 audit disposition, master plan, project context, and README dashboard.
- No manuscript edit was made; the recommendation remains pending researcher/adviser confirmation of the actual ignition/startup procedure.

## 2026-12-02 — Inbox topic convention and live PDF preview (issue #25)

- Renamed every historical `[AGENT INBOX]` issue (#2–#25) to `[AGENT INBOX] - <short topic>`. Updated `quality/issue-inbox-protocol.md`, `.github/ISSUE_TEMPLATE/agent-inbox.md`, and the README so future issues must use the same format.
- Verified the current preview pipeline: on `research-hardening`, Typst CI compiles every `.typ` source and publishes the latest proposal PDF to `typst-preview`. Expanded the push path filter to include all of `manuscript/**`, ensuring linked source/assets also trigger a build.
- Latest run [46884139766](https://github.com/Afthen/PS1-Research/actions/runs/46884139766) succeeded: compile, artifact upload, and preview publication all passed. The `typst-preview` README now identifies source commit `584a8f9ef70c2988971355929154adc34605efad`; the manuscript blob at that commit exactly matches the current `research-hardening` manuscript. The README's Latest PDF link therefore points to the current paper.
- This automated build/publish is not a visual inspection. No visual checks or layout fixes were performed. Preview publishing is currently configured for `research-hardening`; the `main` workflow currently compiles/uploads artifacts but does not publish the preview.

## 2026-12-02 — Researcher verification checklist aligned with M-98/M-99

- Updated item 7 in `quality/researcher-verification-notes.md` to include raw-WCO HHV/GCV and hydrogen/moisture/ash basis confirmation, the actual ignition/startup sequence, startup-only pilot fuel/electrical energy, and the distinction between steady-state and start-to-stop efficiency.
- The primary shaft-output contract and calibrated torque/speed requirement remain unchanged. No inquiry was sent and no manuscript source was edited.

## 2026-12-02 — Steam-quality calorimeter criterion verified

- Rechecked the ENEA report NNFISS–LP3–032 (Rozzia et al., 2011), pp. 89–93. It confirms the combined separating/throttling calorimeter for wet steam, approximately isenthalpic throttling, and a minimum 5 °C downstream superheat margin to establish that the throttled sample is in the superheated region.
- Clarified in `quality/manuscript-audit.md` that the 5 °C margin is a calorimeter-outlet measurement criterion, not a boiler/expander operating-temperature requirement. The project's actual acceptance margin remains tied to sensor uncertainty and operating conditions.
- No manuscript edit or visual inspection was performed.

## 2026-12-02 — M-99 WCO-only versus mixed-fuel metric naming

- Generalized the steady-state fuel-to-shaft denominator to include the chemical-energy rate of every fuel consumed during the measurement window plus all active auxiliary electrical power.
- The preferred window begins after startup/pilot fuel is shut off and WCO-only steady state is reached. The result may be labelled WCO-to-shaft only if WCO is the sole steady-state fuel. If pilot/co-fuel cannot be shut off, its energy rate must be included, its rate/composition held fixed across trials, and the outcome labelled mixed-fuel fuel-to-shaft efficiency.
- Updated the engineering measurement plan, methodology recommendations, M-99 audit disposition, master plan, researcher verification notes, README, and project context. Startup-only fuel/electrical energy remains separately recorded; a cycle metric requires complete-cycle accounting. This remains an agent recommendation pending confirmation of the actual startup arrangement.

## 2026-12-02 — M-99 mixed-fuel formula consistency check

- Reconciled the primary response-variable list and efficiency equations with the startup decision: the steady-state denominator now sums the chemical-energy rates of **all** fuels consumed during the measurement window plus all active external auxiliary electrical power.
- The metric is labelled WCO-to-shaft only when WCO is the sole steady-state fuel. If pilot/co-fuel continues, include its energy rate, hold its rate/composition fixed across trials, and label the result mixed-fuel fuel-to-shaft efficiency. The preferred WCO-only window begins after startup/pilot fuel is shut off.
- Updated the engineering plan, methodology recommendation, M-99 audit context, and earlier M-99 summaries. Startup-only energy remains separately recorded; whole-cycle efficiency still requires full start-to-stop accounting.

## 2026-12-02 — Steady-state efficiency equation fully specified

- Added the explicit primary equation `η_ss = P_brake / [Σ_j(ṁ_f,j LHV_j) + Σ_k P_aux,k] × 100%` to the engineering plan and methodology register.
- Defined `j` as every fuel consumed during the steady-state window and `k` as every active external electrical auxiliary. All terms must use the same synchronized interval and consistent units (kW numerator/auxiliaries; kg/s × kJ/kg for fuel-energy rates). The result is called WCO-to-shaft only when WCO is the sole steady-state fuel; otherwise all co-fuels are included and the metric is labelled mixed-fuel fuel-to-shaft efficiency.
- This resolves the formula/text inconsistency where continuing pilot fuel was required to be included but the simplified equation showed only WCO. No manuscript edit was made; startup procedure confirmation remains pending.

## 2026-12-02 — Co-fuel heating-value traceability

- Added a requirement that any pilot/co-fuel continuing during steady state must use a measured or traceably cited as-fired LHV/NCV; no unreferenced assumed heating value may enter the efficiency denominator.
- Updated the methodology register, engineering measurement plan, and researcher verification checklist. No manuscript edit was made.

## 2026-12-02 — Saputro et al. (2026) publisher-indexed full-introduction retrieval (M-66 update)

- Rechecked the ScienceDirect publisher record for Fuel 416, 138536 (DOI 10.1016/j.fuel.2026.138536). Its indexed text now exposes the full abstract and introduction, confirming D100/B25/B50, 50–80 °C preheating, engine-speed variation, and RSM optimization of torque, power, and BSFC.
- This is direct prior art for WCO-containing-fuel preheating linked to engine performance/optimization, but it remains an internal-combustion diesel/WCO-blend study rather than raw-WCO external combustion with a boiler/steam expander and auxiliary-inclusive fuel-to-shaft measurement.
- The abstract's 1.07 °C optimum conflicts with the stated 50–80 °C treatments; 4,489.51 kW and 1,612 N·m at 2,779.57 rpm are unreconciled. No numerical performance value is used. Full methods/tables remain inaccessible.
- Updated the gap audit, source-search log, manuscript audit (M-66), claim–evidence matrix, citation audit, and project context. No manuscript source changed; no core RRL count change.

## 2026-12-02 — M99 terminology reconciled across gap and contract records

- Replaced active references to unqualified “overall fuel-to-shaft efficiency” with **steady-state system fuel-to-shaft efficiency** in the current research question, gap statement, primary outcomes, and required manuscript-alignment notes.
- Clarified that the outcome is labelled WCO-to-shaft only when WCO is the sole steady-state fuel; if pilot/co-fuel continues, include its energy rate and label the result mixed-fuel fuel-to-shaft efficiency. The historical source-disposition notes remain unchanged where they describe what prior studies did or did not report.
- Updated `quality/gap-validation-audit.md`, `quality/master-execution-plan.md`, `PROJECT_CONTEXT.md`, `README.md`, and the active M-61/M-99 sections of `quality/manuscript-audit.md`. No manuscript source was changed.

## 2026-12-02 — EARIST procurement-index refresh (issue #15)

- Rechecked the official FY2023 APP, President's Corner, 2023 Transparency Seal, and current EARIST BAC public search. The ₱12M APP entry and ₱10M CHED grant are confirmed as planned/funded procurement context only.
- The accessible FY2023 Award Notice Abstract list does not name the trainer; the current BAC index likewise did not surface a matching record. The linked 2023 procurement-monitoring report and goods-contract/NOA/NTP and purchase-order folders are Google Drive-hosted; their contents could not be retrieved through public indexing in this pass.
- This is not evidence of non-procurement. Delivery, acceptance, commissioning, operation, equipment specification, and student access remain unverified. No institution was contacted and no inquiry was sent. Issue #15 remains the facility/access blocker; no budget item is removed.

## 2026-12-02 — M-01 gravimetric fuel-flow architecture hardened

- Expanded the candidate WCO flow-control architecture: variable-speed positive-displacement pump; weigh tank on an isolated frame with thermal standoff and flexible low-force hose connections; no unaccounted return/bypass flow; filtered mass-versus-time slope for PID feedback; raw mass/time, filtered flow, setpoint, and pump command logged.
- Required independent timed gravimetric verification at or near the burner inlet, at each treatment temperature and operating pressure. Reservoir mass loss alone is not accepted as proof of controlled burner delivery.
- Updated `quality/methodology-recommendations.md`, the M-01 row in `quality/manuscript-audit.md`, and Phase 03 fuel-delivery, energy-boundary, and uncertainty tasks in `quality/master-execution-plan.md`. M-01 remains open until hardware is selected, calibrated, and demonstrated under actual hot-WCO/downstream-pressure conditions.

## 2026-12-02 — USM 2017 micro steam engine method precedent (M-101)

- Retrieved and read the full 27-page project report from the official Universiti Sains Malaysia repository: Mark Selvan A/L Anthony Rogers Louis, *Performance of Micro Steam Engine* (2017).
- Verified the two-stroke Micro Wobbler engine, LPG-fired 7.5 L boiler, leather rope-brake dynamometer, dual weighing scales, tachometer, force-difference × radius torque calculation, and torque × rpm brake-power calculation. The report states 4.35 W maximum brake power at 4.5 bar and 0.2942 N load; this is not a project target.
- Classified it as a methods precedent only. It is not WCO prior art and does not support the controlled WCO-inlet-temperature question, auxiliary-inclusive boundary, or calibration/uncertainty claims. Do not use its pressure rating or efficiency results as design benchmarks.
- Added it to the engineering plan, methodology recommendations, internal literature/source records, claim-evidence matrix, and audit. No manuscript or bibliography changes.

## 2026-12-02 — Manuscript scope synchronization and preview publication (M-102)

- Updated the working proposal from steam-generation output to the approved direct steam-expander shaft-output contract: maximum sustained brake/shaft power is primary; fuel-to-shaft efficiency at the corresponding maximum-power point is secondary; no generator is included.
- Aligned the title, Chapters I–III scope/problem/objectives, theoretical and conceptual frameworks, system boundary, variables, instruments, procedures, equations, statistical treatment, and quality-control statements.
- Added four cited non-core sources: Bassett (2013) and Thillen (2012) patent prior art; Louis (2017) rope-brake method precedent; Saputro et al. (2026) limited-access diesel/WCO engine comparator. Core RRL remains 8 local/7 international; bibliography now 37 entries.
- First Typst run failed because of math-subscript identifiers and Markdown-style double emphasis; corrected the syntax in commit 9c0f0712. Final Typst CI run 46887538153 passed with zero compiler warnings/errors and published the 36-page A4 PDF to the preview branch. Preview source commit is 9c0f0712af110201547982ae34af4bd85639455a.
- Verified PDF text extraction and reference presence only; no visual/layout check was performed. Facility, equipment, budget, safety, calibration, LHV basis, and adviser/PME details remain provisional. Continue content and evidence updates; visual review remains locked until final explicit approval.

## 2026-12-02 — Saputro M-66 indexed-results refinement and preview provenance

- Added the indexed torque-results details to the prior-art comparison: seven engine speeds (1600–4000 rpm), three repeated measurements with standard error 0.01–1.3 N·m, and the B25-at-50 °C torque/power highlight. Clarified that the reported RSM optimum is D100 (pure diesel) at 1.07 °C, not a WCO-containing blend, and conflicts with the stated 50–80 °C treatment levels. The printed 4,489.51 kW / 1,612 N·m remain unreconciled and are not used.
- Updated the root README and Phase 04 plan; the Saputro paper remains a separately classified bibliography comparator, not a core RRL row.
- Current Typst preview source is commit 59f61284210b2cd5179d3959cc396e86757bb855; CI run 46888121483 succeeded and the preview branch README identifies the same source commit. No visual review was performed.

## 2026-12-02 — M-98 LHV basis integration and latest PDF publication

- Integrated the basis-explicit candidate NCV/LHV conversion into Chapter III. The manuscript now distinguishes as-received, dry, and dry-ash-free GCV/hydrogen reporting bases, with moisture and ash conversions, and explicitly states that CHPQA GN29 is a calculation reference rather than a WCO-specific test standard.
- Added elemental-analysis/external-laboratory reporting as a conditional instrument/service requirement. The cost estimate keeps hydrogen/ash analysis unpriced pending a laboratory quote; raw-WCO method suitability and exact reporting basis remain unconfirmed.
- Corrected the formula to convert as-received GCV to dry basis, and included hydrogen conversion from as-received or dry-ash-free to dry basis. No assumed hydrogen value is used.
- Typst CI run 46888877696 passed and published the 38-page A4 PDF at source commit 534f11da3faa30fefc89150fa5b4ad74406b3030. Text extraction confirmed the new LHV subsection and formulas. No visual review was performed.

## 2026-12-02 — M-98 wording and current preview refresh

- Refined Research Question 1 to distinguish measured physical properties from determined calorific values. The steady-state fuel-energy method now requires a laboratory-determined or calculated as-fired NCV/LHV rather than implying that LHV must be measured directly.
- Confirmed the basis-explicit GCV/NCV equations state the 2.442 MJ/kg-water latent-heat correction and require GCV/NCV in MJ/kg. No assumed hydrogen content is used.
- Typst CI run 46889509817 passed and published the current 39-page A4 PDF at source commit 20b74465a29e6c3e06729727f93bb504631b27ff. Extracted text confirms the revised question, LHV wording, and units. No visual review was performed.

## 2026-12-02 — M-98 final basis and energy-rate clarification

- Added the 25 °C reference condition for the 2.442 MJ/kg-water latent-heat correction and stated that GCV/NCV values must be in MJ/kg.
- Added explicit fuel-energy rate conversions: kg/h × MJ/kg gives MJ/h, divided by 3.6 for kW; kg/s × MJ/kg gives MJ/s (MW), multiplied by 1000 for kW. Shaft, auxiliary, and fuel-input terms must use the same power unit.
- Clarified that NCV/LHV may be laboratory-reported or calculated from measured GCV/HHV, hydrogen, moisture, and ash on consistent bases; it is not assumed to be directly measured.
- Typst CI run 46889864338 passed and published the current 39-page A4 PDF at source commit c09d5a4d0a8a37c985ff8eac2db347d44f74d6bc. Text extraction verified the corrected wording and equations. No visual review was performed.

## 2026-12-02 — Typst CI Node 24 migration

- Updated the Typst workflow to `actions/checkout@v5` and `actions/upload-artifact@v6`. The official upload-artifact v6 release runs on Node.js 24; v5 still defaulted to Node.js 20. See [upload-artifact v6 release notes](https://github.com/actions/upload-artifact/releases/tag/v6.0.0).
- Typst CI run 46890993117 succeeded, published the current 39-page A4 PDF at source commit c3e7f6de173cddea12c18e25e39283d168a34092, and no longer emitted Node.js 20, `punycode`, or `url.parse` deprecation warnings. No visual review was performed.

## 2026-12-02 — Measurement-plan and characterization-budget reconciliation

- Read the active branch documentation, master plan, current manuscript, issue threads, and open PR state before continuing work.
- Found and corrected an internal method conflict (M-103): the manuscript uses the same predeclared brake-load sweep at each WCO-temperature treatment to identify the highest valid sustained shaft-power point, while the shaft-power plan had prescribed one fixed load point and rejected a load sweep. The plan now treats the repeated load sequence as an operating procedure, not a second independent factor or a full engine map; actual points and dwell/stabilization criteria remain provisional. The Section 5 efficiency equation now includes every steady-state fuel and active auxiliary, matching the system boundary in Section 1.
- Recorded a characterization-cost coverage gap (M-104): insoluble-solids determination has no priced service/in-house method in the current estimate; ash is unpriced if a daf reporting basis is returned; the ₱13,248 trimmed package omits density and acid value. The allowance is explicitly not a complete characterization package. No research-question or manuscript property list was changed without laboratory/adviser confirmation.
- Reconciled the current manuscript count to 38 bibliography entries while preserving the 8-local/7-international core RRL; updated stale 33-entry statements in the current citation/RRL dashboard sections.
- Validation: the nine-file documentation reconciliation was committed as `633256edc78b3d8fb82c4e3bcaa8e1c3bbfb69b4`; post-commit fetches confirmed the updated files and the expected 38-entry bibliography, load-sweep protocol, and partial-budget caveat. No manuscript build or visual inspection was needed because the manuscript source was not changed.

## 2026-12-02 — Facility inquiry and researcher verification checklist updated

- Expanded the ITDI CED inquiry draft to request an itemized characterization panel (density, temperature-dependent viscosity, moisture, insoluble solids, acid value, flash point, HHV/GCV, CHN hydrogen, and ash if needed), with method, matrix suitability, sample requirements, reporting basis, fee, and turnaround time.
- Updated researcher verification notes to require the same brake-load sweep at every WCO-temperature treatment and to identify the incomplete ₱13,248 package's missing test coverage.
- No inquiry was sent and no facility access, laboratory capability, or quotation is implied.

- Follow-up consistency sweep: aligned methodology-recommendations.md and the current gap-validation-audit.md statements with the repeated predeclared brake-load sweep and the maximum-power-point efficiency definition. Updated the researcher verification notes and facility inquiry; no stale fixed-single-load instruction remains in the active method documents.

## 2026-12-02 — Dashboard and facility-action synchronization

- Updated the README dashboard with M-103 (load-sweep protocol alignment) and M-104 (incomplete characterization-cost coverage).
- Updated researcher action issue #15 with the complete requested characterization panel and the explicit limits of the ₱13,248 trimmed allowance. The facility inquiry remains unsent.
- No manuscript source or executable code was changed. No visual review or Typst rebuild was performed; all substantive work in this pass was documentation and issue/dashboard synchronization.

## 2026-12-02 — M-98 dry-basis GCV reporting branch clarified

- Rechecked the manuscript's NCV/LHV basis conversions against official UK CHPQA Guidance Note 29 v3, GN29.11–GN29.12. The equations were consistent; the prose omitted the explicit case where the laboratory already reports GCV on a dry basis including ash.
- Clarified in Chapter III that an already-dry GCV is used directly, while as-received and dry-ash-free results follow their respective conversions. No equation, reference temperature, or numerical constant changed.
- Updated the M-98 claim–evidence record and manuscript audit in place. Raw-WCO method suitability, exact laboratory reporting basis, and associated test/uncertainty costs remain unresolved.
- Manuscript commit: `8d3b6bbe055e48af5983ff0c129556cfb81d6c24`. Documentation commits: `8874653f3021fbc1aa6e5c4340205325fe77def8` and `843c35b6a04d7caec3b7ff99ce5189f3b39a936d`. Typst CI result pending; no visual review performed under issue #22.

## 2026-12-02 — Steam-side unit convention clarified (M-105)

- Added explicit unit handling for the supporting steam-side enthalpy-rate equation: kg/s × kJ/kg yields kW; kg/h requires division by 3600 to convert kJ/h to kW.
- Applied the same note in the methodology recommendations and recorded M-105 as a minor clarity finding. The equation remains a supporting thermal-balance measure, not a substitute for direct shaft power.
- No visual review performed. Typst CI subsequently compiled and published the preview for manuscript source commit f3994401b07c4265337f8596e3d891498bf71545, confirmed by the typst-preview branch README.

## 2026-12-02 — M-81 formal-hypothesis / optional-inference alignment check

- Re-read the current shaft-output hypotheses and Chapter III statistical treatment after the M-102 manuscript synchronization.
- The old steam-generation hypotheses cited in the historical M-81 finding have been replaced, but a residual ambiguity remains: the manuscript states formal H0/H1 for maximum sustained shaft power and fuel-to-shaft efficiency while inferential testing is optional and the study may be reported as exploratory.
- Updated M-81, the Phase 04.6.3 execution note, the canonical project context, the researcher verification checklist, and the README dashboard. No manuscript edit was made because the inferential-versus-descriptive decision depends on the final independent-run design and adviser review, and M-81 prohibits an isolated statistics-only patch.
- Post-gate disposition: either approve a justified independent-run inferential design and retain H0/H1, or recast/remove formal hypotheses and limit conclusions to descriptive, configuration-specific engineering results. No statistical-significance or population-level claim without the approved design.

## 2026-12-02 — M-106 nonlinear uncertainty-propagation instruction

- Independently checked the final first-edition 2026 JCGM 100:2008 Amendment 1 PDF against the official BIPM publications index. The amendment states that significant nonlinearity requires higher-order Taylor terms or permits Monte Carlo propagation as described in JCGM 101:2008.
- Added an explicit conditional nonlinearity-adequacy check to the manuscript's uncertainty-control procedure and to the methodology recommendations. Updated the claim–evidence matrix, citation audit, source-search log, master plan, README dashboard, and canonical project context.
- This does not prescribe Monte Carlo unconditionally or complete the numerical uncertainty budget. Instrument-specific input distributions, covariance, and the adequacy of first-order propagation remain pending actual instrument selection and pilot data.
- Typst CI run [46899929349](https://github.com/Afthen/PS1-Research/actions/runs/46899929349) passed, compiled every Typst source, and published the preview at source commit `b5ebb13e584cf625730cb24052c6ce415e049cec`. No visual inspection or layout adjustment was performed, consistent with issue #22.

## 2026-12-02 — Current bibliography-count reconciliation

- Cross-checked the current Typst reference section and citation audit: the manuscript contains 38 entries, while the core RRL remains 8 Philippine/local and 7 international.
- Corrected stale 33-entry current-state references in the RRL balance audit and canonical project context. Historical dated counts in the citation audit and progress log were left intact as historical snapshots.
- No source was added or removed; this is a dashboard/documentation consistency correction only.

## 2026-12-02 — Secondary evidence-register count reconciliation

- Scanned the current-state bibliography counts across the RRL balance audit, gap-validation audit, claim–evidence matrix, citation audit, and canonical project context.
- Updated stale current-state 33-entry statements to 38 where appropriate, and corrected the Louis (2017) status: it is now cited as a Chapter III method-only rope-brake precedent and included in the 38-entry bibliography, but remains outside the 8/7 core RRL.
- Preserved explicitly dated historical snapshots (31, 33, and 37 entries) in the progress and citation logs rather than rewriting their historical record.
- No source was added or removed; this was an evidence-register consistency pass.

## 2026-12-02 — Preview provenance refresh

- Updated the root README and canonical project context to point to the current Typst preview source commit `b5ebb13e584cf625730cb24052c6ce415e049cec`, which contains the M-106 manuscript correction.
- Verified against the `typst-preview` branch README and successful Typst CI run 46899929349. Earlier preview SHAs remain in dated history as historical build records.

## 2026-12-02 — M-02 calorimeter acceptance wording clarified

- Rechecked the steam-quality measurement recommendation against Rozzia et al. (2011), ENEA/CIRTEN report NNFISS-LP3-032, pp. 89–93.
- Clarified the manuscript's wet-steam method: separator followed by throttling; the throttled sample must be demonstrably superheated; the report's ≥5 °C downstream-superheat value is a confidence reference, not a fixed boiler/expander setpoint; the project's actual acceptance margin must be set from sensor uncertainty and operating range. If superheat cannot be demonstrated, the throttling result is invalid and quality remains undetermined unless another validated method is used.
- Updated M-02, the canonical project context, and the Phase 03 execution status. This is a method-text clarification only; pressure range, representative sampling, rated components, instrument ranges, uncertainty, and PME/DOLE approval remain unresolved. Typst CI is triggered by the manuscript source update; no visual review or layout work was performed under issue #22.

## 2026-12-02 — M-02 Typst preview verification

- Typst CI run [46900948899](https://github.com/Afthen/PS1-Research/actions/runs/46900948899) completed successfully. The job compiled every Typst source, uploaded PDFs, and published the proposal preview.
- The `typst-preview` branch README identifies source commit `6a8da0f930130cd95946fa12a5c3d859ae1bbdb0`, which contains the M-02 calorimeter acceptance-criteria clarification.
- Updated the root README, canonical project context, and Phase 07 execution record to the verified preview source. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — M-02 evidence-matrix synchronization

- Updated the Rozzia et al. (2011) row in the claim–evidence matrix to record the ≥5 °C downstream-superheat confidence guideline and its proper boundary: a calorimeter-outlet reference, not a boiler/expander setpoint.
- The row now explicitly states that the project's acceptance margin depends on sensor uncertainty and operating range; the source does not validate this project's apparatus or pressure/quality envelope.

## 2026-12-02 — README measurement-status dashboard refresh

- Added current M-02 steam-quality and M-106 nonlinear-uncertainty method states to the README technical-decision dashboard, including the distinction between published reference criteria and project-specific acceptance/validation.
- The dashboard continues to show facility, instrument selection, uncertainty quantification, and professional safety approvals as unresolved.

## 2026-12-02 — Manuscript audit summary synchronization for M-106

- Added M-106 to the top-level adversarial-finding table and aligned M-08's summary disposition with the manuscript's conditional nonlinearity-aware propagation rule.
- The detailed M-106 finding remains at the end of the audit; instrument-specific uncertainty quantification is still open.

## 2026-12-02 — M-02 Phase 04 tracker synchronization

- Added a discrete Phase 04.6.3c record for the M-02 calorimeter acceptance wording so the sentence-level audit, Phase 03 method gate, and Phase 07 preview record stay linked.
- Text correction is complete and compiled; physical sampling, pressure-rated hardware, uncertainty-based acceptance, and professional review remain open.

## 2026-12-02 — Bounded Chapter III methods/procedure audit

- Re-read the current instruments, experimental-procedure, trial-control, data-screening, and data-reduction sections end-to-end. Cross-checked M-01, M-02, M-07, M-08, M-99, M-103, M-105, and M-106.
- M-02 and M-106 corrections are integrated and compiled. No additional source-supported manuscript correction was identified in this bounded pass.
- This is not apparatus validation or final acceptance. Pump/expander/brake selection, pressure boundary, laboratory methods, instrument-specific uncertainty, operating envelope, and PME/DOLE approvals remain open.

## 2026-12-02 — M-97 dashboard visibility

- Added M-97 to the manuscript-audit summary table and README dashboard. The two Chapter I WCO-property claims have verified supporting sources in the internal evidence matrix but remain uncited in the manuscript; citations/bibliography entries are deferred until the post-Phase 03/04 substantive rewrite as previously directed.
- No manuscript change was made and the 8-local/7-international core RRL remains unchanged.

## 2026-12-02 — Chapter II source-to-claim bounded audit

- Re-read the complete current Chapter II: all 15 core RRL rows, the comparative synthesis, and the transparency note. Cross-checked source-specific methods/results/limitations and quantitative comparator statements against the claim–evidence matrix, citation audit, and RRL-balance register.
- No unsupported numerical benchmark, source-scope mismatch, or missing evidence-register link requiring a manuscript correction was identified. Existing source limitations remain stated; no core RRL or bibliography changes were made (8 local / 7 international; 38 references).
- Retained documented author-metadata discrepancies for Hikmah (2022) and Sudarno et al. (2025); manuscript citations follow the publisher-recommended or primary-PDF/official-thesis-supported forms already recorded in the citation audit.
- M-97's two Chapter I background citations remain deliberately deferred to the post-Phase 03/04 rewrite. M-81 and the remaining design/instrumentation/statistical/safety audit are still open.

## 2026-12-02 — M-107 synchronized brake-power data reduction

- Cross-checked the manuscript's brake-power calculation against the engineering measurement plan. The plan already required calculating instantaneous power from matched torque/speed samples and averaging those products over the steady-state interval; the manuscript did not state that averaging rule explicitly.
- Added the rule to Chapter III and documented why multiplying separately averaged torque and speed is not generally equivalent when both fluctuate. If synchronized acquisition is unavailable, the approximation and uncertainty impact must be recorded.
- Added M-107 to the manuscript audit and Phase 04.6.3 tracker. No instrument or acquisition system is assumed to be selected; synchronization and time-base validation remain open. Typst CI verification is pending.

## 2026-12-02 — M-107 Typst preview verification

- Typst CI run [46904908707](https://github.com/Afthen/PS1-Research/actions/runs/46904908707) completed successfully. The job compiled every Typst source, uploaded PDFs, and published the proposal preview.
- The `typst-preview` branch README identifies source commit `075dd3446bf69b5337d0fff2f8c7263f032f42d3`, which contains the M-107 instantaneous torque×speed averaging rule.
- Updated the root README and canonical project context to the verified preview source and marked the M-107 Phase 04/07 records build-verified. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — Primary/secondary response hierarchy reconciled

- Rechecked the manuscript's Chapter I scope and objectives against the dashboard, canonical context, governing research contract, and engineering/methodology plans. The manuscript already defines maximum sustained brake/shaft power as the **primary response** and fuel-to-shaft efficiency at the corresponding maximum-power point as the **secondary response**.
- Corrected the active dashboard, project context, master-plan contract, engineering measurement plan, methodology recommendations, and M-81 audit summary so efficiency is no longer listed as a co-equal primary outcome. It remains the primary system-efficiency metric, but secondary in the overall research-response hierarchy.
- No manuscript edit was needed. Historical progress-log entries retain the terminology used at the time they were written.

## 2026-12-02 — Efficiency-metric wording disambiguated

- Follow-up scan found several older audit/context phrases still called fuel-to-shaft efficiency the “primary outcome/metric.” Updated active text to distinguish the hierarchy: maximum sustained shaft power is the primary research response; fuel-to-shaft efficiency at that point is the secondary research response and the primary system-efficiency measure.
- Fixed the README table row break introduced during the hierarchy update. Historical dated log entries remain unchanged.

## 2026-12-02 — M-108 boiler-operating personnel requirement

- A regulatory-source cross-check found that DOLE Rule 1162(7) refers minimum boiler-operating personnel to RA 8495, but the 2001 Supreme Court E-Library text points to Section 34 while the OSHC-hosted 2020 consolidated OSH Standards PDF prints Section 36. RA 8495 itself labels Section 34 as Personnel Required in Mechanical Plant and Section 36 as Practice Not Allowed for Firms and Corporations.
- Added a cautious manuscript sentence requiring DOLE confirmation of any applicable personnel/qualification requirement after final rated capacity and boiler classification are known. No section number, staffing threshold, or exemption is asserted in the manuscript.
- Added M-108 to the manuscript audit, reconciled the internal citation/evidence records, and added the requirement to Phase 03 and the researcher verification checklist. No bibliography entry was added because the 2020 PDF is retained as an internal discrepancy source, not cited in the manuscript.
- Typst CI verification is pending.

## 2026-12-02 — M-108 Typst preview verification

- Typst CI run [46906739896](https://github.com/Afthen/PS1-Research/actions/runs/46906739896) completed successfully. The job compiled every Typst source, uploaded PDFs, and published the proposal preview.
- The `typst-preview` branch README identifies source commit `a310d568ec389f4ab7e426d096ac588c0f2e4de7`, which contains the M-108 boiler-operating personnel gate sentence.
- Updated the root README and canonical project context to the verified preview source and marked the M-108 Phase 04/07 records build-verified. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — Historical comment-rendering regression check

- A historical comment-rendering regression check corrected a stale body field and strengthened the associated assertions.
- The Node test job passed in run [46909726502](https://github.com/Afthen/PS1-Research/actions/runs/46909726502). Runtime behavior was not independently verified in this record; the corresponding pull request was not merged at that checkpoint.

## 2026-12-02 — M-109 auxiliary-load boundary reconciliation

- Compared the manuscript's explicit auxiliary examples against the engineering and methodology plans. The latter identify a possible cooling-water pump, but the manuscript's example list did not name cooling-water/condenser auxiliaries.
- Added conditional coverage for any cooling-water pump or condenser fan used by the selected arrangement to the manuscript's theoretical energy boundary, system description, auxiliary-power definition, and true-power instrument requirement. Updated M-109 in the manuscript audit, Phase 04.6.3, the methodology recommendations, README dashboard, and canonical project context.
- No condenser arrangement or cooling device is assumed to exist. The final process-auxiliary inventory remains facility/expander-dependent; every included device must be measured over the synchronized steady-state window. Instrumentation/DAQ power must be classified consistently with the final boundary.
- Typst CI verification is pending. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — M-110 Philippine torque/speed standard source correction

- Rechecked the official full text of PNS/BAFS PABES 302:2020 and PNS/BAFS 397:2024 after tracing an accuracy claim across the methods recommendations, engineering plan, and source-search log.
- PABES 302:2020 Table 1 gives a 1% minimum scale of accuracy for torque and rotational speed and Annex A lists a Prony brake; it is a four-wheel tractor/PTO test standard, not a steam-expander requirement.
- PNS/BAFS 397:2024 requires regular instrument calibration/physical checks and describes stabilized dynamometer testing, but contains no torque/speed accuracy values. The earlier attribution of ±1% torque and ±0.5% speed to it was incorrect and has been withdrawn.
- Corrected the manuscript, methodology recommendations, engineering plan, source-search log, citation audit, evidence matrix, manuscript audit, and researcher verification notes. The manuscript uses 1% of measured value or better as a provisional instrument-performance target informed by PABES 302:2020 only, and distinguishes this from the separately calculated complete-chain measurement uncertainty.
- Added two standards references to the manuscript bibliography; current bibliography count is now 41 after a manual enumeration of the distinct author-year entries; the earlier 38/40 count was off by one. The 8-local/7-international core RRL is unchanged. Typst CI/preview verification is pending; no visual inspection was performed.

## 2026-12-02 — M-110 Typst preview verification

- Typst CI run [46912799946](https://github.com/Afthen/PS1-Research/actions/runs/46912799946) passed all compilation, artifact-upload, and preview-publication steps after the M-110 manuscript update.
- The `typst-preview` branch README identifies source commit `0beaeba6e94c66f80e5fc71718ed4d823a281933`, which includes the two new standards references, provisional torque/speed instrument-performance target, and separate uncertainty-budget requirement.
- Updated the root README, canonical project context, and Phase 07 preview record to the verified build. No visual inspection was performed under issue #22.

## 2026-12-02 — M-111 rotating-machinery safety reconciliation

- Cross-checked the manuscript Safety Considerations section against the shaft-power measurement plan and researcher-verification checklist. The latter already required shaft/coupling/brake guarding, overspeed protection, secure mounting, conditional rotor/flywheel containment, and brake heat management, but the manuscript safety paragraph focused on pressure/fire/electrical hazards.
- Added explicit rotating-part guarding, independent overspeed protection, secure mounting, conditional containment for any flywheel/high-energy rotating mass, brake thermal capacity and heat rejection, and stop/trip criteria for overspeed, abnormal vibration, guard failure, loss of required cooling, and uncontrolled load/shaft behavior.
- This is a requirements-level correction only. No specific expander, flywheel, brake, or cooling arrangement is assumed; final devices, thresholds, and PME review remain open. Typst CI/preview verification is pending; no visual inspection was performed under issue #22.

## 2026-12-02 — M-111 Typst preview verification

- Typst CI run [46913205780](https://github.com/Afthen/PS1-Research/actions/runs/46913205780) passed compilation, artifact upload, and preview publication after the M-111 safety-section correction.
- The `typst-preview` branch README identifies manuscript source commit `319e558163a109fcf4ddf30fadb5a56bdd42222a`, which includes rotating-machinery guarding, overspeed, conditional containment, brake heat-rejection, and stop/trip requirements.
- Updated the root README, canonical project context, and Phase 07 preview record. No visual inspection was performed under issue #22.

## 2026-12-02 — M-109 verification reconciled with M-110 preview

- The M-109 manuscript source commit `89878abdeeef31a6931d9bb07bb963e665cb57ba` compiled and published successfully in Typst CI run [46912145700](https://github.com/Afthen/PS1-Research/actions/runs/46912145700).
- The subsequent M-110 manuscript update was compiled in run [46912799946](https://github.com/Afthen/PS1-Research/actions/runs/46912799946), source commit `0beaeba6e94c66f80e5fc71718ed4d823a281933`; this source includes the M-109 cooling/condenser auxiliary wording.
- Reconciled the README Phase 04 status and Phase 07 preview sequence so M-109 and M-110 each have distinct build records. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — M-112 independent preheater overtemperature protection

- Compared the manuscript Safety Considerations against the engineering plan's explicit preheater safety hold points. The manuscript did not explicitly require an independent overtemperature cutout separate from the normal controller, or a fail-safe fuel shutoff if heating continues during loss of fuel flow/sensor failure.
- Added the independent cutout, fail-safe fuel shutoff, and stop/trip criteria for sensor failure and loss of fuel flow during heating. No numerical setpoint or hardware is assumed; the heater/fuel architecture, reset logic, interlocks, and qualified PME/process-safety review remain open.
- Typst CI/preview verification is pending. No visual inspection was performed under issue #22.

## 2026-12-02 — M-112 Typst preview verification

- Typst CI run [46913502006](https://github.com/Afthen/PS1-Research/actions/runs/46913502006) passed compilation, artifact upload, and preview publication after the M-112 safety-section correction.
- The `typst-preview` branch README identifies manuscript source commit `c28001fececd54fe4102c277dfd42575b2edf8b3`, which includes the independent preheater overtemperature cutout, fail-safe fuel shutoff, and stop/trip criteria.
- Updated the root README, canonical project context, and Phase 07 preview record. No visual inspection was performed under issue #22.

## 2026-12-02 — M-113 mechanical auxiliary/shaft measurement-plane boundary

- Cross-checked the fuel-to-shaft efficiency equation against the declared system boundary. External auxiliary electrical inputs were explicit, but a possible mechanically shaft-driven process auxiliary had no stated treatment relative to the brake measurement plane.
- Added a rule that the brake must measure net shaft output downstream of any mechanical auxiliary takeoff, or the auxiliary's shaft-power demand must be quantified and subtracted from gross shaft power. Mechanically consumed shaft power must not be counted as useful output.
- No shaft-driven auxiliary or drivetrain arrangement is assumed. Final measurement plane and any mechanical auxiliary inventory remain dependent on the selected expander/facility. Typst CI/preview verification is pending; no visual inspection was performed under issue #22.

## 2026-12-02 — M-113 Typst preview verification

- Typst CI run [46914061779](https://github.com/Afthen/PS1-Research/actions/runs/46914061779) passed compilation, artifact upload, and preview publication after the M-113 energy-boundary clarification.
- The `typst-preview` branch README identifies manuscript source commit `86c197b96481d373bcf5968110889cd8aaf7ec50`, which includes the rule for mechanically shaft-driven process auxiliaries and the brake measurement plane.
- Updated the root README, canonical project context, and Phase 07 preview record. No visual inspection was performed under issue #22.

## 2026-12-02 — M-114 combustion-exhaust/workplace-atmosphere correction

- Added source capture and safe discharge of combustion gases/vapors/mists, an OSH-approved general/local ventilation and workplace-monitoring plan for indoor or near-occupied tests, and calibrated ambient CO/other contaminant measurements where warranted by risk assessment.
- Added the official OSHC-hosted DOLE OSH Standards (as amended) as an n.d. reference and updated the evidence/citation registers. No numeric exposure limit, continuous-monitoring mandate, or emissions-performance claim is inferred; qualified OSH personnel set the sampling and stop/evacuation criteria.

## 2026-12-02 — M-115 temperature-treatment resolvability

- Rechecked the treatment-level selection procedure against the measurement-uncertainty requirements. The manuscript used viscosity, flash point, equipment limits, and preliminary trials to choose T1–T3, but did not explicitly require adjacent levels to be resolvable relative to atomizer-inlet temperature uncertainty and achieved control variation.
- Added a rule to widen treatment spacing or improve the sensor/control chain before definitive trials if combined measurement uncertainty or control variation is comparable to the level spacing. Sensor range, resolution, calibration, and response must be suitable for the selected levels.
- Numerical T1–T3 remain blocked on feedstock characterization, equipment capability, and PME/process-safety approval. Typst CI/preview verification completed in run [46914813614](https://github.com/Afthen/PS1-Research/actions/runs/46914813614), source commit `11a05f79825dde1f25d123d7599ecbfdb3251f1a`; no visual inspection was performed under issue #22.

## 2026-12-02 — M-114/M-115 Typst preview verification

- Typst CI run [46914813614](https://github.com/Afthen/PS1-Research/actions/runs/46914813614) passed the compile job and published the proposal preview after the M-114 exhaust/workplace-atmosphere correction and M-115 temperature-treatment resolvability criterion.
- The `typst-preview` branch README identifies manuscript source commit `11a05f79825dde1f25d123d7599ecbfdb3251f1a`, matching the current manuscript source and containing both corrections.
- Reconciled the README, canonical project context, and Phase 07 preview records. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — M-112 safety-wording consolidation preview

- Removed a duplicate mention of independent preheater overtemperature protection from the first safety-control list; the detailed requirement remains stated once with its independence from the normal controller and fail-safe fuel-shutoff logic.
- Typst CI run [46915722542](https://github.com/Afthen/PS1-Research/actions/runs/46915722542) compiled every Typst source, uploaded PDFs, and published the updated preview. The `typst-preview` README identifies source commit `95a4e30a1d3532f376b7fb688588286f79aa8ecc`.
- No visual inspection was performed under issue #22.

## 2026-12-02 — M-116 quantitative temperature-treatment separation rule

- Revisited M-115 after checking whether the qualitative words 'sufficiently separated' and 'comparable' yielded a reproducible pilot-data decision. They did not.
- Added a predeclared adjacent-level non-overlap criterion: the difference between achieved mean temperatures must exceed the expanded 95% uncertainty of that difference plus half the sum of the full 95% within-level control-band widths. Control bands are empirical or based on a justified distribution; the normal approximation uses 3.92 standard deviations for the full 95% width. This is a physical treatment-resolution check, not a significance test.
- Added M-116 to the manuscript audit, Phase 04 tracker, README, project context, and researcher verification checklist. Pilot data are still required to evaluate T1–T3. Typst CI verification completed in run [46916576342](https://github.com/Afthen/PS1-Research/actions/runs/46916576342), source commit `a755d71b5100adb238e3aceb99ccf70bd3cf7e9b`; no visual inspection was performed under issue #22.

## 2026-12-02 — M-116 Typst preview verification

- Typst CI run [46916576342](https://github.com/Afthen/PS1-Research/actions/runs/46916576342) passed compilation and published the proposal preview after the M-116 quantitative treatment-level separation rule.
- The `typst-preview` branch README identifies source commit `a755d71b5100adb238e3aceb99ccf70bd3cf7e9b`, matching the current manuscript source. The first compile attempt exposed a Typst subscript-tokenization issue; the paired index was quoted using the manuscript's existing text-subscript convention, and the subsequent compile passed.
- Updated the README, canonical project context, and Phase 07 preview record. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — M-117 atomizing-air control and energy boundary

- Cross-checked the controlled-variable list, instrument table, experimental procedure, and system boundary against the literature's air-assisted WCO atomization precedents. The manuscript controlled combustion air but did not explicitly distinguish a separate atomizing-air stream.
- Made atomizing-air controls conditional on the selected atomizer: if air-assisted, hold and record atomizing-air pressure/flow separately from combustion air; include compressor/booster power or allocated facility compressed-air energy. If not air-assisted, document atomizer type and fuel/nozzle pressure. If facility compressed air cannot be metered/allocated, disclose the exclusion and do not call the metric complete system fuel-to-shaft efficiency.
- Updated the manuscript, M-117 audit, Phase 04 tracker, engineering measurement plan, methodology recommendations, cost estimate, README, project context, and researcher verification checklist. The atomizer type remains unselected; no atomizing-air source is assumed. Typst CI verification completed successfully in run [46917651273](https://github.com/Afthen/PS1-Research/actions/runs/46917651273), source commit `4bccd9303ac025c714eb8a6ef90350efd7dfae96`.

## 2026-12-02 — M-117 Typst preview verification

- Typst CI run [46917651273](https://github.com/Afthen/PS1-Research/actions/runs/46917651273) passed compilation and published the proposal preview after the M-117 atomizing-air control and energy-boundary correction.
- The `typst-preview` branch README identifies source commit `4bccd9303ac025c714eb8a6ef90350efd7dfae96`, matching the current manuscript source. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — M-118 expander exhaust/backpressure control

- Cross-checked the controlled-variable list and measurement plan against the steam-expander performance boundary. The manuscript controlled inlet pressure/temperature but did not explicitly define the exhaust/backpressure condition.
- Added a conditional control: if a condenser is used, hold and record exhaust/condensing pressure and cooling-water inlet temperature/flow (plus outlet temperature for heat-rejection context); if atmospheric exhaust is used, document the fixed unobstructed discharge and ambient pressure. Added corresponding pressure/temperature/flow measurement needs, procedure records, engineering/methodology guidance, cost allowance, and researcher checklist item.
- No condenser or exhaust configuration is assumed. The actual arrangement remains dependent on the selected expander and facility. Typst CI verification completed successfully in run [46918169643](https://github.com/Afthen/PS1-Research/actions/runs/46918169643), source commit `18eab63132343c8fa68f8a48decfa13e831314ad`; no visual inspection was performed under issue #22.

## 2026-12-02 — M-118 Typst preview verification

- Typst CI run [46918169643](https://github.com/Afthen/PS1-Research/actions/runs/46918169643) passed compilation and published the proposal preview after the M-118 expander exhaust/backpressure and conditional condenser-control correction.
- The `typst-preview` branch README identifies source commit `18eab63132343c8fa68f8a48decfa13e831314ad`, matching the current manuscript source. No visual/layout inspection was performed under issue #22.

## 2026-12-02 — M-119 furnace-draft/combustion-chamber pressure control

- Added a conditional furnace-draft/combustion-chamber pressure control to the manuscript. If the selected burner/boiler requires controlled or negative draft, maintain and record the manufacturer/PME-approved pressure band with a suitable low-range differential-pressure instrument; stop operation on loss or reversal of required draft according to the approved safety procedure. If the design is not draft-controlled, document the chamber/exhaust arrangement. No universal draft setpoint is assumed.
- Reconciled the controlled-variable table, instrument table, trial procedure, safety section, engineering measurement plan, methodology recommendations, cost register, and researcher verification checklist. The differential-pressure channel remains conditional and unpriced pending the selected burner/boiler and manufacturer/PME review.

## 2026-12-02 — M-119 Typst preview verification

- Typst CI run [46918971560](https://github.com/Afthen/PS1-Research/actions/runs/46918971560) passed compilation, artifact upload, and preview publication.
- The `typst-preview` branch README identifies source commit `8f6045db315419bd192f2e9aeb3a554d696de432`; the current manuscript blob matches that source. No visual/layout inspection was performed under issue #22.
- Updated the README dashboard, canonical project context, and Phase 07 preview record. No numeric draft setpoint or unverified apparatus requirement was introduced.

## 2026-12-02 — M-120 absolute pressure reference for steam properties

- The manuscript used IAPWS-IF97/steam tables but did not explicitly state that steam-property pressure inputs must be absolute, and the pressure-instrument row did not cover subatmospheric condenser exhaust. Gauge pressure cannot be inserted directly into the steam-property calculation; a condenser may operate below ambient pressure.
- Added the rule to use absolute pressure for steam-property calculations. If gauge pressure is measured, record simultaneous local atmospheric pressure and convert using `p_abs = p_g + p_atm`. If condenser exhaust is subatmospheric, use an absolute-pressure or suitably ranged vacuum transducer. Updated the instrument table, trial procedure, engineering plan, methodology recommendations, cost estimate, audit, and researcher verification checklist.
- The existing ₱975 calibration fee is for a 0–20 bar gauge and does not establish calibration coverage for a vacuum/absolute-pressure transducer or barometer. Actual condenser selection, pressure range, and calibration remain open.

## 2026-12-02 — M-120 Typst preview verification

- Typst CI run [46919334109](https://github.com/Afthen/PS1-Research/actions/runs/46919334109) passed compilation, artifact upload, and preview publication.
- The `typst-preview` branch README identifies source commit `c338e6bb210d8849069e896cedb9073b7417d8f0`; the current manuscript blob matches that source. No visual/layout inspection was performed under issue #22.
- Updated the README dashboard, canonical project context, and Phase 07 preview record. No condenser arrangement or pressure range was assumed.

## 2026-12-02 — M-121 powered furnace-draft/exhaust auxiliary energy

- M-119 added conditional furnace-draft monitoring, but the system electrical boundary did not explicitly include a separate induced-draft/exhaust fan or powered draft-control device. If the selected burner/boiler uses one, omitting it would understate steady-state energy input and overstate fuel-to-shaft efficiency.
- Added any separate induced-draft/exhaust fan or powered draft-control device to the system boundary and true-power-analyzer row. The same device must not be counted twice if the combustion-air blower also provides the draft function. Updated the engineering plan, methodology recommendations, cost register, audit, README, project context, and researcher verification checklist. No separate fan is assumed; the actual arrangement remains unselected.

## 2026-12-02 — M-121 Typst preview verification

- Typst CI run [46919730497](https://github.com/Afthen/PS1-Research/actions/runs/46919730497) passed compilation, artifact upload, and preview publication.
- The `typst-preview` branch README identifies source commit `7e7c16562ab7d9ff2bf97471e1914ee98f101a33`; the current manuscript blob matches that source. No visual/layout inspection was performed under issue #22.
- Updated the README dashboard, canonical project context, and Phase 07 preview record. No separate induced-draft fan or additional electrical load was assumed.

## 2026-12-02 — M-81 decision queued in GitHub inbox

- Created [issue #28 — Resolve H0/H1 inference path](https://github.com/Afthen/PS1-Research/issues/28) using the repository's Agent inbox template. It asks the researcher to choose between (A) retaining formal H0/H1 with an approved independent-run inferential plan or (B) reframing as a descriptive exploratory engineering evaluation without significance claims.
- Posted an `[AGENT REPLY]` interpretation and recommendation. The decision is high priority after facility/run-feasibility and adviser/statistician gates; no isolated manuscript/statistics edit was made.
- Added issue #28 to the README dashboard, canonical project context, M-81 audit disposition, and Phase 04 execution plan. Acceptance criteria prohibit inventing a test or sample size before pilot/design evidence.

## 2026-12-02 — M-122 quantitative steady-state acceptance framework

- The manuscript used “predetermined steady state” and “predeclared steady-state criterion” without specifying an auditable framework. Added a requirement to predeclare monitored channels, stabilization/dwell windows, allowable within-window variation and trend limits, and out-of-tolerance handling.
- The monitored set includes WCO atomizer-inlet temperature/mass flow, combustion air, boiler/expander inlet state, furnace draft where controlled, expander exhaust/backpressure, condenser cooling-water conditions if used, and torque/speed and auxiliary-power signals at the selected load point. Numerical limits must be based on pilot repeatability, instrument uncertainty, system response, and the approved operating envelope; apply the same rules across treatments and load points. No arbitrary thresholds were invented.
- Updated the engineering measurement plan, methodology recommendations, audit, Phase 04 tracker, README, canonical project context, and researcher verification checklist. Actual limits remain pending the selected equipment and qualified pilot operation.

## 2026-12-02 — M-122 Typst preview verification

- Typst CI run [46920067103](https://github.com/Afthen/PS1-Research/actions/runs/46920067103) passed compilation, artifact upload, and preview publication.
- The `typst-preview` branch README identifies source commit `fdae1ac98cc4c495b805c0be2936fa027fe40914`; the current manuscript blob matches that source. No visual/layout inspection was performed under issue #22.
- Updated the README dashboard, canonical project context, and Phase 07 preview record. Numerical steady-state tolerances remain open until equipment selection and pilot data.

## 2026-12-02 — M-123 safe steam and pressure-relief discharge routing

- The safety section required pressure relief and recorded venting but did not specify safe routing of boiler safety-valve discharge, expander atmospheric exhaust, blowdown, and vents. Hot steam/condensate can scald personnel; poorly designed discharge piping can restrict relief flow or impose backpressure.
- Added safe discharge routing away from personnel/occupied areas, with PME/manufacturer review of line sizing, supports, drainage, termination, and relief-device backpressure. Discharge paths must remain unobstructed and hot condensate/steam must be managed. Updated the engineering plan, methodology recommendations, pressure-system cost scope, audit, README, project context, and researcher verification checklist. Final routing remains equipment/site-dependent.

## 2026-12-02 — M-123 Typst preview verification

- Typst CI run [46920476195](https://github.com/Afthen/PS1-Research/actions/runs/46920476195) passed compilation, artifact upload, and preview publication.
- The `typst-preview` branch README identifies source commit `7a80667865b3af2e12fab9a25f318b16082c42c6`; the current manuscript blob matches that source. No visual/layout inspection was performed under issue #22.
- Updated the README dashboard, canonical project context, and Phase 07 preview record. No relief-valve setpoint or discharge geometry was assumed.

## 2026-12-02 — M-124 external thermal input in the system boundary

- The steady-state denominator covered fuel chemical energy and external auxiliary electricity but did not explicitly address external heat supplied to feedwater or another process stream. If externally preheated feedwater, auxiliary steam, or another external heat source crosses the boundary, omitting it would overstate fuel-to-shaft efficiency.
- The manuscript now requires external thermal input to be absent or measured over the same steady-state interval and included in the denominator. If present, the outcome must be labelled total-input-to-shaft efficiency; if absent, document that no external thermal input is used. Internal recovered heat remains an internal transfer and must not be double-counted.
- Updated the instrument table with conditional thermal measurement, engineering plan, methodology recommendations, cost register, audit, README, project context, and researcher verification checklist. No external heat source is assumed.

## 2026-12-02 — M-124 Typst preview verification

- Typst CI run [46921000097](https://github.com/Afthen/PS1-Research/actions/runs/46921000097) passed compilation, artifact upload, and preview publication.
- The `typst-preview` branch README identifies source commit `63429733e11353224390fdcbe08dce569541ac9b`; the current manuscript blob matches that source. No visual/layout inspection was performed under issue #22.
- Updated the README dashboard, canonical project context, and Phase 07 preview record. No external thermal input or facility arrangement was assumed.

## 2026-12-02 — M-124 generalized input-to-shaft equation and Typst correction

- Generalized the efficiency equation to include the measured external thermal-energy rate, Q_ext, in addition to all fuel-energy rates and external auxiliary electrical power. The term is zero when no external heat crosses the boundary. The result remains fuel-to-shaft efficiency when Q_ext = 0; if external thermal input is present, the result is labelled total-input-to-shaft efficiency.
- Synchronized the manuscript equation with the engineering plan and methodology formula. An initial Typst build [46921350971](https://github.com/Afthen/PS1-Research/actions/runs/46921350971) failed because a single-quoted subscript was parsed as an unknown variable; changed it to the existing quoted-string subscript convention and verified the corrected build.

## 2026-12-02 — M-124 corrected Typst preview verification

- Typst CI run [46921458904](https://github.com/Afthen/PS1-Research/actions/runs/46921458904) passed compilation, artifact upload, and preview publication.
- The typst-preview branch README identifies source commit 6f53be72f017030c5f5e16139bee5b987fe4ffd2; the current manuscript blob matches that source. No visual/layout inspection was performed under issue #22.
- Updated the README dashboard, canonical project context, and Phase 07 preview record to the corrected equation build.

## 2026-12-02 — M-125 SFC unit conversion and preview status

- Clarified that kg/kWh requires WCO mass flow in kg/h and brake power in kW; if gravimetric mass flow is in kg/s, multiply by 3600 before division. The calculation record must preserve the raw mass/time observation and explicit unit conversion.
- Also aligned the earlier maximum-sustained-power paragraph with M-122 by naming the monitored channels, dwell window, variation/trend limits, and out-of-tolerance rules that must be set during qualified pilot operation.
- Updated the audit, Phase 04 tracker, methodology recommendations, researcher checklist, README, and canonical project context. The last published PDF remains source commit 6f53be72f017030c5f5e16139bee5b987fe4ffd2; no Typst run is yet recorded for the M-125 manuscript source, so preview verification remains pending.

## 2026-12-02 — M-126 WCO aliquot thermal-history control

- Added sealed, labelled aliquots for independent runs where practical, avoiding repeated heat/cool cycling between temperature treatments. If reuse is unavoidable, the protocol must record and balance heat/cool cycle count and cumulative residence time at each treatment temperature, with aliquot ID retained in the raw data.
- Updated the controlled-variable table, feedstock preparation, trial procedure, engineering measurement plan, methodology recommendations, researcher verification checklist, audit, Phase 04 tracker, README, and canonical project context. No fixed hot-hold duration was invented before equipment/pilot definition.
- The current manuscript source is `bba64900e503cbbe2204a2369cb1d310309ec4bc`. The latest published preview remains at M-124 source commit `6f53be72f017030c5f5e16139bee5b987fe4ffd2`; no Typst run is recorded for the current M-125/M-126 source, so preview verification remains pending.

## 2026-12-02 — M-127 boiler water-level indication and low-water cutoff

- Added pressure-rated boiler water-level indication and an independent low-water cutoff with fail-safe fuel shutdown to the controlled-variable and instrument tables. The startup procedure requires verification of the indication and cutoff before firing.
- Updated the engineering plan, methodology recommendations, pressure-system cost scope, audit, Phase 04 tracker, README, project context, and researcher verification checklist. Hardware and trip setpoint remain subject to the selected boiler design and PME/manufacturer review; no setpoint is assumed.
- Current manuscript source is `780c3ddd52924b6486c6f9dc93155039c60275f3`. No Typst CI run is recorded for the current M-125/M-126/M-127 source; the published PDF remains at M-124 source commit `6f53be72f017030c5f5e16139bee5b987fe4ffd2` and is pending refresh.

## 2026-12-02 — M-129 independent boiler high-pressure limit/shutdown

- Clarified that the high-pressure limit/shutdown must use a sensing/control path independent of the normal pressure controller and must fail safe to shut off fuel/heat input. The pre-firing procedure now requires a function test. The relief valve remains a separate mechanical protection device.
- Updated the instrument table, controlled-variable table, safety section, startup procedure, engineering plan, methodology recommendations, audit, Phase 04 tracker, README, canonical context, and researcher checklist. Setpoint/reset remain subject to code, manufacturer, and licensed PME review.
- Current manuscript source is `2e65119d29046164e547f1a45c5e7df4ebb53e56`. No Typst CI run is recorded for the M-125–M-129 source; the published PDF remains at M-124 source commit `6f53be72f017030c5f5e16139bee5b987fe4ffd2` and is pending refresh.

## 2026-12-02 — M-130 temperature-level uncertainty component separation

- The T1–T3 separation rule previously included repeatability in the expanded uncertainty of the difference while empirical within-level bands also captured observed repeatability and within-window control variation. This could double-count the same contribution.
- Updated the manuscript to include only uncertainty components not already represented in the empirical bands, excluding repeatability/control variation from U(ΔT,95) when already captured by C95. Updated methodology recommendations, researcher verification checklist, audit, Phase 04 tracker, README, and canonical project context. The numerical treatment levels remain pending feedstock characterization and pilot data.
- Current manuscript source is `15889882708d9a028b9c71700bbef8549b37edd8`; no Typst CI run is recorded for the M-125–M-129 source. The published preview remains at M-124 source commit `6f53be72f017030c5f5e16139bee5b987fe4ffd2` and is pending refresh.

## 2026-12-02 — M-131 steam-quality sampling plane

- The separator-plus-throttling calorimeter method was described as representative but did not specify that the sample must represent the steam entering the expander. A sample taken upstream of a state-changing pressure-reducing/control component or a heat-loss segment may not represent expander-inlet conditions.
- The manuscript now requires sampling at or immediately upstream of the expander inlet, downstream of state-changing components, and documenting the sampling plane and any intervening heat/pressure loss. Updated the instrument table, Phase 03 measurement gate, engineering plan, methodology recommendations, audit, Phase 04 tracker, README, canonical project context, and researcher verification checklist. Final probe design remains subject to facility/PME review.
- Current manuscript source is `842bec2482a6cda94e1d552f708ce881342c3193`. No Typst CI run is recorded for the M-125–M-132 source; the published preview remains at M-124 source commit `6f53be72f017030c5f5e16139bee5b987fe4ffd2` and is pending refresh.

## 2026-12-02 — M-132 expander-inlet steam mass-flow measurement plane

- The steam-side energy calculation depends on the mass flow entering the expander, but the instrument list previously allowed a meter or condensate collection without defining how the measured plane related to the expander inlet. Added a requirement to measure at or immediately upstream of the expander inlet, or validate a mass balance that reconciles an alternate plane and accounts for drains, vents, leakage, condensate capture, and inventory changes.
- Updated the instrument table, steam mass-flow definition, condensate-capture conditions, trial procedure, engineering plan, methodology recommendations, audit, Phase 04 tracker, README, canonical project context, and researcher verification checklist. The actual measurement/collection arrangement remains a facility and design gate.
- Current manuscript source is `dfdff5014a96ccd6289c95b049215369eca35ab4`. No Typst CI run is recorded for the M-125–M-131 source; the published preview remains at M-124 source commit `6f53be72f017030c5f5e16139bee5b987fe4ffd2` and is pending refresh.

## 2026-12-02 — M-128 conditional system-input-to-shaft terminology synchronization

- Confirmed the general metric is system-input-to-shaft efficiency, with conditional labels tied to the actual energy boundary: WCO-to-shaft for WCO-only firing when external thermal input is zero; mixed-fuel fuel-to-shaft when co-fuel continues and external thermal input is zero; total-input-to-shaft whenever external thermal input is present.
- The manuscript already carries this distinction through the research questions, objectives, operational definition, gap statement, system boundary, formula, and data analysis. Added the formal audit/plan/checklist record and clarified that this terminology decision does not resolve the separate inferential-framing decision in issue #28.

## 2026-12-02 — M-134 external thermal-input measurement basis

- The proposal required externally supplied heat to be measured and included in the system-input denominator, but did not specify a defensible method for obtaining the net rate. Supply temperature or heater rating alone is insufficient, and counting both process-side heat gain and utility-side heat drop for the same transfer would double-count energy.
- The manuscript now requires a calibrated heat meter or measured flow/enthalpy balance: receiving-stream enthalpy rise for externally preheated feedwater, or utility-side enthalpy drop including return/condensate state for indirect heating; one side only. Directly injected auxiliary steam requires measured mass flow/state and a declared reference state in the same mass/energy balance. If an electrically powered heater's measured real power is already included in the auxiliary electrical sum, its process-side heat duty is not counted again. The engineering plan, methodology recommendations, dashboard, master plan, audit, and researcher checklist are aligned. An electrically powered heater already counted by its measured real power is not counted again by its process-side duty. The cost register already includes conditional heat-meter or calibrated flow/temperature measurement if external thermal input is actually used.
- Manuscript source commit: `de281fc230e8dc661086b1981a7368394c620277`. No successful Typst CI run is yet associated with this source. The published preview remains at the M-124 source until the new source is successfully built; no PDF page/layout review is performed under issue #22.

## 2026-12-02 — M-135 electrical-heater versus external-thermal-input classification

- A final cross-document pass found that the M-134 manuscript definition correctly counts an electrically powered heater through measured real auxiliary power and prohibits adding the same delivered process-side heat duty again as `Q̇_ext`, but the engineering plan, methodology recommendation, and older M-124 summaries still used broad wording around externally preheated feedwater. That could misclassify an electric heater as an external thermal utility or apply total-input-to-shaft labels when no external thermal source crosses the boundary.
- Updated the engineering plan, methodology recommendation, master plan, README, project context, manuscript audit, and researcher verification checklist. The contract is now explicit: an electrically powered feedwater/WCO heater contributes measured real power once in `ΣP_aux`; only thermal energy supplied across the system boundary by an external thermal utility or injected steam makes `Q̇_ext` nonzero. If `Q̇_ext>0`, report total-input-to-shaft regardless of concurrent fuels. If `Q̇_ext=0`, report WCO-to-shaft for WCO-only steady-state firing, or mixed-fuel fuel-to-shaft if another fuel continues.
- This is a cross-document consistency correction only. The manuscript's M-134 passage already contained the correct accounting distinction and was not modified; manuscript source remains `de281fc230e8dc661086b1981a7368394c620277`. No new Typst build has been requested or claimed. The published PDF remains at the M-124 source until the researcher manually dispatches Typst CI under issue #29. No PDF visual inspection was performed under issue #22.

### 2026-12-03 — M-136: clarify electrical heating versus external thermal utility

- Re-audited every `Q̇_ext`/external-feedwater-heating reference after M-135. The engineering measurement plan and methodology recommendations already distinguish an electrically powered heater from a thermal utility, but the manuscript's preceding boundary paragraph, instrument-table row, and trial-recording instruction remained broad enough to invite a conflicting interpretation.
- Revised `manuscript/revised_proposal.typ` so only an external thermal utility or directly injected auxiliary-steam/thermal stream crossing the declared boundary contributes to `Q̇_ext`. An electrically powered heater inside the boundary is represented once by measured real power in `ΣP_aux`; its delivered process-side heat duty is not added to `Q̇_ext`.
- Reconciled the corresponding energy-accounting paragraph in `PROJECT_CONTEXT.md` and the external-thermal-input item in `quality/researcher-verification-notes.md`. Added M-136 to `quality/manuscript-audit.md` and `quality/master-execution-plan.md`.
- Manuscript source commit: `4e8c400d04153048f9c6e7b1155887bd789825cf`. Typst CI run [46930427479](https://github.com/Afthen/PS1-Research/actions/runs/46930427479) passed all compile, artifact-upload, and preview-publication steps. The `typst-pdfs` artifact is `15632627818`; the `typst-preview` README independently identifies the same exact source commit. No visual inspection performed under issue #22.

### 2026-12-03 — M-137: qualify external feedwater-heating measurement language

- A repository-wide follow-up scan found residual broad wording in the manuscript's heat-measurement sentence, the engineering plan, methodology recommendation, and canonical project context. Although each document contained the electric-heater exception elsewhere, the generic “externally/thermally preheated feedwater” wording could still imply that an electrically powered heater creates `Q̇_ext`.
- Restricted the feedwater heat-meter/enthalpy-rise procedure to feedwater heated by an external thermal utility. Reiterated that an electrically powered heater inside the boundary is counted once through measured real power in `ΣP_aux`; its delivered heat duty is not added to `Q̇_ext`. Defined zero `Q̇_ext` by absence of an external thermal utility or directly injected thermal stream crossing the boundary.
- Updated manuscript, engineering measurement plan, methodology recommendation, and `PROJECT_CONTEXT.md`. Source commit: `ea4c59615c932dd8b3d94b55752b648f3282fb11`.
- Typst CI run [46931851637](https://github.com/Afthen/PS1-Research/actions/runs/46931851637) succeeded: all Typst sources compiled, artifact `typst-pdfs` ID `15633288718` uploaded, and the preview branch was updated. Its README identifies the same source SHA. No visual inspection performed under issue #22.

### 2026-12-03 — M-138: cite the small steam-expander measurement method

- Added Weerasinghe and Hounsham (2017) to the Chapter II comparative synthesis and Chapter III method discussion. The full open-access paper supports a small steam-expander measurement rig using an inline torque transducer, optical pulse encoder, synchronized steam pressure/temperature acquisition, condensate mass measurement, and a reheater-based wet-steam quality analyzer.
- Kept the source method-only: it is not WCO combustion evidence, no performance/pressure values are transferred as design targets, and it is not counted in the 8-local/7-international core RRL. Added the reference to the bibliography (42 entries) and updated the evidence/citation/RRL audits.
- Manuscript source commit: `dade27533567f851f068a3e9e87d8531003226e3`. Typst CI run [46932511954](https://github.com/Afthen/PS1-Research/actions/runs/46932511954) passed compilation, artifact upload (`typst-pdfs`, ID `15633454549`), and preview publication; the preview README matches the source SHA. No visual inspection performed under issue #22.

### 2026-12-03 — M-139: localize theoretical-framework citations

- Added targeted citations to the Chapter I claims on temperature-dependent viscosity (Pugazhvadivu & Jeyachandran, 2005), Hagen–Poiseuille flow (White, 2016), atomization/dimensionless groups (Lefebvre & McDonell, 2017), combustion stoichiometry/excess air (Turns, 2012), steam-state properties (IAPWS, 2007), and torque–angular-speed brake power (Çengel et al., 2019).
- All six references were already present in the bibliography. No new source was added; the 42-entry bibliography and 8-local/7-international core RRL are unchanged.
- Manuscript source commit: `8f2232bee0363e11c7a1c6f5420f4d659096581f`. Typst CI run [46932654933](https://github.com/Afthen/PS1-Research/actions/runs/46932654933) passed compilation, artifact upload (`typst-pdfs`, ID `15633964339`), and preview publication; the preview README matches the source SHA. No visual inspection performed under issue #22.

## 2026-12-03 — M-140 missing-reference correction and preview refresh

- A cross-check of M-139 found that its Pugazhvadivu and Jeyachandran (2005) in-text citation had no matching entry in the current bibliography; the prior citation-audit statement that all six sources were listed was incorrect.
- Replaced the citation with Khalighi et al. (2025), *ACS Omega*, 10(26), 27699–27721, DOI 10.1021/acsomega.4c09412. The open-access full text reports Brookfield dynamic-viscosity measurements of raw WCO at atmospheric pressure over 297.73–372.20 K. The Chapter I statement now reports only that measured trend and explicitly requires characterization of the project's actual feedstock.
- Added Khalighi et al. as a non-core background/methods reference. The bibliography now contains 43 entries; the Chapter II core remains 8 Philippine/local and 7 international. Pugazhvadivu and Jeyachandran remains a verified, excluded pre-cutoff source and is no longer cited in the manuscript.
- Updated the citation audit, claim–evidence matrix, RRL-balance audit, manuscript audit (M-140), master plan, project context, and README preview pointer. No RRL row or research-gap claim changed.
- Typst CI run [46938397846](https://github.com/Afthen/PS1-Research/actions/runs/46938397846) succeeded for manuscript source commit `df03363983005abbdd6161215464a7246e7fcbe2`. The `typst-preview` README identifies the same source, and the current manuscript blob matches it. Issue #29 was updated with the latest 43-entry preview provenance. No visual inspection was performed under issue #22.
- Key commits: manuscript `df03363983005abbdd6161215464a7246e7fcbe2`; citation audit `9a2896447c782ee6439ebc47d905fe7fb0c50a11`; evidence matrix `1ca7d4ab6801cc6acd3d4dde1ad0a18f84d78974`; RRL audit `8e4793ded2cbd7e86fb74c1b155fdb183e8257d1`; manuscript audit `5f0f35f771a794d9bbb38fbed44f3bf496f1e16c`; master plan `f8357e7d3e5d4738a82b40724db9e627afdc8cf6`; project context `d39a10ea6cba2cf1d25f3704359cf75dfdda7125`; README `6d86dd9d819e5c676f7ead73a92970132b7b7466`.

## 2026-12-03 — Dashboard metrics refresh

- Added the current 8-local/7-international core RRL balance, 43-entry bibliography count, and ₱13,248 partial characterization/calibration allowance to the compact README dashboard. The amount is explicitly labelled partial, not an all-in project estimate.
- Updated the latest agent replies in issues #23 and #29 in place and aligned their first-line marker with the repository's exact `[AGENT REPLY]` convention.
- README commit: `f554960d93cd3cec378a05108ea2b5602339c5bd`.

## 2026-12-03 — M-141 WCO property-variability citation and preview refresh

- Closed the remaining M-97 Chapter I property-variability citation gap. Added Awogbemi and Von Kallon (2024), *International Journal of Ambient Energy*, 45(1), Article 2345253, DOI 10.1080/01430750.2024.2345253, to the introduction and bibliography. Its open-access full text supports the stated frying-related oxidation, hydrolysis, thermal degradation, polymerization, food contamination, moisture/material contamination, and source/usage/storage variability.
- Together with M-140's Khalighi et al. (2025) viscosity-temperature citation, both M-97 background claims now have direct sources. Both are non-core background/methods references, not Chapter II RRL rows. Core RRL remains 8 Philippine/local and 7 international; bibliography now contains 44 entries.
- Updated the citation audit, claim–evidence matrix, source-search log, RRL-balance audit, manuscript audit (M-97/M-141), master plan, project context, and README dashboard. The 44-entry bibliography count was reconciled in current-status records; historical counts were retained where they describe earlier snapshots.
- Typst CI run [46939532449](https://github.com/Afthen/PS1-Research/actions/runs/46939532449) succeeded for manuscript source commit `eed80869e013961715a33b8e63ca3d00ba9835ad`. The `typst-preview` README identifies the same source, and the current manuscript blob matches it. Issue #29 was updated in place with the latest source/build parity and 44-entry count. No visual inspection was performed under issue #22.
- Key commits: manuscript `eed80869e013961715a33b8e63ca3d00ba9835ad`; manuscript audit `55c8424518154ce577ccf30a05a449806860601b`; evidence matrix `e86054b65fe9a6a7afc0fc34bfd1c3e500249378`; citation audit `0665be6913fb636aab76cb0ab4082f57b8cc7c6b`; RRL audit `b2840763d3155b2e25e4698ddbf152cae007692e`; source-search log `ca0683296b366ada065fb1a206774082bce97ee1`; master plan `e9e98094b436f5ba69508e89d201b060ddbf46b6`; project context `26b63e57664d215e6b4a17f92b8fa655eaf2048d`; README `29abf533aa71d020bc587add8772715fdb537bb2`.

## 2026-12-03 — M-142 disclosure of the Polsri WCO/kerosene steam-plant thesis

- Added a qualified reference to Erik Saputra's 2015 Politeknik Negeri Sriwijaya thesis in the Chapter I prior-research paragraph and transparency note. The official abstract describes a literature-study/design method and kerosene/WCO blend scenarios; detailed methodology and results chapters are restricted. The abstract's 40.55% efficiency and 7.692 J/s values are disclosed but not used as measured benchmarks.
- Added the thesis record to the bibliography as pre-cutoff design-level prior art, not a core RRL source. The five companion thesis records remain internal-only. The core Chapter II balance remains 8 Philippine/local + 7 international; bibliography now contains 45 entries.
- Updated the citation audit, claim–evidence matrix, gap-validation audit, manuscript audit (M-71/M-142), master plan, project context, RRL-balance audit, source-search log, README dashboard, and issue #29 preview record.
- Typst CI run [46940625338](https://github.com/Afthen/PS1-Research/actions/runs/46940625338) succeeded for manuscript source commit `9d91f2f5834cc01d22e9219fe3cc979e4a5f9581`. The `typst-preview` README identifies the same source and the current manuscript blob matches. No visual inspection was performed under issue #22.
- Key commits: manuscript `9d91f2f5834cc01d22e9219fe3cc979e4a5f9581`; citation audit `eaff061dbe4f15dca7bd99dff43f6bf322a3f99f`; gap audit `617c7d3d61a0ebcb8d04ff31483e8bc13880bb79`; manuscript audit `f3632ea81a70eaff8144b7883cf385914e21b705`; master plan `9ebd954ddc49d821cd9c4653b69e2382357df81a`; project context `5a0c8900dd69c26f08b8b431c8c2bf78dcf45f71`; RRL audit `e8dc3cf1519753b4a5990581ab14c31eecf02507`; source-search log `99e0b705ae35be1608e408f1d6c4ccfd9777e6f9`; README `388ef843dfa8eca051555f81df1662f527dc935f`.

## 2026-12-03 — M-142 prior-art disposition reconciliation

- Reconciled the manuscript audit (M-71/M-142), source-search log, and citation-audit cluster record after Saputra (2015) was added to the manuscript. Only Saputra is cited in the transparency note; the five companion Polsri theses remain internal-only. The source is abstract-level, pre-cutoff prior art and is not a core RRL study or a performance benchmark.
- Commits: manuscript audit `da44059310f1b2865185aab95d3974d1bb9d8ccf`; source-search log `d12cf112fe90a53a68988e8fcc5197fc7f261d81`.

## 2026-12-03 — Dashboard cost qualifier

- Clarified that the README's ₱13,248 figure is the **trimmed partial** characterization/calibration package, not the ₱14,283 three-point package and not a complete characterization or all-in project estimate. The trimmed package omits density, acid value, insoluble-solids determination, and ash if a daf basis requires conversion.
- README commit: `b1c01a3974139ea743f1d86a0b013909225102a4`.

## 2026-12-03 — Reconcile canonical context and Phase 04 plan through M-142

- Updated `PROJECT_CONTEXT.md` in place to record the M-125–M-142 manuscript/evidence changes, the current 45-entry bibliography, the 8-local/7-international core RRL, the M-142 Polsri prior-art qualification, and the latest published preview source/run. Corrected the unresolved-action wording so the ≤₱20,000 base-case / ≤₱40,000 risk-adjusted budget rule is recorded as the current working interpretation rather than a pending question.
- Updated `quality/master-execution-plan.md` to the 3 December state and added a consolidated Phase 04.6.3 M-125–M-142 reconciliation. Kept the phase open: sentence-level source verification, final gap acceptance, facility access, statistical framing, and apparatus/safety gates remain unresolved.
- Rechecked the open issue inbox. Only issue #15 (researcher-side facility/inventory action) and issue #28 (H0/H1 decision) remain open. No new researcher instruction was present.
- Verification: fetched the updated files after each write; no manuscript source changed, so no new Typst build or visual inspection was claimed. The latest preview remains run [46940625338](https://github.com/Afthen/PS1-Research/actions/runs/46940625338), source commit `9d91f2f5834cc01d22e9219fe3cc979e4a5f9581`.
- Remaining: continue Phase 04.6.3 sentence-level claim verification; do not close #15 or #28 without the required external confirmation/researcher decision.

## 2026-12-03 — M-133 calorimeter sample-branch flow accounting reconciled

- Rechecked the M-133 finding in `quality/manuscript-audit.md`: a calorimeter sample branch upstream of the main steam-flow meter diverts steam that does not reach the expander, so an upstream meter would overstate expander-inlet flow.
- The manuscript, engineering measurement plan, methodology recommendations, and researcher checklist already require the main-flow meter downstream of the sample takeoff or quantified subtraction of the diverted sample over the same interval. Added M-133 explicitly to the Phase 04 plan and canonical context; no new manuscript edit was required.
- Verification: source documents fetched from `research-hardening`; no Typst build or visual inspection was needed because manuscript source did not change.

## 2026-12-03 — M-143 Sulistyo et al. (2025) full-text prior-art audit

- A focused search for WCO preheating/atomization surfaced Sulistyo et al. (2025), *Journal of Sustainable Development of Energy, Water and Environment Systems*, 13(1), 1120533, DOI 10.13044/j.sdewes.d12.0533. Retrieved the official journal page and full 14-page publisher PDF.
- The study describes raw WCO in a pressurized vessel, a 0.5 mm nozzle, coiled copper preheater, 3–5 bar injection pressure, 350–390 °C heater setpoints, multiple thermocouple locations, and spray-angle measurements. It reports oil temperatures of 160–240 °C and viscosity reduction from 6.2 to 2.1 cP.
- Logged it as internal prior art only. It confirms WCO heating/pressure effects on spray behaviour are not unexplored, but does not test combustion, a boiler, useful steam, a steam expander, direct shaft power, fuel mass-flow control, or auxiliary-inclusive efficiency. Its viscosity values conflict elsewhere in the paper (35.55–52.81 cP), its liquid density is printed as 0.78 kg/m³, and raw-WCO/biodiesel terminology is mixed. No numerical results or temperature setpoints are adopted.
- Updated the gap-validation audit, claim–evidence matrix, citation audit, source-search log, RRL-balance audit, manuscript audit (M-143), project context, and Phase 04 plan. No manuscript source or bibliography change; the 8-local/7-international core and 45-entry bibliography remain unchanged.
- No Typst build or visual inspection was required because the submission manuscript was not edited. Open gates #15 and #28 remain unchanged.

## 2026-12-03 — M-144 Zima et al. (2026) wet-steam expander comparator

- Retrieved and inspected the full open-access *Energies* article by Zima, Cebula, Morański, and Cisek (2026), 19(20), 4799, DOI 10.3390/en19204799.
- The article documents a wet-steam test stand using a 700 kg/h oil-fired boiler and reverse-operated Roots blower. It measures generator-terminal output and speed, calculates shaft power using generator efficiency and an assumed 80% mechanical efficiency, and explicitly lists installation of a torque measurement system as future work. It estimates approximately 19 W auxiliary demand from pumps rather than directly metering it.
- Added as a recent internal methods/feasibility comparator in the engineering plan, methodology recommendations, claim–evidence matrix, citation audit, source-search log, RRL-balance audit, project context, and Phase 04 plan. The key implication is to measure torque × speed directly at the expander shaft and meter auxiliary power over the same steady-state window. The paper's pressure, steam flow, quality, and power figures are not transferred as project targets.
- No manuscript or bibliography change. The 8-local/7-international core and 45-entry bibliography remain unchanged; no Typst build or visual inspection was required.

## 2026-12-03 — M-108 boiler personnel cross-reference disclosed in manuscript

- Rechecked the primary records: the 2001 Supreme Court E-Library Rule 1160 text points Rule 1162(7) to RA 8495 Section 34; the OSHC-hosted consolidated Occupational Safety and Health Standards PDF prints Section 36; RA 8495 identifies Section 34 as *Personnel Required in Mechanical Plant* and Section 36 as *Practice Not Allowed for Firms and Corporations*.
- The manuscript previously described Section 34 and requested DOLE confirmation, but did not disclose the conflicting OSHC-hosted copy. Updated the safety paragraph to state both references, the Act's actual section titles, and the unresolved status without deciding how DOLE applies the cross-reference.
- Updated M-108 in the manuscript audit, the Phase 04 claim-audit record, and canonical project context. No legal staffing requirement or exemption is inferred; written DOLE clarification remains required after rated capacity/classification are known.
- Primary sources: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/39869 ; https://oshc.dole.gov.ph/wp-content/uploads/2020/12/OSH-Standard-2020.pdf ; https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/2/4670 .
- Verification: exact source text checked against the three primary records; source files re-fetched before edits. Typst CI is expected to run from the manuscript push. No PDF visual/layout inspection was performed under issue #22. The issue inbox remains unchanged: #15 facility access and #28 statistical framing are open researcher-side gates.

## 2026-12-03 — Typst preview refresh queued for M-108 manuscript update

- The manuscript source was updated in commit `c1d90d88ae19cc3a36efbfe2bd6d63722819b1e6`; no GitHub Actions run is recorded for that exact source commit, and the last published preview remains source `9d91f2f5834cc01d22e9219fe3cc979e4a5f9581` (run [46940625338](https://github.com/Afthen/PS1-Research/actions/runs/46940625338)).
- Reopened issue #29 for manual Typst CI dispatch on `research-hardening`. The available GitHub connection exposes run inspection but no workflow-dispatch action. Updated the root README dashboard and project context to mark the preview stale and identify the exact source commit requiring compilation.
- This is a build-verification blocker only; no visual review is requested. Issue #22's lock remains in force.

## 2026-12-03 — M-145 matched WCO mass-flow and LHV measurement plane

- During the Chapter III measurement-chain audit, identified a conditional basis mismatch: reservoir mass loss and conditioned-batch NCV/LHV may not represent the same fuel stream if the preheater removes moisture before the atomizer.
- Updated the manuscript to require paired moisture checks between conditioned reservoir WCO and a safely collected atomizer-inlet sample during pilot operation, plus downstream gravimetric delivery verification.
- Reservoir mass loss and conditioned-batch NCV/LHV may be paired only when moisture is unchanged within measurement uncertainty and downstream delivery is equivalent. Otherwise use a matched atomizer-inlet sample and post-preheater mass flow or a reconciled mass balance. This is a measurement-quality control, not a new independent variable; no moisture loss is assumed.
- Aligned the engineering shaft-power plan and methodology recommendations. The electrical preheater input remains counted once in auxiliary power.

## 2026-12-03 — M-145 paired-moisture verification costed provisionally

- The cost register now includes three additional atomizer-inlet moisture checks (one at each T1–T3 pilot level) at the published ₱450/sample rate: ₱1,350 before reserve, subject to ITDI confirming per-sample pricing, sample volume, cooling/sealing procedure, and method suitability for thermally exposed raw WCO.
- Updated the three-point partial service subtotal to ₱13,770 and the 15%-reserved allowance to ₱15,835.50. The base-case remainder is ₱4,164.50 before all apparatus, fabrication, inspection, transport, and other costs. The trimmed partial package with the same paired-moisture checks is ₱14,800.50, still incomplete.
- Updated the facility inquiry and researcher verification checklist. If an in-house validated moisture method is available, compare its scope/uncertainty and cost before using the external-service allowance; do not assume the extra checks are free.

## 2026-12-03 — USM-KCC used-oil micro-steam-generator lead escalated

- Screened a two-page third-party preview of Churchill C. Lacumbo's *Design and Development of Used Oil-Powered Stove with Built in Off-Grid Micro Steam Generator*; the embedded title page identifies USM-KCC, while platform metadata conflicts. The preview describes used engine oil and cooking oil, a boiler, micro-steam motor, and generator, but provides no accessible methods/results.
- The official USM library page lists an OPAC, but the OPAC was inaccessible and no official catalog record was found in public search. The document may be a research outline, not a completed thesis.
- Updated the gap audit and source-search log. Created issue #31 to request the full text or official catalog record from USM-KCC library. Do not cite or use performance claims until authenticated; keep the national gap provisional.

## 2026-12-03 — Correction: USM-KCC outreach request withdrawn

- The new two-page preview is the same unauthenticated 23-page Lacumbo file already handled under issue #9. The embedded title page adds the author/title and a brief description of used engine oil/cooking oil feeding a boiler and micro-steam motor/generator, but no methods/results are accessible.
- Issue #9 records the researcher's explicit instruction: they cannot contact USM, and no researcher outreach is requested. The new issue #31 asking for library contact was therefore created in error, has been withdrawn and closed, and must not be acted on.
- Updated the lead register, gap audit, source-search log, README, master plan, project context, and researcher checklist to restore the existing no-contact disposition. Retain the lead as internal-only unresolved prior art; reopen only if authenticated public evidence appears.

## 2026-12-03 — M-146 Thillen patent preheat range clarified in manuscript

- Added the patent's disclosed 120–160 °C liquid-fuel preheater to the Chapter I/II prior-art discussion.
- Explicitly labelled this a patent design disclosure, not an experimentally validated WCO optimum or controlled temperature-response dataset.
- Kept the architecture/preheating novelty disclaimer and the bounded empirical gap (measured atomizer-inlet temperature, direct sustained shaft power, matched fuel and auxiliary energy boundary). Thillen (2012) was already cited; no bibliography count change.

## 2026-12-03 — M-147 WCO viscosity quantity, method, and fee reconciliation

- Re-read the current manuscript's Research Question 1, feedstock-property table, theoretical viscosity definitions, laboratory inquiry, methodology recommendations, and cost register.
- Found a mismatch: the manuscript names kinematic viscosity but allows a rotational viscometer, while the cost register had priced ITDI's Brookfield line. ITDI's current fee page lists Cannon-Fenske / ASTM D445 at ₱600 per 200 mL/analyte and Brookfield at ₱840 with ASTM D2564/1084.
- Checked official ASTM scopes: D445-26 measures kinematic viscosity by calibrated capillary flow and is scoped to liquid petroleum products/primarily Newtonian behavior; D1084 covers adhesives; D2564 covers PVC solvent cement. The Brookfield fee-line references therefore do not establish a raw-WCO method. ITDI must confirm D445 suitability or recommend a validated alternative.
- Opened [issue #32](https://github.com/Afthen/PS1-Research/issues/32) for researcher confirmation. The provisional default is D445 only if the laboratory validates raw-WCO matrix/temperature/precision suitability; if rotational measurement is selected, report dynamic/apparent viscosity and require same-temperature density for conversion to kinematic viscosity.
- Updated the cost register to a provisional D445 basis: ₱10,500 one-point baseline; ₱15,007.50 three-point partial allowance including M-145 paired-moisture checks; ₱13,972.50 trimmed partial allowance. These are not quotations and do not make the prototype budget feasible. Updated the ITDI inquiry, methodology recommendations, researcher checklist, README dashboard, project context, and master plan.
- Reviewed Khalighi et al. (2025), a direct WCO-specific Brookfield Thermosel/SC4-18 protocol (8 mL, 10–200 rpm, temperature control within 0.1 K). The paper reports shear-thinning behavior below approximately 0.8 s⁻¹ followed by a Newtonian plateau. The method is a published research protocol, not an ASTM standard or proof that ITDI can reproduce it; the facility inquiry now asks about a validated multi-speed rotational alternative and the actual shear-rate range.
- No manuscript property/method change was made pending the researcher's confirmation and ITDI's method validation. T1–T3 remain unselected. No Typst build was needed because no .typ source changed.

## 2026-12-03 — Researcher decisions implemented: exploratory design and WCO rheology

- Read the researcher's new replies on issues #28 and #32. The direction in both is to choose the strongest mechanical-engineering path rather than preserve earlier framing for compatibility.
- **M-81 / issue #28:** selected the descriptive exploratory engineering evaluation because no verified facility, independent-run budget, or pilot variance currently supports a defensible population-level inferential design. Rewrote the manuscript to remove formal H0/H1 and significance claims. Defined an independent run as a separate startup–steady-state–shutdown cycle after documented reset conditions; repeated sensor samples are not replicates. Statistical treatment now emphasizes complete load-response curves, independent-run results, repeatability, propagated measurement uncertainty, and practical differences. Conclusions are restricted to the tested apparatus, WCO batch, operating envelope, and conditions.
- **M-147 / issue #32:** selected apparent dynamic viscosity as a function of shear rate and temperature, using temperature-controlled multi-speed rotational rheometry. The manuscript now requires a WCO-suitable geometry/spindle, increasing/decreasing sweeps, recorded rpm/shear rate/temperature/sample conditioning/repeatability, and a shear-rate range tied to the eventual pump, lines, filter, and atomizer. D445/Cannon-Fenske is not the selected default; ITDI's listed Brookfield fee with ASTM D2564/1084 is not accepted as a validated WCO rheology method.
- Updated the methodology recommendations, ITDI inquiry draft, researcher verification notes, M-147 audit, master execution plan, project context, cost register, and README dashboard. The known-price non-rheology service subtotal including M-145 paired moisture checks is ₱11,250 before reserve / ₱12,937.50 with 15% reserve. The required rheology service is unpriced, so no all-in budget or budget-fit conclusion is available.
- The manuscript-changing commit 360f9f3d3a9d68663adb2980efedde829d889a37 triggered Typst CI automatically. Run [47007516193](https://github.com/Afthen/PS1-Research/actions/runs/47007516193) completed successfully on research-hardening; compile job, PDF artifact upload, and preview publication all succeeded. Artifact typst-pdfs is present; typst-preview identifies the same source commit. The manuscript blob is 489b13c88b74215fdbb373a5557252089bed019d. No visual inspection was performed; issue #22 lock remains in force.
- Next facility action: ask ITDI whether it can provide the selected WCO-specific multi-speed rotational rheology method and an itemized quote, while continuing the EARIST inventory/steam-rig access check under issue #15. Do not select T1–T3 until the actual WCO flow curves, equipment limits, and safety review are available.

## 2026-12-03 — Statistical-framing consistency pass and latest build

- A second manuscript pass found residual conditional-inference language after the M-81 decision. Renamed the former hypotheses section to Statistical Framing, removed the duplicated preamble, clarified that the present proposal does not include inferential sample-size planning or population-level testing, and changed the procedure to descriptive comparison only. Independent runs remain separate startup–steady-state–shutdown cycles; repeated readings are not replicates.
- Updated the manuscript audit's M-04/M-81 rows and narrative to remove the obsolete optional-inference pathway. Updated the engineering measurement plan and methodology summary table to consistently specify apparent dynamic-viscosity flow curves from multi-speed rotational rheometry. The ITDI service capability/quote remains under issue #15.
- Latest manuscript commit `dcfd136f99aae9e854c032ff4cdfedb7a956312c`, blob `a0ee5d2a309e66f508ac1871010ab6ee7acf5f0e`, compiled successfully in Typst CI [run 47008604876](https://github.com/Afthen/PS1-Research/actions/runs/47008604876). Compile job, artifact upload (`typst-pdfs`, artifact ID 15673364436), and `typst-preview` publication all succeeded; the preview README records the exact source commit. No visual review was performed; issue #22 lock remains.
- Closed decision/build inbox issues #28 (descriptive exploratory framing), #29 (current preview build), and #32 (apparent dynamic-viscosity/multi-speed rheology choice). Their unresolved facility implementation tasks are consolidated under open issue #15. No new inbox issues are open.

## 2026-12-03 — WCO rheology consistency across atomization theory

- The revised multi-speed rotational method means viscosity in the atomization Reynolds, Weber, and Ohnesorge groups must not be presented as a single Newtonian constant for shear-dependent WCO. Clarified in the manuscript that μ is apparent dynamic viscosity at a representative shear rate and temperature; the groups remain explanatory because droplet size, surface tension, and local nozzle flow are not measured.
- Updated the M-147 audit and master plan to record the same limitation. The manuscript-changing commit `0eaf2acd3261b9740d6052c2811e3492a102ae2b`, blob `8cac13406da102a3a10cc18890e6bda1874654ae`, compiled successfully in Typst CI [run 47009062359](https://github.com/Afthen/PS1-Research/actions/runs/47009062359). Compilation, artifact upload (ID 15671999326), and preview publication succeeded; preview source SHA matches. No visual review was performed under issue #22.
- Current unresolved external dependency remains issue #15: confirm EARIST facility access and obtain an itemized, WCO-suitable rotational-rheology protocol/quote. Do not set T1–T3 before measured feedstock flow curves, circuit shear-rate assessment, and qualified safety review.

## 2026-12-03 — M-148 full-text prior-art audit

- A targeted search located two open-access Sanata Dharma/InCASST papers not present in the existing source/gap registers: Suprianto et al. (2024), E3S Web of Conferences 475, 05002 (DOI 10.1051/e3sconf/202447505002), and Pribadi et al. (2024), 475, 05003 (DOI 10.1051/e3sconf/202447505003). Both full texts were inspected from official repository/proceedings copies.
- Suprianto identifies used lubricating/engine oil as fuel for a plasma-burner/boiler system and mentions steam turbines, but the actual study is MIMO boiler-control modelling and MATLAB/Simulink PID/decoupler tuning; it does not report measured turbine/shaft output. Pribadi describes a used-motor-oil burner stove with a 6 L tank, spiral preheater, pump/ultrasonic level control, and Brookfield NDJ-8S readings of 44.2–56.3 cP without documented spindle/rpm/temperature/shear conditions. Its actual tests concern burner/fuel/water-boiling/pump behavior, not measured steam generation or shaft output.
- Classified as a related adjacent used-lubricating-oil cluster, not WCO and not two independent replications (shared authors/institution/conference; lineage not proven). It defeats broad novelty claims around used-oil burner development and boiler/control modelling but does not defeat the bounded raw-WCO atomizer-inlet-temperature/direct-shaft-output candidate gap. Kept internal to the gap audit; not added to the 8/7 core RRL or bibliography and not used as a WCO rheology benchmark.
- Updated quality/source-search-log.md, quality/gap-validation-audit.md, quality/manuscript-audit.md (M-148), quality/master-execution-plan.md (04.5.21), PROJECT_CONTEXT.md, and this progress log. No manuscript change was made because these are adjacent non-WCO sources and the manuscript does not claim first used-oil boiler/burner architecture.

## 2026-12-03 — M-149 EPA historical waste-oil boiler test audit

- Located and inspected the full U.S. EPA report *Used Oil Burned As A Fuel*, SW-892, Volume I (1980), including the Site C 1978 combustion-test appendix.
- The report documents a Titusville water-tube boiler/superheater rated nominally 18,000 lb/h at 450 psi and 545–550 °F; test operation was manually held at 17,500 lb/h and 460 psi. A steam-atomizing nozzle normally used 24 psi fuel-oil pressure and 50 psi atomizing-steam pressure. Test fuels included raw crankcase-oil blends (10%, 60%), reprocessed oil (20%, 100%), and industrial oil (20%), alongside No. 6 oil baseline. The report focuses on combustion logistics and stack/emissions tests, not turbine/expander torque, speed, or shaft power.
- Classified as historical adjacent used-lubricating/industrial-oil boiler prior art, not WCO. It defeats broad claims of novelty for waste-oil-fired steam boilers and steam-atomized used-oil firing, but does not defeat the bounded raw-WCO temperature-to-direct-shaft-output question. Do not transfer used-crankcase-oil contaminant/emissions findings to food-derived WCO. Kept internal to gap/safety audit, not RRL/bibliography.
- Updated source-search log, gap-validation audit, manuscript audit (M-149), master execution plan (04.5.22 / 04.6.3ay), project context, README, and this log. No manuscript change was made because the proposal does not claim generic waste-oil boiler or steam-atomization novelty.

## 2026-12-03 — M-150 unauthenticated Politeknik Hasnur mini-PLTU lead

- Located a Scribd-hosted copy of a 2025 document titled *Rancang Bangun Pembangkit Listrik Tenaga Uap (PLTU) Sederhana Berbahan Bakar Oli Bekas*, identifying Muhammad Rizky, D3 Teknik Otomotif, Politeknik Hasnur.
- The copy describes a pressure-cooker-style mini steam generator, small turbine, and 12 V DC generator; claims 500 rpm and 2.07 W electrical output from V×I. It does not report direct shaft torque/power. The document alternates between proposal and final-report status, has blank approval/defense dates, and contradicts itself on boiler fuel (used oil vs LPG), pressure (1 vs 3.5 bar), electrical output (2.07 vs 2.7 W), and efficiency (<3% without a transparent energy basis). No official institutional repository/catalogue record surfaced in the targeted search.
- Classified as an unauthenticated adjacent used-oil/mini-steam-generator lead, not WCO and not verified completed research. Do not cite, use as benchmark, or count in the core RRL. It neither proves nor disproves the bounded WCO temperature-to-direct-shaft-output gap.
- Updated source-search log, gap-validation audit, manuscript audit (M-150), master execution plan (04.5.23 / 04.6.3az), RRL-balance audit, project context, README, and progress log. No manuscript change was made.

## 2026-12-03 — M-147 rheometry specification and fuel-circuit validation

- Converted the researcher's direction in issue #32 into a concrete mechanical-engineering method rather than leaving the geometry as a generic preference.
- Selected temperature-controlled, steady-shear rotational rheometry in controlled-rate mode, with coaxial-cylinder/concentric-cylinder (cup-and-bob) geometry as the starting configuration. Aligned the method framework with ISO 3219-2:2021 and ISO 3219-3:2026. The final gap and bob/cup dimensions remain conditional on instrument torque range, filtered particle size, sample volume, temperature, and wall-slip/end-effect/evaporation controls.
- Specified log-spaced increasing/decreasing shear-rate sweeps after a fixed equilibration and pre-shear/rest sequence. The report must include torque, stress, geometry/gap, rpm, calculated shear rate, actual sample temperature, conditioning, repeatability, and calibration. Sweep points are not independent replicates.
- Added the mechanical design chain: calculate pump-passage and pipe shear ranges from actual geometry/flow; obtain filter/nozzle ranges from geometry or direct pressure–flow characterization; fit Cross/Carreau–Yasuda only if measured data support it; otherwise interpolate only within the measured range. If nozzle shear exceeds the rheometer's validated range, do not extrapolate—use a suitable high-shear method or test the actual circuit by pressure drop and independently verified gravimetric mass flow.
- Clarified that Hagen–Poiseuille is quantitative only for a demonstrated Newtonian/laminar operating regime. For shear-dependent WCO, use measured rheology in non-Newtonian pressure-loss calculations and validate the assembled fuel circuit.
- Updated manuscript, methodology recommendations, shaft-power measurement plan, ITDI inquiry draft, M-147 audit, researcher verification notes, cost register, source-search log, master execution plan, PROJECT_CONTEXT.md, and README dashboard. Added ISO references to the manuscript bibliography. No numeric T1–T3 or lab fee was invented; the ITDI capability/quote and all-in budget remain open under issue #15.
- No visual review was performed; issue #22's final-lock requirement remains in force. The manuscript change should trigger the existing push-based Typst CI; verify the exact source commit, compile job, PDF artifact, and preview publication before marking the preview current.

- **Typst CI verification:** The manuscript-changing commit `ff80e6d1a95bb9d5c4f23a65ea59e87591da2686` automatically triggered [run 47010491152](https://github.com/Afthen/PS1-Research/actions/runs/47010491152), which completed successfully. All Typst sources compiled, artifact `typst-pdfs` (ID `15674530437`) uploaded, and `typst-preview` published from the same manuscript blob `6a8b49ffe65ae0f1bd3bd8e336e04ac765b6fd68`. The current branch is 11 documentation-only commits ahead; the manuscript source blob is unchanged. No visual inspection was performed under issue #22.

## 2026-12-03 — OneLab referral and Philippine rheology-provider screen

- Identified DOST OneLab as the lowest-friction external testing route: its official portal describes “one sample, one submission” and referral from the receiving DOST/member laboratory to the network laboratory best able to perform the request. This is a referral mechanism, not proof that a member currently offers raw-WCO rotational rheometry.
- D&L Analytical Laboratory's public page lists rheology; its stated PNS ISO/IEC 17025:2017 scope is limited to specified polymer thermal-property tests, so no accredited WCO rheology claim is made. SGS Philippines lists general viscosity/testing services and appears in the OneLab member list, but its public pages do not specify raw-WCO method, geometry, shear-rate range, or fee.
- Screened out UP Diliman Institute of Chemistry ASL because its published service list does not include viscosity/rheology; the DMMME Mechanical Testing Laboratory lists Mooney viscometer/RPA equipment, not a liquid-WCO rheometer.
- Simplified the facility route: EARIST internal inventory first; OneLab single inquiry/referral for the WCO characterization package; direct ITDI CED inquiry for boiler/steam-expander feasibility; D&L/SGS only as unpriced fallbacks. Updated the inquiry draft, source-search log, cost register, README, and canonical context. No external correspondence or sample submission was made.
- The known-price non-rheology allowance remains ₱11,250 before reserve / ₱12,937.50 with reserve; rotational rheology remains unpriced. No budget-fit claim is made.

- **Typst CI verification:** The latest manuscript-changing commit `fd56314b7cfe77f6cd46e352688b93fe101534f1` automatically triggered [run 47011208220](https://github.com/Afthen/PS1-Research/actions/runs/47011208220), which completed successfully. All Typst sources compiled; artifact `typst-pdfs` (ID `15675040632`) uploaded; `typst-preview` identifies the same source commit and manuscript blob `90e0ba2384e1ebb7ecf4aa454236a0eb6f46dfcc`. The current branch is 8 documentation-only commits ahead. No visual inspection under issue #22.

- **Latest selected-geometry build verification:** Manuscript commit `b5b01ab37cf7359ccd42d708bf47ea67b34333a4` passed [Typst CI run 47011837746](https://github.com/Afthen/PS1-Research/actions/runs/47011837746); all Typst sources compiled, artifact `typst-pdfs` ID `15675306445` uploaded, and preview publication matched the source commit. This also satisfies the latest-source build requested in issue #29. The current branch is 8 documentation-only commits ahead. No visual inspection under issue #22.

## 2026-12-03 — M-151 concentric-cylinder high-shear validity check

- Cross-checked the selected coaxial-cylinder rheometry method against Anton Paar's technical guidance. Concentric-cylinder geometry is suitable as a starting geometry for low-viscosity oils, but low-viscosity liquids can develop secondary-flow/turbulent effects at high shear; measurements beyond the geometry's validated laminar range must not be treated as absolute viscosity.
- Cross-checked the warning against Khalighi et al. (2025), which reports a WCO reading of 8.25 mPa·s at 372.20 K and 200 rpm in its own Brookfield Thermosel/SC4-18 setup. This is not transferable to the project's feedstock or geometry and does not establish a universal transition threshold; it demonstrates why the provider's actual upper laminar shear-rate limit must be confirmed.
- Added M-151 to the manuscript and supporting audits. The method remains coaxial-cylinder, with a validated narrower-gap/double-gap coaxial configuration required if secondary flow begins before the actual fuel-circuit shear range. No post-onset data or extrapolation is accepted. Any geometry surcharge/high-shear follow-up remains unpriced.
- Typst CI run [47012071463](https://github.com/Afthen/PS1-Research/actions/runs/47012071463) compiled all Typst sources successfully after the manuscript update; artifact `typst-pdfs` (ID `15674399443`) uploaded and the `typst-preview` README identifies the same source commit and matching manuscript blob. No visual review is permitted under issue #22.

## 2026-12-03 — Mandatory non-ignition fuel-circuit validation

- Added a pre-combustion engineering gate: regardless of rheometer shear-rate coverage, validate the assembled pump/filter/line/nozzle circuit at every candidate treatment temperature in an approved enclosed non-ignition arrangement before any combustion trial.
- The required measurements are actual WCO temperature immediately upstream of the nozzle, pump speed, pump-discharge and nozzle-inlet pressure, filter pressure drop, and gravimetric WCO mass flow over a timed interval. Reconcile reservoir mass loss against return/leak/catch flow; if air-assisted atomization is used, separately hold and record atomizing-air pressure/flow.
- The purpose is to prove that the same target WCO mass flow can be maintained across temperatures and to validate the real circuit pressure-loss response, not to infer atomization or combustion performance. Do not extrapolate beyond the rheometer range or treat reservoir mass loss alone as nozzle delivery.
- A heated-oil spray test remains prohibited until qualified enclosure, ventilation, fire protection, and professional safety review are established. This gate does not authorize fabrication, pressure testing, or combustion operation.
- Updated the manuscript, engineering/methodology plan, cost register, researcher checklist, canonical context, master plan, and issue #15 agent reply. Manuscript commit `e2a9cda17d2b84a66ee26fc316d292f2b7edf4a4` passed Typst CI run [47012350356](https://github.com/Afthen/PS1-Research/actions/runs/47012350356); artifact upload and preview publication matched the source. No visual review under issue #22.

## 2026-12-03 — Boiler permit, pressure-equipment, and PME gate

- Rechecked the official OSHC-hosted OSH Standards and DOLE Department Order 74-05, plus RA 8495. Rule 1161 defines a steam boiler broadly and classifies a power boiler above 15 psig; Rule 1162/1168 govern permit, plans, PME signature/seal and supervision, final inspection, and permit-to-operate. Rule 1162.01 adopts current ASME BPVC/pressure-piping, API, ISO, and PSME codes. DO 74-05 adds boiler inspection/hydrostatic/NDT requirements by classification. Rule 1172 separately governs unfired pressure vessels and requires manufacturer certification and safety/relief/indicating/control devices. RA 8495 Sections 33(a)/35 reserve responsible charge of relevant mechanical design/plans to a licensed PME.
- Clarified that a low-pressure rating is not an automatic exemption; the actual Rule 1161 classification and permit pathway must be confirmed with the DOLE Regional Office. Do not transfer a hydrostatic-test factor or schedule without DOLE/PME direction.
- Updated the EARIST and ITDI facility inquiry drafts to request current DOLE permit-to-operate number/expiry, latest inspection report, applicable hydrostatic/NDT records, manufacturer certificate/nameplate, design code, rated pressure/temperature, safety devices, and responsible PME/boiler operator. Updated the M-12/M-17 audit rows, researcher checklist, source-search log, README, canonical context, master plan, and issue #15 agent comment.
- No pressure test, fabrication, modification, or operation is authorized by this research plan. No external correspondence has been sent. The safety and permit gate remains open under issue #15.

## 2026-12-03 — 48-entry in-text citation-presence cross-check

- Parsed the current manuscript bibliography and cross-checked each first-author surname against the manuscript body. All 48 entries have in-text use after normalizing institutional authors/abbreviations, including DOST-PCIEERD and ISO.
- Added Anton Paar and ISO 3219-2:2021 / ISO 3219-3:2026 to the claim-evidence matrix with explicit limits: Anton Paar is vendor guidance, and the ISO parts are general rheometry frameworks, not WCO-specific method validation.
- This closes citation-presence checking only. The remaining Phase 04.6 work is sentence-level claim support against the actual cited source passages, tables, or figures; metadata and in-text appearance are not proof of support.

## 2026-12-03 — Non-Newtonian pipe shear-rate calculation

- Added the nominal apparent wall-shear-rate estimate for straight circular tubing under steady, fully developed laminar flow: γ̇_app = 8V/D = 32Q/(πD³). Added the Rabinowitsch–Mooney correction γ̇_w = [(3n' + 1)/(4n')]γ̇_app, where n' is the local slope d ln(τ)/d ln(γ̇_app) from the measured WCO flow curve.
- Explicitly limited the correction to the applicable laminar, fully developed, axisymmetric tube-flow regime. Pump clearances, filters, bends, and atomizer passages require their own geometry-specific analysis or actual-circuit pressure–flow characterization; the circular-tube formula must not be applied to them.
- Updated the manuscript, engineering shaft-power measurement plan, and methodology recommendations. Manuscript commit `d7e4cc8a500db2116c03cc727bb5428a13245e83` passed [Typst CI run 47013404624](https://github.com/Afthen/PS1-Research/actions/runs/47013404624); all Typst sources compiled, artifact `typst-pdfs` ID `15673938876` uploaded, and preview publication matched the source commit. No visual review under issue #22.

## 2026-12-03 — M-153 non-Newtonian tube wall shear-rate correction

- Reviewed the added circular-pipe shear-rate calculation against Chhabra and Richardson (1999) and the independent treatment in *Perry's Chemical Engineers' Handbook* (7th ed.). The Rabinowitsch–Mooney correction is correctly expressed as $\dot{\gamma}_w=((3n'+1)/(4n'))(8V/D)$, with $n'$ the local log-slope of wall shear stress versus nominal apparent shear rate.
- Added Chhabra and Richardson to the manuscript bibliography and cited the equation. Clarified that the correction assumes incompressible, time-independent, no-slip, steady, fully developed, laminar, axisymmetric circular-tube flow; it does not apply to pump clearances, filters, bends, or atomizer passages. Up/down sweeps that differ beyond the method's repeatability/measurement uncertainty invalidate the time-independent assumption; a Newtonian plateau returns the correction to $8V/D$.
- Aligned the methodology recommendations, shaft-power plan, claim-evidence matrix, source-search log, manuscript audit, canonical context, and execution plan. Actual-circuit pressure–flow/gravimetric validation remains mandatory before combustion.
- The manuscript change passed [Typst CI run 47015076499](https://github.com/Afthen/PS1-Research/actions/runs/47015076499); all Typst sources compiled, artifact `typst-pdfs` (ID `15674059991`) uploaded, and `typst-preview` identifies the same source commit with a matching manuscript blob. No visual review under issue #22.

- **Density conversion and Typst recovery:** The manuscript now requires WCO density at each actual treatment temperature using a calibrated pycnometer in a temperature-controlled bath or validated temperature-controlled density meter, then uses (Q=\dot m/\rho(T)) to convert gravimetric mass flow to volumetric flow for shear-rate, Reynolds-number, and hydraulic calculations. The first build on commit `7c763a19c21b8ada7a05f5392683154ed1d40b5f` failed because Typst does not use the TeX `\approx` token; this was corrected to Typst's `approx` operator in commit `29495174153826cf47ed2f3134e2c29b547b8158`. The corrected source passed [Typst CI run 47014091011](https://github.com/Afthen/PS1-Research/actions/runs/47014091011); all sources compiled, artifact `typst-pdfs` ID `15674674190` uploaded, and `typst-preview` matches the source commit/blob.

## 2026-12-03 — Rule 1161 threshold verified against official texts

- Cross-checked the 15-psig power-boiler threshold against both the Supreme Court E-Library Rule 1160 text and the OSHC-hosted consolidated OSH Standards PDF. Both state 1.055 kg/cm² gauge (15 psig) for the power-boiler definition.
- Confirmed Rule 1162(1) requires a permit before any boiler is installed or operated; the 15-psig definition is not a permit exemption. The low-pressure heating boiler category additionally requires exclusive heating use, so it must not be assumed for a steam-expander prototype.
- The manuscript's wording is accurate and appropriately leaves the project's exact classification to written DOLE Regional Office confirmation. No pressure-test factor or exemption is inferred.

## 2026-12-03 — EARIST trainer grant confirmed; operational access still unverified

- The official EARIST President's Corner reports a ₱10 million CHED grant for procurement of a Thermal Power Plant Trainer for Engineering Laboratories. This confirms a funded procurement project, not an awarded contract, delivered/accepted unit, commissioned trainer, current serviceability, specifications, or student access.
- Checked the official EARIST BAC site and ran targeted public searches; no matching award/delivery record was found in indexed results. Treat this as an incomplete public search, not proof that no record exists.
- Updated the EARIST inquiry draft, dashboard, canonical context, source-search log, and issue #15 agent reply. The researcher should request the award/PO, delivery/acceptance, commissioning, inventory ID, nameplate/specifications, DOLE permit/inspection records, calibration/serviceability, expander/brake instrumentation, and supervised access terms.

## 2026-12-03 — Local coaxial-cylinder rheometer supplier referral

- Identified Golden Bat (Far East) Inc. in Quezon City as a Philippine equipment-supplier lead: its local product page lists the Brookfield RSX coaxial-cylinder rheometer, controlled shear-stress/shear-rate operation, concentric-cylinder adapter, and −20 to 180 °C temperature control. The manufacturer page provides multiple cup/bob geometries and sample volumes.
- This is **not** a testing laboratory and does not prove a local unit is installed, a local lab accepts external raw-WCO samples, or the method is suitable/accredited. The facility inquiry now treats Golden Bat only as a final referral path to identify local academic/contract labs that already own an RSX-CC or equivalent. No supplier contact was made.
- Screened a separate BSP rheometer procurement record out as a provider lead: the user department is banknote printing and the published specification is for ink testing/parallel-plate geometry, not a public WCO coaxial-cylinder service.
- Updated `quality/facility-inquiry-drafts.md`, `quality/source-search-log.md`, `PROJECT_CONTEXT.md`, and issue #15's agent comment.

## 2026-12-03 — Saputro et al. (2026) public-section retrieval refresh

- Exact-title/DOI searches still found no lawful public PDF or preprint, and direct ScienceDirect page opening remains inaccessible. The search index now exposes additional full-length article sections: WCO was sourced from the Semarang State University student restaurant after 3–5 uses; diesel came from PT Pertamina (Cetane Number 51); torque was measured at seven engine speeds with three repeats and reported standard-error bars.
- Full engine/instrument specifications, fuel-heating control and sensor location, fuel-flow method, dynamometer calibration, complete results tables/figures, and RSM model remain unavailable. The abstract's D100 1.07 °C optimum and 4,489.51 kW / 1,612 N·m output remain internally unreconciled.
- Updated the source log, claim-evidence matrix, and gap audit. Prior-art disposition is unchanged: this defeats generic preheated WCO-blend engine-performance novelty, but does not establish raw-WCO boiler/steam-expander shaft output or justify transferring its numerical results.

## 2026-12-03 — M-154 Japanese WCO/boiler patent added to prior-art boundary

- Reviewed the full Google Patents English translation of JP2004190935A (published 8 July 2004; Babcock Hitachi K.K.). It discloses waste-edible-oil/heavy-oil blended fuel for a diesel engine or boiler and separately mentions steam-turbine generation from boiler steam as an alternative. Its detailed embodiment is a diesel-generator system; the steam-turbine pathway is not a demonstrated test.
- Added Morimoto et al. (2004) to the Chapter I prior-art transparency paragraph, Chapter II comparative synthesis, bibliography, claim-evidence matrix, citation audit, source-search log, and manuscript audit. The text explicitly avoids conflating the diesel-generator embodiment with a measured raw-WCO steam expander.
- The bounded research gap remains unchanged; the disclosure reinforces that the integrated architecture itself is not novel. The current bibliography contains 51 entries; the in-text citation-presence check confirms all 51 entries are used after normalizing the DOST-PCIEERD organizational abbreviation. Manuscript commit `4523b577b07d774e7409db309619300b6210225b` passed [Typst CI run 47016109173](https://github.com/Afthen/PS1-Research/actions/runs/47016109173); artifact `typst-pdfs` (ID `15676284210`) uploaded and `typst-preview` identifies the same source commit and matching manuscript blob.

## 2026-12-03 — M-156 feedstock measurement-table alignment

- Audited the Chapter III feedstock-property table, variable definitions, instrument list, and experimental procedure against the selected M-147 rheology and density method.
- Found three inconsistencies: the property table still allowed a generic rotational geometry/spindle; density could be measured by a hydrometer at an unspecified temperature despite the requirement for density at each actual treatment temperature; and the WCO mass-consumption variable described reservoir mass loss without making atomizer-inlet delivery the governing plane.
- Updated the manuscript to require temperature-controlled steady-shear coaxial-cylinder/cup-and-bob rheometry with log-spaced increasing/decreasing sweeps and provider-confirmed valid laminar shear-rate coverage; calibrated pycnometry in a temperature-controlled bath or validated temperature-controlled density meter at each actual treatment temperature; and gravimetric WCO delivery at the atomizer inlet. Reservoir mass loss remains conditional on demonstrating no material preheater loss and downstream gravimetric equivalence.
- This is a method-to-table consistency correction only. It does not establish laboratory capability, facility access, fuel-circuit validation, or approval to conduct hot-oil/combustion trials.

## 2026-12-03 — M-155 Polsri companion turbine thesis added as non-core prior art

- Added Yudda (2015), official Polsri repository item 1952, to the Chapter I prior-art transparency paragraph, Chapter II comparative synthesis, and bibliography. The accessible abstract reports turbine valve openings of 90%, 60%, and 30% and corresponding maximum/steady generated-power values, but does not establish whether the measurement is direct shaft power or generator/electrical output; the method/results chapters remain restricted.
- Updated the claim-evidence matrix and gap audit: Yudda is a companion record in the same Polsri mini-plant lineage, not an independent prototype and not one of the 15 core RRL sources. Do not infer that its test used WCO or measured shaft torque.
- The current manuscript bibliography contains 51 entries. The cross-reference pass found in-text use for all 51 entries after normalizing the DOST-PCIEERD organizational abbreviation. Manuscript commit `fcff3330e169ed0752bbd3d55959b415745df58e` passed [Typst CI run 47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916); all Typst sources compiled, artifact `typst-pdfs` (ID `15676521834`) uploaded, and `typst-preview` identifies the same source commit and matching manuscript blob.

## 2026-12-03 — Chapter II synthesis completed; Typst CI runner-start failure blocks preview

- Added Morimoto et al. (2004) and Yudda (2015) to the Chapter II comparative synthesis and non-core prior-art note; clarified that Yudda's accessible abstract does not establish that the companion test used raw WCO. The 15-source core RRL remains 8 Philippine/local and 7 international; the bibliography remains 51 entries.
- Current manuscript source is commit `a6044308ca38b757406ccd264be055a404ea3cdd`, blob `800adc63b23d1b11dbe7b642915bcada852fe512`. Push-triggered Typst runs 47018735433, 47018746949 (four attempts), and 47019618354 all failed before any job steps/logs were created. Repeated reruns did not allocate a runner; a fresh push after the GitHub Status incident was resolved also failed the same way.
- The last successful preview is run 47017090916 on commit `fcff3330e169ed0752bbd3d55959b415745df58e`, artifact `typst-pdfs` ID `15676521834`; it does not contain the latest Chapter II synthesis edits. README and canonical context now mark the preview stale. Created issue #33 for a manual Actions rerun/runner-start investigation. Do not mark the preview current until all Typst sources compile and artifact/preview source hashes match.

## 2026-12-03 — M-157 WCO metering-pump selection and protection

- Compared external-gear rotary PD and progressing-cavity pump architectures against PIP REEP006 §§5.2.1, 5.2.5, and 5.2.7. External gear remains the first candidate; progressing cavity is the fallback if measured WCO rheology, solids, suction duty, or shear sensitivity exceed the gear-pump supplier's envelope. Neither is a final selection.
- Verified DOE-HDBK-1018/1-93's explanation of positive-displacement pump slip and blocked-discharge relief protection. Verified Danfoss BFP 11 L3L manufacturer data (kerosene/light oil; 1.3–12.0 cSt; 7–15 bar; 0–70 °C) and explicitly rejected treating it as WCO-rated.
- Added the pump-type trade-off, independent full-capacity discharge relief upstream of the first discharge isolation valve, gravimetric feedback requirement, and run-invalidity rule for relief openings/unmetered return to Chapter III. Added four bibliography entries (PIP 2013, DOE handbook, Danfoss product data, and Intertek's 2020-edition metadata); bibliography now 55 entries while the 8-local/7-international core RRL remains unchanged.
- Reconciled `PROJECT_CONTEXT.md`, `quality/master-execution-plan.md`, `quality/manuscript-audit.md`, `quality/citation-audit.md`, `quality/source-search-log.md`, and `engineering/shaft-power-measurement-plan.md`.
- Initial push-triggered Typst CI runs `47019744732` and `47019759078` failed before any job steps were recorded. GitHub Status reported a cascading Actions/webhooks/notifications incident and warned that some push events were not processed and would not replay automatically; after status recovery, a fresh trigger is required. Do not mark the current manuscript preview as current until a successful run compiles the current source commit and publishes the matching PDF.
- Added a parametric pump-sizing sequence to `engineering/shaft-power-measurement-plan.md`: (Q_{req}=\dot m/\rho(T)), ideal displacement versus slip/volumetric efficiency, required differential pressure, (NPSH_A) versus supplier (NPSH_3), hydraulic/pump-shaft power, drive duty, and independent full-capacity relief sizing. No numerical pump sizing is made before actual WCO rheology, density, nozzle duty, line/filter losses, and supplier curves are known. The master plan and canonical context now point to this calculation sequence.
- A separate repository workflow job also failed before runner steps (`steps=null`, no logs), indicating a broader Actions job-start problem rather than a Typst source error. Issue #33 tracks the remaining Typst validation gate; the connector does not expose account usage or administrative Actions settings.
- Source caveat added after edition verification: the accessible PIP REEP006:2013 text is superseded by PIP REEP006:2020; the current full text has not been reviewed, so 2013 clauses are preliminary background only. PIP defines supplier NPSH3 as typically water-tested; pump selection must obtain a WCO viscosity correction or representative-fluid confirmation instead of transferring the water curve unchanged. This caveat is now in the manuscript, pump-sizing plan, and canonical context.
- Pump-speed correction: removed the premature 'low-speed' descriptor from the first-candidate architecture. At low commanded speed, slip may be a larger fraction of theoretical displacement; the supplier must confirm stable minimum speed and volumetric-efficiency curves at the required low-flow point. This is now explicit in the manuscript, engineering plan, master plan, canonical context, source log, and M-157 audit.

## 2026-12-03 — M-158 pump-inlet characterization point

- Identified a mismatch: pump sizing requires WCO density and apparent-viscosity behavior at the actual pump-inlet temperature, which may differ from the three atomizer-inlet treatment temperatures if the pump is upstream of the preheater.
- Updated Chapter I RQ1 and Chapter III characterization tables/procedure to include the actual pump-inlet temperature in addition to T1–T3 if distinct; no duplicate point is needed if they coincide.
- Updated the cost register, OneLab inquiry draft, researcher verification notes, `engineering/shaft-power-measurement-plan.md`, `quality/manuscript-audit.md`, `quality/master-execution-plan.md`, and `PROJECT_CONTEXT.md`.
- The provider must quote any additional temperature point separately. It remains unpriced; no cost totals or budget-fit conclusions were changed. Pump location and actual inlet temperature remain provisional and must be confirmed before the sample-temperature list is frozen.

## 2026-12-03 — M-159 direct waste-edible-oil boiler patent prior art

- Identified Ino's Japanese Patent Application Publication JP2022141525A (published 29 September 2022), granted as JP7619847B2 on 22 January 2025. The patent explicitly lists waste edible oil among boiler fuels for process-steam generation and discloses steam-heated fuel tanks/lines, two-stage fuel heating, recirculation/filtration, a temperature-sensor-controlled electric line heater/heater band, gas-pilot ignition, and conventional startup/shutdown fuel substitution. It gives no numerical fuel-temperature setpoint or measured atomizer-inlet-temperature series.
- Confirmed the disclosure does not provide an expander/turbine, shaft torque/speed, brake-load sweep, controlled atomizer-inlet-temperature comparison, auxiliary-inclusive fuel-to-shaft efficiency, or experimental uncertainty. It does not establish raw restaurant-derived WCO or physical performance testing.
- Added the patent to Chapter I prior-art transparency, Chapter II comparative synthesis, the provisional gap statement, bibliography, citation audit, claim-evidence matrix, gap-validation audit, and canonical context. The core 8-local/7-international RRL count remains unchanged; bibliography now contains 56 entries.
- Narrowed the novelty boundary: waste-edible-oil boiler steam generation and integrated fuel conditioning/line management are prior art. The remaining candidate contribution is the controlled measured raw-WCO atomizer-inlet-temperature/direct shaft-power relationship and synchronized fuel-plus-auxiliary energy boundary.

## 2026-12-03 — Engineering performance map and rheology method finalized

- **Issue #28 / M-81:** Reframed the study as a configuration-specific experimental engineering performance map rather than a descriptive/exploratory or inferential-statistics project. Chapter III now defines empirical maps (P_b=f(T_{in},L)) and η_sys=g(T_{in},L)) over achieved atomizer-inlet WCO temperature and a common brake-load sequence. The primary result is the highest valid sustained shaft-power point and corresponding system-input-to-shaft efficiency; report matched-load comparisons, independent-run observations, physical balances, repeatability, and propagated uncertainty. Formal H0/H1, p-values, population inference, and backwards-compatibility constraints are removed. Response-surface fitting is not presumed and cannot extrapolate beyond the measured domain.
- **Issue #32 / M-147:** Final engineering method is temperature-controlled, steady-shear, controlled-rate rotational rheometry using coaxial-cylinder/concentric-cylinder (cup-and-bob) geometry under ISO 3219-2:2021 and ISO 3219-3:2026 guidance. The measurand is apparent dynamic viscosity versus shear rate and temperature. D445/Cannon-Fenske is not the primary method; the ITDI Brookfield fee line referencing ASTM D2564/1084 is not a validated raw-WCO method. Same-temperature density supports pump sizing and conversion to apparent kinematic viscosity only if a supplier requires cSt. Provider capability/quote remains a facility task under issue #15, not a method-preference decision.
- Updated the manuscript, canonical context, execution plan, manuscript audit, researcher verification notes, and README. Closed issues #28 and #32 after updating the agent-owned comments in place; their remaining physical feasibility and laboratory-quote work is consolidated under issue #15.

## 2026-12-03 — M-160 steam-side enthalpy balance correction

- Re-audited the Chapter III steam mass-flow and supporting-energy calculation against the procedure's required feedwater, blowdown, vent, drain, leakage, and boiler-inventory measurements.
- Found that ṁ_s(h_s-h_fw) had been presented as a general steam-side energy rate without stating the required mass-balance assumptions. It is only a simplified enthalpy-rise indicator when feedwater flow equals expander steam flow within uncertainty and other outlets/storage changes are negligible.
- Corrected the manuscript and methodology recommendations to provide the general boiler water/steam control-volume balance, including every measured outlet enthalpy flow and the boiler-inventory energy-change term. The simplified equation is retained only with explicit assumptions; no derived boiler-side rate is reported if mass balance does not close.
- Aligned the engineering plan, manuscript audit, master execution plan, and canonical context. This is a calculation-boundary correction; no experimental result, facility access, or apparatus validation is implied.
- Typst CI retry for run 47022919418 completed attempt 2 but again failed before job steps/logs (logs_url=null, steps=null). The current source requires a fresh push-triggered build; preview remains stale until compile, artifact upload, and preview/source parity are verified.

## 2026-12-03 — Local preflight after GitHub Actions exhaustion

- Rehydrated the active Typst workflow and build script into a local scratch directory and verified their Git blob SHAs against the repository. Retired automation files are not part of the current validation set.
- Local checks passed: YAML parsing of the active Typst workflow and Bash syntax validation of `scripts/check-typst.sh`. No retired-automation tests are treated as current validation.
- **Typst compilation remains unverified.** This runtime has no local repository checkout and no Typst 0.15.1 executable or cached package. GitHub DNS resolution failed in the runtime, so obtaining the checkout/compiler locally was not possible. The checks above are not a substitute for a Typst compile; no PDF artifact or current preview was produced. The current manuscript source remains commit `2a3da390195680ae49070d0777b0f59efe783a0a`, blob `5d04be519ebb3702b7097aa48d1c4b2a876b0c04`; issue #33 remains open. No visual/PDF layout review was performed under issue #22.

## 2026-12-03 — M-161 boiler/expander measurement-plane correction

- A re-read of the M-160 steam-side correction found that the general boiler-only control-volume equation still used steam enthalpy defined at the expander inlet, while the stored-energy term covered only the boiler and the remaining outlets were defined as boiler outlets.
- Corrected the balance to use main-steam flow and enthalpy at the boiler outlet (ṁ_bo h_bo,out), preserving h_s at the expander inlet for expander-state characterization and the separate feedwater-to-expander-inlet enthalpy-rise indicator. Added the separate measurement-plane requirement and mass-flow reconciliation across intervening steam piping.
- Aligned the manuscript, instrument table/procedure, methodology recommendations, engineering plan, audit, canonical context, master plan, and researcher verification notes. Source commit `74ac2d24106cc55a6319fa5a083469eabd477842` contains manuscript blob `1f8d3347cd5e8c4c528f1aae53cfa0e09b4c8f5c`. No numerical boiler heat-transfer result or apparatus validation is claimed. Typst compilation could not be run locally because the pinned compiler is unavailable; the local static preflight in the preceding entry does not validate Typst syntax. Do not inspect PDF layout before the issue #22 final-lock condition.

- **M-161 measurement-quality completion:** Rechecked the steam-quality instrument and method rows after separating the boiler and expander control-volume planes. Added an explicit boiler-outlet quality measurement requirement when wet/two-phase steam is possible and a boiler-only balance is reported; expander-inlet quality cannot be substituted when the planes differ. Reconciled the methods note with the researcher-approved steady-state system-input-to-shaft metric, removing a stale sentence that described that response as an unapproved recommendation. Latest manuscript follow-up commit `0354d9d0b2259b03fead9a2fbacec05e77a178bf`, blob `46b7b033f89e3d1024410e9e289166543cf8b0fb`; Typst compile remains unverified.

## 2026-12-03 — M-162 sampling-plane method and local verification refresh

- Rechecked the M-161 correction against the detailed wet-steam quality procedure. The manuscript required boiler-outlet quality when wet/two-phase steam could occur and the boiler-only balance was reported, but its candidate separator/throttling-calorimeter procedure still described only an expander-inlet sample.
- Added explicit, separate sampling requirements: boiler-outlet sample to determine h_bo,out for a boiler-only water-side balance; expander-inlet sample for expander characterization. One valid sample may serve both only when the physical planes coincide. Each sample must represent its own boundary state, with sample flow, location, intervening heat/pressure loss, and main-flow measurement relationship documented. If quality cannot be established at the required plane, omit the associated enthalpy-based calculation instead of substituting a state from another plane.
- Updated the manuscript, methodology recommendations, engineering measurement plan, manuscript audit, master execution plan, and canonical context. Source commit: `44d226561af71f1787de5051d38dbe5ddfbbcd2c`; manuscript blob: `138e8f525e1edb1a9917a0429176165bfd620892`.
- Typst compilation remains blocked: the runtime has no full repository checkout or pinned Typst 0.15.1 binary/package cache, and its network cannot retrieve the release. No GitHub Actions run was spent after the quota limit was reported. No PDF artifact or current preview exists; the last published preview remains on the older source. No visual review was performed under issue #22's final-lock condition. Issue #33 remains open.

## 2026-12-03 — M-162 inline notation correction

- Final source review caught one prose occurrence of the boiler-outlet enthalpy symbol written as literal Typst text rather than inline math. Wrapped the symbol in the manuscript's established inline-math delimiters; no measurement meaning or method changed.
- Current manuscript source commit: `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`; blob: `eb83eab5c9f93b866694991ebe5ccc3c73609566`. Typst compilation remains unverified; no Actions run was used.

## 2026-12-03 — Current-state documentation sync and checkpoint

- Audited the current 800-line manuscript outline and the M-160–M-162 steam-side corrections against the canonical context and execution-plan status.
- Corrected stale state references in `PROJECT_CONTEXT.md`: the current manuscript is commit `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0`, blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`; the previously reported failed run targeted the preceding source and did not compile the current manuscript. The canonical context now records the M-161 boiler/expander state-plane correction and M-162 separate wet-steam sampling requirements.
- Corrected `quality/master-execution-plan.md` to identify M-162 as the latest manuscript correction while keeping the literature/evidence phase open for sentence-level claim verification and final gap review.
- No changes were made to the manuscript source, no GitHub Actions runs were started, and no PDF was produced. The README dashboard already reflects the current manuscript SHA, local-check status, and the two open gates (#15 and #33), so it was left unchanged.
- Active-branch documentation commits: canonical context `c831f34210f0178131111ecc6623d9878cafe8a8`; execution-plan status `9911f2c5de0f02c8a4886ae2648c3b23ebb40ea8`. The separate checkpoint branch is being advanced to include the new active-branch commits while retaining its handoff file.

## 2026-12-03 — M-163 current efficiency-metric status alignment

- Reconciled `engineering/shaft-power-measurement-plan.md` with the current researcher-directed shaft-output contract and the engineering performance-map decision in issues #13 and #28. Removed obsolete wording that described steady-state system-input-to-shaft efficiency as still awaiting researcher/adviser selection; retained the facility-specific measurement and energy-boundary conditions.
- Updated the `PROJECT_CONTEXT.md` and `quality/README.md` navigation descriptions so `quality/methodology-recommendations.md` is no longer mislabeled as wholly unapproved: it records selected measurement decisions alongside candidate controls/analysis, while provider capability, facility implementation, and qualified review remain pending.
- No manuscript equation, treatment condition, apparatus selection, or experimental claim changed. No laboratory access, quote, instrument capability, pressure-equipment approval, or facility authorization is implied.

## 2026-12-03 — M-164 selected efficiency metric and startup-boundary reconciliation

- Removed the remaining contradiction in the engineering plan that still called steady-state system-input-to-shaft efficiency an agent recommendation and asked for approval of the metric terminology. The selected metric and energy boundary are now explicit, consistent with the shaft-output decisions in issues #13 and #28.
- Corrected the methodology recommendation's source attribution: issue #13 establishes the mechanical shaft-load/no-generator contract, issue #28 selects the configuration-specific shaft-power and system-input-to-shaft-efficiency performance map, and issue #19 establishes the computation-first analysis approach.
- Reconciled the Phase 04.6.3/M-99 execution-plan note so researcher/adviser confirmation is no longer presented as pending metric selection. Actual startup sequence and the classification of startup-only versus continuing inputs remain facility/pilot implementation checks. Every input continuing in the steady-state window remains part of the efficiency denominator.
- Added M-164 to the manuscript audit as a supporting-document consistency finding. No manuscript source, equation, experiment factor, primary/secondary outcome hierarchy, hardware selection, or safety claim changed. No Typst build or GitHub Actions run was required.

## 2026-12-03 — M-165 used-crankcase-oil boiler/preheater patent screened

- Screened Niederholtmeyer, *Process and apparatus for utilizing waste oil*, US4392820A (priority 29 December 1980; published 12 July 1983; [Google Patents full text](https://patents.google.com/patent/US4392820A/en)).
- The patent describes separate conventional and waste-oil feed paths, boiler heat or electric-resistance preheating with temperature sensing/control, filters, pressure relief/return, and use of conventional fuel for startup/shutdown. The identified waste oil is vehicle crankcase/lubricating oil, not restaurant-derived WCO.
- The disclosed 180–230 °F temperature range is patent design disclosure only; it is not a WCO treatment recommendation, validated operating limit, or safe setpoint for this project.
- Added the record to the internal gap-validation and claim-evidence registers and this audit trail. It is not cited in the manuscript, not added to the bibliography or 8/7 core RRL, and supplies no experimental, steam-expander, direct shaft-power, or auxiliary-inclusive energy evidence. The narrower raw-WCO temperature-to-direct-shaft-output gap remains provisional.
- No manuscript, research-variable, apparatus, budget, or safety decision changed. No Typst build or GitHub Actions run was required.

## 2026-12-03 — M-166 dashboard verification wording clarified

- The prior exact-source result remains documented in the earlier preflight record. Typst 0.15.1 remains unavailable in this runtime; no compile/PDF was produced and no GitHub Actions job was dispatched.
- No source implementation, manuscript, or research decision changed.

## 2026-12-03 — M-167 Typst CI manual-dispatch recovery path

- Confirmed the active Typst workflow is valid and has previously completed all required steps in run [47017090916](https://github.com/Afthen/PS1-Research/actions/runs/47017090916): compile every Typst source, upload `typst-pdfs`, and publish the preview branch. The latest source remains uncompiled; no manuscript rollback is warranted.
- The latest unsuppressed Typst attempt is run [47026752695](https://github.com/Afthen/PS1-Research/actions/runs/47026752695), source `0354d9d0b2259b03fead9a2fbacec05e77a178bf`. Its job `143981443264` ended with runner ID 0, no runner name, and no steps. This is a runner-allocation failure before Typst executes.
- Current manuscript commit `1cd3017f96e9ee0684e787b1c49dc43cb13aa8c0` and preceding M-162 commit `44d226561af71f1787de5051d38dbe5ddfbbcd2c` include `[skip ci]`; GitHub applies this to push/pull-request events, not manual `workflow_dispatch`. The workflow file is present on `main` and manual dispatch is enabled.
- **Workflow correction:** changed preview publication condition so a manual dispatch against `research-hardening` publishes the generated PDF to `typst-preview`, just as a normal push does. This closes a gap in the manual recovery path.
- Separate repository workflow jobs at Dec 3 04:21–04:22 UTC also failed before runner allocation (runner ID 0/no steps), so the runner-allocation problem was not specific to the Typst workflow. The connector cannot inspect billing budgets or administrative Actions policies.
- No new hosted-runner attempt was dispatched because hosted-runner usage was reported at 100%. The runtime has no Typst 0.15.1 binary/cache and DNS cannot resolve GitHub, so local Typst compilation was not possible. YAML/shell validation remains separate from compiler validation.
- Current manuscript source and preview remain unchanged: source blob `eb83eab5c9f93b866694991ebe5ccc3c73609566`; last preview still points to source `fcff3330e169ed0752bbd3d55959b415745df58e`. Issue #33 remains open until the owner-side hosted-compute/Actions-policy blocker is cleared and the manual run verifies compile, artifact, and preview parity.

## 2026-12-03 — M-168/M-169 final accessible-source challenge for the Phase 04 gap screen

- Screened two additional late-2026 WCO stove/combustion papers after targeted searches for raw-WCO temperature, steam boiler/expander, torque/shaft measurement, and blower-energy combinations.
- M-168 (DOI 10.24905/jureng.v17i2.119): official OJS record and PDF metadata conflict (one author/Vol.17 OJS versus four authors/Vol.16 PDF). The PDF compares ambient air, water-vapour and naphthalene-vapour supply; its table footnote says fuel consumption was not recorded, making its reported thermal-efficiency values unreconstructable. Ambient-air flame-temperature readings rise 549.6→602.4→868.5 °C across three trials. No controlled atomizer-inlet fuel temperature, useful boiler steam, expander, or direct shaft output is reported.
- M-169 (DOI 10.58267/petrogas.v8i2.223): official issue page and PDF title/byline differ. The PDF records blower active power 14.243–40.317 W and WCO volume use 80–95 mL per 12 minutes, but derives fuel energy from literature density/LHV, measures no useful thermal load, explicitly does not claim thermal efficiency, and reports no repeat count or instrument uncertainty. No steam expander or direct shaft measurement is reported.
- Both remain internal-only; no new manuscript citation, core RRL row, or bibliography entry was added because metadata conflicts and the source scope does not warrant inclusion. They do not change the 8-local/7-international core or the provisional bounded gap. No exact integrated source combining raw WCO, controlled atomizer-inlet temperature, boiler/steam expander, direct torque × speed, and all-input energy accounting was identified in the accessible records. Unauthenticated local leads still prohibit a national-absence/first claim.
- Updated gap-validation, source-search, claim-evidence, citation, RRL-balance, manuscript-audit, and master-plan records. No change to the manuscript's technical text was justified by these sources. No Typst build or visual check was performed.

## 2026-12-03 — Phase 05 focused prose pass and Phase 06 panel challenge

- Re-read the current Chapters I–III text and the existing prose/adversarial findings. Future tense remains appropriate because this is a proposal; no mechanical “de-AI” or blanket tense rewrite was attempted.
- Committed a bounded clarity pass in manuscript commit `da5f71f37476732ee234d1e1d46770be1b419d9a`: split the long Chapter I prior-art passage into smaller paragraphs without dropping caveats; clarified the measured independent-variable location as atomizer-inlet WCO temperature in the research question, objective, variable table, and Chapter III description; retained the title’s burner-inlet term and made its operational definition explicit; tightened the Chapter III introduction and facility placeholder; removed one redundant proposal-stage aside. The GitHub commit diff was reviewed. No research factor, selected output, design condition, reference, or safety requirement changed.
- Added `quality/adversarial-defense-readiness.md`: 27 panel questions with concise defensible answers, evidence status and hold requirements, plus an S1/S2 hold register. The review tests research contribution, prior art, single-feedstock scope, exact measurement point, mass-flow control, rheology, moisture/LHV, temperature selection, brake-load mapping, direct torque × speed, independent runs, efficiency boundary, wet-steam quality, steam mass flow, expander selection, pressure equipment, positive-displacement relief, workplace exposure, budget, local prior art and coauthor comprehension.
- Phase 06 is not passed. The document-level answers are defined, but actual pressure-equipment design/approval, facility and expander access, all-in budget, validated fuel delivery, selected/calibrated torque/speed chain and steam-state instrumentation remain open S1 gates. These require facility/supplier/PME/DOLE/pilot evidence, not more prose.
- Updated the README key records and dashboard, Phase 05/06 statuses and priorities in the master execution plan, M-170 in the manuscript audit, and this canonical context. No Typst compile, PDF visual review, or hosted Actions job was run. `main`, issue #15, issue #33, and issue #22 were not changed.

## 2026-12-03 — M-171 calculation-chain consistency check and efficiency-label clarification

- Reviewed the Chapter III calculation chain for torque, brake power, WCO specific consumption, fuel-energy input, auxiliary real power, system-input-to-shaft efficiency, NCV/LHV conversion and supporting steam-side balances.
- Corrected one misleading phrase: the no-external-thermal-input case does **not** omit auxiliary electricity. The thermal term becomes zero but the denominator continues to include every active auxiliary electrical input. The “WCO-to-shaft” and “mixed-fuel fuel-to-shaft” labels identify the steady-state fuel mix only. Applied the same clarification to the defense register question 14.
- Unit checks: N·m × rad/s gives W; kg/h divided by kW gives kg/kWh; kg/h × MJ/kg divided by 3.6 gives kW; kg/s × MJ/kg multiplied by 1000 gives kW; kg/s × kJ/kg gives kW. The boiler control-volume balance remains conditional on synchronized stream states/flows and inventory accounting.
- Compared the manuscript's as-fired NCV conversion with current CHPQA GN29 v3, GN29.12, page 4. Equations for GCV/NCV on dry/as-received/dry-ash-free bases and the 2.442 MJ/kg and 8.936 water-formation constants match the official guidance (the current GOV.UK page records a 26 March 2026 update). The guidance remains a basis-conversion reference, not a WCO-specific laboratory test validation.
- No numerical uncertainty calculation or instrument validation is possible until instruments, provider data and pilot measurements exist. No Typst build or visual review was performed.

## 2026-12-03 — M-172 covariance-aware measurement uncertainty

- Added explicit uncertainty models to Chapter III for reaction-arm/rope-brake torque, synchronized instantaneous torque × speed, fuel chemical-energy input, and the system-input-to-shaft efficiency ratio.
- Required full covariance propagation for shared calibration and measurement inputs; specified Monte Carlo or higher-order JCGM treatment when ratio/LHV-conversion nonlinearity is material.
- Clarified that maximum-power selection uses the highest valid mean among tested load points, but adjacent candidates whose uncertainty overlaps materially must be reported as unresolved rather than a uniquely identified optimum.
- Synchronized the model in `engineering/shaft-power-measurement-plan.md` and `quality/methodology-recommendations.md`; recorded M-172 in the manuscript audit and canonical context.
- Symbolic sensitivity-coefficient checks passed. No instrument-specific uncertainty, calibration adequacy, or experimental result is claimed. Typst compilation and PDF/visual review were not performed; issue #22's lock remains respected. The manuscript push automatically triggered Typst CI run [47042783465](https://github.com/Afthen/PS1-Research/actions/runs/47042783465); job `144035053260` failed before runner allocation with no logs or steps, so no current PDF was produced. Dashboard source/blob provenance was updated.

## 2026-12-03 — M-173 evidence-led boiler and combustion thermal sizing

- Added engineering/boiler-thermal-sizing-basis.md with a parametric sequence for expander steam-flow basis, boiler-outlet control-volume duty, fuel/burner input, heat-transfer surface, combustion air, and coupled system checks.
- Expanded Chapter III Phase 1 to require verified facility/expander data before setting steam flow; a complete boiler water/steam balance before duty claims; measured as-fired WCO NCV/LHV and applicable performance data before fuel-input/burner sizing; and validated supplier/design methods before heat-transfer or combustion-air selection.
- Explicitly retained the no-fixed-shaft-power-target contract. No generic boiler efficiency, pressure, steam rate, heat duty, burner rating, or dimensions were invented.
- Added M-173 to the manuscript audit and canonical context. Numerical design remains blocked by facility/expander access, feedstock characterization, supplier data, and qualified PME/DOLE review. The manuscript commit used [skip ci]; no Typst compile or visual review was performed.

## 2026-12-03 — Researcher clarification: EARIST apparatus unavailable; Typst validation deferred

- Researcher confirms EARIST has no apparatus usable for this study. The FY2023 Thermal Power Plant Trainer procurement/grant record remains historical context only; no EARIST rig or instruments may be counted as in-kind resources. The external integrated test facility/partner route is now a prerequisite under issue #15. The former EARIST-first inventory route has been removed from the active plan.
- The existing no-rig acquisition scenario (₱150,000–₱300,000+) exceeds the ≤₱20,000 base-case / ₱40,000 risk-adjusted budget rule, but it is a rough planning estimate, not a quote for an external partner arrangement. Obtain a written scope, access, safety, schedule, and cost assessment before concluding feasibility; if no safe valid route fits, document a feasibility/pivot decision.
- Researcher directs that Typst syntax/build validation be deferred until the manuscript is substantively complete. Continue editing `manuscript/revised_proposal.typ`; do not install Typst, recover CI runners, compile, render, generate PDFs, or publish previews during drafting. The researcher will paste the source into Typst when they want to read it. Perform one deliberate syntax/build validation after content completion. Issue #33 records this as a deferred final validation task.
- Updated README, canonical context, master plan, facility inquiry drafts, and cost estimate; added researcher-direction comments to issues #15 and #33. No manuscript content, `main`, or issue #15 state was changed. No Typst/Actions run was attempted.

## 2026-12-03 — M-174 pump-inlet density table consistency correction

- Corrected the Chapter III feedstock-property table to require density at the actual pump-inlet temperature and each candidate treatment temperature when distinct.
- Explicitly prohibited duplicate density measurement when the pump-inlet temperature coincides with a treatment temperature; clarified pump-sizing as a use of the property.
- Cross-checked the research question, Phase 2 procedure, M-158 decision, and researcher verification notes. No density data, pump location, laboratory quote, or method capability is claimed.
- Typst compilation and visual review were not performed, as directed.

## 2026-12-03 — M-174 DOST route and facility-stage scheduling

- Responded to the researcher's issue #15 questions in the existing latest agent-authored comment (comment ID 7378731158), preserving the issue's one-current-reply protocol.
- Distinguished three DOST functions: ITDI CED as the first government technical/facility-host inquiry; OneLab as the WCO testing/referral network, not an integrated steam-expander host; and MIRDC as a calibration route after actual instrument ranges are selected. Checked current official ITDI facilities/services, OneLab referral description, CED contact, and 2025 Citizen's Charter links in the issue reply.
- Researcher direction: defer external facility/provider outreach and quote collection until next semester. This is a schedule deferral only; issue #15 remains open, no host/access/service is assumed, and the ≤₱20,000 base-case / ₱40,000 risk-adjusted budget and all PME/DOLE/safety/calibration/measurement hold points remain unchanged.
- Updated README, master execution plan, and PROJECT_CONTEXT.md on `research-hardening` to make the DOST-first next-semester restart sequence explicit. Continue non-host-dependent engineering, evidence, manuscript, and defense work in the interim.
- No facility inquiry was sent, no apparatus was accessed, and no experiment/fabrication was authorized.

## 2026-12-03 — M-175 facility-route and deferral consistency reconciliation

- Reconciled the DOST-first, next-semester outreach decision across `PROJECT_CONTEXT.md`, `quality/master-execution-plan.md`, `quality/facility-inquiry-drafts.md`, `quality/researcher-verification-notes.md`, `quality/research-cost-estimate.md`, and `quality/README.md`. Removed the superseded EARIST-inventory-first and DLSU-first execution language; DLSU/UE/TSU/ASCOT remain comparison leads after the DOST response.
- Replaced the obsolete EARIST in-kind resource category in the Phase 03 cost/resource checklist with a generic confirmed host-provided resource category and an explicit exclusion of EARIST.
- Updated issue #33: renamed it `[DEFERRED] - Typst validation after manuscript completion` and replaced its stale active-recovery instructions with the researcher's final drafting deferral, exact current source/blob provenance, and final acceptance criteria. No CI or compiler work was attempted.
- Rechecked the open issue inbox after these edits; no new researcher inbox message was present.
- No manuscript source, apparatus design, or experiment was changed. External outreach remains parked until next semester; safety, regulatory, measurement, and budget gates remain open.

## 2026-12-03 — M-176 close obsolete EARIST inventory workstream

- Reworked the cost register's equipment-resource table so it asks what is available at the selected external host rather than what EARIST might provide.
- Replaced the old EARIST equipment-availability audit with a closed project disposition: the researcher confirms no EARIST apparatus is usable; historical procurement/grant records remain provenance only; no inventory request or in-kind deduction is permitted.
- Replaced the obsolete EARIST-first immediate action list with current-semester desk-work boundaries and the next-semester DOST-ITDI CED → OneLab → MIRDC sequence, followed by comparison of other external hosts.
- Updated the cost register's remaining update trigger and DOST-ITDI section to state that outreach/quotes are deferred until next semester. The complete base-case budget remains undetermined; the ₱20,000 / ₱40,000 limits and all safety/measurement requirements remain binding.
- No external inquiry, purchase, apparatus access, fabrication, pressure test, or Typst validation was attempted.

## 2026-12-03 — M-177 expander inlet-state / steam-flow control distinction

- Cross-review found an ambiguity between the manuscript's common controlled steam-expander inlet condition and its conceptual description of steam conditions as a response to WCO temperature.
- Clarified that the approved expander-inlet pressure/temperature/quality target (where applicable) is held within predeclared tolerances, while steam mass flow is measured as a process response and is not presumed constant. Actual state deviations are recorded; failure to maintain the common state target prevents a like-for-like common-state comparison.
- Synchronized the introduction, conceptual framework, controlled-conditions table, preliminary procedure, quality-control list, methodology recommendations, defense answer, manuscript audit, and Phase 03.5 plan.
- This is a textual design clarification only. The actual expander map, target tolerances, steam-flow meter, and pilot acceptance criteria remain unverified and facility-dependent. No Typst build, PDF, or visual review was performed.

## 2026-12-03 — M-178 acknowledgment provenance cleanup

- Removed wording that thanked a prospective partner establishment and laboratory personnel before any contribution or facility arrangement had been confirmed.
- The acknowledgment now credits only guidance/support received during proposal preparation and defers recognition of external contributors until their actual assistance is established.
- Updated the researcher-verification note; adviser identity and institutional acknowledgment requirements remain for researcher confirmation.
- No research scope, citations, technical method, or facility status changed. No Typst validation or visual review was performed.


## 2026-12-03 — Issue-file reconciliation and correspondence consolidation

- Re-read the repository rules, current master execution plan, all issue bodies, and complete comment threads across issues #2–#34 before reconciling the inbox. The active inbox remains limited to issues #15 (external facility feasibility) and #33 (deferred final Typst validation).
- Updated the master plan's Phase 00.7 rule to formalize issue-as-diff handling: issue body is canonical state; comments are deltas; classify each researcher delta; aggregate repeated/overlapping instructions into one current state; edit the latest agent reply in place; and preserve superseded decisions/failures in provenance records. Initial plan commit: `385e77bc5da0d5c357300ffeb29913479484f7bf`; superseded historical push-triggered Typst build instructions were explicitly marked as superseded by issue #33 in follow-up commit `02f2fbae3f273a552dbbe083f1d8c96f9c331b6e`.
- Replaced stale issue bodies with consolidated current dispositions for #2–#8, #11–#14, and #16–#22. Issue #5 now points to the maintained master plan rather than duplicating the original plan text. Updated the issue records without rewriting researcher comments or deleting historical comment/commit provenance.
- Edited the latest agent-authored replies in place to acknowledge later researcher comments in #15, #25, #27, #28, #29, and #32. Existing acknowledgements in the other threads were retained. Every agent-authored response continues to begin with `[AGENT REPLY]`.
- Reconfirmed the controlling deferrals: external facility/provider outreach and quotations remain parked until next semester, with DOST-ITDI CED → OneLab → MIRDC as the restart sequence; Typst installation/build/PDF/preview work remains deferred until substantive manuscript completion; visual review remains locked until explicit manuscript lock. Updated the README build section to state the final-only Typst gate and synchronized issue #33's documentation head to the latest docs commit `edf41f8c65a65783555404b34b56054dfca0e041`.
- No manuscript source, experiment, apparatus design, or external outreach was changed. No Typst build, PDF generation, visual review, or merge to main was performed. The project remains not submission-ready; issues #15 and #33 remain open for their external and final-validation gates.


## 2026-12-03 — Repository-baseline and issue-file checkpoint

- Rechecked repository permissions, all seven current branch heads/trees, open pull requests, the complete open issue inbox, and recent workflow state. The active `research-hardening` branch remains intentionally unmerged; it is substantially ahead of and diverged from `main` (2,769 commits ahead and 4 behind at this checkpoint). No merge was authorized. The current branch and default branch retain only the Typst workflow; the retired implementation files are absent from all seven current branch trees.
- Re-read the complete issue bodies and comment threads across the repository's current issue set. Only #15 (external facility feasibility, deferred until next semester) and #33 (final Typst validation, deferred until substantive manuscript completion) remain open. Edited the existing agent-authored replies in #15, #27, #28, #29, and #32 in place to acknowledge the latest researcher comments and reconcile superseded instructions; no duplicate replies were added. The #27 commit-cadence proposal is superseded by the later retirement decision in #23.
- Reconciled Phase 00.1–00.3 and 00.5–00.7 as complete. Phase 00.4 remains open because the development branch is unmerged/diverged; Phase 00.8 remains open because external facility access and complete budget feasibility are unresolved.
- Completed a bounded current-source prose/authorship reassessment of the M-178 manuscript without compiling Typst. Updated `quality/authorship-audit.md` to distinguish the historical PDF-based baseline from the current source scan and to preserve the author/adviser approval and final-PDF gates.
- Updated Phase 05.1–05.3 and 05.7 as complete at the text-only/proposal level. Updated Phase 06.2, 06.3, 06.6, 06.7, and 06.8 as completed document-level challenges; Phase 06 remains open for mechanical design, measurement, safety, facility, cost, and author-approval evidence.
- Rechecked the maintained README, project context, master plan, progress log, issue protocol, repository code search, and both `main`/`research-hardening` trees. No active implementation or maintained-document reference to the retired experiment remains; both branches contain only the Typst workflow under `.github/workflows/`. Historical issue comments and GitHub run history remain as provenance, not current requirements.
- Reconciled the first-principles mechanical-engineering direction from issue #28 in `quality/master-execution-plan.md` and `PROJECT_CONTEXT.md`. Commits: `7b6ed2d9e23acdf9175bf801d046ed1aaf041db9` and `443004e929b81c0f2738693e7876a85107160187`. The plan now explicitly prioritizes verified physical properties, apparatus maps, balances, direct shaft measurement, and uncertainty over backwards compatibility.
- No manuscript source was changed. No Typst installation, compilation, PDF generation, visual review, external inquiry, facility access, fabrication, or merge to `main` was performed.


## 2026-12-04 — Researcher instruction reconciliation and automation retirement confirmation

- Re-read the repository rules, current master plan, and complete comment threads for the current issue set. The latest unacknowledged researcher deltas were in #15, #28, and #32; the existing agent-authored top-level replies were edited in place. Issue #26's existing reply was also edited in place to record the correspondence reconciliation. No researcher-authored comment was edited and no duplicate agent reply was created.
- #15: acknowledged that DOST is the preferred external facility/testing route and that outreach/quotation collection are deliberately deferred until next semester. At restart, DOST-ITDI CED is the first integrated capability inquiry; OneLab is the separate WCO characterization referral; MIRDC is the later calibration route. No inquiry was sent and no facility/access/service is assumed.
- #28: reaffirmed first-principles mechanical engineering as the governing path. Backwards compatibility is not a constraint; use verified properties, supplier maps, mass/energy balances, direct loaded-shaft torque/speed measurement, configuration-specific performance maps, and propagated uncertainty.
- #32: acknowledged that rheology method selection is an engineering decision, not a researcher preference. Controlled-rate coaxial-cylinder rotational rheometry remains selected, with validated laminar-range limits and independent actual-circuit non-ignition validation.
- Reconciled quality/master-execution-plan.md in commit 6afa93ab9ff1d585afd268922778351a243dd60e and PROJECT_CONTEXT.md in commit 08d0a69506f3260f4a0e9c6ff54a5e845550067b. Updated issue #26's correspondence reply. The maintained README, project context, master plan, progress log, protocol, and key quality dashboards were checked for references to the retired automation; no active references remain. The retirement issue #23 retains the consolidated disposition and infrastructure-failure provenance; immutable historical comments and Git records are not active instructions.
- No manuscript source, apparatus design, experiment, or research contract changed. No external outreach, Typst installation/build, PDF generation, visual review, fabrication, or merge to main was performed. Issues #15 and #33 remain open for their deferred external-feasibility and final-validation gates.

- **Issue #36 conflict resolution:** A newly opened task conflicted with the latest researcher direction. Read its complete body/thread (no prior comments), then acknowledged the superseding direction in a new [AGENT REPLY], replaced the current issue title/body with a retired disposition, and closed it as not planned. The original task remains visible in issue/Git history as provenance; it is not an active requirement.

## 2026-12-04 — Full branch reconciliation and historical-state correction

- Re-inventoried all eight current repository branch refs and compared the active research branch, recovery snapshot, merged-PR branches, and preview branch. Added `quality/branch-reconciliation.md` and indexed it in `quality/README.md`.
- Completed Phase 00.4 for branch inventory, comparison, unique-work classification, provenance, and disposition. `research-hardening` remains intentionally unmerged from `main`; its 2,780-ahead/5-behind compare result is a commit-graph measure, not evidence that a wholesale merge is safe. No merge/rebase or branch deletion was attempted.
- Two historical Actions test jobs failed before runner steps, with no downloadable logs. No runtime behavior was confirmed; retain these failures as infrastructure provenance only.
- The associated historical issue record was reconciled in place to preserve the verification limitation. No researcher-authored comment was changed. Rechecked open `[AGENT INBOX]` issues after each documentation micro-step; none were present.
- Synchronized the master plan, `PROJECT_CONTEXT.md`, root README, and quality directory map. Phase 00.4 is complete; Phase 00 remains in progress because 00.8 facility/cost feasibility is deliberately deferred until next semester. Issues #15 and #33 remain open.
- No external inquiry, facility access, purchase, apparatus operation, fabrication, experimental run, Typst validation, PDF generation, visual review, or merge to `main` was performed.

## 2026-12-04 — M-179 manuscript source reconstruction

- Re-inspected the exact M-178 Typst blob without compiling or rendering it. The current submission source is a single 833-line `.typ` file; it has no `#import`/`#include`, external image/figure directives, or separate bibliography directive. It contains three explicit chapter markers, 24 level-2 headings, 27 level-3 headings, 10 table declarations, and 56 manually maintained reference entries.
- Recorded the bounded source/dependency inventory in `quality/manuscript-audit.md` (M-179) and indexed the completed source-inventory subtask as Phase 02.1 in `quality/master-execution-plan.md`.
- Phase 02 remains open. No parser-level extraction or Typst syntax/build validation is claimed; Phase 02.2–02.6 remain subject to their own acceptance criteria. Issue #33's no-build drafting instruction remains controlling.
- No manuscript content, citation set, research contract, external inquiry, or apparatus design was changed. No compilation, PDF generation, visual review, or merge to `main` was performed.

## 2026-12-04 — Phase 04 audit-status reconciliation

- Reconciled the Phase 04 task markers with the completed bounded source/evidence artifacts. Closed 04.1 search protocol, 04.3 lineage deduplication, 04.4 source authentication, 04.5 full-text/limitation classification, the M-125–M-144 evidence-integration checkpoints, 04.7 internal comparative synthesis, and 04.8 provisional gap disposition.
- Updated `quality/source-search-log.md` to state that the bounded accessible-source challenge is complete and should reopen only for a new authenticated lead, newly accessible full text, or explicit researcher/adviser request. The research gap remains provisional; no first-ever or national-absence claim is made.
- The 8-local/7-international core RRL and 56-entry bibliography remain unchanged. Unauthenticated, catalogue-only, abstract-only, and restricted leads remain explicitly limited. The completed literature audit does not clear the facility, physical engineering, authorship, Typst, or final acceptance gates.
- Rechecked the open issue inbox after the documentation step; no open `[AGENT INBOX]` issue was present. No manuscript edit, new source addition, external outreach, experiment, fabrication, Typst build, PDF generation, visual review, or merge to `main` was performed.

## 2026-12-04 — Phase 01.5 and 02.5 bounded completion

- Closed Phase 01.5 as a documented decision-register deliverable. The governing contract, `PROJECT_CONTEXT.md`, issue bodies, and `quality/researcher-verification-notes.md` separate researcher decisions, verified facts, provisional candidates/assumptions, and unresolved facility, adviser, supplier, PME/DOLE, calibration, and budget approvals. This records ownership/status; it does not clear any unresolved gate.
- Closed Phase 02.5 at the bounded M-178 contract-alignment checkpoint documented in issue #34. That checkpoint cross-checked the contract against RQs/objectives/scope/gap, feedstock and fuel-circuit procedures, thermal-sizing sequence, torque/shaft-power and energy boundary, steam measurement planes, uncertainty wording, safety/legal provisions, and the bibliography/evidence crosswalk.
- Kept Phase 02 open. Phase 02.2 remains unperformed because no parser-level/syntax-aware extraction or Typst build was run; issue #33 deferral remains controlling. Full structural review (02.3) and technical review (02.4) remain open. The known-finding register (02.6) is established and maintained through M-179, but remains live for findings discovered during further review.
- Updated the master plan to distinguish these bounded deliverable completions from overall phase acceptance. Opened-inbox search returned no outstanding `[AGENT INBOX]` issues after the document edit.
- No manuscript source, external facility, supplier, safety, budget, or research-scope decision changed. No outreach, apparatus operation, fabrication, experiment, Typst compilation, PDF generation, visual review, or merge to `main` was performed.

## 2026-12-04 — M-180 text-level structural review

- Completed a bounded source-level structural review of the current M-178 manuscript: chapter/subsection hierarchy, argument progression, RQ/objective/scope sequence, Chapter II source grouping/synthesis, and Chapter III experimental-method sequence.
- Recorded the review in `quality/manuscript-audit.md` (M-180) and marked Phase 02.3 complete in the master plan. No missing major chapter or orphaned subsection was found. RQ5 remains an integrative selection question derived from the power and efficiency maps, not a separate experimental factor. Repeated statements of the main factor/output/boundary are retained where they serve different section functions; future-tense procedural repetition remains an editorial item.
- Phase 02.2 remains open because no parser-level/syntax-aware extraction was run and Typst validation is deferred under issue #33. Phase 02.4 remains open for full technical review and physical validation; no Typst build, PDF generation, or visual review was performed.
- Checked the open issue inbox after the documentation micro-step; no open `[AGENT INBOX]` issue was present. No manuscript content, source list, apparatus, or research decision changed.

## 2026-12-04 — M-181 bounded engineering equation review

- Re-inspected the M-178 equation set for rheology/fluid flow, atomization dimensionless groups, stoichiometry, torque and brake power, WCO mass flow/SFC, GCV-to-NCV basis conversions, fuel/auxiliary/external-thermal input, efficiency, steam mass/energy balances, and covariance-aware uncertainty propagation.
- Recorded M-181 in `quality/manuscript-audit.md` and marked Phase 02.4 complete at the bounded manuscript equation/assumption level. Governing equations are dimensionally consistent under their stated units and limiting assumptions; no predicted apparatus rating or measured result was introduced.
- Phase 03 remains blocked/in progress for actual properties, supplier maps, numerical sizing, instruments/calibration, physical mass/energy closure, facility/expander access, quantified uncertainty, and PME/DOLE safety approval. A textual equation review is not a design approval or physical validation.
- Typst syntax/build and visual checks were not performed under issues #33/#22. Open issue-inbox search returned no unacknowledged `[AGENT INBOX]` issue.

## 2026-12-04 — Research traceability matrix and Phase 01 closures

- Created `quality/research-traceability-matrix.md` to connect the engineering problem and provisional gap to all five research questions, seven specific objectives, variable roles, measurement planes, instruments/methods, data reductions, intended outputs, and acceptance/hold points.
- The matrix records the main traceable chain: one characterized WCO source/batch → measured atomizer-inlet temperature → common fuel/combustion/steam/load conditions → direct synchronized torque × speed → maximum sustained shaft power → all-input system-input-to-shaft efficiency and supporting measurements → uncertainty-aware, apparatus-bounded conclusions.
- Marked Phase 01.2 scope and Phase 01.4 traceability complete at the proposal/document level. The scope defines one traceable commercial WCO source/batch and excludes cross-establishment mixing; the actual establishment and collection batch are recorded at acquisition, not assumed now. The matrix explicitly identifies unresolved supplier/facility, budget, PME/DOLE, calibration, instrument, and pilot gates.
- Phase 01.1 remains open because the research gap is provisional and adviser approval is pending. Phase 01.3 remains open because final instrument ranges and numeric control/acceptance limits require the chosen facility/equipment and pilot data. Phase 01.5 decision register remains complete as a documented current-state record, not external clearance.
- Indexed the matrix in `quality/README.md` and updated the master plan. Rechecked open `[AGENT INBOX]` issues after each documentation change; none were present.
- No manuscript source, source list, apparatus, external inquiry, fabrication, experiment, Typst build, PDF generation, visual review, or merge to `main` occurred.

## 2026-12-04 — Phase 07 historical preview task-marker reconciliation

- Reconciled 40 Phase 07.6.1–07.6.40 historical preview/provenance microtasks whose individual records already documented successful completion but were not struck through in the master plan. Updated their completion markers to match the recorded historical evidence.
- Kept the current-source reproducible-build task open. The most recent M-178 source remains uncompiled and the preview is stale; issue #33 explicitly defers Typst installation/runner recovery/dispatch/compilation/PDF publication until substantive content is complete. The later blocked preview attempt 07.6.41 remains open/deferred; historical successful builds do not validate M-178.
- Phase 07 visual verification remains separately locked under issue #22. No current build, PDF, page inspection, typography correction, or preview publication occurred.
- Rechecked the open issue inbox after the plan update; no outstanding `[AGENT INBOX]` issue was found.

## 2026-12-04 — Current-state synchronization after traceability and audit work

- Updated `PROJECT_CONTEXT.md` with the Phase 01/02 bounded completion state, traceability matrix, M-179–M-181 audit records, and Phase 04 limits.
- Updated the root `README.md` to link the research traceability matrix. The dashboard still identifies M-178 as uncompiled and the preview as stale.
- Updated the master-plan phase table: Phase 01.2/01.4/01.5 and Phase 02.1/02.3/02.4/02.5 bounded deliverables are recorded complete; Phase 01.1/01.3, Phase 02.2/02.6, Phase 03, human approvals, current Typst validation, and final acceptance remain open at their proper boundaries.
- The research manuscript file remains unchanged at M-178 source commit `2f53c65e40ca10f5b9ae8f8cc3c762bbcc608690`, blob `954e70d76cca8b85e3c37b0b4565f52ab3d48768`. No current build, external inquiry, apparatus operation, experiment, fabrication, purchase, visual review, or merge to `main` was performed.
- The open `[AGENT INBOX]` search returned no outstanding correspondence after each micro-step.

## 2026-12-04 — Phase 05.5.1 existing-artifact provenance inventory

- Created `quality/provenance-register.md` after inspecting the full `research-hardening` Git tree. It inventories the original supplied proposal PDF and working transcription, all eight archived model-turn records, M-178 submission source, engineering design/calculation records, literature/source audits, and decision/progress/verification records.
- Recorded each primary historical/current source path and exact Git blob where available. Clarified which documents are current authority versus immutable history and why the transcription does not replace the PDF.
- Explicitly identified evidence classes not yet available: adviser approvals/comments, genuine coauthor comprehension/contributions, formal institutional/PME/DOLE approvals, confirmed supplier/facility performance data, selected/calibrated instruments, pilot/raw data, and analysis scripts tied to actual runs. No such record was fabricated or assumed.
- Marked Phase 05.5.1 complete and split the continuing 05.5.2 capture obligation into the master plan. Phase 05.5 remains open until prospective evidence actually exists and is preserved.
- Indexed the register in `quality/README.md` and root `README.md`; the current M-178 manuscript source was not changed. Rechecked the open issue inbox after each micro-step; no `[AGENT INBOX]` issue was waiting.

## 2026-12-04 — M-182 documentary adversarial challenge versus physical acceptance

- Added M-182 to `quality/adversarial-defense-readiness.md` to distinguish three bounded documentary challenges from the corresponding physical/site gates. It maps mechanical concept (06.1.1), measurement-plane/equation identifiability (06.4.1), and documentary safety/regulatory holdpoints (06.5.1) to current evidence.
- Updated the master plan with explicit subtask splits. The documentary challenges are complete at their stated scope; facility-specific component selection/numerical sizing (06.1.2), actual calibrated instrument chain (06.4.2), and site-specific safety/legal acceptance (06.5.2) remain open. Phase 06 overall remains not passed; no S1 physical hold was cleared.
- No machine, component, pressure boundary, instrument, test arrangement, or operating point was selected or approved. No fabrication, modification, pressure test, firing, experimental test, or external contact occurred.
- Rechecked the issue inbox after each coherent edit; no open `[AGENT INBOX]` thread was present.

## 2026-12-04 — Master-plan phase-summary reconciliation

- Updated the phase summary table to reflect Phase 05.5.1's existing-artifact inventory completion and ongoing 05.5.2 prospective evidence capture; Phase 06's M-182 documentary challenge closures and remaining physical successors; and the distinction between 40 completed historical preview builds and the still-deferred M-178 build/visual review.
- This aligns the executive phase table with the detailed task lists, provenance register, adversarial defense register, and issues #15/#22/#33/#36. No phase-level acceptance was overstated.
- Rechecked the open issue inbox after the plan update; no outstanding `[AGENT INBOX]` issue was found.


## 2026-12-04 — Phase 03 documentary engineering gates reconciled

- Re-read the complete issue threads for #13, #15, #16, #19, and #28, plus the controlling method decision in #32. The current shaft-output, budget, external-facility deferral, computation-first analysis, and first-principles engineering decisions remain consistent; outstanding researcher comments in #15/#28/#32 and the preview/automation-related issues were acknowledged by editing the existing agent replies in place.
- Cross-checked the energy-boundary equations and wording across `engineering/shaft-power-measurement-plan.md` §1/§5, `quality/methodology-recommendations.md` §3/§7, and M-178 Chapter III. All steady-state fuels, external electrical auxiliaries, and external thermal inputs are accounted for; electrical heating is not double-counted as external heat; utility heat/injected steam/recovered heat are treated consistently; and efficiency labels are conditional on the actual boundary. Marked Phase 03.6 complete at documentary specification level only. Physical metering and pilot balance validation remain open.
- Cross-checked the covariance-aware force/torque, synchronized torque-times-speed, fuel-energy, total-input, efficiency-ratio, and treatment-difference models. Marked 03.8.1 complete at model-specification level; numerical uncertainty budget remains open pending selected instruments, calibration certificates, geometry, and pilot data.
- Cross-checked the common brake-load sweep, direct computed engineering outputs, independent startup–steady-state–shutdown run definition, per-run/repeatability reporting, and conditional inferential statistics across issue #19, issue #28, methodology, and M-178. Marked 03.9.1 complete at proposal level; quantitative steady-state/treatment/load limits and replicate count remain pilot/facility-dependent under 03.9.2.
- Updated the master plan and PROJECT_CONTEXT to distinguish completed documentary deliverables from physical verification. No manuscript source was edited; no Typst build/PDF generation/visual review was attempted under issues #33/#22. No facility outreach, purchase, fabrication, pressure test, or apparatus operation was performed.


## 2026-12-04 — Partial cost-baseline arithmetic and density-scope audit

- Re-read issue #15 and issue #16, including the current facility deferral, DOST-first restart sequence, ₱40,000 hard ceiling, and conservative ≤₱20,000 base-case rule. No outreach or quotation request was made because the researcher deferred that stage until next semester.
- Reconciled the current partial subtotal in `quality/research-cost-estimate.md`: ₱6,650 priced characterization entries + ₱3,250 one-channel temperature calibration + ₱1,350 provisional M-145 paired moisture checks = ₱11,250; 15% reserve = ₱1,687.50; partial allowance = ₱12,937.50. The arithmetic is correct, but this is not an all-in estimate.
- Found and corrected a scope ambiguity in the candidate minimum characterization table: its ₱900 density/acid-value allowance covered only one ₱500 density sample and one conditional ₱400 acid-value test, while the current engineering method requires density at the actual pump-inlet temperature and each treatment temperature if distinct. The table now separates those items and explicitly marks additional density points as unpriced. Rheology, actual fuel-circuit validation, facility, apparatus, calibration gaps, and other safety/operating costs remain unpriced.
- Updated the master plan with 00.8.1 complete at documentary arithmetic/classification level and 00.8.2 blocked on next-semester facility/provider evidence. The README already distinguishes same-temperature density, rheology, and circuit validation as unpriced; no dashboard arithmetic change was needed.
- No external contact, purchase, fabrication, pressure test, apparatus operation, or manuscript/Typst build was performed.


## 2026-12-04 — Documentary specification substeps decomposed

- Re-read the current issue bodies and full threads for the shaft-output/pre-processing decision (#13), facility/provider gate (#15), maximum-power/budget constraint (#16), computation-first analysis (#19), performance-map decision (#28), and selected rheology method (#32). Their controlling researcher decisions remain unchanged; external outreach remains deferred.
- Compared the research traceability matrix, M-178, methodology recommendations, shaft-power measurement plan, and M-173 boiler/combustion thermal basis. The physical measurement planes/units/calculation definitions are specified, as are the feedstock preparation/property methods, candidate pump/protection architecture, evidence-led burner/boiler sizing sequence, steam-state measurement planes, and instrumentation requirements.
- Split Phase 01.3 and Phase 03 tasks into documentary specification deliverables and physical/provider-dependent acceptance gates. Marked 01.3.1, 03.1.1, 03.2.1, 03.3.1, 03.4.1, 03.5.1, and 03.7.1 complete at documentary level only. Their successors remain open for actual WCO characterization, supplier maps, facility/expander selection, instrument calibration, numerical limits, pilot evidence, and PME/DOLE approval.
- This decomposition does not claim a final design or verified apparatus. No external outreach, purchase, fabrication, pressure test, operation, Typst build, PDF generation, or visual review was performed.


## 2026-12-04 — M-183 targeted manuscript source scan

- Re-read the complete issue #34 bounded manuscript checkpoint and its controlling source/blob state. The checkpoint remains closed for text consistency only; issue #33 still defers Typst validation and issue #22 still locks visual review.
- Scanned all 833 lines of the current M-178 source for explicit placeholder markers, obsolete steam-as-final-output framing, unsupported first/national-absence/novel-architecture claims, false external-contact/access claims, and stale default inferential-statistics commitments.
- No matches were found for the prohibited placeholder/scope/claim classes. Generator mentions are limited to prior-art descriptions and the explicit project exclusion. Statistical language retains the computation-first distinction and does not reinstate default ANOVA/p-values/population inference. The gap remains explicitly provisional.
- Added M-183 to `quality/manuscript-audit.md` and split Phase 02.6 into a completed bounded lexical scan (02.6.1) and a live semantic/finding register (02.6.2). This does not constitute parsing, citation verification, compilation, visual review, or physical acceptance.

## 2026-12-04 — Repository current-state synchronization

- Reconciled the project context, master execution plan, branch inventory, progress record, and controlling status issue so they present one consistent current scope.
- Retained historical CI failures and superseded decisions in GitHub history without carrying obsolete work into current requirements.
- No manuscript, engineering design, external-facility decision, physical safety gate, or research acceptance criterion changed.


## 2026-12-04 — M-184 research-gap ownership and GitHub Actions authorization

- Corrected the current manuscript's Chapter I and Chapter II gap statements. The bounded working gap is established and owned by the researchers from the documented prior-art audit; the defense panel challenges it during the thesis defense. Removed the stale statement that the gap awaited full-text completion, facility feasibility, or adviser review. Inaccessible/unauthenticated local records remain disclosed evidence limitations; no first-ever or national-absence claim is made.
- Explicitly separated literature-gap status from experiment feasibility. Facility/expander access, safety, calibration, pilot limits, and budget determine whether the experiment can be executed; they do not determine whether the gap exists. The gap is reopened only if authenticated exact prior art or a material scope change defeats the distinction.
- Synchronized quality/source-search-log.md, quality/claim-evidence-matrix.md, quality/gap-validation-audit.md, PROJECT_CONTEXT.md, quality/master-execution-plan.md, quality/provenance-register.md, and README.md. Historical dated records were retained as historical provenance; current-state summaries now reflect the researcher-established gap.
- Researcher authorized all GitHub Actions on 4 December. The M-184 manuscript commit b39279ff992a6877a9e500798d324158a9c8cf4f (blob ea5193bf167aea10b31e6c265aada94f6dfd789e) triggered Typst CI run [47230565883](https://github.com/Afthen/PS1-Research/actions/runs/47230565883). The push run and failed-job rerun attempt 2 both failed before runner allocation (runner ID 0, empty runner name, no steps). No Typst compiler command ran; no compiler diagnostic, PDF, artifact, or current preview was produced. Do not classify this as a Typst source error.
- No workflow-dispatch action is exposed by the connected GitHub toolset; the push trigger and failed-job rerun were used. Retry the current-source workflow only after GitHub allocates a runner or the owner confirms the hosted-runner restriction is resolved. Visual review remains separately locked under issue #22.


## 2026-12-04 — M-185 post-correction lexical regression check

- Re-scanned all 833 lines of current M-184 after the gap-status correction for placeholders, obsolete steam-as-final-output framing, unsupported first/national-absence/novel-architecture claims, false facility access/contact claims, default inferential-statistics commitments, and stale provisional/adviser-gap gate wording.
- No prohibited placeholders, scope framing, unsupported claims, false access statements, default inferential-statistics commitments, or stale gap-approval language were found. The first-ever/national-absence phrase appears only in an explicit disclaimer.
- Updated quality/manuscript-audit.md and Phase 02.6.1 in quality/master-execution-plan.md. Phase 02.6.2 remains live; this bounded lexical scan is not parser validation, citation verification, visual review, or physical acceptance.


## 2026-12-04 — Issue reconciliation and execution boundary

- Re-read the complete issue index and all 32 current issue bodies/comment threads. Treated issue bodies as the canonical current state and comments as deltas; the repository's issue-as-diff protocol remains controlling.
- Edited the latest existing `[AGENT REPLY]` comments in place in issues #15, #25, #27, #28, #29, and #32 to acknowledge the relevant researcher deltas. Other researcher comments were already acknowledged or superseded in their controlling records. No duplicate progress comments were appended.
- Merged the canonical rules synchronization PR #38 into `main` as `44def78a591027a3fe6931b0d5069bdaa221956f`; the merged rules content matches `Afthen/core-rules/CORE_RULES.md` after removing the derived-file header. This was a rules-only synchronization, not a research-development merge.
- Reconciled `quality/master-execution-plan.md`, `PROJECT_CONTEXT.md`, and issue #40 in place. The working branch remains intentionally unmerged from `main`; prior project decisions and CI failures remain preserved in their historical records.
- No research scope, manuscript source, engineering design, external-facility decision, physical safety gate, or research acceptance criterion changed. The working branch remains intentionally unmerged from `main`.
- Remaining execution gates depend on external facility/provider evidence deferred until next semester, actual apparatus/instrument selection and calibration, pilot data, prospective human approvals/authorship evidence, successful current-source Typst runner allocation, and the separate manuscript visual lock.
- No external outreach, purchase, sample submission, fabrication, pressure test, firing, apparatus operation, PDF visual review, or research-development merge to `main` was performed.


## 2026-12-04 — Third current-source Typst runner retry

- Re-ran the failed job for current-source Typst CI run [47230565883](https://github.com/Afthen/PS1-Research/actions/runs/47230565883); attempt 3 was accepted and then failed before runner allocation.
- The job reports runner ID `0`, an empty runner name, and no steps. No checkout, Typst installation, compiler invocation, artifact upload, or preview publication occurred. This is not a Typst compiler diagnostic and does not establish a source failure.
- Updated issue #33 and the master-plan status. Stop further retries until hosted-runner allocation is restored or the repository/account runner restriction is resolved. Visual review remains separately locked under issue #22.
