// Revised working manuscript for Project Study 1.
// Source hierarchy: original Draft 0 paper; locked research direction and revision
// instructions from the project discussion; Draft 0 audit; existing revised manuscript
// used only as a cross-check. Pending researcher decisions are explicitly marked.

#set page(
  paper: "a4",
  margin: 20mm,
  numbering: "1",
  header: context align(right)[#text(size: 8pt, fill: luma(100))[PROJECT STUDY 1 | REVISED PROPOSAL]],
  footer: context align(center)[#text(size: 9pt)[#counter(page).display("1")]],
)
#set text(font: "Libertinus Serif", size: 11pt, lang: "en", spacing: 200%, top-edge: "ascender", bottom-edge: "descender")
#set par(justify: true, leading: 0em, spacing: 0.65em, first-line-indent: 1.15em)
#set heading(numbering: none)
#set table(
  stroke: 0.5pt + luma(175),
  inset: 5pt,
  align: left,
)
#set list(marker: "–", indent: 1.2em, body-indent: 0.45em)
#set enum(numbering: "1.")

#align(center)[
  #v(18mm)
  #text(size: 12pt, weight: "bold")[REPUBLIC OF THE PHILIPPINES] \
  #text(size: 12pt, weight: "bold")[EULOGIO “AMANG” RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY] \
  #text(size: 10pt)[Nagtahan, Sampaloc, Manila 1008] \
  #text(size: 11pt, weight: "bold")[COLLEGE OF ENGINEERING]
  #v(25mm)
  #text(size: 18pt, weight: "bold", hyphenate: false)[
    DESIGN, FABRICATION, AND EXPERIMENTAL EVALUATION OF AN INTEGRATED WASTE COOKING OIL COMBUSTION–STEAM GENERATION SYSTEM: EFFECT OF FUEL PREHEATING TEMPERATURE
  ]
  #v(12mm)
  #text(size: 12pt)[A Project Study 1 Proposal]
  #text(size: 11pt)[In Partial Fulfillment of the Requirements for the Course Project Study 1]
  #v(16mm)
  #text(size: 11pt, weight: "bold")[Submitted to:]
  #text(size: 11pt)[Engr. Mark Nino Javier]
  #v(8mm)
  #text(size: 11pt, weight: "bold")[Submitted by:]
  #text(size: 11pt)[Barotilla, Mark Neil C.]
  #text(size: 11pt)[Dangka, Iman E.]
  #text(size: 11pt)[Enriquez, Ernest Jan]
  #text(size: 11pt)[Malgapo, Mark Justin]
  #v(16mm)
  #text(size: 11pt)[December 2, 2026]
]
#pagebreak()

#align(center)[#text(size: 14pt, weight: "bold")[ACKNOWLEDGMENT]]
#v(8pt)
The researchers gratefully acknowledge the guidance of their project adviser and the support of the College of Engineering faculty and staff throughout the preparation of this proposal. The researchers also thank their families for their encouragement and the prospective partner establishment and laboratory personnel whose cooperation will be important to the eventual conduct of the study. Any individual or organization that provides material, technical, or laboratory assistance will be properly acknowledged in the final manuscript.
#pagebreak()

#outline(title: [TABLE OF CONTENTS], depth: 3, indent: 1em)
#pagebreak()

#align(center)[#heading(level: 1, numbering: none)[CHAPTER I: THE PROBLEM AND ITS BACKGROUND]]

== Introduction

Waste cooking oil (WCO) is a residual liquid produced when edible oils are used repeatedly in household and commercial food preparation. Once discarded, it becomes a waste-management concern; when collected and managed appropriately, however, it may also serve as a secondary liquid fuel. Its use as a direct-combustion fuel is not automatic. Repeated heating, exposure to food residues, oxidation, water contamination, and storage conditions can change its physical and chemical properties. Of particular importance to a liquid-fuel burner are viscosity, density, moisture, suspended solids, heating value, and flash point. These properties influence pumping, metering, atomization, ignition, combustion stability, and safe operation.

The engineering problem is therefore not simply whether WCO can burn. It is how a variable waste-derived liquid fuel can be conditioned and delivered to a combustion system in a controlled manner so that the released heat can be transferred to water and converted into useful steam. The system considered in this study consists of a fuel-conditioning stage, a fuel-delivery and atomization stage, a controlled combustion chamber, and a heat-transfer and steam-generation stage. Steam is the final useful output of the proposed system. The study does not include a steam turbine, engine, or mechanical-power-generation stage.

Fuel preheating is one potential means of managing WCO viscosity. Increasing the temperature of many vegetable-oil-based fuels reduces viscosity and can improve their flow and spray formation. However, preheating is not a universal solution and does not guarantee complete combustion or stable operation. The appropriate temperature depends on the selected feedstock, its measured viscosity-temperature relationship, the fuel-delivery equipment, atomizer design, air supply, and safety limits. Preheating can also change fuel mass delivery if the metering system is not controlled, because a fixed volumetric setting does not necessarily produce a fixed mass flow when temperature-dependent density and flow behaviour are present.

Previous investigations establish that preheating and atomization affect the behaviour of waste-derived oils in combustion devices. Pugazhvadivu and Jeyachandran (2005), for example, studied preheated waste frying oil in a diesel engine; their tested inlet temperatures were specific to that engine and feedstock and should not be transferred directly to the present burner. Ho et al. (2024) investigated air-assisted atomization of WCO and reported an improvement in atomization percentage when a heating funnel was used. Other studies have examined waste-oil stoves, porous-media burners, industrial burners, and steam-assisted atomization. These studies support the engineering relevance of fuel conditioning and burner operation, but they do not make the operating temperature for the proposed integrated system self-evident.

This study will therefore design, fabricate, and experimentally evaluate an integrated small-scale WCO combustion–steam generation system using one traceable commercial source of WCO. The sole independent variable will be the WCO temperature measured immediately upstream of the burner atomizer. Three feasible temperature levels will be selected only after the chosen oil has been characterized and preliminary operating tests have established a safe and practical range. Fuel mass-flow rate, combustion-air supply, feedwater inlet condition, burner configuration, boiler operating condition, and measurement duration will be controlled as consistently as the apparatus allows.

The primary performance outcomes will be steam-generation rate and overall system energy efficiency. Fuel consumption rate, specific fuel consumption, objective indicators of combustion stability, and exhaust-gas temperature will be treated as supporting outcomes. The study will account for external auxiliary electricity used by the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition system, controls, and other equipment included within the declared system boundary. Steam mass will be measured directly or through a validated condensate-collection method, and steam condition will be verified before selecting the enthalpy value used in the energy balance.

The expected contribution is a controlled experimental dataset showing how selected burner-inlet preheating temperatures affect the operation and useful steam output of the particular integrated system using the characterized WCO feedstock. The findings will apply to the tested feedstock and apparatus. They will not, by themselves, demonstrate that all types of WCO can be used successfully, that emissions have been reduced, or that the system is suitable for industrial or community deployment.

== Theoretical Framework

The study is founded on fluid mechanics, liquid-fuel atomization, combustion stoichiometry, and the First Law of Thermodynamics. These principles describe the mechanisms by which fuel temperature may influence fuel delivery and spray formation, how fuel and air react, and how the released chemical energy is transferred to water to produce steam (Çengel et al., 2019; Lefebvre & McDonell, 2017; Turns, 2012; White, 2016).

=== Temperature-Dependent Viscosity and Fuel Delivery

Dynamic viscosity ($mu$) describes a fluid’s resistance to shear, while kinematic viscosity ($nu$) is the ratio of dynamic viscosity to density:

#align(center)[$nu = mu / rho$]

where $rho$ is the fluid density. For many liquid vegetable-oil fuels, viscosity decreases as temperature rises over the operating range. This trend is relevant because the pressure drop and flow rate through a fuel line depend on viscosity and geometry.

For steady, fully developed, laminar flow of a Newtonian fluid through a straight circular tube, the Hagen–Poiseuille relationship is:

#align(center)[$Q = (pi D^4 Delta P) / (128 mu L)$]

where $Q$ is volumetric flow rate, $D$ is tube inside diameter, $Delta P$ is pressure drop, $mu$ is dynamic viscosity, and $L$ is tube length. The relationship demonstrates that, for the stated idealized conditions, flow is inversely proportional to viscosity. It is not a complete model of a real burner system: fittings, bends, filters, pumps, non-isothermal sections, entrance effects, and the atomizer can make the flow more complex. It will therefore be used as a qualitative design relationship rather than as a substitute for experimental mass-flow measurement.

=== Atomization and Spray Formation

Atomization is the breakup of a continuous liquid stream into droplets. Smaller droplets generally provide greater surface area per unit fuel mass and can improve evaporation and mixing with combustion air. Atomization depends on liquid properties, including density, viscosity, and surface tension, as well as nozzle geometry and the relative motion of the liquid and assisting gas. Dimensionless parameters commonly used to describe these effects include the Reynolds number ($upright("Re")$), Weber number ($upright("We")$), and Ohnesorge number ($upright("Oh")$):

#align(center,)[
  $upright("Re") = (rho u D) / mu$
  $upright("We") = (rho u^2 D) / sigma$
  $upright("Oh") = mu / sqrt(rho sigma D)$
]

where $u$ is a characteristic velocity, $D$ is a characteristic length, and $sigma$ is surface tension. In general, viscosity resists deformation and breakup, while inertial forces and gas–liquid interaction can promote it. Preheating may reduce $mu$ and therefore change spray formation. The magnitude and direction of the practical effect must be measured for the selected fuel and atomizer; the study will not infer droplet size or atomization efficiency solely from fuel temperature.

=== Combustion and Air–Fuel Requirement

The chemical energy stored in WCO is released through oxidation during combustion. For an idealized fuel represented by $C_x H_y O_z$, complete oxidation can be written as:

#align(center)[$C_x H_y O_z + (x + y/4 - z/2) O_2 -> x C O_2 + (y/2) H_2 O$]

Actual WCO is a mixture of compounds rather than a single pure substance. A theoretical air requirement can be estimated only when a suitable elemental or empirical fuel composition is available. The actual air supplied relative to theoretical air is often expressed by the excess-air ratio, $lambda$. In this experiment, the combustion-air setting will be held constant across temperature treatments. No claim of complete combustion, reduced toxic emissions, or regulatory emissions compliance will be made unless appropriate gas-analysis measurements are performed.

=== First Law of Thermodynamics and Steam Generation

The useful thermal energy transferred to the feedwater is represented by the increase in specific enthalpy between the feedwater state and the generated-steam state. For a steady measurement interval, the useful steam energy rate is:

#align(center)[$dot(Q)_s = dot(m)_s (h_s - h_("fw"))$]

where $dot(m)_s$ is the steam mass-flow rate, $h_s$ is the specific enthalpy of steam at its measured thermodynamic state, and $h_("fw")$ is the specific enthalpy of feedwater at its measured inlet state. The value of $h_s$ depends on pressure, temperature, and, where the steam is wet, quality. Pressure alone does not prove that the steam is dry saturated. Steam condition must therefore be checked using suitable temperature and pressure measurements and, where needed, a suitable calorimetric method. Water and steam properties will be obtained from an accepted steam-property formulation or table, such as the IAPWS industrial formulation (International Association for the Properties of Water and Steam [IAPWS], 2007).

The overall system efficiency accounts for the useful energy transferred to steam relative to both the WCO chemical-energy input and external auxiliary energy input:

#align(center)[$eta_("system") = (dot(m)_s (h_s - h_("fw"))) / (dot(m)_f upright("LHV")_("WCO") + dot(E)_("aux")) times 100%$]

where $dot(m)_f$ is WCO mass-consumption rate, $upright("LHV")_("WCO")$ is the measured lower heating value of the selected WCO, and $dot(E)_("aux")$ is the external electrical power supplied to the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition system, controls, and other included auxiliaries. All terms must be expressed in consistent energy-rate units. If recovered heat rather than external electricity is used for preheating, the system boundary must be defined so that the same energy is not counted twice.

