# Typst Numeric-Literal Audit — Master Plan #186

**Baseline:** `main` at `e98b1ce8ce18e60598f059354e23285e61718aa4`; candidate branch `typography/deterministic-typst-assurance`.

This inventory separates values that define the research content from values that determine rendered geometry. A numeric literal is not automatically a defect. The defect class is an unexplained layout number whose purpose, unit, derivation, or reuse is unclear.

## 1. Derived typography measurements

| Value | Source / derivation | Classification | Disposition |
|---|---|---|---|
| Table/figure stroke ratio | `scripts/generate-coursework.py::measure_font_stem` measures lowercase `l` and capital `I` glyph outline widths in the supplied font, selects the narrower stem, and divides by the measured capital-`M` cap height. | Derived typographic measurement | Retain. It is not a fixed point value. Current pinned font measurement: `l=147`, `I=159`, `M cap height=1466`, `UPM=2048`; selected `l`, ratio `0.100272851296`. |
| Ordinary manuscript text | 12 pt in the main manuscript source and inherited content styles. | Design contract | Retain as the explicit manuscript typography contract. |
| Cover masthead | 10 pt bold, four 14 pt line boxes, zero stack spacing. | Deliberate local exception | Retain and document; it is not a global text-size change. |

## 2. Main manuscript layout values

| Source region | Literal values | Classification | Disposition |
|---|---|---|---|
| Page/body defaults | A4; 20 mm page margin; 12 pt text; 0.5 em leading and paragraph spacing; 2 em first-line indent. | Global design tokens | Retain; promote to named shared tokens where they are reused. |
| Headings and figures | Heading block spacing 2 em / 0.75 em and 2 em / 1 em; table figure spacing 1.5 em / 1 em; image figure spacing 1 em. | Hierarchy/flow tokens | Retain as named semantic tokens; do not replace with arbitrary page offsets. |
| Lists | 2 em indent and 0.5 em body indent. | List-layout tokens | Retain as named tokens. |
| Cover masthead | 14 pt line boxes; 10 pt bold text; 0 pt stack spacing; 0.6 em inter-column gutter. | Cover geometry and local typography exception | Retain line rhythm and typography. Replace asymmetric logo-width multipliers and cropped image frames with a symmetric, measured grid and intrinsic logo dimensions. |
| Cover vertical composition | 18 mm top offset; 25 mm before title; 12 mm before course descriptor; 16 mm before submission block and date; local 2 mm / 8 mm gaps around labels. | Cover composition tokens | Keep only as named layout tokens after verifying the corrected masthead/logo geometry. |
| Cover author roster | 0.5 em column gutter; 2 pt row gutter; 0.25 em vertical cell inset. | Roster-grid tokens | Retain; the roster is not a data table and does not receive the three-rule data-table treatment. |
| Front matter | 8 pt acknowledgment gap; 1 em outline indent. | Front-matter tokens | Retain as named tokens. |
| Data tables | 11 table-specific fractional column allocations, listed below. | Owner-authorized table sizing decisions | **Retain unchanged for now.** They are deliberate per-table `fr` track allocations, not unexplained point offsets. |
| Table spacing | 0.25 em row gutter in the definitions table; 0.35 em figure gap; 0.5 em vertical separations around selected tables; 1 em gutters in the apparatus table. | Table-specific spacing tokens | Retain where the table's content density requires them; centralize common values and explain justified exceptions. |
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
| 11 pt / 10 pt / 9 pt / 8 pt | Stage titles, panel titles, supporting text, and figure footnote. | Centralize as named semantic text-size tokens. |
| 0.8 pt / 1 pt border strokes | Box and outer-boundary strokes. | Replace with the measured font-stem-derived stroke token. |
| 3–9 pt insets and vertical gaps; 5 pt grid gutters; 14 pt paragraph leading | Internal figure spacing and grid layout. | Replace collision-sensitive text insets with measured cap-height plus stroke clearance. Keep remaining values as named figure-layout tokens, not scattered magic numbers. |
| Compact/full variants | Separate compact and full spacing values. | Retain as explicit layout modes; do not let compact-mode values override minimum measured text clearance. |

## 4. Separate coursework Gantt layout

`coursework/gantt.typ` is not imported by the manuscript, but is compiled by the same Typst pipeline. It contains a separate page margin (13 mm horizontal / 12 mm vertical), 12 pt text, 0.18 em leading, 0.4 em paragraph spacing, 3 pt / 10 pt vertical gaps, 0.6 em column gutter, 0.9 em row gutter, and 3 pt / 5 pt cell inset. Its six-column fractional track allocation remains separate from the manuscript tables. The current Gantt table has its own explicit top/header rule positions and must be reviewed if the three-rule policy is intended to cover every generated coursework table as well.

## 5. Numeric content deliberately excluded from layout refactoring

The manuscript contains many numeric values in research prose, literature summaries, cited standards, measurement targets, equations, units, dates, and operational definitions. These are semantic research content or source-reported evidence, not layout constants. They must not be renamed, rounded, deleted, or normalized merely because they match a numeric-literal search. Any content-value change requires its own engineering/evidence justification.

## 6. Audit limitations and next actions

- This is a categorized inventory of layout-related numeric literals, not a complete token-by-token dump of every numeric character in research prose.
- The remaining named design tokens are allowed to remain fixed where they express an intentional design decision. The goal is traceability and derivation, not zero numeric literals.
- The current branch replaces the data-table line-position mechanism with cell-edge strokes and derives their weight from the measured font stem.
- The cover logo dimensions and the remaining Figure 1 collision-sensitive insets still require exact rendered-artifact verification.
- The separate Gantt table is recorded as an adjacent scope item; no silent expansion of its layout contract is made by this audit.
