# Typst numeric-literal and typography audit — Master Plan #186

## Scope and result

The deterministic inventory covers six compiled Typst sources: the revised manuscript, Figure 1 schematic, shared typography module, research contract, Gantt template, and current twelve-slide defense deck.

| Classification | Occurrences |
|---|---:|
| Structural or inline layout value | 117 |
| Semantic/research content | 465 |
| Permitted fractional track | 60 |
| Formula, physical, statistical, or regulatory constant | 159 |
| Named layout/design token | 157 |
| **Total** | **958** |

The **unexplained layout magic-number category is 0**. CI fails if it is nonzero. The 60 fractional-track literals are recorded in the generated inventory and remain owner-deferred; no existing table/deck allocation was changed.

## Derived geometry and layout contracts

- Manuscript, table, and Figure 1 rule thickness derive from the narrower of the lowercase `l` and capital `I` outline widths, divided by measured capital-`M` cap height in the owner-provided Arial Narrow font. Current measurement: `l=147`, `I=159`, `M=1466`, `UPM=2048`, ratio `0.100272851296`.
- Figure 1 panel border strokes use the same measured ratio against the active heading cap height. The energy-boundary title receives measured text-height clearance plus stroke width; compact mode is used for the manuscript figure so its caption stays inside the page content area.
- Cover-logo optical corrections are measured from the actual logo pixels in a neutral rendered PDF, then verified again against the final rendered page. This replaces manually guessed logo offsets.
- Shared data tables are composed around semantic header/data boundaries: one top rule, one header separator, and one final bottom rule. The header and first row remain together; continuation pages carry data only. A multi-page adversarial fixture checks that headers do not repeat, all rows survive, and exactly three rules are emitted.
- The manuscript enforces 12 pt ordinary text, 0.5 em leading and paragraph spacing, 2 em first-line indentation, and named hierarchy/cover/list/reference/table tokens. The cover masthead and table of contents retain their documented 10 pt exceptions.
- The Gantt template now exposes its separate page margins, typography, paragraph rhythm, title gaps, table gutters, and cell insets as named design tokens; its six fractional column tracks remain unchanged.
- The defense presentation preserves the latest main-branch type scale and spacing hierarchy. Page geometry, paragraph leading, and primary/footer rule strokes are named tokens; the latest main-branch typography is retained.

## Hard-rule checks

- Source audit enumerates every numeric token in the six sources, classifies it, and blocks any unexplained unit-bearing layout literal.
- Rendered-PDF checks use actual glyph bounds for page margins, horizontal-rule collisions, caption/footer clearance, and text overlap. Different-baseline mathematical super/subscripts are not treated as same-line collisions.
- Positive and deliberately broken negative fixtures exercise table-rule collision, text overlap, and logo visibility/alignment.
- Table source checks enforce use of the shared measured-table component and its three-rule construction. Rendered fixture checks cover multi-page overflow and non-repeating headers.

## Limitations and release gate

These checks are deterministic geometry and source-contract guards, not a complete linguistic proofread, research-content validation, engineering verification, or institutional-template acceptance. A clean CI run must be followed by a full visual review of the exact artifact, with source SHA and PDF SHA recorded. The previous publisher audit remains open until the new artifact is visually rechecked.