== Conceptual Framework

The conceptual framework treats fuel preheating temperature at the burner inlet as the independent variable and the system’s measured thermal and operational responses as dependent variables. The feedstock source and preparation, burner and atomizer configuration, fuel mass-flow rate, combustion-air setting, feedwater inlet condition, boiler operating pressure, and measurement interval are controlled conditions. The framework represents the causal sequence to be tested, not a claim that the apparatus has already been fabricated or that results have already been obtained.

#table(
  columns: (1.15fr, 1fr, 1.25fr),
  [*Controlled feedstock and operating conditions*],
  [*Independent variable*],
  [*System response / dependent variables*],
  [One traceable WCO source; standardized settling, filtration, and dehydration; fixed burner and atomizer; controlled fuel mass flow and combustion-air setting; fixed feedwater inlet condition and boiler operating condition.],
  [WCO temperature measured immediately upstream of the burner atomizer at three empirically selected levels: $T_1$, $T_2$, and $T_3$.],
  [*Primary:* steam-generation rate and overall system energy efficiency. *Supporting:* WCO consumption rate, specific fuel consumption, uninterrupted operating duration, flameout count, fuel-feed interruptions, nozzle-clogging events, and exhaust-gas temperature.],
)
#align(center)[#text(size: 9pt, style: "italic")[Table 1. Relationship among controlled conditions, the independent variable, and measured responses.]]

The expected mechanism is that changing the burner-inlet fuel temperature changes WCO viscosity and may alter fuel delivery and atomization. These changes can influence combustion stability and the rate at which heat is transferred to feedwater. The direction and magnitude of the net effect on steam production and overall efficiency remain empirical questions.

== Statement of the Problem

Waste cooking oil has been investigated as a liquid fuel in engines, stoves, and burner systems. These applications show that direct use depends on fuel conditioning, atomization, combustion-air supply, and equipment configuration. However, the effect of preheating temperature is specific to the fuel and system being tested. For an integrated small-scale system intended to convert one characterized WCO feedstock into useful steam, the relationship between the temperature of the oil immediately before the burner and the system’s steam-generation performance and operational stability must be evaluated under controlled conditions.

Prior research has already examined several parts of this problem. Irawan et al. (2025) and Chamidy et al. (2025) both used generated steam to assist waste-oil/WCO combustion rather than treating steam as the final useful product. Namoco et al. (2017) modified a pressurized kerosene stove for restaurant-derived WCO, while the Iloilo Science and Technology University library catalogue records a 2024 BSME thesis titled *Pressurized Used Cooking Oil Stove* (Gaitan et al., 2024). The latter's full text is not yet available for comparison. Hernady et al. (2019) designed a WCO/waste-oil burner with direct and fuel-preheating modes. Pratama et al. (2025) varied burner air-hole geometry in a WCO/waste-oil stove. Wibowo (2025) and Marwanto (2025) describe a recent UNTAG Cirebon WCO-stove/preheater project cluster; the abstracts report preheating and water-boiling performance but do not establish controlled burner-inlet-temperature effects or useful steam output. Yulianto (2022) and the apparently related Wibowo et al. (2023) project integrated water-steam generation into a waste-lubricating-oil incinerator and used steam to intensify the flame. Nur Ichsan (2023) tested WCO and used lubricating oil in a jet stove with added water vapor, also using steam as a combustion aid. Wirawan et al. (2017) varied preheating temperature and atomizing-air pressure for WCO and measured spray-droplet size. Sudarno et al. (2025) evaluated a preheated WCO stove and measured steam production and thermal efficiency using a water-boiling test. Asmoro et al. (2025) measured WCO-stove thermal efficiency and electrical consumption, although the electrical input was reported separately rather than included in the efficiency denominator. Simpao et al. (2026) evaluated WCO and blended waste oils in a Philippine stove study. Irawan et al. (2026) used WCO in a steam-pressurized burner for incineration, while Fernanda et al. (2026) integrated a steam boiler with a waste-oil stove to generate combustion airflow. These studies show that WCO preheating, WCO burner construction, pressurized WCO stoves, WCO-stove steam production, WCO-stove electrical consumption, steam-assisted WCO combustion, and waste-oil boiler integration are not new in isolation. However, the studies reviewed to date do not establish the effect of burner-inlet WCO preheating temperature, as the sole controlled factor, on pressurized steam generation when generated steam is the final useful output, fuel mass-flow rate is controlled, and external auxiliary electrical input is included in the overall system energy balance. This is a provisional, configuration-specific gap rather than a claim of first-ever WCO steam generation; it must be reassessed after the full ISAT U thesis and the potentially overlapping USM thesis lead are checked.

== Research Questions

Specifically, the study will seek to answer the following questions:

1. What are the measured physical and thermal properties of the selected single-source WCO after the standardized preparation procedure, particularly its density, kinematic viscosity at selected temperatures, moisture content, insoluble-solids content, acid value, gross heating value (HHV), lower heating value (LHV), and flash point?
2. How do the three empirically selected WCO burner-inlet preheating temperatures affect the steam-generation rate of the integrated system?
3. How do the three burner-inlet preheating temperatures affect the overall system energy efficiency when WCO chemical-energy input and external auxiliary electrical power are both accounted for?
4. How do the tested temperatures affect supporting performance indicators, including WCO mass-consumption rate, specific fuel consumption, uninterrupted operating duration, flameout frequency, fuel-feed interruptions, nozzle-clogging events, and exhaust-gas temperature?
5. Which of the tested burner-inlet temperatures provides the most favorable measured combination of steam-generation rate, overall system efficiency, fuel consumption, and operational stability under the defined test conditions?

== Research Hypotheses

The hypotheses will be tested separately for the two primary response variables at a significance level of 0.05, subject to the suitability of the data and statistical assumptions.

*Null hypothesis for steam-generation rate ($H_(01)$):* There is no statistically significant difference in the mean steam-generation rate among the three tested WCO burner-inlet preheating-temperature levels.

*Alternative hypothesis for steam-generation rate ($H_(11)$):* At least one tested preheating-temperature level has a mean steam-generation rate that differs significantly from the others.

*Null hypothesis for overall system efficiency ($H_(02)$):* There is no statistically significant difference in the mean overall system energy efficiency among the three tested WCO burner-inlet preheating-temperature levels.

*Alternative hypothesis for overall system efficiency ($H_(12)$):* At least one tested preheating-temperature level has a mean overall system energy efficiency that differs significantly from the others.

== Objectives of the Study

The general objective of this study is to design, fabricate, and experimentally evaluate an integrated small-scale waste cooking oil combustion–steam generation system by determining the effects of WCO preheating temperature at the burner inlet on operational stability and thermal performance.

Specifically, the study aims to:

1. Characterize the relevant physical and thermal properties of one traceable commercial WCO feedstock after standardized settling, filtration, and dehydration.
2. Design and fabricate an integrated system incorporating WCO conditioning, controlled fuel delivery and atomization, combustion, heat transfer, and steam generation.
3. Test the system at three feasible burner-inlet WCO temperatures selected from the measured viscosity-temperature behaviour and preliminary operating tests.
4. Determine the effects of the selected temperatures on steam-generation rate, WCO mass-consumption rate, specific fuel consumption, and objective combustion-stability indicators.
5. Evaluate overall system energy efficiency while accounting for the measured WCO lower heating value and external auxiliary electrical power.
6. Identify the most favorable preheating-temperature level among those tested based on the measured performance indicators and the defined operating limits.

== Scope and Delimitations

The study will focus on the design, fabrication, and experimental evaluation of one integrated small-scale WCO combustion–steam generation system. The experimental fuel will be waste cooking oil obtained from one selected commercial food establishment. The source, collection date, and preparation history will be documented. Household oil and oil from unrelated establishments will not be mixed into the test feedstock. Repeated collections from the same establishment may be combined only under a documented procedure and after the resulting feedstock has been homogenized and characterized.

The sole independent variable will be the WCO temperature measured immediately upstream of the burner atomizer. Three temperature levels, $T_1$, $T_2$, and $T_3$, will be selected after characterization and preliminary tests; fixed numerical values are intentionally not assigned in this proposal. The upper level will be limited by the measured fuel properties and by the safe operating envelope established for the fuel system and equipment. Fuel mass-flow rate, combustion-air setting, burner and atomizer configuration, feedwater inlet temperature, boiler operating condition, water level, and measurement interval will be controlled or monitored as specified in Chapter III.

The primary outcomes are steam-generation rate and overall system energy efficiency. Supporting outcomes are WCO mass-consumption rate, specific fuel consumption, objective combustion-stability indicators, and exhaust-gas temperature. WCO density, viscosity, moisture, insoluble solids, acid value, HHV/LHV, and flash point will be characterized to describe the selected fuel and support interpretation of the results.

The study will not compare different types of WCO, optimize fuel-air ratio, investigate additives or emulsions, or establish performance for all possible WCO feedstocks. It will not assess commercial-boiler superiority, community-scale deployment, long-term industrial durability, or steam-driven mechanical power generation. It will not claim reductions in toxic emissions or compliance with emissions regulations unless a suitable gas analyzer and a separate measurement protocol are included. The machine may incorporate adjustable preheating, replaceable filtration, controllable fuel delivery, and adjustable air supply as design features, but adaptability to other WCO types will not be claimed as experimentally demonstrated unless those fuels are separately tested.

== Significance of the Study

*Mechanical engineering students and researchers.* The study will provide a documented design-and-test approach for a small-scale integrated liquid-fuel combustion and steam-generation system. It will also demonstrate how fuel conditioning, fluid delivery, atomization, combustion, heat transfer, instrumentation, and energy accounting must be considered as one engineering chain.

*Faculty and the College of Engineering.* The proposed work may provide a basis for instruction and further laboratory research in thermodynamics, fluid mechanics, combustion, heat transfer, instrumentation, and experimental methods. Its value will depend on the quality of the final design review, safety approval, and measured results.

*Prospective WCO source establishment.* The study may provide technical information about the properties and potential direct-combustion use of the particular WCO stream supplied for the experiment. It will not presume that the establishment should change its existing waste-oil collection or disposal arrangements.

*Future researchers.* The documented operating conditions, characterization data, and experimental limitations may support later studies on other WCO sources, burner configurations, atomization methods, or fuel-conditioning strategies.

*The wider community.* The work may contribute to discussion of responsible WCO management and secondary energy use. Direct community benefits, environmental improvements, or economic advantages will not be claimed from a laboratory-scale performance test alone.

== Definition of Terms

#table(
  columns: (1.1fr, 2.7fr),
  [*Term*], [*Operational definition in this study*],
  [Auxiliary power input], [Electrical power consumed by supporting equipment included within the defined system boundary, such as the preheater, blower, and fuel pump.],
  [Burner-inlet preheating temperature], [The temperature of the conditioned WCO measured immediately upstream of the burner atomizer; this is the independent variable.],
  [Combustion stability], [Operational continuity assessed using recorded uninterrupted run duration, flameout events, fuel-feed interruptions, and nozzle-clogging events.],
  [Lower heating value (LHV)], [The heat released by complete combustion of a unit mass of fuel when the product water remains in the vapor state, as determined by an appropriate measurement or calculation method.],
  [Overall system energy efficiency], [The ratio of useful energy transferred to generated steam to the sum of WCO chemical-energy input and included external auxiliary power input.],
  [Specific fuel consumption (SFC)], [The mass of WCO consumed per unit mass of steam generated, expressed as kg WCO/kg steam.],
  [Steam-generation rate], [The mass of steam generated per unit time, expressed in kg/h or another clearly stated mass-flow unit.],
  [Waste cooking oil (WCO)], [Used edible vegetable oil collected after food preparation and selected as the experimental fuel; it excludes engine oil, mineral oil, and unrelated industrial waste oils.],
)

