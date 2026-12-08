// Diagnostic fixture for Typst-native table track sizing.
// Compare intrinsic auto tracks with fractional free-space distribution.
// This file intentionally reuses representative RRL cell content; it is not a manuscript deliverable.
#set page(paper: "a4", margin: 20mm, numbering: "1")
#set text(font: "Arial", size: 12pt, lang: "en", hyphenate: false)
#set par(justify: false, leading: 0.5em, spacing: 0.5em, first-line-indent: 0pt)
#set heading(numbering: none)
#set table(
  stroke: none,
  column-gutter: 1em,
  row-gutter: 0.5em,
  inset: 0pt,
  align: left,
)
#set table.cell(breakable: false)

= Native table sizing probe

The same representative three-column literature-review content is rendered three times. Only the native track strategy changes. Inspect column widths, wrapping, total table height, and whether the long descriptive cells retain usable width.

== Variant A — all intrinsic tracks: `(auto, auto, auto)`

#table(
  columns: (auto, auto, auto),
  table.header(repeat: false, [*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales], [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.], [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Magnaye et al. (2024), Batangas State University], [Studied selected WCOs and a kuhol-shell-derived CuO/CaO catalyst; raw oil was filtered and preheated at 55–60 °C before biodiesel conversion.], [Full publisher PDF inspected; 55–60 °C is a biodiesel-preparation condition, not a burner setpoint.],
  [Pepito et al. (2026), University of Science and Technology of Southern Philippines], [Evaluated ethanol-derived WCO biodiesel in a forced-draft commercial burner against LPG; reported 19.46% fuel-only thermal efficiency.], [Local burner/WBT comparator; fuel is biodiesel, not raw WCO. Blower electricity is excluded from the reported efficiency denominator; no pressurized steam or shaft output was measured.],
  [Namoco et al. (2017), Cagayan de Oro], [Modified a commercial pressurized kerosene stove for restaurant-derived WCO; tested kerosene/WCO blends at a stated 30 psi fuel-tank pressure.], [Direct local WCO-stove precedent; 30 psi is fuel pressure, not boiler pressure; no useful-steam measurement.],
  [Siricharoenpanich et al. (2026)], [Developed and experimentally tested a burner/furnace and 100 L boiler for mushroom-substrate steaming using 100% used vegetable oil and glycerol/oil blends; reported steam-outlet temperature of 112–115 °C.], [Direct used-vegetable-oil boiler/steam-output precedent. No boiler pressure is reported; the stated water-boiling-test mass and steam-flow measurement require qualification.],
)

#pagebreak()

== Variant B — intrinsic first column, fractional descriptions: `(auto, 1fr, 1fr)`

#table(
  columns: (auto, 1fr, 1fr),
  table.header(repeat: false, [*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales], [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.], [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Magnaye et al. (2024), Batangas State University], [Studied selected WCOs and a kuhol-shell-derived CuO/CaO catalyst; raw oil was filtered and preheated at 55–60 °C before biodiesel conversion.], [Full publisher PDF inspected; 55–60 °C is a biodiesel-preparation condition, not a burner setpoint.],
  [Pepito et al. (2026), University of Science and Technology of Southern Philippines], [Evaluated ethanol-derived WCO biodiesel in a forced-draft commercial burner against LPG; reported 19.46% fuel-only thermal efficiency.], [Local burner/WBT comparator; fuel is biodiesel, not raw WCO. Blower electricity is excluded from the reported efficiency denominator; no pressurized steam or shaft output was measured.],
  [Namoco et al. (2017), Cagayan de Oro], [Modified a commercial pressurized kerosene stove for restaurant-derived WCO; tested kerosene/WCO blends at a stated 30 psi fuel-tank pressure.], [Direct local WCO-stove precedent; 30 psi is fuel pressure, not boiler pressure; no useful-steam measurement.],
  [Siricharoenpanich et al. (2026)], [Developed and experimentally tested a burner/furnace and 100 L boiler for mushroom-substrate steaming using 100% used vegetable oil and glycerol/oil blends; reported steam-outlet temperature of 112–115 °C.], [Direct used-vegetable-oil boiler/steam-output precedent. No boiler pressure is reported; the stated water-boiling-test mass and steam-flow measurement require qualification.],
)

#pagebreak()

== Variant C — equal fractional tracks: `(1fr, 1fr, 1fr)`

#table(
  columns: (1fr, 1fr, 1fr),
  table.header(repeat: false, [*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales], [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.], [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Magnaye et al. (2024), Batangas State University], [Studied selected WCOs and a kuhol-shell-derived CuO/CaO catalyst; raw oil was filtered and preheated at 55–60 °C before biodiesel conversion.], [Full publisher PDF inspected; 55–60 °C is a biodiesel-preparation condition, not a burner setpoint.],
  [Pepito et al. (2026), University of Science and Technology of Southern Philippines], [Evaluated ethanol-derived WCO biodiesel in a forced-draft commercial burner against LPG; reported 19.46% fuel-only thermal efficiency.], [Local burner/WBT comparator; fuel is biodiesel, not raw WCO. Blower electricity is excluded from the reported efficiency denominator; no pressurized steam or shaft output was measured.],
  [Namoco et al. (2017), Cagayan de Oro], [Modified a commercial pressurized kerosene stove for restaurant-derived WCO; tested kerosene/WCO blends at a stated 30 psi fuel-tank pressure.], [Direct local WCO-stove precedent; 30 psi is fuel pressure, not boiler pressure; no useful-steam measurement.],
  [Siricharoenpanich et al. (2026)], [Developed and experimentally tested a burner/furnace and 100 L boiler for mushroom-substrate steaming using 100% used vegetable oil and glycerol/oil blends; reported steam-outlet temperature of 112–115 °C.], [Direct used-vegetable-oil boiler/steam-output precedent. No boiler pressure is reported; the stated water-boiling-test mass and steam-flow measurement require qualification.],
)
