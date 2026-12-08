# Typst numeric-literal and typography audit — Master Plan #186

## Scope and result

The deterministic inventory covers six compiled Typst sources: the revised manuscript, Figure 1 schematic, shared typography module, research contract, Gantt template, and current twelve-slide defense deck.

| Classification | Occurrences |
|---|---:|
| Structural or inline layout value | 128 |
| Semantic/research content | 463 |
| Permitted fractional track | 63 |
| Formula, physical, statistical, or regulatory constant | 159 |
| Named layout/design token | 181 |
| **Total** | **994** |

The **unexplained layout magic-number category is 0**. CI fails if it is nonzero. The 60 fractional-track literals are recorded in the generated inventory and remain owner-deferred; no existing `fr` allocation was changed.

## Derived geometry and layout contracts

- Manuscript, table, and Figure 1 rule thickness derive from the narrower of the lowercase `l` and capital `I` outline widths, divided by measured capital-`M` cap height in the owner-provided Arial Narrow font.
- Figure 1 panel border strokes use the same measured ratio against the active heading cap height. The energy-boundary title receives measured text-height clearance plus stroke width; compact mode is used for the manuscript figure so its caption stays inside the page content area.
- The cover's reusable `institutional-masthead` component owns the four-line text block, measured logo frame, equal side tracks, and calibrated optical offsets; the manuscript composes the page by invoking that component.
- Shared data tables are composed around semantic header/data boundaries: one top rule, one header separator, and one final bottom rule. The header and first row remain together; continuation pages carry data only. A multi-page adversarial fixture checks that headers do not repeat, all rows survive, and exactly three rules are emitted.
- Schematic stages, process planes, section headings, and flow arrows are reusable Typst components with named geometry; arrow size, fixed block-level row height, sequence spacing, and the calibrated arrow offset are explicit tokens.
- The manuscript enforces 12 pt ordinary text, 0.5 em leading and paragraph spacing, 2 em first-line indentation, and named hierarchy/cover/list/reference/table tokens. The cover masthead and table of contents retain their documented 10 pt exceptions.
- Generated chapter text inherits the shared chapter page preamble without local glyph-metric overrides; chapter leading is set to 0.35 em to prevent adjacent-line glyph collisions.
- The standalone Gantt and generated coursework pages import the same shared typography contract for common type, spacing, margins, and table-cell tokens; the Gantt's existing fractional column allocations remain unchanged.
- The defense presentation preserves the latest main-branch type scale and measured spacing hierarchy. Page geometry and primary/footer rule strokes are named tokens; hero-line gap and flow-turn row height are also explicit spacing tokens.
- The schematic uses measured font metrics and explicit top/bottom panel insets so stage and measurement-plane titles clear their border strokes; the rendered checker now compares all schematic panel rectangle edges against PDF glyph boxes. The energy-boundary title's inset is measured from the bold face, with three rule widths of clearance.
- The multi-page table fixture verifies one header and exactly three rules across continuation pages; a separate short-table page-break case verifies the final row, bottom rule, and caption remain together. A negative schematic fixture proves the panel-edge checker rejects a title crossing a stroked rectangle.

## Hard-rule checks

- Source audit enumerates every numeric token in the six sources, classifies it, and blocks any unexplained unit-bearing layout literal.
- Rendered-PDF checks use actual glyph bounds for page margins, horizontal-rule collisions, caption/footer clearance, and text overlap. A 1 mm allowance applies only to glyph overhang beyond the text area; page-edge clipping remains checked at 0.5 pt.
- Positive and deliberately broken negative fixtures exercise table-rule collision, text overlap, and logo visibility/alignment.
- Table and masthead source checks enforce reusable components. Rendered fixture checks cover multi-page overflow and non-repeating headers.

## Limitations and release gate

These checks are deterministic geometry and source-contract guards, not a complete linguistic proofread, research-content validation, engineering verification, or institutional-template acceptance. A clean CI run must be followed by a full visual review of the exact artifact, with source SHA and PDF SHA recorded. The previous publisher audit remains open until the new artifact is visually rechecked.