#pagebreak()
#align(center)[#heading(level: 1, numbering: none)[CHAPTER II: REVIEW OF RELATED LITERATURE AND STUDIES]]

This chapter reviews literature relevant to the selected fuel, its conditioning and temperature-dependent flow behaviour, atomization and combustion, waste-oil burner configurations, and the conversion of combustion heat into useful steam. The review is limited to work that informs the proposed engineering experiment. General descriptions of WCO recycling routes that do not support fuel conditioning, burner operation, steam generation, or the local context have been excluded from the core discussion.

== Waste Cooking Oil as a Variable Liquid Fuel

Waste cooking oil is not a single, uniform fuel. Its composition and physical properties depend on the original edible oil, food products cooked in it, frying temperature and duration, number of reuse cycles, exposure to air and water, storage conditions, and contamination by food particles. Repeated heating may cause oxidation, hydrolysis, and polymerization reactions that alter acidity, viscosity, and other fuel properties. As a result, one WCO sample may not behave identically to another sample, even when both are described as used cooking oil.

For a liquid-fuel burner, the most directly relevant properties are density, viscosity as a function of temperature, moisture content, insoluble solids, acid value, heating value, and flash point. Density is required when converting between volumetric and mass quantities. Viscosity influences pumping, pressure losses, and liquid-sheet or jet breakup. Moisture may interfere with stable fuel delivery and combustion. Insoluble solids can accumulate in filters and narrow passages. Heating value establishes the chemical energy input, while flash point is an important fuel-handling and preheating safety property. These characteristics must be measured for the actual feedstock rather than assigned from a literature value for a different oil.

Pugazhvadivu and Jeyachandran (2005) characterized restaurant-derived waste frying oil and measured properties including viscosity at several temperatures, density, flash point, and calorific value. Their work illustrates the value of characterizing the actual oil used in an experiment. It also illustrates why a preheating condition from another application cannot simply be copied: their objective was to prepare waste frying oil for a diesel engine, not to operate the burner and steam-generation system proposed here.

Wirawan et al. (2017) directly investigated preheating and pressure effects on hotel- and restaurant-derived WCO before a simple nozzle. They varied preheater setpoints from 350 to 390 °C and air pressure from 3 to 5 bar, then measured spray-droplet sizes. Their reported droplet sizes fluctuated across temperature levels at 3 and 4 bar, while the 5-bar condition generally produced smaller droplets; the results do not establish a simple monotonic temperature effect. The paper cites a 309 °C flash-point value while testing preheater setpoints above that value. Those temperatures are not adopted in the present study and must not be treated as safe operating guidance; the actual WCO batch and complete fuel-delivery system require their own characterization and professional safety review.

Hernady et al. (2019) designed and tested a dual-mode burner that used either waste lubricating oil or WCO directly, or preheated the fuel using heat from the burner to reduce viscosity before it entered the fuel line. The study therefore confirms that preheating WCO in a burner assembly has been explored. However, it did not measure or control burner-inlet temperature as an experimental factor. Its reported 'calorific value' is expressed in J/s, a power unit rather than a mass-specific heating-value unit, and its emissions test focused on SO₂ with only two absorbance readings per fuel. The paper's conclusion that the burner was safe cannot be generalized to overall emissions or the proposed boiler system.

Pratama et al. (2025) compared WCO and used lubricating oil in a stove with different burner air-hole configurations. The study used a thermogun to measure surface temperatures and reported a maximum WCO temperature of 531.62 °C. However, its abstract and results table disagree about which burner-hole configuration produced that value, and the instrument measured surface temperature rather than flame-gas temperature. The independent factor was burner geometry, not burner-inlet fuel temperature; the study did not establish fuel mass flow, steam production, or overall system efficiency. Its temperature figure is therefore not adopted as a design target.

Two 2025 theses from Universitas 17 Agustus 1945 Cirebon also address WCO stoves with preheating. Wibowo (2025) designed a WCO-fired stove with a preheating system; the repository abstract describes reaching a stated WCO flash-point range of 315–330 °C after approximately six minutes and a stable flame near 450 °C. That abstract-level statement does not establish a validated fuel-inlet temperature measurement or a safe operating setpoint, and the cited flash-point range must not be adopted as a target. Marwanto (2025) evaluated a preheated WCO stove, reporting a combustion-chamber temperature near 450 °C after about nine minutes and a 21-minute time to boil 2 L of water. Its abstract does not report burner-inlet WCO temperature, controlled temperature levels, fuel mass flow, steam quality, or pressurized useful-steam output. The UNTAG Cirebon 2025 repository index also lists a related material-selection/fabrication thesis by Purnomo; the full record was not available for technical review. These titles may represent related components of one stove-development project, not independent replications.

The present study will use one traceable WCO source from a selected commercial food establishment. This choice limits feedstock variability within the experiment and makes the temperature treatments more comparable. The original oil type or supplier will be recorded where the establishment can provide it. Samples will be kept separate from household oils, mineral oils, and other waste streams. The objective is not to prove that the chosen feedstock represents all restaurant WCO; it is to establish a reliable experimental basis for testing the selected integrated system.

== Fuel Conditioning and Preheating

Fuel conditioning is necessary to reduce avoidable variation and protect fuel-delivery components. A standardized preparation sequence may include settling, preliminary separation, filtration, and dehydration. Settling allows dense food particles and other heavy material to separate. Filtration removes suspended solids within the capability of the selected filter. Filtration does not necessarily remove dissolved contaminants or water. Dehydration must therefore be treated as a separate step, with moisture measured before and after treatment where the available laboratory method permits.

The selected preparation procedure must be applied consistently to the full experimental feedstock. Filter rating, filtration arrangement, dehydration conditions, storage vessel, and handling procedure will be recorded. The manuscript will not state an arbitrary micron rating or claim that filtration alone produces clean, dry fuel. The final procedure and equipment will be specified after the laboratory and fuel-handling facilities are identified.

Preheating is used to change fuel properties before the oil enters the burner. In many vegetable oils, increasing temperature reduces viscosity, improving pumping and potentially improving atomization. Pugazhvadivu and Jeyachandran (2005) examined waste frying oil at 75 °C and 135 °C in a diesel-engine application and reported that preheating reduced viscosity and affected engine performance and exhaust emissions. These values belong to that fuel-engine arrangement and are not suitable default settings for the present apparatus. The safe and useful range for the current study must be determined from the selected WCO’s measured viscosity-temperature curve, fuel-delivery capability, atomizer requirements, measured flash point, and an equipment-specific safety review.

Sudarno et al. (2024) compared conventional and two preheating configurations in a used-motor-oil stove using a water-boiling test. The spiral-and-ring configuration produced a reported steam-generation rate of 1.921 g/s and thermal efficiency of 55.52%, compared with 1.801 g/s and 45.76% for the conventional stove. This supports the proposition that preheater arrangement can affect fuel use, steam production, and thermal performance. However, the tested fuel was used motor oil rather than WCO, and the independent comparison was preheater configuration rather than burner-inlet fuel temperature. The steam was measured in a water-boiling-test vessel, not as pressurized boiler output.

The independent variable will be temperature at the burner inlet, not the temperature in a remote storage tank or at the heater outlet if the fuel cools before reaching the atomizer. A temperature sensor will therefore be located as close as practicable to the burner inlet. A stable burner-inlet temperature must be maintained during each steady-state measurement period. The actual measured temperature, not only the heater set point, will be used to classify each trial.

== Liquid-Fuel Atomization and Combustion

Liquid fuel must generally be dispersed into droplets before it can mix and react efficiently with the surrounding air in a spray burner. Atomization increases the liquid surface area available for heating and evaporation. The resulting spray depends on the atomizer type, liquid flow, pressure, air assistance where applicable, viscosity, density, and surface tension. Preheating can influence atomization indirectly by changing these fuel properties, but the effect is specific to the burner design.

Ho et al. (2024) examined an air-assisted atomizer using WCO and compared operation with and without a heating funnel. They reported an increase in the atomization percentage from 71.2% to 82.9% when the heating funnel was used. Their result supports the relevance of preheating to WCO spray formation. It does not establish the optimum fuel temperature for the present apparatus, because the atomizer and experimental arrangement differ.

Combustion performance also depends on the rate and distribution of air supplied to the flame, mixing quality, residence time, ignition conditions, and heat losses. A visually visible flame is not sufficient evidence of complete combustion. Without gas analysis, the present study can report operational indicators such as flameouts, interruptions, clogging, and exhaust-gas temperature, but it cannot quantify carbon monoxide, oxides of nitrogen, unburned hydrocarbons, or particulate emissions. It also cannot claim that emissions are reduced or that a regulatory limit has been met.

== Waste-Oil Burner Studies

Several studies have investigated the direct combustion of waste-derived oils using different burner architectures. Susilawati et al. (2020) described the use of WCO in a simple household-scale stove. Their work is relevant as an example of direct WCO combustion in a relatively simple device, but a cooking stove is not equivalent to an integrated pressure-steam system. Differences in burner geometry, thermal load, air supply, and intended output prevent direct transfer of its operating settings to the present study.

Lapirattanakun and Charoensuk (2017) developed a porous-media burner operating on waste vegetable oil. Their work reported the use of steam to promote combustion and a porous domain as a flame-stabilizing element. The study is important because it demonstrates that waste-vegetable-oil combustion may require burner-specific methods for atomization and flame stabilization. Its primary application was a cooking-stove-range burner, rather than the controlled generation of useful steam as the output measured in the current proposal.

Zhao et al. (2020) investigated direct combustion of waste oil in a domestic stove using an internal heat-recirculation and self-atomization approach, with attention to emissions and thermal performance. This work establishes that burner design can use heat recirculation to affect the atomization and combustion of waste oil. It does not answer how three burner-inlet preheating temperatures affect the energy performance of the integrated system proposed here.

Gad et al. (2021) examined spray and combustion characteristics of light diesel oil and WCO blended with a fuel additive in an industrial boiler combustor. Their study measured spray behaviour and combustion-related quantities, including exhaust characteristics. The industrial scale, blended-fuel arrangement, and additive treatment differ from the single-source WCO experiment in this proposal. Nevertheless, the work demonstrates that WCO combustion performance is connected to spray formation, fuel formulation, and burner operating conditions.

Anufriev et al. (2021) developed and tested a low-power burner in which liquid fuel was atomized by a high-speed jet of superheated steam. The paper reports tests involving diesel and waste oil. It is relevant to burner engineering and steam-assisted atomization, but its waste-oil category should not be assumed to mean that the tested fuel was specifically restaurant-derived WCO. Further, the steam in that burner is used as an atomizing medium; this is conceptually different from treating steam as the useful output of the proposed system.

Anufriev et al. (2022) later described a waste-to-energy liquid-fuel combustion technology using superheated-steam injection and reported stable operation in a low-power boiler arrangement. The abstract characterizes the target feedstock broadly as accumulated liquid hydrocarbon waste. It does not establish that the fuel was specifically WCO. The study is therefore useful as evidence that waste-fuel combustion and boiler integration have been investigated, but it cannot be cited as direct proof of a restaurant-WCO steam-generation experiment.

Zuber et al. (2026) investigated flame stability and air-intake pressure for a waste-oil burner operating with sludge palm oil (SPO). The study selected a preheating temperature after testing three levels and examined additional operating parameters and emissions. SPO is an adjacent high-viscosity waste-derived fuel, not the same feedstock as the WCO selected in this study. Its reported temperature levels must not be copied as the present study’s treatment values.

== Steam Generation and System Energy Performance

A steam-generation system links combustion and heat transfer. The burner releases chemical energy, the heat-transfer surfaces transfer part of that energy to feedwater, and the water state changes as pressure and temperature rise. The useful output is not adequately represented by pressure alone. A system can reach a pressure value while producing little steam mass, and the energy carried by steam depends on its thermodynamic state. Steam production should therefore be evaluated using mass rate, pressure, temperature, and, when needed, steam quality.

