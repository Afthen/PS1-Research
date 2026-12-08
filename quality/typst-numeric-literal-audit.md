# Typst Numeric-Literal Audit — Master Plan #186

**Scope:** manuscript, imported Typst layout modules, generated Gantt coursework, and the defense presentation. The generated occurrence inventory in `docs/typst-numeric-literal-audit.md` covers the manuscript and its imported layout modules; this summary records the separately compiled Gantt and presentation values as well.

## 1. Derived typography measurements

| Value | Source / derivation | Classification | Disposition |
|---|---|---|---|
| Manuscript/table/figure stroke ratio | `scripts/generate-coursework.py::measure_font_stem` measures lowercase `l` and capital `I` outline widths in the owner-provided Arial Narrow font, selects the narrower stem, and divides by the measured capital-`M` cap height. | Derived typographic measurement | Retain. Current pinned measurement: `l=147`, `I=159`, `M cap height=1466`, `UPM=2048`; selected `l`, ratio `0.100272851296`. |
| Presentation stroke ratio | The same outline-width method, but applied to the actual Libertinus Serif TrueType font used by `presentation/defense.typ`. | Derived typographic measurement | Retain. Do not reuse the Arial Narrow ratio for a document set in another font. |
| Ordinary manuscript text | 12 pt in the main manuscript source and inherited content styles. | Design contract | Retain as the explicit manuscript typography contract. |
| Cover masthead | 10 pt bold, four 14 pt line boxes, zero stack spacing. Each line is vertically centered within its fixed-pitch box. | Deliberate local exception | Retain; it is not a global text-size change. |

## 2. Main manuscript layout values

| Source region | Literal values | Classification | Disposition |
|---|---|---|---|
| Page/body defaults | A4; 20 mm page margin; 12 pt text; 0.5 em leading and paragraph spacing; 2 em first-line indent. | Global design tokens | Retain. The page margin is a named token reused by the cover grid. |
| Headings and figures | Heading block spacing 2 em / 0.75 em and 2 em / 1 em; table figure spacing 1.5 em / 1 em; image figure spacing 1 em. | Hierarchy/flow tokens | Retain as named semantic tokens; do not replace with arbitrary page offsets. |
| Lists | 2 em indent and 0.5 em body indent. | List-layout tokens | Retain as named tokens. |
| Cover masthead | 14 pt line boxes; 10 pt bold text; 0 pt stack spacing; 0.6 em inter-column gutter. | Cover geometry and local typography exception | Retain. Logos use equal square frames based on measured masthead height, a page-margin-constrained symmetric grid, vertical centering, and optical corrections calibrated from a neutral rendered PDF. The final PDF checker verifies that both visible marks exist and align with the masthead. |
| Cover vertical composition | 18 mm top offset; 25 mm before title; 12 mm before course descriptor; 16 mm before submission block and date; local 2 mm / 8 mm gaps around labels. | Cover composition tokens | Retain as explicit local composition decisions. |
| Cover author roster | 0.5 em column gutter; 2 pt row gutter; 0.25 em vertical cell inset. | Roster-grid tokens | Retain; the roster is not a data table and does not receive the three-rule data-table treatment. |
| Front matter | 8 pt acknowledgment gap; 1 em outline indent. | Front-matter tokens | Retain as named tokens. |
| Data tables | 11 table-specific fractional column allocations, listed below. | Owner-authorized table sizing decisions | **Retain unchanged for now.** They are deliberate per-table `fr` track allocations, not unexplained point offsets. |
| Shared table geometry | 1 em default column gutter; 0.5 em row gutter; 0.25 em data-cell vertical inset; header clearance derived from measured cap height. | Shared component tokens and derived geometry | Retain in `manuscript/typography.typ`. Each table is composed from a non-breakable header/first-row block, a breakable data-only continuation, and a final rule after the continuation. This makes exactly three rules per table and prevents repeated headers or per-page-fragment rule duplication. |
| References | 8 pt lead-in; 0.5 em leading/spacing; 2 em hanging indent. | References layout tokens | Retain as named tokens. |

### Owner-deferred fractional column allocations

These ratios are intentionally table-specific and are **not changed in this workstream**:

