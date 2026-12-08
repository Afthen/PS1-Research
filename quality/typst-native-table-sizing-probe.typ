// Diagnostic probe for Typst-native table track sizing.
// Compile with the repository-pinned Typst 0.15.1 toolchain.
// The repeated real manuscript cells isolate track-sizing behavior; this file
// is evidence-only and is not imported by the manuscript or coursework output.
#set page(paper: "a4", margin: 20mm)
#set text(font: "Arial", size: 12pt, lang: "en")
#set par(justify: false, leading: 0.5em, spacing: 0.5em, first-line-indent: 0pt)
#set table(stroke: 0.5pt, inset: 4pt, column-gutter: 0pt, row-gutter: 0pt, align: left)

= Typst-native table sizing probe

Pinned compiler: Typst 0.15.1. All cases use the same representative manuscript content and the same available table width. Visible cell borders expose the resolved tracks. This probe compares native track declarations; it does not modify the production helper.

== Case A — intrinsic first column, flexible remainder

Track declaration: `(auto, 1fr, 1fr)`

#table(
  columns: (auto, 1fr, 1fr),
  width: 100%,
  table.header([*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales],
  [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.],
  [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Magnaye et al. (2023), Batangas State University],
  [Designed a portable aeration-assisted alkali-transesterification reactor with preheating, synthesis, washing, and polishing stages; reported 97.7% biodiesel yield.],
  [Local equipment/process integration; produces biodiesel, not raw-WCO burner fuel.],
  [Pepito et al. (2026), University of Science and Technology of Southern Philippines],
  [Evaluated ethanol-derived WCO biodiesel in a forced-draft commercial burner against LPG; reported 19.46% fuel-only thermal efficiency.],
  [Recent local burner study; biodiesel differs from the single-source raw-WCO feedstock in this proposal.],
)

== Case B — intrinsic middle column, flexible outer columns

Track declaration: `(1fr, auto, 1fr)`

#table(
  columns: (1fr, auto, 1fr),
  width: 100%,
  table.header([*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales],
  [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.],
  [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Magnaye et al. (2023), Batangas State University],
  [Designed a portable aeration-assisted alkali-transesterification reactor with preheating, synthesis, washing, and polishing stages; reported 97.7% biodiesel yield.],
  [Local equipment/process integration; produces biodiesel, not raw-WCO burner fuel.],
  [Pepito et al. (2026), University of Science and Technology of Southern Philippines],
  [Evaluated ethanol-derived WCO biodiesel in a forced-draft commercial burner against LPG; reported 19.46% fuel-only thermal efficiency.],
  [Recent local burner study; biodiesel differs from the single-source raw-WCO feedstock in this proposal.],
)

== Case C — equal flexible tracks

Track declaration: `(1fr, 1fr, 1fr)`

#table(
  columns: (1fr, 1fr, 1fr),
  width: 100%,
  table.header([*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales],
  [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.],
  [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Magnaye et al. (2023), Batangas State University],
  [Designed a portable aeration-assisted alkali-transesterification reactor with preheating, synthesis, washing, and polishing stages; reported 97.7% biodiesel yield.],
  [Local equipment/process integration; produces biodiesel, not raw-WCO burner fuel.],
  [Pepito et al. (2026), University of Science and Technology of Southern Philippines],
  [Evaluated ethanol-derived WCO biodiesel in a forced-draft commercial burner against LPG; reported 19.46% fuel-only thermal efficiency.],
  [Recent local burner study; biodiesel differs from the single-source raw-WCO feedstock in this proposal.],
)

#pagebreak()

== Case D — intrinsic term column with flexible definition

Track declaration: `(auto, 1fr)`

#table(
  columns: (auto, 1fr),
  width: 100%,
  table.header([*Term*], [*Operational definition in this study*]),
  [Auxiliary power input],
  [Measured real electrical power consumed by supporting equipment included within the declared system boundary, such as the preheater, blower, fuel/feedwater pumps, cooling-water pump or condenser fan if used, ignition, and controls.],
  [Brake/shaft power],
  [Mechanical power available at the steam-expander shaft before any electrical generator, calculated from measured torque and rotational speed.],
  [Atomizer-inlet WCO temperature],
  [The bulk temperature of conditioned WCO measured immediately upstream of the atomizer; this is the sole independent variable.],
  [System-input-to-shaft efficiency],
  [The ratio of directly measured brake/shaft power to all steady-state energy-input rates crossing the declared boundary: fuel chemical energy, external auxiliary electrical power, and any external thermal input.],
)

== Case E — all intrinsic tracks

Track declaration: `(auto, auto, auto)`

#table(
  columns: (auto, auto, auto),
  width: 100%,
  table.header([*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales],
  [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.],
  [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Magnaye et al. (2023), Batangas State University],
  [Designed a portable aeration-assisted alkali-transesterification reactor with preheating, synthesis, washing, and polishing stages; reported 97.7% biodiesel yield.],
  [Local equipment/process integration; produces biodiesel, not raw-WCO burner fuel.],
)