The useful energy rate transferred to steam is calculated from the steam mass-flow rate multiplied by the enthalpy rise from the feedwater state to the generated-steam state. The overall energy efficiency used in this study will include WCO chemical-energy input and external auxiliary electrical power. This distinction matters because preheating, forced-draft air supply, and fuel pumping may consume electricity. A calculation that divides useful steam energy only by WCO energy input would omit part of the energy required to operate the integrated system and should not be labelled overall system efficiency.

Sudarno et al. (2025) evaluated a preheated stove using used cooking oil, used motor oil, and new oil. For the used-cooking-oil condition, they reported a steam-production rate of 1.697 g/s, fuel-consumption rate of 0.213 g/s, and thermal efficiency of 54.51% using a water-boiling-test arrangement. This is a close comparator because it combines WCO combustion, fuel preheating, steam production, and an efficiency calculation. However, the study compared fuel types rather than independently varying burner-inlet WCO temperature, and it measured water heating and evaporation in a vessel rather than pressurized steam delivered as the final useful output. Its reported efficiency equation uses fuel energy as the input; external blower power is not shown in the denominator. The present study must therefore not claim to be the first to produce steam using a preheated WCO stove; its distinction must rest on the controlled temperature factor, pressurized steam state, and complete system energy boundary.

Asmoro et al. (2025) tested a gasification stove fueled by WCO using a water-boiling test. They reported a mean thermal efficiency of 54.4%, fuel-consumption rate of 0.44 L/h, and electrical consumption of 430.1 W. The prototype used a PLC-controlled solenoid valve for intermittent fuel delivery, with a timed opening-and-closing cycle. The paper reports electrical consumption separately from thermal efficiency; its efficiency equation uses heat absorbed by water relative to fuel energy and does not include the electrical input in the denominator. This study is particularly relevant to the present system boundary: it shows that WCO stove performance and auxiliary electricity have been measured together, but they must not be treated as one net efficiency result unless the electrical input is included. Its pulsed fuel delivery also differs from the constant mass-flow condition required for isolating burner-inlet temperature.

Yulianto (2022) developed a waste-oil-fired waste incinerator using water and interchangeable 1, 2, and 3 mm nozzles. The repository abstract reports pressure readings of 1.0, 2.5, and 0.2 bar, reached in 7.14, 7.36, and 8.13 minutes, respectively. The generated water vapor was used to propel or intensify the combustion flame, not as the final useful output. The study used waste lubricating oil rather than WCO and did not report fuel mass flow or a complete system-efficiency balance. The matching nozzle sizes and pressure/time results suggest that Wibowo et al. (2023) may be a later publication from the same project lineage; these records should not be counted as independent experiments unless their full documents establish otherwise.

Wibowo et al. (2023) designed a waste-oil-fired waste incinerator with a water-steam tank integrated into the burner assembly. They varied nozzle diameter (1, 2, and 3 mm) and reported pressure readings from 0.2 to 2.5 bar and different times to reach those readings. The generated steam was used to push and intensify the combustion flame through the furnace outlet. The study used waste lubricating oil rather than WCO, varied nozzle diameter rather than fuel-inlet temperature, and did not evaluate steam as the final useful output or report a complete fuel/steam mass-flow and system-efficiency balance. Its reported pressure basis (gauge or absolute) is not clearly specified.

Irawan et al. (2025) evaluated a steam-assisted incinerator using WCO and used motor oil for diaper-waste treatment under natural convection. The publisher abstract reports a water-steam flow rate of 0.75 kg/h and thermal-efficiency values of 35% for WCO and 87% for used motor oil. The generated steam is part of the combustion-assistance arrangement for the incinerator, not a separately delivered useful-steam product. The study compares fuel types and incinerator operation rather than burner-inlet WCO temperature. The full text was not accessible during this audit, so its efficiency boundary and calculation cannot yet be independently checked.

Chamidy et al. (2025) tested a steam-pressurized stove using mixtures of used lubricating oil and WCO. They varied four fuel-composition ratios and measured temperature at the stove's steam-output chimney at five-minute intervals over 40 minutes. The article reports that steam begins to form after approximately 25 minutes and adds pressure that pushes the fuel-air mixture to stabilize combustion. This is another steam-assisted combustion system: the steam is used to support the flame rather than being measured and delivered as the final useful output. The study does not report steam mass flow, steam quality, or a complete energy balance. Its PDF title page lists six authors, whereas the publisher's HTML citation widget lists only the first author; the bibliography follows the PDF and the discrepancy is recorded in the citation audit.

Nur Ichsan (2023) examined a jet stove using used lubricating oil, WCO, and mixtures of the two with added water vapor. The study evaluated flame quality, fuel consumption, the time required for 1 L of water to boil and steam to emerge, cooking power, and thermal efficiency. Its stated configuration uses the generated water vapor to enhance the flame, so steam is a combustion aid rather than the final useful product. Fuel type, not burner-inlet WCO temperature, was the principal comparison. The repository provides the abstract and Chapters I–III, while Chapters IV–V are restricted. The abstract reports a thermal-efficiency value of 1.01 for the used-oil condition; because this would exceed 100% if interpreted as a fraction, the calculation cannot be accepted without access to the full method and results.

Irawan et al. (2026) evaluated a steam-pressurized burner using used cooking oil and used motor oil in an incinerator, varying two-tier air-inlet velocity from 6 to 10 m/s. They reported a maximum thermal efficiency of 70% for used cooking oil at 10 m/s. Their system uses steam pressure to assist the oil-burning process, while the useful process output is diaper-waste incineration. The study did not vary WCO preheating temperature or evaluate generated steam as the final useful output. It nevertheless demonstrates that a WCO-fueled steam-assisted combustion arrangement has already been tested and must be acknowledged as a close comparator.

Fernanda et al. (2026) described a waste-oil stove integrating a steam boiler to produce a high-velocity flow for combustion. The publisher abstract reports a steam-generation rate of 0.0170 kg/s and flow velocities from 52.8 m/s in the pipe to 531 m/s at the nozzle. The generated steam is used to create high-velocity combustion airflow rather than being treated as the final useful steam output. The article describes the fuel broadly as waste oil; the abstract does not establish that it was the same restaurant-derived WCO feedstock proposed here. The reported power and fuel-consumption figures also require full-text reconciliation before they are used as quantitative benchmarks. This is therefore a close integrated-system comparator, but not evidence of the same feedstock or output objective.

The proposed study will measure steam mass rather than infer steam production from an unqualified volume reading. Where a condenser-and-condensate method is used, the steam stream will be condensed through equipment rated for the relevant operating condition and the collected condensate will be weighed over a measured interval. A suitable alternative is a calibrated steam mass-flow meter rated for the temperature and pressure. The selected method must be fixed and validated before testing. Steam quality or superheat condition must also be established before selecting $h_s$ for the efficiency calculation.

== Philippine Context and Related Local Studies

Philippine studies provide context for WCO management and the potential relevance of local waste-oil recovery. Abrajano et al. (2023) surveyed waste-cooking-oil disposal practices among selected restaurants in Subic Bay, Olongapo, and Zambales. The study reported restaurant disposal and collection practices and is useful as local evidence that WCO handling is an operational issue for food establishments. It did not design or experimentally evaluate a WCO combustion-to-steam system.

Sabeniano et al. (2018) reported a three-in-one stove combining electric heating with diesel/vegetable-oil and charcoal options. The study is relevant as a local example of a multi-fuel stove design, but the reported fuel configuration does not establish a single-source WCO burner or a steam-generation system. It therefore provides adjacent design context rather than direct evidence for the experiment proposed here.

Namoco et al. (2017) surveyed selected food chains and restaurants in Cagayan de Oro and modified a commercial pressurized kerosene stove to use WCO. The modifications included the fuel line, vaporizer, nozzle, and flame holder; the vaporizer used a coiled copper tube. Kerosene/WCO blends were tested at a stated constant pressure of 30 psi, with three trials per blend, and the outcomes included preheating time and time to boil 1.5 L of water. The authors concluded that the pure-WCO stove had a comparable water-boiling time to kerosene and recommended further vaporizer/nozzle development. The 30 psi value refers to the pressurized fuel tank, not a water-steam boiler, and the copper coil is a fuel vaporizer rather than a steam generator. The study did not vary burner-inlet temperature or measure useful steam output or overall system energy efficiency. Its tabulated WCO properties were reproduced from earlier literature rather than measured for the experimental batch.

The Iloilo Science and Technology University library catalogue also lists a 2024 BSME undergraduate thesis titled *Pressurized Used Cooking Oil Stove*, by Gaitan, Pardilla, and Porras (Gaitan et al., 2024). The public record confirms the title, authors, year, and program, but does not provide an abstract or full text. Its actual burner, pressure arrangement, experimental variables, and any water-steam subsystem therefore remain unknown until the thesis is obtained from the library.

Simpao et al. (2026), affiliated with the University of Southeastern Philippines, evaluated waste cooking oil, waste engine oil, and a 50:50 blend in a commercial TOYA stove. The study assessed thermal efficiency, combustion characteristics, and emissions; the reported 50:50 blend achieved the highest thermal efficiency (19.8%) and lower carbon-monoxide concentration than the pure-oil conditions. The work is a recent Philippine comparator for waste-oil stove performance and emissions. It did not vary WCO preheating temperature or evaluate steam generation, and the WCO was collected from a household rather than a single commercial food establishment.

The local sources identified for this revision include Namoco et al.'s (2017) published pressurized WCO stove, the ISAT U library's 2024 BSME thesis record for a pressurized WCO stove, and Simpao et al.'s (2026) WCO/WEO stove-performance and emissions study. None of the full texts authenticated and reviewed here establishes the exact combination of burner-inlet WCO temperature as the sole factor, pressurized useful-steam output, controlled fuel mass-flow, and net system efficiency including auxiliary electricity. The ISAT U thesis full text is not publicly available in the catalogue and must be obtained before accepting the local gap. A potentially overlapping University of Southern Mindanao thesis lead remains unauthenticated and is documented separately. A broader search of Philippine university repositories, undergraduate theses, conference proceedings, government research databases, and institutional libraries is still required.

== Synthesis and Provisional Research Gap

The reviewed evidence establishes several important precedents. Namoco et al. (2017) demonstrated a modified pressurized WCO cooking stove using a fuel vaporizer and nozzle changes, but not a water-steam boiler. The ISAT U catalogue records a 2024 BSME thesis on a pressurized WCO stove (Gaitan et al., 2024), whose actual design and results remain unknown until the full thesis is obtained. Hernady et al. (2019) built a WCO/waste-oil burner with a fuel-preheating mode, but did not measure or vary burner-inlet temperature. Pratama et al. (2025) compared burner air-hole configurations and WCO/used-oil fuels, but measured surface temperature and contains inconsistencies between its abstract and results table. Wibowo (2025) and Marwanto (2025) report WCO stoves with preheating from the same UNTAG Cirebon repository cluster; their abstracts report combustion-chamber/flame temperatures and water-boiling tests, but not a controlled series of measured burner-inlet temperatures or useful-steam output. Yulianto (2022) and the apparently related Wibowo et al. (2023) project integrated a water-steam tank into a used-lubricating-oil waste burner, with steam used to push the flame; they did not use WCO or treat steam as the final useful output. Nur Ichsan (2023) tested WCO in a jet stove with added water vapor, but the steam enhanced combustion rather than serving as the final product. Irawan et al. (2025) and Chamidy et al. (2025) also used generated steam to assist WCO/waste-oil combustion rather than treating steam as the final useful product. Wirawan et al. (2017) directly tested WCO preheating and atomization, but their measured droplet sizes fluctuated with temperature and pressure, and their high test temperatures are not transferable as safe setpoints. Sudarno et al. (2024) showed that preheater configuration affected steam production and water-boiling-test efficiency in a used-motor-oil stove. Sudarno et al. (2025) then evaluated WCO in a preheated stove and reported steam production and thermal efficiency, although fuel type rather than burner-inlet temperature was the comparison factor. Asmoro et al. (2025) measured both WCO-stove thermal efficiency and electrical consumption, but reported electricity separately from the thermal-efficiency denominator. Simpao et al. (2026) added recent Philippine evidence on WCO and blended-waste-oil stove performance and emissions. Irawan et al. (2026) demonstrated a steam-pressurized burner using WCO for an incineration application, while Fernanda et al. (2026) described a waste-oil stove with an integrated steam boiler whose steam generated combustion airflow. Thus, neither WCO preheating, pressurized WCO stove construction, steam production from a WCO stove, electrical consumption in a WCO stove, steam-assisted WCO combustion, nor waste-oil boiler integration is new in isolation.