- `(1.2fr, 1.0fr, 1.8fr)`
- `(0.8fr, 2.2fr)`
- `(1.0fr, 1.35fr, 1.65fr)`
- `(1.0fr, 1.3fr, 1.7fr)`
- `(0.9fr, 1.35fr, 1.75fr)` — used in more than one table
- `(1.15fr, 1.2fr, 1.65fr)` — used in more than one table
- `(0.85fr, 1.25fr, 1.9fr)`
- `(0.85fr, 1.0fr, 2.15fr)`
- `(0.6fr, 1.9fr, 1.5fr)`

The repeated ratios are not automatically consolidated: identical proportions do not prove identical content constraints. Any later optimization must be content-driven and separately authorized.

## 3. Imported Figure 1 layout module

| Literal family | Current role | Disposition |
|---|---|---|
| 11 pt / 10 pt / 9 pt / 8 pt | Stage titles, panel titles, supporting text, and figure footnote. | Retain as named semantic text-size tokens. |
| Box and outer-boundary strokes | All stroke widths derive from measured capital-`M` cap height multiplied by the selected font-stem ratio. | No fixed 0.8 pt / 1 pt border widths remain in the schematic. |
| 3–9 pt insets and vertical gaps; 5 pt grid gutters; 14 pt paragraph leading | Internal figure spacing and grid layout. | Retain as named figure-layout tokens. Collision-sensitive energy-boundary heading clearance is derived from measured heading height plus stroke width; the other panel insets remain explicit content-density choices. |
| Compact/full variants | Separate compact and full spacing values. | Retain as explicit layout modes; compact-mode values do not override minimum measured text clearance. |

## 4. Separate coursework Gantt layout

`coursework/gantt.typ` is compiled by the same Typst pipeline but is not imported by the manuscript. It has a separate page margin (13 mm horizontal / 12 mm vertical), 12 pt text, 0.18 em leading, 0.4 em paragraph spacing, 3 pt / 10 pt vertical gaps, 0.6 em column gutter, 0.9 em row gutter, and 3 pt / 5 pt cell inset. Its six-column fractional track allocation remains separate from the manuscript tables. Its rule stroke already uses the measured manuscript-font stem ratio, and its single-page table has explicit top, header-separator, and bottom rules with a non-repeating header. Its spacing values remain named scope-specific design decisions.

## 5. Separate defense presentation

`presentation/defense.typ` uses Libertinus Serif, not Arial Narrow. Its former fixed 0.8 pt slide rules and 0.45 pt footer rules are replaced by strokes derived from the measured `l` / `I` outline ratio of the actual Libertinus Serif font. The footer divider is a proportional half-weight variant of the same derived stroke. The deck's remaining 9–38 pt text sizes and 8–26 pt gutters are presentation hierarchy and composition decisions, not unexplained border-width constants.

## 6. Numeric content deliberately excluded from layout refactoring

The manuscript contains many numeric values in research prose, literature summaries, cited standards, measurement targets, equations, units, dates, and operational definitions. These are semantic research content or source-reported evidence, not layout constants. They must not be renamed, rounded, deleted, or normalized merely because they match a numeric-literal search. Any content-value change requires its own engineering/evidence justification.

## 7. Audit limitations and verification status

- The categorized inventory in `docs/typst-numeric-literal-audit.md` is generated from the manuscript and its imported layout modules. This summary adds the separately compiled Gantt and presentation documents.
- This is a categorized inventory of layout-related numeric literals, not a claim that every number in research prose should become a token.
- The goal is traceability and derivation, not zero numeric literals. Fixed values are acceptable when they express an intentional, named design decision.
- The manuscript's `fr` allocations remain unchanged under the owner's explicit deferral.
- The rendered-PDF checker validates all manuscript pages for text bounds, table-rule/text intersections, caption/footer clearance, and cover-logo visibility/alignment. Positive and negative fixtures verify the multi-page table and logo invariants.
- The full 58-page artifact was visually reviewed. Figure 1's former heading/border collision is corrected. The table component emits exactly three rules across a multi-page table and does not repeat its header. The cover logos are visibly rendered inside the page margins and optically centered with the masthead.
- **Retained pagination note:** PDF page 54 (printed page 48) contains the final short continuation of a long Safety Considerations paragraph. It has no orphaned heading, clipping, or overlap. It is retained rather than changing content or reducing global typography/leading merely to fill the page.
- The automated checker is a deterministic layout/geometry guard, not a full linguistic proofread, engineering-content validation, source verification, or institutional-template acceptance.
