# Text-only authorship and prose-quality audit

**Status:** Initial text-only audit completed; targeted editorial revision remains open.  
**Scope:** Rendered manuscript words only. Typst source syntax, markup commands, and source-code structure were not evaluated as prose.  
**Source build:** GitHub Actions run [46722204542](https://github.com/Afthen/PS1-Research/actions/runs/46722204542), manuscript commit `4f80ad5507668f441cece8d5ffed501c65856734`.  
**PDF:** 31-page A4 output, Typst 0.15.1.

## 1. Extraction method

The review used text extracted from the compiled PDF, not the raw `.typ` source. Running headers, page-number-only lines, and the internal `RESEARCHER VERIFICATION NOTES — NOT PART OF THE SUBMISSION COPY` section were excluded. Headings, tables, citations, and references remain part of the extracted text, so the following counts are document-level indicators rather than a pure body-prose word count.

- Extracted words: approximately **14,946**.
- Segmented sentences: approximately **680**.
- Mean segmented sentence length: **26.6 words**.
- Median segmented sentence length: **19 words**.
- Sentences over 30 words: **114**; over 40 words: **37**; over 50 words: **17**.

Sentence segmentation is heuristic and table/contents text affects these figures. These are readability indicators, not AI-detection features.

## 2. Qualitative findings

| ID | Finding | Assessment | Recommended action |
|---|---|---|---|
| A-01 | The phrase “final useful output” appears about 10 times, including “as the final useful output” about 8 times. | The distinction is central to the research gap, but repetition across the problem statement, synthesis, and gap section is noticeable. | Define the boundary once, then use concise cross-references or precise alternatives such as “delivered steam product” where appropriate. |
| A-02 | The literature review repeatedly follows a study-summary → limitation → relevance pattern. | This is a valid academic structure, but the same cadence across many consecutive paragraphs can feel formulaic. | Retain the strongest source-specific analysis and consolidate comparisons in the evidence matrix or a comparative table. |
| A-03 | Many sentences contain several technical clauses; 114 segmented sentences exceed 30 words. | Some long sentences are necessary for engineering qualifications, but several can be split without losing precision. | Separate the study result, source limitation, and implication into distinct sentences. |
| A-04 | “The study will” appears about 9 times. | Future tense is appropriate in a proposal, but repeated generic openings weaken procedural specificity. | State the operation directly: identify the instrument, measured quantity, control condition, and acceptance check. |
| A-05 | The manuscript now contains detailed source-specific caveats and a narrower technical distinction. | This improves traceability and avoids generic novelty claims. However, some sources are represented only by abstracts, catalogue records, or restricted thesis chapters. | Keep source-access limitations visible; do not present abstract-only figures as independently verified experimental results. |
| A-06 | The document contains an internal researcher-verification section. | It is useful during development but is not part of a submission copy. | Resolve each item, update the manuscript, then remove the internal section from the submission build. |
| A-07 | The title and research-gap language use “fuel preheating temperature” in places where the operational variable is burner-inlet WCO temperature. | The current operational definition is more precise than the broad title wording. | Ask the adviser whether the title should say “burner-inlet WCO temperature.” Do not change the approved title unilaterally. |

## 3. AI-detector limitation

**No AI detector score was generated.** This audit does not claim 0% AI-generated text or 100% human authorship.

AI-writing detectors are probabilistic and can falsely classify human academic writing or fail to identify AI-assisted text. Their percentages cannot establish who authored a passage. A guaranteed 0%/100% outcome is not a technically defensible acceptance criterion.

The manuscript will not be altered merely to evade a detector. Revisions should improve clarity, source fidelity, technical reasoning, and the researchers' ability to explain and defend every statement.

## 4. Authorship and provenance requirements

Before submission, the student authors should be able to explain, in their own words:

1. Why burner-inlet WCO temperature is the independent variable.
2. How fuel mass-flow will remain controlled as viscosity changes.
3. How steam mass, thermodynamic state, and boiler losses will be measured.
4. Why the chosen efficiency boundary includes each auxiliary electrical load.
5. How the sample size and statistical analysis were selected.
6. Which source supports every important literature claim.
7. Which design decisions are confirmed and which remain provisional.

Preserve an authentic research trail:

- Original drafts and adviser comments.
- Source PDFs and annotated notes with page/section locators.
- Design calculations, drawings, assumptions, and revisions.
- Instrument specifications and calibration records.
- Raw experimental data and analysis scripts when testing begins.
- Meeting decisions and each coauthor's substantive contributions.
- Any AI assistance disclosures required by the institution.

Do not invent laboratory observations, personal writing history, or authorship evidence.

## 5. Revision order

1. Consolidate repeated novelty/gap statements.
2. Reduce repetitive literature-review cadence while preserving source-specific limitations.
3. Split long sentences where they contain multiple independent claims.
4. Replace generic future-tense statements with precise planned operations.
5. Re-run the text-only extraction after each substantive revision.
6. Have each student author independently review and approve the technical content.

**Acceptance criterion:** The prose is clear, specific, source-faithful, and understood/approved by the named authors. No AI-detector percentage is used as proof of human authorship.


## 6. Revision update — 2026-12-02

The duplicated synthesis passages in Chapter II were consolidated into a source-specific comparison that separates (a) WCO preheating/atomization, (b) WCO steam production in a water-boiling-test setup, (c) steam-assisted combustion/incineration, and (d) system-efficiency boundaries. The revision avoids restating the same source limitations in two consecutive paragraphs. Re-extract the next successful PDF and reassess sentence length, repeated phrases, and paragraph cadence; this edit has not yet received a post-revision extraction-based audit.