The studies differ in the exact question and system boundary. Namoco et al. (2017) tested a pressurized WCO cooking stove but not a water-steam boiler. Hernady et al. (2019) used fuel preheating in a WCO/waste-oil burner but did not quantify burner-inlet temperature; its reported heating-value units and limited SO₂ test require caution. Pratama et al. (2025) varied burner geometry rather than fuel preheating temperature and has an abstract/table temperature inconsistency. Wibowo (2025) and Marwanto (2025) report WCO stove/preheater designs and water-boiling performance, but their repository abstracts do not establish controlled burner-inlet temperature levels, fuel mass flow, or pressurized useful-steam delivery; their possible shared project relationship also means they should not be counted as independent replications. Yulianto (2022) and the apparently related Wibowo et al. (2023) project generated steam from water in a waste-lubricating-oil incinerator, but the steam was used to intensify the flame. Nur Ichsan (2023) tested WCO in a steam-assisted jet stove, but again used water vapor as a combustion aid rather than as the final useful output; its abstract-level efficiency result requires verification. Irawan et al. (2025) reported 0.75 kg/h steam flow in a WCO/used-oil incinerator, while Chamidy et al. (2025) reported steam-pressure assistance in a WCO/used-oil stove; both use steam to support combustion, not as a separately delivered useful output. The ISAT U thesis record (Gaitan et al., 2024) establishes another local pressurized-WCO-stove project, but its technical content is not yet accessible. Wirawan et al. (2017) varied WCO preheating temperature and pressure but measured spray droplets, not boiler steam output or system efficiency. Sudarno et al. (2025) measured steam production and efficiency for WCO in a preheated stove, but compared fuel types and used a water-boiling-test vessel rather than a pressurized boiler. Asmoro et al. (2025) measured electrical consumption for a WCO stove but reported it separately from thermal efficiency. Simpao et al. (2026) examined WCO and blended waste oils in a Philippine stove study but did not test steam output or preheating temperature. Irawan et al. (2026) used a steam-pressurized WCO burner, but steam assisted combustion and the target output was incineration performance. Fernanda et al. (2026) integrated a boiler with a waste-oil stove, but steam was used to create combustion airflow and the abstract does not establish a restaurant-WCO feedstock. Within the literature reviewed to date, the unresolved question is whether burner-inlet WCO temperature, varied as the sole controlled factor, changes pressurized steam-generation rate and overall system energy efficiency in a system that treats steam as the final useful output, maintains a controlled fuel mass-flow rate, and accounts for external auxiliary electrical input in the same energy balance. This provisional gap must be tested against the expanded literature search, particularly the full ISAT U thesis and the potentially overlapping USM thesis, before it is treated as a definitive novelty claim. The proposed experiment will evaluate this combination and report supporting fuel-use and operational-stability measurements.

The bounded contribution is to evaluate burner-inlet WCO temperature in the proposed integrated combustion-to-useful-steam system. This is not a claim that no prior waste-oil/steam system exists. The final gap statement must be refined after a broader Philippine literature search and adviser approval of the burner and boiler configuration.

#pagebreak()
#align(center)[#heading(level: 1, numbering: none)[CHAPTER III: METHODOLOGY]]

This chapter presents the proposed experimental design, feedstock preparation, integrated system boundary, instruments, testing procedure, calculations, statistical treatment, quality-control measures, and safety requirements. The methods are written in the future tense because fabrication and testing are planned activities; no experimental results are represented as having been obtained.

== Research Design

The study will use a quantitative, single-factor experimental design. The independent variable will be WCO temperature immediately upstream of the burner atomizer, evaluated at three levels designated $T_1$, $T_2$, and $T_3$. The numerical values will be selected after the chosen WCO is characterized and preliminary tests establish a safe and stable operating range. The primary dependent variables will be steam-generation rate and overall system energy efficiency. Supporting dependent variables will include WCO mass-consumption rate, specific fuel consumption, combustion-stability indicators, and exhaust-gas temperature.

The number of independent trials per temperature level will be established through an a priori power analysis using pilot estimates of within-group variance, a pre-specified practically meaningful treatment effect, three treatment groups, and the planned adjustment for the two primary outcomes. No fixed minimum of three or preferred target of five definitive trials is assumed. If time or equipment constraints prevent the powered sample size from being reached, the final study will be identified as exploratory and its inferential limitations will be stated; a nonsignificant result will not be interpreted as evidence that temperature has no effect. A definitive trial will be a separate startup–steady-state–shutdown cycle after the apparatus has returned to documented starting conditions. Repeated readings within one run are not independent experimental replicates.

The order of temperature treatments will be randomized where practical to reduce systematic effects associated with warm-up, operator learning, ambient conditions, or progressive equipment fouling. If testing must be distributed across different days, the test day may be recorded as a blocking factor. The same feedstock batch and preparation procedure will be used across all temperature treatments as far as practicable.

== Research Locale and Facilities

The final fabrication and testing location has not yet been designated. The researchers will identify the laboratory or workshop in consultation with the adviser before finalizing the equipment layout, fuel quantity, utility requirements, boiler capacity, and operating procedure. The selected facility must provide adequate ventilation, controlled access, appropriate fire protection, safe fuel storage, electrical protection, and qualified supervision for pressurized steam equipment. The name and address of the approved facility will be inserted after confirmation.

== Feedstock Selection and Preparation

=== Feedstock Selection

The experimental feedstock will be waste cooking oil obtained from one selected commercial food establishment. The establishment will be selected based on the availability of a traceable and reasonably consistent WCO stream, permission to collect samples, ability to provide enough oil for all planned trials, and willingness to document relevant source information where known. The researchers will record the establishment, collection date, known original oil type or supplier, approximate usage history if available, and any storage or handling information provided by the establishment. No restaurant name is assumed at this proposal stage.

Oil from households, unrelated restaurants, engine-oil sources, mineral-oil sources, or other industrial waste streams will not be blended into the test fuel. If several collections are required from the same establishment, each collection will be assigned an identifier. Collections may be combined only after their provenance is documented and the composite batch is mixed and characterized using a consistent procedure. Collection, transport, storage, and residue disposal will follow institutional requirements for sample handling, laboratory access, and waste management.

=== Fuel Preparation

1. *Collection and labeling.* Collect the WCO in clean, sealed, compatible containers. Record source, date, batch identifier, and any source information supplied by the establishment.
2. *Settling and preliminary separation.* Allow the collected oil to stand under controlled storage conditions so heavier food residues and settled material can be separated. Decant the oil without transferring the settled solids.
3. *Filtration.* Pass the decanted oil through a documented filtration arrangement selected for the expected solids loading and the fuel-delivery system. Record filter material and nominal rating; the final rating will be selected after preliminary inspection and equipment review rather than guessed in advance.
4. *Dehydration.* Measure moisture and apply a controlled dehydration procedure appropriate to the laboratory facilities. Avoid uncontrolled heating or open heating of oil. Record the procedure and verify moisture after treatment where the test method permits.
5. *Homogenization and storage.* Mix the prepared fuel batch consistently, label it, and store it in a sealed compatible container to reduce further contamination and moisture uptake.
6. *Characterization.* Determine the properties listed below before the experimental temperature levels are finalized.

=== Feedstock Properties to Be Characterized

#table(
  columns: (1.1fr, 1.35fr, 1.55fr),
  [*Property*], [*Purpose in the experiment*], [*Proposed measurement approach*],
  [Density], [Supports conversion between volume and mass and interpretation of fuel delivery.], [Use a calibrated density meter or suitable hydrometer at a stated temperature; confirm the selected fats/oils method with the laboratory.],
  [Kinematic viscosity at several temperatures], [Establishes the viscosity–temperature relationship used to select $T_1$, $T_2$, and $T_3$.], [Use a calibrated capillary or rotational viscometer across the treatment range; confirm method suitability for raw WCO and report temperature and shear conditions.],
  [Moisture content], [Checks dehydration effectiveness and identifies water contamination.], [Use Karl Fischer or another validated fats/oils moisture method; confirm sample compatibility with the laboratory.],
  [Insoluble-solids content], [Indicates residual particulate loading relevant to filter and nozzle blockage.], [Use a documented gravimetric method appropriate to fats/oils, with sample conditioning and filtration recorded.],
  [Acid value], [Describes feedstock degradation and helps characterize batch condition.], [Use a validated titrimetric method for fats/oils and report the result on a stated basis.],
  [Gross heating value (HHV)], [Provides the measured gross chemical-energy content of the selected WCO.], [Use oxygen-bomb calorimetry with a method validated by the laboratory for raw WCO; state the reporting basis.],
  [Lower heating value (LHV)], [Provides the fuel chemical-energy input used in the overall efficiency calculation.], [Calculate from HHV using measured hydrogen content and moisture, or use another justified validated method; document the equation, basis, and uncertainty. Do not label HHV as LHV.],
  [Flash point], [Supports safe fuel storage, handling, and the permissible preheating range.], [Use a closed-cup method accepted by a qualified laboratory for fats/oils; document its range and applicability.],
)

The actual laboratory methods, applicable standards, test temperatures, and instrument models will be entered in the final protocol after consultation with laboratory personnel. A literature value for a different WCO sample will not be substituted for a measurement of the study feedstock.

== System Description and Experimental Boundary

The integrated system will comprise the following functional stages: (1) a WCO storage and conditioning stage for settling, filtration, and dehydration; (2) a controlled preheating and fuel-delivery stage; (3) a burner and atomizer with controlled combustion-air supply and ignition; (4) a heat-transfer and steam-generation stage; and (5) a steam measurement arrangement. Auxiliary equipment may include a blower, pump, electric preheater, instrumentation, and a condenser or steam-flow measurement device.

#table(
  columns: (1fr, 1.35fr, 1.55fr),
  [*Stage*], [*Function*], [*Key measurements or controls*],
  [Fuel conditioning], [Prepare one traceable WCO batch using standardized settling, filtration, and dehydration.], [Batch ID, density, viscosity, moisture, solids, acid value, HHV/LHV, flash point.],
  [Preheating and delivery], [Bring WCO to the treatment temperature and deliver it to the atomizer.], [Burner-inlet temperature, WCO mass-flow rate, auxiliary electrical input.],
  [Combustion], [Atomize and burn WCO with controlled air supply.], [Air-flow setting, flameout and interruption events, exhaust-gas temperature.],
  [Heat transfer and steam generation], [Transfer combustion heat to feedwater and produce steam.], [Feedwater inlet condition, boiler pressure and temperature, steam mass rate and quality/condition.],
  [Measurement and data system], [Record operating variables and calculate performance indicators.], [Time, calibrated sensor readings, condensate/steam mass, electrical energy use.],
)

The energy boundary will include the WCO fuel and the external electrical inputs to the preheater, blower, and fuel pump, as applicable. The useful output will be the enthalpy rise of the generated steam relative to the entering feedwater. If recovered heat is used to preheat the fuel, the researchers will document that arrangement and define the energy boundary to avoid counting the same thermal energy twice.

== Variables and Operational Measurements

