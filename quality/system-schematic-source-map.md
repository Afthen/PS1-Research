# Proposed-system schematic: source and feature traceability

**Authoritative source:** `manuscript/figures/proposed-system-schematic.typ`  
**Rendered output:** Figure 1 in `manuscript/revised_proposal.typ` and the generated Chapter III coursework PDF.  
**Type:** Original editable Typst-native synthesis; all labels, process paths, measurement planes, and equations are authored as Typst content.  
**Status:** Proposed functional arrangement only. It does not establish that equipment is available, selected, fabricated, or approved. Native Typst source, rendered geometry checks, and page-scale visual review are complete for candidate head `c50a706e66113f49c1bdd0f9dfe3df2b30471823` (run #48013172645, artifact #16146836700).

## Native Typst implementation and verification

Figure 1 is authored in `manuscript/figures/proposed-system-schematic.typ` and imported by `manuscript/revised_proposal.typ`. The module uses native Typst boxes, grids, vertical stacks, arrows, labels, and math; no SVG or raster figure is required. The full manuscript invokes the spacious layout, while `scripts/generate-coursework.py` selects the compact layout for the standalone Chapter III extract. Both layouts preserve the same wording and technical content without scaling down the type.

The Figure 1 caption and its two literature citations are unchanged. The diagram retains the declared process sequence, combustion-air/flue-gas and water/steam/shaft paths, atomizer-inlet WCO temperature and mass-flow plane, boiler-outlet and expander-inlet steam measurements, torque/speed measurement, synchronized data record, auxiliary real power, exhaust temperature, and the system-input-to-shaft energy boundary. The energy inputs are WCO chemical-energy rate, auxiliary real electrical power, and optional measured external thermal input; the output is directly measured net shaft power. No equipment rating, setpoint, dimension, or final component selection is implied.

**Rendered verification:** pinned Typst 0.15.1 run [#48011116515](https://github.com/Afthen/PS1-Research/actions/runs/48011116515) passed at exact candidate head `a387786472452f597e97001a481674ff0e0c3cad`; artifact [#16145815754](https://github.com/Afthen/PS1-Research/actions/runs/48011116515/artifacts/16145815754). The manuscript PDF is 55 A4 pages (SHA-256 `526487edf8545045f2663816133da7345646f2cf9575fe4c944fb9d7e71ec3ad`); the generated Chapter III PDF is 32 pages (SHA-256 `f5e0321ee6596745863295b33e9d636b8f85ac6785b8074a84c45723887315b5`). The CI geometry gate verifies the exact four masthead lines, uniform masthead baseline rhythm, non-overlapping wrapped cover-title lines, no text-line collisions on both schematic pages, and caption/footer clearance in Chapter III. Page-scale inspection of the title page, manuscript Figure 1 page 21, generated Chapter III Figure 1 page 6, and an unaffected dense body-text page found no clipping or text collisions.

## Literature figure audit

### Weerasinghe and Hounsham (2017), *Journal of Combustion*, Article 1742138

The article is open access under CC BY 4.0 (publisher notice, p. 1). Figures were inspected directly in the full article.

| Figure | Page | What it shows | Relevance to this proposal | Limitations / non-transferable details |
|---|---:|---|---|---|
| Fig. 2 | 3 | Ideal Rankine-cycle schematic with pump, steam accumulator, expander, and condenser, alongside T–s and P–v diagrams. | Establishes a conventional water/steam loop and the relationship of feedwater, steam expansion, and heat rejection. | It is an idealized closed Rankine cycle, not the proposed WCO-fired experimental system. Do not infer a condenser/closed-loop installation or adopt its state layout as final. |
| Fig. 3 | 3 | Experimental setup block diagram: steam/air supply, engine, dynamometer/drive train, inline torque transducer, optical encoder, pressure/temperature sensors, DAQ card, control software, reheater, condenser, and collection scale. | Supports the functional separation of process equipment, shaft measurement, sensor signals, synchronized acquisition, and condensate collection. | The steam/air supply is a laboratory facility; it does not show a WCO storage/preheater/burner/boiler train or complete auxiliary-energy metering. The 400 W motor and their drive arrangement are not adopted as design specifications. |
| Fig. 4 | 4 | Steam-generation supply, upstream quality measurement, inlet valve/control, cylinder, pressure transducer, exhaust valve/control, temperature sensor, and downstream quality measurement. | Supports explicit steam measurement locations and the distinction between inlet and exhaust state measurement. | The valve arrangement and quality-analyzer configuration are specific to their modified engine. They are not assumed for this project. |
| Fig. 5 | 4 | Photograph of a reciprocating expander on a dynamometer, with inline torque meter, main shaft, steam inlet, pressure sensor, and thermocouple. | Supports direct shaft torque measurement and recording steam pressure/temperature near the expander. | A photographic laboratory arrangement, not a design drawing. No dimensions, sensor models, or mechanical layout are copied. |

Source: Weerasinghe, R., & Hounsham, S. (2017). *Small engines as bottoming cycle steam expanders for internal combustion engines*. *Journal of Combustion*, 2017, Article 1742138. https://doi.org/10.1155/2017/1742138. The article's CC BY 4.0 licence would permit reuse with attribution, but the project uses its findings as method precedent and creates an original schematic instead.

### Louis (2017), *Performance of Micro Steam Engine*, Universiti Sains Malaysia project report

The repository record identifies this as a submitted Bachelor of Engineering project report, not a peer-reviewed journal article. The full PDF was inspected.

| Figure | Report page | What it shows | Relevance to this proposal | Limitations / non-transferable details |
|---|---:|---|---|---|
| Fig. 2 | 4 | Overall LPG-fired boiler, pressure-regulating valve, micro Wobbler steam engine, and rope-brake dynamometer arrangement. | Shows a small-scale boiler–pressure-control–expander–brake system chain. | LPG-fired, specific micro-engine and boiler arrangement; no WCO conditioning/atomization or temperature-response test. No numerical component rating or pressure is adopted. |
| Fig. 5 | 7 | Micro steam engine and rope-brake dynamometer, labelled with adjustment knob, two weight scales, leather rope, and engine. | Supports rope-brake force-difference/effective-radius torque measurement as one possible method precedent. | The report discusses friction losses and limitations of rope/flywheel contact. It is not evidence that a rope brake is the selected or preferred apparatus here. No explicit reuse licence was found; the figure is not reproduced. |

Source: Louis, M. S. A. R. (2017). *Performance of Micro Steam Engine* [Bachelor of Engineering project report, Universiti Sains Malaysia]. https://eprints.usm.my/53848/

## Source-to-feature traceability

| Schematic feature | Evidence class | Basis and boundary |
|---|---|---|
| WCO storage, settling, filtration, dehydration | Research-contract requirement | One traceable, characterized WCO batch and standardized preparation. No cited steam-expander figure supplies this subsystem. |
| WCO preheater and controlled fuel delivery | Research-contract requirement + WCO conditioning literature | Sole independent variable is measured bulk WCO temperature immediately upstream of the atomizer. Actual heater, pump, filter, flow control, and pipe layout remain unresolved. |
| Burner, atomizer, combustion-air supply | Research-contract requirement + WCO burner/atomization literature | Shows the required functional interface only. No burner model, atomizer geometry, spray pattern, air pressure, or setpoint is inferred. |
| Boiler/steam generator and flue-gas path | Research-contract requirement; partial method precedent in Louis Fig. 2 | Boiler must supply the selected expander's verified steam demand. Boiler construction, fuel/air train, flue route, and ratings remain subject to facility, supplier, PME, and regulatory review. |
| Feedwater and steam path | Weerasinghe & Hounsham Figs. 2–4; research-contract measurement requirements | Steam supply and measurement planes are literature-supported. A closed-loop condenser/return is not assumed; the drawing labels exhaust/condensate handling as conditional. |
| Steam expander | Weerasinghe & Hounsham Figs. 3–5; Louis Figs. 2 and 5 | Both sources provide small reciprocating-expander method precedents. Reciprocating engine is a leading candidate, not a selected unit; turbine remains conditional. |
| Brake/dynamometer and shaft measurement | Weerasinghe & Hounsham Figs. 3 and 5; Louis Fig. 5 | Inline torque transducer/encoder and rope-brake force measurements are documented alternatives. Final torque sensor, brake geometry, and load range are unresolved. |
| Atomizer-inlet temperature and WCO mass-flow measurement | Research-contract requirement | Measurement plane is immediately upstream of the atomizer. This exact point is not supplied by the steam-expander references. |
| Boiler-outlet and expander-inlet steam state/flow | Weerasinghe & Hounsham Figs. 4–5; research-contract requirement | Measure each plane separately if they differ. Steam quality is measured only where needed and by a validated method. |
| Shaft torque, rotational speed, brake power | Weerasinghe & Hounsham Figs. 3 and 5; Louis Fig. 5 | Direct mechanical measurement is supported by both sources. The study's primary output remains shaft power, not steam enthalpy or generator output. |
| Auxiliary real-power metering and complete energy boundary | Research-contract requirement | The declared input boundary includes WCO chemical-energy rate, auxiliary real electrical power, and any optional measured external thermal input crossing the boundary; directly measured net shaft power is the output. Literature diagrams do not establish that this project has metered every auxiliary. |
| Exhaust-gas temperature and flue-gas outlet | Research-contract measurement requirement and safety boundary | A supporting process/safety measurement, not an emissions-compliance or pollutant-reduction claim. |
| DAQ and synchronized measurement record | Weerasinghe & Hounsham Fig. 3; research-contract requirement | Their DAQ architecture is method precedent. The proposed channels and common time base are determined by this experiment. |

## Unresolved design choices deliberately left open

- Actual facility and equipment inventory.
- Boiler type, design pressure/temperature, capacity, and applicable code/permit classification.
- Burner and atomizer type; pressure/flow control; combustion-air and draft arrangement.
- Fuel pump, filters, piping geometry, preheater, and material compatibility.
- Reciprocating expander versus turbine; final model and operating map.
- Inline torque transducer, reaction arm, or rope brake; calibration and mounting.
- Steam measurement devices, quality-measurement method, and whether the boiler outlet and expander inlet are the same plane.
- Condenser, condensate recovery, and feedwater return versus approved safe exhaust/discharge.
- Auxiliary loads and power-meter placement.
- Whether any external thermal input crosses the boundary.

No numerical setpoints, dimensions, component models, performance values, or final equipment selections are represented in the Typst figure. The drawing is labelled as proposed, not to scale, and subject to verification and qualified review.