#table(
  columns: (0.85fr, 1.1fr, 2.05fr),
  [*Variable role*], [*Variable*], [*Operational definition / treatment*],
  [Independent], [WCO burner-inlet preheating temperature], [Three measured levels ($T_1$, $T_2$, $T_3$) at a sensor immediately upstream of the atomizer. Setpoints will be selected from feedstock characterization and safe preliminary trials.],
  [Primary dependent], [Steam-generation rate], [Mass of generated steam per unit time, measured directly with a calibrated mass-flow device or by a validated full-condensation and condensate-weighing method.],
  [Primary dependent], [Overall system energy efficiency], [Useful steam energy rate divided by WCO chemical-energy rate plus external auxiliary power input, multiplied by 100%.],
  [Supporting dependent], [WCO mass-consumption rate], [Decrease in fuel mass in the supply reservoir over the defined measurement interval, corrected for any return flow or losses.],
  [Supporting dependent], [Specific fuel consumption], [WCO mass-consumption rate divided by steam mass-generation rate.],
  [Supporting dependent], [Combustion stability], [Uninterrupted operating duration, number of flameouts, number and duration of fuel-feed interruptions, and number of nozzle-clogging events per trial.],
  [Supporting dependent], [Exhaust-gas temperature], [Measured at a fixed, documented location in the exhaust path using a suitable temperature sensor.],
  [Controlled], [Fuel source and preparation], [Same selected establishment, homogenized batch, and standardized preparation process for all treatments.],
  [Controlled], [Fuel mass-flow rate], [Same predeclared target mass-flow rate for all treatments, within an allowable deviation established from controller repeatability and measurement uncertainty; independently verified gravimetrically rather than inferred from constant volumetric settings.],
  [Controlled], [Combustion-air supply], [Same prescribed air-flow setting or verified air-to-fuel operating condition for all treatments.],
  [Controlled], [Burner and atomizer], [Same physical configuration, nozzle, orientation, and control settings.],
  [Controlled], [Feedwater and boiler conditions], [Same feedwater inlet temperature and target boiler operating pressure/water-level condition, within the approved operating range.],
  [Controlled], [Measurement interval], [Same steady-state measurement duration and trial procedure for all treatments.],
)

== Research Instruments

#table(
  columns: (1.25fr, 1.35fr, 1.4fr),
  [*Instrument / equipment*], [*Measurement or function*], [*Minimum requirement*],
  [Calibrated temperature sensors (e.g., thermocouples or RTDs)], [WCO at heater outlet and burner inlet, combustion chamber where required, exhaust gas, feedwater, and steam.], [Range and accuracy suitable for the selected application; sensor placement documented.],
  [Pressure gauge and pressure transducer], [Boiler operating pressure and relevant fuel/air pressures.], [Suitable pressure rating, calibration, and independent overpressure protection.],
  [WCO reservoir on load cell with variable-speed positive-displacement metering pump (candidate)], [Continuous fuel delivery with gravimetric mass-loss feedback and independent verification.], [Pump compatible with WCO viscosity, temperature, and pressure; calibrate across all treatment conditions and isolate the load cell from vibration.],
  [Air-flow measurement device], [Combustion-air supply.], [Calibrated and suitable for the selected flow range.],
  [Feedwater measurement device], [Feedwater mass supplied and inlet condition.], [Calibrated flow measurement or gravimetric measurement.],
  [Steam mass-flow meter or condenser and condensate collection balance], [Steam mass rate.], [Device rated for pressure and temperature; condensate method must demonstrate complete capture for the measurement interval.],
  [Steam-quality / condition measurement equipment], [Determines whether steam is wet, dry saturated, or superheated.], [Appropriate pressure-temperature instrumentation and, where necessary, a suitable calorimeter.],
  [True-power analyzer], [Real electrical power and energy consumed by the preheater, blower, pumps, ignition, and controls.], [Measure real power/energy over the same interval as thermal performance; account for power factor and non-sinusoidal loads rather than using nameplate ratings.],
  [Stopwatch or synchronized data logger], [Trial timing and sensor recording.], [Consistent time base and stored records for every independent run.],
  [Exhaust temperature sensor], [Supporting exhaust temperature.], [Fixed and documented measurement location.],
  [Gas analyzer (only if emissions are added as an approved outcome)], [Concentrations of specified exhaust species.], [Calibrated analyzer and sampling protocol; not assumed available or included in the core study.],
)

Instrument models, ranges, serial numbers, calibration dates, and stated accuracies will be recorded in the final laboratory protocol. The presence of an instrument on this proposed list does not mean it has already been acquired or calibrated.

== Experimental Procedure

=== Phase 1. Design Review and Safety Approval

1. Prepare the system diagram, preliminary heat balance, fuel-delivery concept, instrumentation plan, and proposed operating envelope.
2. Obtain adviser review and engage a licensed Professional Mechanical Engineer (PME) to take the responsible charge required for mechanical designs and plans under Republic Act No. 8495, Sections 33(a) and 35. Confirm the prototype's classification, permit pathway, and inspection/testing requirements with the DOLE Regional Office under Rule 1160 before finalizing the design or beginning fabrication.
3. Confirm the fabrication and test location, available utilities, ventilation, fire protection, emergency shutdown arrangements, and access controls.
4. Finalize the equipment design, materials, pressure ratings, controls, and test procedure only after the safety review. No improvised welded tank will be treated as an acceptable pressure vessel.

=== Phase 2. Feedstock Collection and Characterization

1. Secure permission from one selected commercial food establishment and collect the WCO using clean, labeled, compatible containers.
2. Record source information and collection history. Assign a batch identifier to each collection.
3. Apply the same settling, filtration, dehydration, homogenization, and storage procedure to the experimental batch.
4. Measure density, kinematic viscosity at multiple temperatures, moisture, insoluble solids, acid value, HHV, LHV, and flash point using documented laboratory methods. Determine HHV calorimetrically and derive LHV using measured hydrogen content and moisture, or another justified laboratory-validated method.
5. Plot or tabulate viscosity against temperature and use the result, equipment limits, and preliminary trials to select three safe and feasible burner-inlet temperatures.

=== Phase 3. Instrument Calibration and Preliminary Operation

1. Check the calibration status and operating range of the temperature, pressure, mass, flow, timing, and electrical energy instruments.
2. Select and calibrate a continuous fuel-mass-flow control arrangement. The candidate arrangement is a WCO-compatible variable-speed positive-displacement pump with feedback from a load-cell-mounted fuel reservoir. Establish the target mass-flow rate before the definitive trials. Use the load-cell mass-loss signal over a validated averaging interval to adjust pump speed, then independently verify the delivered mass over timed steady-state intervals at each treatment temperature and operating pressure. Set the allowable deviation from the target before testing, based on the controller's demonstrated repeatability, measurement uncertainty, and the smallest practically meaningful treatment effect; record the basis and every out-of-tolerance interval. Confirm that the pump, seals, lines, fittings, and pressure-relief/bypass arrangement are suitable for the actual hot-WCO service and maximum downstream pressure. Do not treat intermittent timed solenoid dosing as constant flow unless its delivery and stability have been validated.
3. Confirm that combustion-air supply, feedwater inlet temperature, water level, and boiler operating condition can be held at the prescribed settings.
4. Conduct preliminary operation under qualified supervision to confirm stable operation and establish the measurement window. Use these trials to refine the three temperature levels; do not include preliminary commissioning runs as experimental replicates unless the protocol explicitly defines them as such.
5. Confirm the steam measurement arrangement and the method for determining steam state or quality before using steam enthalpy in the efficiency calculation.

=== Phase 4. Controlled Experimental Trials

1. Prepare the system for a trial and verify that safety interlocks, water-level controls, pressure relief devices, and emergency shutdown functions are operational.
2. Set the WCO preheater to the assigned treatment level. Measure the actual WCO temperature immediately upstream of the atomizer.
3. Use the validated fuel-delivery controller to maintain the prescribed WCO mass-flow target; independently verify and record the actual gravimetric mass-flow rate, combustion-air supply, and feedwater conditions. Record deviations from every controlled setting.
4. Ignite and operate the burner according to the approved standard operating procedure. Do not bypass flame-safeguard or pressure-protection devices.
5. Allow the system to reach the predetermined steady-state condition. Record the start and end of the steady-state measurement interval.
6. During the measurement interval, record burner-inlet fuel temperature, WCO mass consumed, air-flow condition, feedwater mass and temperature, boiler pressure and temperature, steam mass or condensate mass, auxiliary electrical energy, exhaust-gas temperature, and stability events. Also record any blowdown, venting, pressure-relief discharge, leakage, or condensate not recovered.
7. End the test using the approved shutdown and depressurization procedure. Allow the apparatus to return to the defined starting condition, including boiler water inventory and thermal condition, before the next independent trial. Record the reset procedure and any carryover that cannot be eliminated.
8. Repeat the procedure for all three temperature levels using the replicate count established by the approved a priori power analysis. Randomize treatment order where practical. Any three-to-five-run-per-level shakedown is preliminary and must not be counted as the definitive experimental sample unless the approved protocol explicitly includes it.

=== Phase 5. Data Screening and Analysis

1. Check recorded data for missing values, sensor faults, timing inconsistencies, leaks, interruptions, deviations from controlled conditions, and unmeasured blowdown or venting.
2. Calculate mass-flow rates, steam-generation rate, specific fuel consumption, useful steam-energy rate, and overall system efficiency for each independent trial.
3. Summarize each response by treatment using the mean and sample standard deviation, with individual trial values displayed where practical.
4. Compare the three temperature treatments using an appropriate statistical procedure only when the independent-trial data and its assumptions support that procedure.

== Data Reduction and Calculations

=== Steam-Generation Rate

The steam-generation rate will be calculated from the measured steam mass over the steady-state measurement interval:

#align(center)[$dot(m)_s = m_s / t$]

where $dot(m)_s$ is steam mass-flow rate (kg/s or kg/h), $m_s$ is the mass of steam generated during the interval (kg), and $t$ is the measurement time (s or h). If steam is fully condensed and weighed, the mass of collected condensate will be used as the steam mass only after the collection arrangement has been checked for capture losses and the same method is applied to all trials. Feedwater, condensate, blowdown, venting, leakage, and changes in boiler water inventory will be recorded so that the steam mass result can be checked against a water mass balance.

=== WCO Mass-Consumption Rate

Fuel consumption will be determined gravimetrically:

#align(center)[$dot(m)_f = (m_(f, "initial") - m_(f, "final")) / t$]

where $dot(m)_f$ is WCO mass-consumption rate and $m_(f, "initial")$ and $m_(f, "final")$ are the measured fuel-supply masses before and after the interval. Any return flow, leakage, or fuel remaining in a non-weighed part of the system must be considered in the measurement procedure. A volumetric flow reading alone will not be treated as the primary fuel-consumption measurement.

=== Specific Fuel Consumption

Specific fuel consumption will be calculated as:

#align(center)[$upright("SFC") = dot(m)_f / dot(m)_s$]

The resulting unit will be kg WCO per kg steam when both mass-flow rates are expressed using the same time unit.

=== Useful Steam-Energy Rate

The rate of useful energy transferred to the steam will be calculated from the enthalpy rise of the feedwater:

#align(center)[$dot(Q)_s = dot(m)_s (h_s - h_("fw"))$]

where $h_s$ is steam specific enthalpy (kJ/kg) at the measured pressure, temperature, and quality or superheat condition, and $h_("fw")$ is feedwater specific enthalpy (kJ/kg) at the measured inlet state. If wet steam is present, the quality $x$ must be determined by a suitable method and the steam enthalpy evaluated accordingly; the study will not assume $x = 1$ without evidence. Steam properties will be obtained from an accepted steam table or formulation.

=== Overall System Energy Efficiency

Overall system energy efficiency will be calculated using a consistent energy-rate basis:

#align(center)[$eta_("system") = (dot(Q)_s / (dot(m)_f times upright("LHV")_("WCO") + dot(E)_("aux"))) times 100%$]

where $dot(m)_f times upright("LHV")_("WCO")$ is the WCO chemical-energy input rate and $dot(E)_("aux")$ is the external auxiliary electrical power input rate. The numerator and denominator must use compatible units. For example, if mass-flow rates are in kg/s and LHV is in kJ/kg, the fuel-energy rate is in kW; auxiliary electrical power must also be expressed in kW. If mass-flow rates are in kg/h, the energy rates may be kept in kJ/h and electrical power must be converted using 1 kW = 3,600 kJ/h.

The auxiliary-energy term will include the electrical power consumed by the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition system, controls, and any other equipment explicitly included within the chosen system boundary. Real power will be measured during each trial with a suitable true-power analyzer rather than inferred from nameplate ratings. Where the preheater is supplied by recovered combustion heat rather than external electricity, the researchers will state this arrangement and adjust the energy boundary so that recovered heat is not counted twice.

=== Combustion-Stability Indicators

Combustion stability will be described using recorded events rather than subjective visual labels alone. For each trial, the researchers will record total operating time, uninterrupted operating duration, number of flameouts, number and total duration of fuel-feed interruptions, and number of nozzle-clogging events. The observation method and event definitions will be fixed before trials. Exhaust-gas temperature will be measured at the same location for all treatments. These measurements do not replace exhaust-gas composition analysis and will not be used to claim pollutant reduction.

== Statistical Treatment

For each independent trial, the primary and supporting response variables will be calculated using the same definitions and measurement intervals. The arithmetic mean and sample standard deviation will summarize each response for $T_1$, $T_2$, and $T_3$:

#align(center)[
  $bar(X) = (sum_i X_i) / n$
  $s = sqrt((sum_i (X_i - bar(X))^2) / (n - 1))$
]

where $X_i$ is the measured response from independent trial $i$ and $n$ is the number of trials in the treatment group.

For each primary response variable, a one-way analysis of variance (ANOVA) will be considered to test whether mean outcomes differ among the three preheating-temperature levels. The treatment factor will be temperature, with three groups ($T_1$, $T_2$, $T_3$). The replicate count will be determined through an a priori power analysis using pilot estimates of within-group variance and a pre-specified minimum practically important difference for each primary outcome. The calculation will account for three temperature groups and the planned correction for two primary outcomes. A preliminary planning range of three to five independent runs per temperature may be used for apparatus shakedown, but it is not assumed to provide adequate statistical power. If the final resource-constrained design remains at three to five runs per level, the study will be explicitly framed as exploratory, report effect sizes and confidence intervals, and avoid claiming that a nonsignificant result proves no effect. The final sample size and analysis plan will be approved with the research adviser/statistician before definitive data collection. Repeated readings within one run will not increase the number of independent observations.

Before using conventional one-way ANOVA, the researchers will inspect residual plots and assess the approximate normality of residuals and homogeneity of variance. Given the small planned sample size, such checks will be interpreted cautiously and not treated as definitive proof of assumptions. If variance homogeneity is not supported, Welch’s ANOVA may be considered. If the data are strongly non-normal or the assumptions cannot reasonably be defended, a suitable non-parametric comparison such as Kruskal–Wallis may be considered, with appropriate pairwise procedures if an overall difference is found. If a parametric overall test is significant and its assumptions are satisfied, a suitable post-hoc multiple-comparison procedure such as Tukey’s HSD will identify which temperature pairs differ.

The two primary outcomes will be analyzed separately. An independent trial will be a separate startup–steady-state–shutdown cycle after the apparatus has returned to its defined starting condition. Treatment order will be randomized where practical; if test day or WCO batch creates a material block effect, the statistical model will account for it rather than assuming all observations are exchangeable. The researchers will state the significance level and account for the fact that two primary hypotheses are being tested, for example through a Holm adjustment. Supporting outcomes will primarily be summarized descriptively; inferential analysis of event counts will be used only if the number of independent trials and event frequencies support it. If only three trials per temperature can be completed, statistical power will be limited and conclusions will be framed as preliminary. A final sample-size justification should be made using pilot variability and adviser/statistical consultation before the definitive experiment.

== Reliability, Validity, and Quality Control

- Use the same characterized WCO batch, preparation procedure, burner configuration, and measurement definitions across all temperature treatments.
- Locate the burner-inlet temperature sensor close to the atomizer and record actual temperature throughout the steady-state interval.
- Calibrate or verify mass, flow, temperature, pressure, timing, and electrical instruments before testing; retain calibration records.
- Maintain WCO mass-flow using the validated continuous control arrangement, verify it independently by gravimetric measurement, and document deviations from the target setting.
- Use a consistent start-up, stabilization, measurement, and shutdown procedure for every trial.
- Record raw observations, not only calculated averages. Preserve trial-level data and note any excluded trial with a documented reason.
- Use independent experimental runs as replicates and do not treat repeated sensor readings from one run as separate experiments.
- Measurement uncertainty will be evaluated following JCGM 100:2008 and its 2026 amendment on nonlinearity in measurement models (Joint Committee for Guides in Metrology [JCGM], 2008, 2026). The uncertainty budget will include calibration, resolution, repeatability, drift, and uncertainty in fuel properties. Combined uncertainty will be propagated through the steam-energy rate and overall-efficiency equations, including covariance where material. The final model and coverage factor will be stated after instrument models and ranges are selected.
- Validate the steam collection or flow measurement method and confirm the steam thermodynamic state before calculating efficiency.
- Close a water/steam mass balance for each trial, accounting for feedwater, recovered condensate/steam, blowdown, venting, leakage, and change in boiler inventory; flag trials with unquantified losses.
- Define an independent run as a separate startup–steady-state–shutdown cycle after the apparatus returns to specified starting conditions. Randomize treatment order and block by day or WCO batch where material variation is present.

#pagebreak()
== Safety Considerations

Pressurized steam-generation equipment presents risks of rupture, scalding, fire, and stored-energy release. DOLE Rule 1160 defines a steam boiler as a closed vessel in which steam or other vapor is intended to be generated above atmospheric pressure by fire, combustion products, electricity, or another heat source (Department of Labor and Employment [DOLE], 2001). Because the proposed system is intended to generate steam in a closed vessel, it appears likely to fall within this definition; the researchers must obtain confirmation of its classification and the applicable permit pathway from the DOLE Regional Office before design finalization or fabrication. Rule 1162 requires a permit before a boiler is installed or operated and requires applications for locally fabricated boilers to include design drawings, computations, and specifications. Rule 1162.01 adopts the latest revisions of the ASME Boiler and Pressure Vessel Code, ASME Code for Pressure Piping, API Code for Petroleum Gases and Liquids, ISO Code, and PSME Code for relevant fabrication, inspection, and testing. The inspection and test provisions in Rule 1162.02 were amended by DOLE Department Order No. 74-05; the applicable current inspection, testing, and permit requirements must be confirmed with the DOLE Regional Office before proceeding (DOLE, 2005).

Republic Act No. 8495 (1998), particularly Sections 33(a) and 35, treats engineering design and preparation of plans/specifications for mechanical equipment as regulated mechanical-engineering work. Section 35 requires designs, plans, layouts, and specifications for mechanical equipment to be prepared by or under the responsible charge of, and duly signed and sealed by, a Professional Mechanical Engineer (PME). The student researchers may contribute to the design and analysis under appropriate supervision, but a licensed PME must take the legally required responsible charge and provide the required professional review, signature, and seal. The adviser’s role alone does not establish this requirement unless the adviser is a licensed PME acting in that capacity. The project must not proceed to fabrication on unsigned student drawings or assume that academic approval replaces statutory professional responsibility (Republic Act No. 8495, 1998).

The final system must include pressure relief and independent pressure indication, appropriate high-pressure shutdown, adequate feedwater and low-water protection, safe ignition and flame supervision, emergency fuel shutoff, electrical protection, ventilation, shielding from hot surfaces, safe fuel storage, and an accessible emergency shutdown procedure. The test area must have appropriate fire protection and restricted access. Testing must not proceed if safety devices are unavailable, bypassed, or unverified. Commissioning and pressure testing must be performed by qualified personnel using an approved procedure; this proposal does not certify that any prototype is code-compliant or safe.

#pagebreak()
#align(center)[#heading(level: 1, numbering: none)[REFERENCES]]
#v(8pt)
#set text(size: 9pt)

Abrajano, R. M. C., Gaspar, L. A. G., Fabro, G. S. R., Ramos, J. N., & Rabago, R. M. A. (2023). Waste cooking oil disposal practices of selected restaurants in Subic Bay, Olongapo and Zambales. *International Journal of Multidisciplinary: Applied Business and Education Research, 4*(4), 1173–1181. https://doi.org/10.11594/ijmaber.04.04.15

Asmoro, P. T., Usman, D., Hadisantoso, F. S., Nurcahyo, D., & Sopanji, G. S. (2025). Efficiency and electrical power consumption of Prototype-2 gasification stove fueled by used cooking oil. *R.E.M. (Rekayasa Energi Manufaktur) Jurnal, 10*(2), 187–194. https://doi.org/10.21070/rem.v10i2.1779

Anufriev, I. S., Kopyev, E. P., Sadkin, I. S., & Mukhina, M. A. (2021). Diesel and waste oil combustion in a new steam burner with low NOₓ emission. *Fuel, 290*, 120100. https://doi.org/10.1016/j.fuel.2020.120100

Anufriev, I. S., Kopyev, E. P., Alekseenko, S. V., Sharypov, O. V., & Vigriyanov, M. S. (2022). New ecology safe waste-to-energy technology of liquid fuel combustion with superheated steam. *Energy, 250*, 123849. https://doi.org/10.1016/j.energy.2022.123849

Çengel, Y. A., Boles, M. A., & Kanoğlu, M. (2019). *Thermodynamics: An engineering approach* (9th ed.). McGraw-Hill Education.

Chamidy, H. N., Keryanti, K., Amalia, D., Kurniasetiawati, A. S., Jayanti, R. D., & Falahuddin, M. A. (2025). Pengaruh komposisi bahan bakar oli bekas dan minyak goreng bekas terhadap suhu pembakaran pada kompor bertekanan [Effect of used-oil and used-cooking-oil fuel composition on combustion temperature in a steam-pressurized stove]. *Jurnal Serambi Engineering, 10*(3), 13759–13765. https://jse.serambimekkah.id/index.php/jse/article/view/928


Department of Labor and Employment. (2001, December 18). *DOLE Rule 1160: Boiler* (Occupational Safety and Health Standards). Supreme Court E-Library. https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/39869

Department of Labor and Employment. (2005, November 18). *Department Order No. 74-05: Amended Rule 1162.02 of Rule 1160 on Boiler of the Occupational Safety and Health Standards*. Supreme Court E-Library. https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/11/52457

Fernanda, A. S., Mulyadi, Widodo, E., & Akbar, A. (2026). Steam assisted waste oil stove produces high velocity flow. *Indonesian Journal of Innovation Studies, 26*(4). https://doi.org/10.21070/ijins.v26i4.2128

Gad, M. S., Mahfouz, A., & Emara, A. (2021). Spray and combustion characteristics for light diesel/waste cooking oils blended with fuel additives inside an industrial boiler. *Fuel, 286*, 119247. https://doi.org/10.1016/j.fuel.2020.119247

Gaitan, A. D. J. F., Pardilla, K. S., & Porras, A. M. B. (2024). *Pressurized used cooking oil stove* [Undergraduate thesis, Iloilo Science and Technology University]. ISAT U Library Catalogue. https://library.isatu.edu.ph/undergraduate-theses/

Hernady, D., Septian, L., & Chandra, B. (2019). Perancangan, pembuatan, dan pengujian burner dengan bahan bakar oli bekas dan minyak jelantah [Design, manufacture, and testing of a burner fueled by used oil and used cooking oil]. In *Prosiding Seminar Nasional XVIII Rekayasa dan Aplikasi Teknik Mesin di Industri* (pp. TKE-41–TKE-47). Institut Teknologi Nasional Bandung. https://eprints.itenas.ac.id/595/1/35%20TKE%2005%20Perancangan%2C%20Pembuatan%2C%20dan%20Pengujian%20Burner%20Dengan%20Bahan%20Bakar%20Oli%20%20Bekas%20Dan%20Minyak%20Jelantah.pdf


Ho, C. K., Ghurri, A., & Parwata, I. M. (2024). Pengaruh penggunaan cerobong pemanas fuel spray terhadap atomisasi minyak jelantah sebagai bahan bakar dengan atomizer berbasis air-assist [Effect of using a fuel-spray heating funnel on waste cooking oil atomization as fuel with an air-assist atomizer]. *Teknik Desain Mekanika, 13*(3). https://ojs.unud.ac.id/index.php/mekanika/article/view/118504

International Association for the Properties of Water and Steam. (2007). *Revised release on the IAPWS industrial formulation 1997 for the thermodynamic properties of water and steam*. https://www.iapws.org/relguide/IF97-Rev.html

Irawan, I., Budiarto, H., Mubarok, K., & Amandha, Y. N. (2025). Performance evaluation of a steam-assisted incinerator using used oil fuels for diaper waste treatment under natural convection. *Jurnal Polimesin, 23*(3), 258–263. https://doi.org/10.30811/jpl.v23i3.6932

Irawan, I., Mubarok, K., Yusron, R. M., & Annisa, R. (2026). Evaluation of diaper waste combustion efficiency in a steam-pressed oil waste stove-based incinerator with two air intakes. *Jurnal Polimesin, 24*(2), 346–353. https://doi.org/10.30811/jpl.v24i2.8631

Joint Committee for Guides in Metrology. (2008). *Evaluation of measurement data—Guide to the expression of uncertainty in measurement* (JCGM 100:2008). Bureau International des Poids et Mesures. https://doi.org/10.59161/JCGM100-2008E

Joint Committee for Guides in Metrology. (2026). *Evaluation of measurement data—Guide to the expression of uncertainty in measurement: Amendment 1, nonlinearity in measurement models* (JCGM 100:2008/Amd.1:2026). Bureau International des Poids et Mesures. https://doi.org/10.59161/PPDI3267



Lapirattanakun, A., & Charoensuk, J. (2017). Development of porous media burner operating on waste vegetable oil. *Applied Thermal Engineering, 110*, 190–201. https://doi.org/10.1016/j.applthermaleng.2016.08.164

Marwanto. (2025). Pengujian tungku pembakaran berbahan bakar minyak jelantah dengan sistem pemanas awal [Testing of a waste-cooking-oil-fired stove with a preheating system] [Undergraduate thesis, Universitas 17 Agustus 1945 Cirebon]. UNTAG Cirebon Repository. https://eprints.untagcirebon.ac.id/id/eprint/243/


Lefebvre, A. H., & McDonell, V. G. (2017). *Atomization and sprays* (2nd ed.). CRC Press.

Namoco, C. S., Jr., Comaling, V. C., & Buna, C. C., Jr. (2017). Utilization of used cooking oil as an alternative cooking fuel resource. *ARPN Journal of Engineering and Applied Sciences, 12*(2), 435–442. https://www.arpnjournals.org/jeas/research_papers/rp_2017/jeas_0117_5637.pdf

Nur Ichsan, D. A. (2023). *Analisis alat pembakar sampah berbahan bakar oli bekas minyak jelantah dan uap air* [Analysis of a waste burner fueled by used lubricating oil, used cooking oil, and water vapor] [Undergraduate thesis, Universitas Pancasakti Tegal]. UPS Repository. https://repository.upstegal.ac.id/7487/

Pratama, R. A., Iswanto, & Mulyadi. (2025). Analisa pengaruh saluran udara masuk (burner) terhadap temperatur pembakaran pada kompor berbahan minyak jelantah dan oli bekas [Analysis of the effect of burner air-inlet channels on combustion temperature in a stove fueled by used cooking oil and used oil]. *Mekanika: Jurnal Teknik Mesin, 11*(1), 59–70. https://doi.org/10.30996/jm.v11i1.11875


Pugazhvadivu, M., & Jeyachandran, K. (2005). Investigations on the performance and exhaust emissions of a diesel engine using preheated waste frying oil as fuel. *Renewable Energy, 30*(14), 2189–2202. https://doi.org/10.1016/j.renene.2005.02.001

Republic Act No. 8495, Philippine Mechanical Engineering Act of 1998, 10th Cong. (1998). Professional Regulation Commission. https://www.prc.gov.ph/sites/default/files/RA%208495%20Phil%20Mechanical%20Eng%20Act%20of%201998.PDF

Sabeniano, H. L., Rodriguez, S. M. G., Tayas, J. M. V., Rodriguez, R. T., Rodriguez, M. J., Vargas, R. M., Migan, B. J. O., & Calderon, B. (2018). Design and construction of 3-in-1 stove (combination of diesel/vegetable oil, electric, and charcoal). *Asia Pacific Journal of Island Sustainability, 30*(1). https://ejournals.ph/article.php?id=14817

Simpao, F., Estrera, A., Despares, P., & Deluao, J. V. (2026). Experimental study on the use of blended waste oils as TOYA stove fuel: Emission and efficiency analysis. *E3S Web of Conferences, 691*, 02005. https://doi.org/10.1051/e3sconf/202669102005

Sudarno, S., Fadelan, F., Setyatinika, W. A., & Winardi, Y. (2024). The effect of fuel preheating on the performance of used oil fuel stoves. *Journal of Applied Engineering Science, 22*(3), 564–572. https://doi.org/10.5937/jaes0-48185

Sudarno, S., Wahyuni, N. S., & Ramatulloh, A. E. (2025). Optimizing used oil stove performance with various fuel types and preheating systems. *TURBO: Jurnal Program Studi Teknik Mesin, 14*(1), 180–189. https://doi.org/10.24127/trb.v14i1.4106

Susilawati, Zamzami, R., & Buchori, A. S. (2020). The utilization of waste cooking oil (WCO) in a simple stove as an alternative fuel for household scale. *Journal of Physics: Conference Series, 1700*, 012052. https://doi.org/10.1088/1742-6596/1700/1/012052

Turns, S. R. (2012). *An introduction to combustion: Concepts and applications* (3rd ed.). McGraw-Hill.

White, F. M. (2016). *Fluid mechanics* (8th ed.). McGraw-Hill Education.

Wibowo, H., Mustaqim, M., Hidayat, R., Wibowo, A., Farid, A., Willis, G. R., & Yulianto, A. (2023). Pemanfaatan oli bekas sebagai bahan bakar alternatif dalam perancangan tungku pembakar sampah [Use of used oil as an alternative fuel in the design of a waste-burning furnace]. *Jurnal Engineering, 14*(1), 95–106. https://doi.org/10.24905/jureng.v14i1.39

Wibowo, C. T. (2025). Desain rancang bangun tungku pembakaran berbahan bakar minyak jelantah dengan sistem pemanasan awal [Design and construction of a waste-cooking-oil-fired stove with a preheating system] [Undergraduate thesis, Universitas 17 Agustus 1945 Cirebon]. UNTAG Cirebon Repository. https://eprints.untagcirebon.ac.id/id/eprint/280/


Wirawan, I. K. G., Ghurri, A., & Septiadi, W. N. (2017). Effect of pressure and preheating temperature on droplet measure of waste cooking oil. *International Journal of Engineering and Technology, 9*(4), 3253–3258. https://doi.org/10.21817/ijet/2017/v9i4/170904250

Yulianto, A. (2022). *Rancang bangun tungku pembakar sampah dengan bahan bakar oli bekas* [Design and construction of a waste-burning furnace fueled by used oil] [Undergraduate thesis, Universitas Pancasakti Tegal]. UPS Repository. https://repository.upstegal.ac.id/5890/

Zhao, N., Li, B., Chen, D., Ahmad, R., Zhu, Y., Li, G., Yu, Z., Li, J., Wang, E., Yun, S., Yoon, H., Yoon, I., Zhou, Y., Dong, R., Wang, H., Cao, J., & He, J. (2020). Direct combustion of waste oil in domestic stove by an internal heat re-circulation atomization technology: Emission and performance analysis. *Waste Management, 104*, 20–32. https://doi.org/10.1016/j.wasman.2020.01.007

Zuber, M. A., Yahya, W. J., Muthuswamy, S., Abd Razak, I. F., Mohamed Ismail, M. S., & Noge, H. (2026). Experimental investigation of flame stability and the effect of air intake pressure for utilizing sludge palm oil (SPO) in the waste oil burner. *Journal of Renewable and Sustainable Energy, 18*(4), 043104. https://doi.org/10.1063/5.0313229

#pagebreak()
#align(center)[#heading(level: 1, numbering: none)[RESEARCHER VERIFICATION NOTES — NOT PART OF THE SUBMISSION COPY]]
#v(8pt)
The following items remain unresolved because they require decisions, measurements, facility access, or confirmation by the researchers and adviser. They are not findings of the study. Remove this section from the submitted manuscript after each item has been resolved and the corresponding manuscript text has been updated.

1. *Adviser and acknowledgment.* The source draft named Engr. Mark Nino Javier on the title page but thanked Professor Marites A. Merges in its acknowledgment. This revision uses a neutral acknowledgment and retains Engr. Mark Nino Javier as the title-page recipient. Confirm the proper adviser and required acknowledgment wording.
2. *Research-direction approval.* Confirm the revised research title and one-factor experimental hierarchy with the adviser before treating the change as institutionally approved.
3. *Research locale.* Insert the actual fabrication and testing facility after it has been secured. Do not finalize equipment sizing or sourcing until site and utility constraints are known.
4. *WCO supplier.* Select one commercial food establishment, obtain permission, and confirm an adequate traceable quantity of WCO. Do not insert a restaurant name until confirmed.
5. *Treatment temperatures.* Determine $T_1$, $T_2$, and $T_3$ from viscosity-temperature measurements and safe preliminary operation. Do not use the 75/135 °C engine values or 80/90/100 °C sludge-palm-oil values as defaults.
6. *Mass-flow control.* Confirm that the intended delivery arrangement can hold WCO mass-flow rate constant across temperature treatments. If it cannot, revise the test design or the analysis before claiming an isolated temperature effect.
7. *Steam condition and efficiency.* Confirm the steam mass measurement method and a suitable way to establish steam quality or superheat. Do not calculate overall energy efficiency using an assumed dry-saturated condition.
8. *Pressure-equipment safety and statutory review.* Confirm with the DOLE Regional Office whether the proposed closed steam generator is covered by Rule 1160, what permits and inspections are required, and which current code editions apply. A licensed PME must take the responsible charge of mechanical designs and plans and provide the signature/seal required by RA 8495. Establish design pressure, materials, calculations, fabrication controls, inspection, pressure testing, relief devices, and operating procedures before fabrication. No safety-compliance claim should appear before documented approval.
9. *Emissions.* Do not include toxic-fume reduction, complete-combustion, or regulatory emissions claims unless the project includes a calibrated gas analyzer and a defined emissions protocol.
10. *Literature search.* The Philippine literature search is not exhaustive. Search university repositories, theses, conference proceedings, and relevant government or institutional databases before finalizing the novelty/gap statement.
11. *Reference verification.* Verify each reference against the publisher copy and the institution’s required citation style. Bibliographic details and claims attributed to each source should be checked against the actual publication before final submission.
12. *Statistical plan.* Confirm the feasible number of independent trials, treatment randomization, blocking, and statistical procedure with the adviser or statistics consultant after preliminary variance data are available.
13. *Institutional format.* Update page numbers after final formatting and apply any prescribed ERTI/College of Engineering manuscript template, logo, margins, and heading conventions.
