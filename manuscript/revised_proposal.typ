// Revised working manuscript for Project Study 1.
// Source hierarchy: original Draft 0 paper; current verified research direction; source and method audits.
// Content is synchronized incrementally as evidence and decisions are verified.
// Unresolved apparatus/laboratory/adviser-dependent details remain explicitly provisional.
// Visual/layout review authorized by the researcher on 7 December 2026; keep subsequent edits typographic and evidence-based.
// Owner typography direction (7 December 2026): 12 pt Arial Narrow, non-justified paragraphs, and borderless Swiss-style tables with 1 em row/column gutters.
#import "../research/research-contract.typ": feedstock_scope, independent_variable, primary_outcome, secondary_outcome, input_boundary, no_generator_scope, expander_candidate, expander_alternative

#set page(
  paper: "a4",
  margin: 20mm,
  numbering: none,
  header: context align(right)[#text(size: 12pt, fill: luma(100))[PROJECT STUDY 1 | REVISED PROPOSAL]],
  footer: none,
)
// Establish the intended face and size before measuring the capital-O word-space width.
#set text(font: "Arial", size: 12pt, lang: "en", hyphenate: false, top-edge: "ascender", bottom-edge: "descender")
// Typst set-rule arguments cannot consume contextual content directly. Measure in the
// document show-rule context, then apply the resulting absolute length to the document.
#show: document => context {
  let capital_o_width = measure(text()[O]).width
  assert(capital_o_width > 0pt, message: "Capital-O word-spacing measurement must be positive.")
  set text(spacing: capital_o_width)
  document
}
// Keep equation text at the same nominal 12 pt size as the Arial Narrow body font.
// Fractions are forced to display style so numerator and denominator are not compressed.
#show math.equation: set text(font: "New Computer Modern Math", size: 12pt)
#show math.frac: it => math.display(it)
#set par(justify: false, leading: 0.15em, spacing: 0.65em, first-line-indent: 1.15em)
#set heading(numbering: none)
#show heading.where(level: 1): set text(size: 12pt, weight: "bold")
#show heading.where(level: 2): set text(size: 12pt, weight: "bold")
#show heading.where(level: 3): set text(size: 12pt, weight: "bold", style: "italic")
// Borderless Swiss-style tables: whitespace defines the cell grid.
#set table(
  stroke: none,
  column-gutter: 1em,
  row-gutter: 1em,
  inset: (x: 2pt, y: 1pt),
  align: left,
)
// Keep each table row intact across page breaks; repeated headers identify continuations.
#set table.cell(breakable: false)
#set list(marker: "–", indent: 1.2em, body-indent: 0.45em)
#set enum(numbering: "1.")

#align(center)[
  #v(18mm)
  #set par(leading: 1em)
  #text(size: 12pt, weight: "bold")[REPUBLIC OF THE PHILIPPINES] \
  #text(size: 12pt, weight: "bold")[EULOGIO “AMANG” RODRIGUEZ INSTITUTE OF SCIENCE AND TECHNOLOGY] \
  #text(size: 12pt)[Nagtahan, Sampaloc, Manila 1008] \
  #text(size: 12pt, weight: "bold")[COLLEGE OF ENGINEERING]
  #v(25mm)
  #text(size: 12pt, weight: "bold", hyphenate: false)[
    DESIGN, FABRICATION, AND EXPERIMENTAL EVALUATION OF AN INTEGRATED WASTE COOKING OIL-FIRED BOILER–STEAM-EXPANDER SYSTEM: EFFECT OF ATOMIZER-INLET WCO TEMPERATURE ON SHAFT POWER
  ]
  #v(12mm)
  #text(size: 12pt)[A Project Study 1 Proposal]
  #text(size: 12pt)[In Partial Fulfillment of the Requirements for the Course Project Study 1]
  #v(16mm)
  #text(size: 12pt, weight: "bold")[Submitted to:]
  #v(2mm)
  #text(size: 12pt)[Engr. Mark Nino Javier]
  #v(8mm)
  #text(size: 12pt, weight: "bold")[Submitted by:]
  #v(2mm)
  #table(
    columns: (auto, auto),
    align: (right, left),
    column-gutter: 0pt,
    row-gutter: 2pt,
    stroke: none,
    [#align(right)[#text(size: 12pt)[Barotilla,]]], [#align(left)[#text(size: 12pt)[Mark Neil C.]]],
    [#align(right)[#text(size: 12pt)[Dangka,]]], [#align(left)[#text(size: 12pt)[Iman E.]]],
    [#align(right)[#text(size: 12pt)[Enriquez,]]], [#align(left)[#text(size: 12pt)[Ernest Jan G.]]],
    [#align(right)[#text(size: 12pt)[Malgapo,]]], [#align(left)[#text(size: 12pt)[Mark Justin]]],
  )
  #v(16mm)
  #text(size: 12pt)[December 2026]
]
#pagebreak()
#set page(numbering: "i", footer: context align(center)[#text(size: 12pt)[#counter(page).display("i")]])
#counter(page).update(1)

#align(center)[#text(size: 12pt, weight: "bold")[ACKNOWLEDGMENT]]
#v(8pt)
The researchers gratefully acknowledge the guidance of their project adviser and the support of the College of Engineering faculty and staff during the preparation of this proposal. They also thank their families for their encouragement. Any external establishment, laboratory, or personnel who provide material or technical assistance during the study will be acknowledged in the final manuscript after their contributions are confirmed.
#pagebreak()

#context {
  let toc_word_space = measure(text(size: 10pt)[O]).width
  set text(size: 10pt, spacing: toc_word_space)
  outline(title: [TABLE OF CONTENTS], depth: 3, indent: 1em)
}
#pagebreak()
#set page(numbering: "1", footer: context align(center)[#text(size: 12pt)[#counter(page).display("1")]])
#counter(page).update(1)

#align(center)[#heading(level: 1, numbering: none)[CHAPTER I: THE PROBLEM AND ITS BACKGROUND]]

== Introduction

Waste cooking oil (WCO) is a residual liquid produced when edible oils are used repeatedly in household and commercial food preparation. Once discarded, it becomes a waste-management concern; when collected and managed appropriately, it may also serve as a secondary liquid fuel. Its use as a direct-combustion fuel is not automatic. Repeated heating, exposure to food residues, oxidation, water contamination, and storage conditions can change its physical and chemical properties (Awogbemi & Von Kallon, 2024). Of particular importance to a liquid-fuel burner are viscosity, density, moisture, suspended solids, heating value, and flash point. These properties influence pumping, metering, atomization, ignition, combustion stability, and safe operation.

The engineering problem is not simply whether WCO can burn. It is whether a characterized WCO feedstock can be conditioned and delivered at controlled mass flow to a burner and boiler, with the resulting steam expanded through a mechanical prime mover to produce directly measured shaft power. The proposed chain comprises feedstock conditioning, controlled preheating and fuel delivery, atomization and combustion, steam generation, steam expansion, and a brake or dynamometer. The useful output is mechanical power at the expander shaft. #no_generator_scope

Fuel preheating is one potential means of managing WCO viscosity. Increasing temperature can reduce viscosity and may improve flow and spray formation, but it does not guarantee complete combustion, stable operation, or increased shaft output (Khalighi et al., 2025; Lefebvre & McDonell, 2017; Turns & Haworth, 2021). The net effect depends on the characterized feedstock, metering system, atomizer, combustion-air supply, boiler, steam expander, applied load, and safe operating limits. Preheating can also change fuel mass delivery if the metering system is not controlled; a fixed volumetric setting does not necessarily produce a fixed mass flow as temperature and density change (Çengel et al., 2019; Gerhart et al., 2020). The independent variable will therefore be the measured WCO temperature immediately upstream of the atomizer, while fuel mass flow and the other relevant operating conditions are controlled or monitored.

Prior research has already examined WCO preheating, atomization, pressurized combustion, stove performance, and steam production. A 2026 diesel-engine study also examines preheated diesel/WCO blends and reports torque, power, and brake-specific fuel consumption, so the general relationship between preheating and engine performance is not claimed as unexplored (Saputro et al., 2026).

Patent disclosures describe waste-oil-capable external-combustion steam power systems, including systems that identify WCO as a possible fuel (Bassett, 2013; Thillen, 2012). A direct boiler comparator is Ino (2022), Japanese Patent Application Publication No. JP2022141525A, granted as JP7619847B2 in 2025: it identifies waste edible oil and other waste oils as boiler fuels for process-steam generation and discloses steam-heated fuel tanks and lines, fuel circulation and filtration, a temperature-sensor-controlled electric line heater and heater band on the circulation piping, gas-pilot ignition, and substitution with conventional liquid fuel for startup and shutdown. The patent does not report a numerical WCO fuel-temperature setpoint or a controlled, measured atomizer-inlet-temperature series. It is a system disclosure, not an experimental performance study, and does not disclose a steam expander or measured shaft power. An English translation of a Japanese patent application separately describes waste-edible-oil/heavy-oil mixed fuel for a diesel engine or boiler and mentions steam-turbine generation using boiler steam as an alternative; its detailed embodiment is a diesel-generator system, not an experimentally evaluated raw-WCO steam expander (Morimoto et al., 2004).

These disclosures defeat claims that the integrated architecture itself is novel. Thillen (2012) specifically discloses a 120–160 °C liquid-fuel preheater to assist atomization, so the preheating concept itself is also prior art. Their fuel pathways and measurement boundaries differ from the proposed raw-WCO burner/boiler experiment, and the full methods and results of the 2026 diesel-engine article remain inaccessible. The specific experimental question must consequently be bounded by the measured fuel-temperature location, direct shaft measurement, and declared energy boundary rather than by a broad claim of first use.

This study will design, fabricate, and experimentally evaluate an integrated small-scale WCO combustion–steam-expansion system using #feedstock_scope, subject to facility access, budget, professional design review, and regulatory approval. The sole independent variable will be the #independent_variable. Three feasible temperature levels will be selected only after the oil has been characterized and preliminary operation has established a safe and practical range. At each temperature, the same predeclared sequence of brake-load conditions will be applied within the verified safe continuous operating envelope. Fuel mass-flow rate, combustion-air condition, burner and atomizer configuration, the target steam-expander inlet state, and measurement procedure will be held consistent as far as the approved apparatus allows. The target inlet pressure, temperature, and quality where applicable will be maintained within predeclared tolerances; steam mass flow will be measured as a process response and will not be assumed constant.

The primary outcome will be #primary_outcome. The secondary performance outcome will be #secondary_outcome, evaluated at the operating point corresponding to maximum power and across the load map. Its denominator will include #input_boundary. When no external thermal input is supplied, the result will be labelled WCO-to-shaft efficiency if WCO is the sole steady-state fuel or mixed-fuel fuel-to-shaft efficiency if another fuel continues. When external thermal input is supplied, the result will be labelled total-input-to-shaft efficiency regardless of the fuel mix. Startup-only pilot fuel will be reported separately; any co-fuel that continues during steady-state measurement will be included. Supporting measurements will include WCO mass-consumption rate, steam mass flow and state, specific WCO consumption, auxiliary electrical power, combustion-stability indicators, and exhaust-gas temperature.

The expected contribution is a controlled, configuration-specific dataset relating measured WCO temperature immediately upstream of the atomizer to maximum sustained brake/shaft power and system-input-to-shaft performance for the characterized feedstock and tested apparatus. The study will not claim that all WCO streams behave alike, that the system is suitable for industrial or community deployment, or that emissions have been reduced unless separate validated measurements support those claims.

== Theoretical Framework

The study is founded on fluid mechanics, liquid-fuel atomization, combustion stoichiometry, thermodynamics, and rotating machinery. These principles describe how fuel temperature may influence delivery and spray formation, how fuel and air react, how heat is transferred to steam, and how the expander converts steam energy into mechanical shaft work (Çengel et al., 2019; Lefebvre & McDonell, 2017; Turns & Haworth, 2021; Gerhart et al., 2020).

=== Temperature-Dependent Viscosity and Fuel Delivery

Dynamic viscosity ($mu$) describes a fluid’s resistance to shear. For a Newtonian fluid, the ratio of dynamic viscosity to density is kinematic viscosity ($nu$), but that single-value description is not sufficient when the fluid is shear-dependent:

#align(center)[$nu = mu / rho$]

Waste cooking oil can exhibit shear-thinning behavior at low shear rates before approaching a Newtonian plateau (Khalighi et al., 2025). The mechanically relevant property for this fuel-delivery and atomization study is therefore #strong[apparent dynamic viscosity as a function of shear rate and temperature], not a single kinematic-viscosity value. Measure it using a temperature-controlled rotational rheometer in steady-shear, controlled-rate operation. The selected measuring geometry is #strong[coaxial-cylinder (concentric-cylinder/cup-and-bob)], following the general measurement principles of ISO 3219-2:2021 and the device/geometry-selection guidance of ISO 3219-3:2026 (International Organization for Standardization [ISO], 2021, 2026). This is an engineering selection for a liquid oil: the annular sample chamber is suitable for low-viscosity liquids such as oils and is less prone to sample loss than an exposed plate geometry (Anton Paar, n.d.). The laboratory must still select the bob/cup dimensions and gap to suit the instrument torque range, measured particle size after standardized filtration, sample volume, and temperature range. The characterization temperature set must include the actual pump-inlet temperature for the selected pump location, in addition to T1–T3 if distinct; it must check for wall slip, end effects, evaporation, thermal degradation, and inertial/secondary-flow onset. The provider must establish the geometry-specific upper shear-rate limit at each temperature before secondary circulation or turbulence invalidates the laminar viscosity interpretation. Anton Paar (n.d.) cautions that low-viscosity liquids below 100 mPa·s can develop secondary flow/turbulence at high shear in concentric-cylinder systems; its guidance recommends a narrower gap or double-gap cylinder where needed. This is a screening warning, not a universal critical-viscosity threshold. Khalighi et al. (2025) reports one WCO sample reaching 8.25 mPa·s at 372.20 K at the high-speed end of its 10–200 rpm sweep; that result is not transferable to this feedstock or rheometer, but demonstrates why the high-shear validity check cannot be omitted. If secondary flow or turbulence begins within the required circuit shear-rate range, use a validated narrower-gap or double-gap coaxial-cylinder configuration and re-establish its torque and shear-rate envelope; do not report post-onset readings as absolute viscosity. The selected protocol remains coaxial-cylinder geometry. If no validated coaxial-cylinder configuration can cover the required range, the laboratory cannot perform the selected protocol; do not substitute a single-speed spindle or an unvalidated geometry. A different geometry may be considered only after a separate engineering review confirms its shear field, torque/rate range, sample compatibility, and equivalence, and the protocol is revised before testing.

At each characterization temperature (T1–T3 plus the actual pump-inlet temperature for the selected pump location if distinct), equilibrate the sample, apply the same documented pre-shear/rest and thermal-conditioning procedure, then perform a log-spaced increasing and decreasing steady-shear-rate sweep. Record torque, shear stress, rotational speed, calculated shear rate, geometry dimensions, actual sample temperature, sample conditioning, and the complete flow curve; calculate apparent viscosity from $mu_("app") = tau / dot(gamma)$. Repeat independent sample loadings sufficiently to establish measurement repeatability; sweep points within one loading are not independent replicates. Select the shear-rate range from calculations for the actual candidate pump passages, fuel lines, filter, and atomizer using their dimensions and expected flow rates—not from a literature rpm range. Rheometer rpm alone is not a transferable shear rate. If the nozzle's estimated shear range exceeds the rheometer's validated range, do not extrapolate the laboratory curve; supplement it with a suitable high-shear method or a pressure–flow/mass-flow characterization of the actual fuel circuit. Fit a generalized-Newtonian model (for example, Cross or Carreau–Yasuda) only if it describes the measured data over the relevant range; otherwise use bounded interpolation and report the limits. Use the measured flow curve to inform pump selection and pressure-loss calculations, then verify the assembled circuit by measuring pressure and gravimetric mass flow at the actual treatment temperatures. Measure density at the actual pump-inlet temperature and each treatment temperature for pump sizing, gravimetric-to-volumetric flow conversion, and hydraulic calculations; if the pump-inlet temperature coincides with a treatment temperature, do not duplicate the point; if kinematic viscosity is also reported, use that same-temperature density and state the conversion and uncertainty.

A recent WCO study found that dynamic viscosity decreased as temperature increased over 297.73–372.20 K at atmospheric pressure, with shear-thinning at low shear before a Newtonian plateau; the present study will characterize its own feedstock and operating range rather than assume that published values apply (Khalighi et al., 2025).

For steady, fully developed, laminar flow of a Newtonian fluid through a straight circular tube, the Hagen–Poiseuille relationship is:

#align(center)[$Q = (pi D^4 Delta P) / (128 mu L)$]

where $Q$ is volumetric flow rate, $D$ is tube inside diameter, $Delta P$ is pressure drop, $mu$ is dynamic viscosity, and $L$ is tube length. This equation is a Newtonian limiting case, not a general WCO fuel-line model. It may be used quantitatively only where the measured WCO flow curve demonstrates Newtonian behavior over the local shear-rate range and the flow is laminar. For shear-dependent conditions, use the measured constitutive curve in an appropriate non-Newtonian pressure-drop calculation; for the filter and atomizer, whose internal passages and losses may be complex, validate the actual fuel circuit by measuring pressure drop and gravimetric mass flow at each relevant temperature. Fittings, bends, pumps, non-isothermal sections, entrance effects, and the atomizer must not be collapsed into an unverified Hagen–Poiseuille estimate (Gerhart et al., 2020).

For a straight circular tube with steady, fully developed laminar flow, the nominal apparent wall shear rate may be estimated from the mean velocity $V$ and inside diameter $D$:

#align(center)[$dot(gamma)_("app") = 8V/D = 32Q/(pi D^3)$]

For a time-independent shear-dependent fluid, after confirming that the increasing/decreasing rheometer sweeps do not differ beyond the method's repeatability/measurement uncertainty over the relevant range, apply the Rabinowitsch–Mooney correction using the local slope of the measured flow curve (Chhabra & Patel, 2025):

#align(center)[$dot(gamma)_w = ((3n' + 1)/(4n')) dot(gamma)_("app"), quad n' = d ln(tau)/d ln(dot(gamma)_("app"))$]

This correction assumes an incompressible, time-independent fluid with no wall slip in steady, fully developed, laminar, axisymmetric tube flow. For a Newtonian plateau, $n' approx 1$ and the correction reduces to the nominal $8V/D$ value. If the up/down rheometer sweeps differ beyond the method's repeatability/measurement uncertainty at the relevant shear rate, do not apply this correction as though a time-independent constitutive curve had been established; retain the actual-circuit pressure–flow test as the design validation. It is not a direct shear-rate calculation for gear-pump clearances, filters, bends, or atomizer passages; use their geometry-specific analysis or the actual-circuit pressure–flow test. The resulting tube estimate is a basis for selecting rheometer shear-rate coverage, not permission to extrapolate beyond the instrument's validated laminar range (Chhabra & Patel, 2025; Gerhart et al., 2020). Because the fuel-circuit flow is measured gravimetrically, determine WCO density at each actual treatment temperature using a calibrated pycnometer in a temperature-controlled bath (or a validated temperature-controlled density meter). Convert mass flow to volumetric flow using $Q = dot(m)/rho(T)$ before calculating tube shear rate, Reynolds number, or hydraulic quantities. Do not substitute ambient-temperature density for heated WCO.

=== Atomization and Spray Formation

Atomization is the breakup of a continuous liquid stream into droplets. Smaller droplets generally provide greater surface area per unit fuel mass and can improve evaporation and mixing with combustion air. Atomization depends on liquid properties, including density, viscosity, and surface tension, as well as nozzle geometry and the relative motion of the liquid and assisting gas. Dimensionless parameters commonly used to describe these effects include the Reynolds number ($upright("Re")$), Weber number ($upright("We")$), and Ohnesorge number ($upright("Oh")$):

#align(center)[
  $upright("Re") = (rho u D) / mu$
  $upright("We") = (rho u^2 D) / sigma$
  $upright("Oh") = mu / sqrt(rho sigma D)$
]

where $u$ is a characteristic velocity, $D$ is a characteristic length, and $sigma$ is surface tension. For shear-dependent WCO, $mu$ in these groups must be interpreted as apparent dynamic viscosity evaluated at a representative shear rate and temperature; it is not a single constant across the fuel-delivery and atomization system. The groups remain explanatory here because the study does not directly measure droplet size, surface tension, or the local nozzle flow field. In general, viscosity resists deformation and breakup, while inertial forces and gas–liquid interaction can promote it. Preheating may reduce apparent viscosity at a given shear rate and therefore change spray formation. The magnitude and direction of the practical effect must be measured for the selected fuel and atomizer; the study will not infer droplet size or atomization efficiency solely from fuel temperature (Lefebvre & McDonell, 2017).

=== Combustion and Air–Fuel Requirement

The chemical energy stored in WCO is released through oxidation during combustion. For an idealized fuel represented by $C_x H_y O_z$, complete oxidation can be written as (Turns & Haworth, 2021):

#align(center)[$C_x H_y O_z + (x + y/4 - z/2) O_2 -> x C O_2 + (y/2) H_2 O$]

Actual WCO is a mixture of compounds rather than a single pure substance. A theoretical air requirement can be estimated only when a suitable elemental or empirical fuel composition is available. The actual air supplied relative to theoretical air is often expressed by the excess-air ratio, $lambda$ (Turns & Haworth, 2021). In this experiment, the combustion-air setting will be held constant across temperature treatments. No claim of complete combustion, reduced toxic emissions, or regulatory emissions compliance will be made unless appropriate gas-analysis measurements are performed.

=== Steam Expansion and Brake-Shaft Power

Steam is the working fluid that transfers energy from the boiler to the mechanical expander. Its pressure, temperature, mass flow, and, where applicable, quality describe the state and available energy supplied to the expander. These quantities are required to characterize the operating condition and support a thermal balance (Çengel et al., 2019), but steam enthalpy rise is not the final useful output of this study. The final useful output is mechanical power measured at the expander shaft before any generator.

For a rotating shaft, brake power is the product of measured torque and angular speed:

#align(center)[$P_b = tau omega = tau (2 pi N / 60)$]

where $P_b$ is brake/shaft power (W), $tau$ is measured shaft torque (N m), $omega$ is angular speed (rad/s), and $N$ is rotational speed (rev/min) (Çengel et al., 2019). If torque is obtained from a reaction-arm force measurement, the torque is:

#align(center)[$tau = F r_("perp")$]

where $F$ is the calibrated force component perpendicular to the arm and $r_("perp")$ is the measured perpendicular distance from the shaft axis to the force line of action. If a rope-brake arrangement is selected, torque may instead be calculated from the difference between the two measured rope-side forces multiplied by the effective radius, provided the geometry and force units are defined. Louis (2017) documents this force-difference/effective-radius method on a small reciprocating steam engine. Weerasinghe and Hounsham (2017) provide a closer steam-expander measurement precedent: their small-scale test rig used an inline torque transducer, optical pulse encoder, synchronized steam pressure/temperature acquisition, and condensate mass measurement. This supports the measurement approach only; their apparatus, operating conditions, and performance values are not adopted as design targets. The final transducer or brake arrangement will be selected only after the facility, shaft geometry, load range, calibration route, and heat-rejection requirements are verified.

The primary response at each WCO temperature will be the maximum sustained brake power observed across the same prescribed load sweep, considering only operating points that remain within the approved safe continuous envelope. A transient peak, an unstable run, or a point that violates a pressure, temperature, speed, or equipment limit will not be treated as a valid maximum.

=== System-Input-to-Shaft Energy Boundary

System-input-to-shaft efficiency is the ratio of measured brake power to the total energy-input rate crossing the declared system boundary:

#align(center)[$dot(E)_("fuel") = sum_j dot(m)_(f,j) upright("LHV")_j$]
#align(center)[$eta_("input-to-shaft") = (P_b / (dot(E)_("fuel") + dot(E)_("aux") + dot(Q)_("ext"))) times 100%$]

When no external thermal energy is supplied, call the result WCO-to-shaft efficiency if WCO is the sole steady-state fuel, or mixed-fuel fuel-to-shaft efficiency if another fuel continues. If external thermal energy is supplied, call it total-input-to-shaft efficiency regardless of the fuel mix.

The auxiliary boundary will include the external electrical input to the WCO preheater, combustion-air blower, fuel pump, feedwater pump, ignition system, controls, and any cooling-water pump or condenser fan used by the selected expander/condenser arrangement, together with other included process auxiliaries. Real power will be measured over the same time interval as fuel consumption and shaft output rather than inferred from nameplate ratings. If any process auxiliary is mechanically driven from the expander shaft, the shaft measurement plane must be defined so its demand is not counted as useful output: measure net shaft power downstream of the auxiliary takeoff, or quantify and subtract that mechanical auxiliary demand from gross shaft power. Do not count mechanically consumed shaft power as useful output. If recovered combustion heat supplies the preheater, the arrangement will be documented and the energy boundary defined to avoid double counting. Steam-side energy rate, calculated from steam mass flow and the feedwater-to-steam enthalpy rise, may be reported as a supporting thermal-balance quantity; it will not replace direct shaft-power measurement as the useful output.

== Conceptual Framework

The conceptual framework treats measured WCO temperature immediately upstream of the atomizer as the independent variable. The system response is the mechanical output of a steam expander measured directly at its shaft. The feedstock source and preparation, fuel mass-flow target, combustion-air condition, burner/atomizer, target steam-expander inlet state, applied load sequence, and measurement interval are controlled conditions. Actual steam mass flow is a measured process response; actual inlet pressure, temperature, and quality are recorded to verify the common approved state target. The framework represents the proposed causal sequence; it does not claim that the apparatus has already been fabricated or that results have already been obtained.

#table(
  columns: (1.2fr, 0.7fr, 1.5fr),
  table.header(repeat: true, [*Controlled feedstock and operating conditions*], [*Independent variable*], [*System response / dependent variables*]),
  [One traceable WCO source and standardized preparation; fixed burner/atomizer; controlled WCO mass flow and combustion-air setting; common approved steam-expander inlet-state target; identical brake-load sequence and measurement interval. Steam mass flow is measured as a process response.],
  [WCO temperature measured immediately upstream of the burner atomizer at three empirically selected levels: $T_1$, $T_2$, and $T_3$.],
  [*Primary:* maximum sustained brake/shaft power over the safe load sweep. *Secondary:* system-input-to-shaft-efficiency-versus-load map and efficiency at the corresponding maximum-power operating point. *Supporting:* steam mass flow/state, WCO and any co-fuel consumption, specific WCO consumption, auxiliary electrical power, uninterrupted operating duration, flameouts, fuel-feed interruptions, nozzle-clogging events, and exhaust-gas temperature.],
)
#align(center)[#text(size: 12pt, style: "italic")[Table 1. Relationship among controlled conditions, the independent variable, and measured responses.]]

The expected mechanism is that changing atomizer-inlet WCO temperature changes viscosity and may alter fuel delivery and atomization. These changes can influence combustion and heat transfer to the boiler, changing the steam mass flow available at the common approved expander-inlet state target and therefore the torque and speed available at the shaft under an applied load. Actual inlet pressure, temperature, and quality are monitored; they are not treated as independent responses when the run is accepted within the common target tolerance. The net effect on maximum sustained shaft power and system-input-to-shaft efficiency remains an empirical question. The applied brake load is used to map the operating response at each temperature; the same load sequence will be used for all temperature treatments.

== Statement of the Problem

WCO has been investigated in direct-combustion stoves, burners, boilers, and fuel-conversion systems. Prior studies have measured WCO spray and atomization, varied fuel preheating, and examined thermal performance. Saputro et al. (2026) further report preheated diesel/WCO blends tested in a four-stroke internal-combustion engine, with torque, power, and brake-specific fuel consumption as responses. Patent disclosures by Bassett (2013) and Thillen (2012) describe waste-oil-capable external-combustion steam-power architectures, with Thillen expressly identifying WCO among possible fuels. Ino (2022), granted as JP7619847B2 in 2025, separately discloses a boiler using waste edible oil and other waste oils to generate process steam, with steam-heated fuel storage/lines, recirculation and filtration, and sensor-controlled line heating. The patent reports no numerical WCO fuel-temperature setpoint or controlled measured atomizer-inlet-temperature series, and no steam expander or measured shaft power. Thillen's 120–160 °C preheater is a patent design disclosure, not an experimentally validated WCO optimum or a controlled temperature-response result. Accordingly, neither WCO preheating, engine-performance response, nor the general external-combustion steam-power architecture is claimed as new.

The remaining candidate research question is narrower and experimental: for one characterized raw-WCO feedstock used as the burner fuel, how does measured WCO temperature immediately upstream of the atomizer change the empirical shaft-power-versus-brake-load and system-input-to-shaft-efficiency-versus-load maps, including maximum sustained brake/shaft power and the corresponding efficiency, when fuel mass flow, combustion-air condition, burner configuration, and the common brake-load sequence are controlled? The measurement boundary must include every fuel that continues during steady-state operation, all external auxiliary electrical inputs, and any external thermal-energy input crossing the boundary. When no external thermal input is supplied, use WCO-to-shaft or mixed-fuel fuel-to-shaft terminology according to the steady-state fuel mix; when external thermal input is supplied, use total-input-to-shaft terminology. The study will measure torque and rotational speed directly; it will not infer shaft output from steam enthalpy, generator ratings, or electrical output.

The exact integrated raw-WCO external-combustion configuration and controlled atomizer-inlet-temperature/direct-brake-shaft experiment have not been established in the verified accessible source set. The patent disclosures mean that the architecture itself cannot be presented as novel, and the 2026 diesel/WCO engine study means that generic preheating-to-torque/power effects cannot be presented as unexplored. *The researchers establish the bounded gap* from this prior-art comparison: the controlled empirical relationship between measured raw-WCO temperature immediately upstream of the atomizer and directly measured brake/shaft-power performance in the specified external-combustion boiler/steam-expander system, together with synchronized system-input-to-shaft energy accounting. This is a bounded contribution, not a first-ever or national-absence claim. The separate University of Southern Mindanao–Kidapawan City Campus thesis lead remains unauthenticated and is disclosed as an evidence limitation, not treated as proof of absence. If authenticated full text or new verified prior art establishes the same experimental configuration and measurement boundary, the researchers must revise the gap. Facility/expander access, safety, calibration, pilot limits, and budget are separate execution-feasibility gates; they do not determine whether the literature gap exists. An unrelated 2017 Universiti Sains Malaysia project report documents an LPG-fired micro steam engine and rope-brake method; it is a measurement-method precedent, not WCO prior art (Louis, 2017).

== Research Questions

Specifically, the study will seek to answer the following questions:

1. What are the measured physical properties and determined calorific values of the selected single-source WCO after standardized preparation, including density at the actual pump-inlet and treatment temperatures, apparent dynamic viscosity over a shear-rate sweep at T1–T3 and the actual pump-inlet temperature if distinct, moisture content, insoluble-solids content, acid value, gross calorific value (GCV/HHV), elemental hydrogen, basis-explicit as-fired net calorific value (NCV/LHV), and flash point?
2. How do the three measured atomizer-inlet WCO temperature levels change the shaft-power-versus-brake-load performance map and maximum sustained brake/shaft power over the same prescribed load sweep within the verified safe continuous operating envelope?
3. How does steady-state system-input-to-shaft efficiency vary across the common brake-load sequence at each WCO temperature, and what efficiency is measured at each temperature's maximum-power operating point when all steady-state fuel-energy inputs, external auxiliary electrical inputs, and any external thermal input are included?
4. How do the tested temperatures affect supporting indicators, including WCO mass-consumption rate, any co-fuel consumption, specific WCO consumption per unit shaft energy, steam mass flow and state, auxiliary electrical power, uninterrupted operating duration, flameout frequency, fuel-feed interruptions, nozzle-clogging events, and exhaust-gas temperature?
5. Which tested WCO temperature produces the greatest sustained measured shaft power without violating the approved operating limits, and what system-input-to-shaft efficiency is measured at that operating point, using total-input-to-shaft terminology if external thermal energy is supplied?

== Engineering Performance-Mapping Framework

The study does not propose formal null/alternative hypotheses or population-level inference. It is a configuration-specific experimental engineering performance-mapping study. For the tested WCO batch and validated operating envelope, construct empirical maps $P_b = f(T_("in"), L)$ and $eta_("sys") = g(T_("in"), L)$ from synchronized measurements, where $T_("in")$ is the achieved bulk WCO temperature immediately upstream of the atomizer and $L$ is the measured brake-load/torque condition. These maps characterize the apparatus response across temperature and load, identify the highest valid sustained shaft-power point and corresponding system-input-to-shaft efficiency, and define the tested safe operating envelope. The analysis is based on thermodynamic and mechanical balances, independent-run observations, repeatability, measurement uncertainty, and practical differences; it does not infer a population-level effect.

== Objectives of the Study

The general objective of this study is to design, fabricate, and experimentally evaluate a small-scale WCO-fired steam-to-shaft power system by determining how measured WCO preheating temperature immediately upstream of the atomizer affects maximum sustained brake/shaft power and system-input-to-shaft performance.

Specifically, the study aims to:

1. Characterize the relevant physical and thermal properties of one traceable commercial WCO feedstock after standardized settling, filtration, and dehydration.
2. Design and, subject to verified facility access, budget, PME responsibility, and regulatory approval, fabricate an integrated WCO conditioning, controlled fuel-delivery, atomization, combustion, boiler, steam-expander, and brake/dynamometer system.
3. Test the system at three feasible measured atomizer-inlet WCO temperatures selected from the characterized apparent-viscosity flow curves and qualified preliminary operating tests.
4. Apply the same prescribed brake-load sequence at each temperature, measure torque and rotational speed at each valid steady operating point, and construct the shaft-power-versus-brake-load performance map; determine maximum sustained brake/shaft power within the approved continuous operating envelope.
5. Determine WCO mass-consumption rate, steam mass flow and state, specific WCO consumption, auxiliary electrical power, and objective combustion-stability indicators.
6. Calculate steady-state system-input-to-shaft efficiency at each valid brake-load point and construct the efficiency-versus-load performance map, including every fuel that continues during steady-state operation, all included external auxiliary electrical inputs, and any external thermal input crossing the boundary; report the efficiency corresponding to the maximum-power point.
7. Identify the tested temperature that provides the greatest sustained measured shaft power without violating the approved operating limits, and report the associated system-input-to-shaft efficiency and measurement uncertainty.

== Scope and Delimitations

The study will focus on the design, fabrication, and experimental evaluation of one integrated small-scale WCO combustion–steam-expansion system. The experimental fuel will be waste cooking oil obtained from one selected commercial food establishment. The source, collection date, and preparation history will be documented. Household oil and oil from unrelated establishments will not be mixed into the test feedstock. Repeated collections from the same establishment may be combined only under a documented procedure and after the resulting feedstock has been homogenized and characterized.

The sole independent variable will be WCO temperature measured immediately upstream of the burner atomizer. Three temperature levels, $T_1$, $T_2$, and $T_3$, will be selected after feedstock characterization and qualified preliminary operation; fixed numerical values are intentionally not assigned in this proposal. At each temperature, the same prescribed sequence of brake-load conditions will be applied within the verified safe continuous operating envelope. The final steam-expander type, pressure and temperature limits, load range, and test facility will be selected only after equipment inventory, access, budget, professional design review, and regulatory requirements are confirmed.

The primary outcome is maximum sustained mechanical power measured directly at the steam-expander shaft from torque and rotational speed. The secondary outcome is steady-state system-input-to-shaft efficiency at the corresponding maximum-power operating point. Supporting outcomes include steam mass flow and state, WCO mass-consumption rate, specific WCO consumption per unit shaft energy, auxiliary electrical power, combustion-stability indicators, and exhaust-gas temperature. The energy boundary will include WCO chemical-energy input, any co-fuel that continues during the steady-state interval, all external auxiliary electrical input, and any external thermal input crossing the boundary. Startup-only pilot fuel will be quantified and reported separately. When no external thermal input is supplied, use WCO-to-shaft terminology if WCO is the sole steady-state fuel or mixed-fuel fuel-to-shaft terminology if another fuel continues; when external thermal input is supplied, use total-input-to-shaft terminology.

The study will not include an electrical generator, grid connection, or electrical-generation output as the useful performance measure. It will not compare different types of WCO, optimize fuel-air ratio, investigate additives or emulsions, or establish performance for all possible WCO feedstocks. It will not assess commercial-boiler superiority, community-scale deployment, or long-term industrial durability. It will not claim reductions in toxic emissions or compliance with emissions regulations unless a suitable gas analyzer and separate approved measurement protocol are included. The machine may incorporate adjustable preheating, replaceable filtration, controlled fuel delivery, and adjustable air supply as design features, but adaptability to other WCO types will not be claimed as experimentally demonstrated unless those fuels are separately tested. If no safe configuration fits the verified facility and all-in budget, the study will document the feasibility limit rather than compromise pressure-equipment safety, calibration, or measurement validity.

== Significance of the Study

*Mechanical engineering students and researchers.* The study will provide a documented design-and-test approach for a small-scale liquid-fuel combustion, steam-expansion, and direct shaft-power measurement system. It will demonstrate how fuel conditioning, fluid delivery, atomization, combustion, heat transfer, steam expansion, brake loading, instrumentation, and system-input-to-shaft energy accounting must be treated as one engineering chain.

*Faculty and the College of Engineering.* The proposed work may provide a basis for instruction and further laboratory research in thermodynamics, fluid mechanics, combustion, machine design, instrumentation, and experimental methods. Its value will depend on the quality of the final design review, facility confirmation, safety approval, and measured results.

*Prospective WCO source establishment.* The study may provide technical information about the properties and direct-combustion use of the particular WCO stream supplied for the experiment. It will not presume that the establishment should change its existing waste-oil collection or disposal arrangements.

*Future researchers.* The documented operating conditions, fuel characterization, shaft-power measurement chain, energy boundary, and experimental limitations may support later studies on other WCO sources, burner configurations, atomization methods, steam expanders, or fuel-conditioning strategies.

*The wider community.* The work may contribute to discussion of responsible WCO management and secondary energy use. Direct community benefits, environmental improvements, or economic advantages will not be claimed from a laboratory-scale performance test alone.

== Definition of Terms

#table(
  columns: (0.8fr, 3fr),
  table.header(repeat: true, [*Term*], [*Operational definition in this study*]),
  [Auxiliary power input], [Measured real electrical power consumed by supporting equipment included within the declared system boundary, such as the preheater, blower, fuel/feedwater pumps, cooling-water pump or condenser fan if used, ignition, and controls.],
  [Brake/shaft power], [Mechanical power available at the steam-expander shaft before any electrical generator, calculated from measured torque and rotational speed.],
  [Atomizer-inlet WCO temperature], [The bulk temperature of conditioned WCO measured immediately upstream of the atomizer; this is the sole independent variable.],
  [Combustion stability], [Operational continuity assessed using recorded uninterrupted run duration, flameout events, fuel-feed interruptions, and nozzle-clogging events.],
  [System-input-to-shaft efficiency], [The ratio of directly measured brake/shaft power to all steady-state energy-input rates crossing the declared boundary: fuel chemical energy, external auxiliary electrical power, and any external thermal input. When external thermal input is zero, use fuel-to-shaft terminology, with WCO-to-shaft reserved for WCO-only steady-state firing; when external thermal input is nonzero, use total-input-to-shaft terminology.],
  [Maximum sustained shaft power], [The highest valid brake/shaft power maintained during the prescribed load sweep within the approved safe continuous operating envelope; transient peaks and unstable points are excluded.],
  [Lower heating value (LHV)], [The heat released by complete combustion of a unit mass of fuel when product water remains in the vapor state, as determined by an appropriate measurement or justified calculation method.],
  [Specific WCO consumption], [The mass of WCO consumed per unit of measured shaft energy, expressed in kg/kWh when WCO mass flow is in kg/h and shaft power is in kW.],
  [Steam expander], [A reciprocating steam engine or turbine that converts the energy of generated steam into mechanical shaft work; the final type is subject to facility and engineering review.],
  [Steam-generation rate], [The mass of steam generated per unit time, recorded as a supporting thermal-system measurement rather than the final useful output.],
  [Waste cooking oil (WCO)], [Used edible vegetable oil collected after food preparation and selected as the experimental fuel; it excludes engine oil, mineral oil, and unrelated industrial waste oils.],
)


#pagebreak()
#align(center)[#heading(level: 1, numbering: none)[CHAPTER II: REVIEW OF RELATED LITERATURE AND STUDIES]]

This chapter reviews Philippine and international studies published within the ten-year literature window for this proposal (publication years 2016 through 2026, inclusive). The cutoff is applied by publication year, not by month or day; a source dated only by year is eligible when its year is 2016 or later. Philippine literature is presented first because the availability, handling, and conversion of locally generated WCO are central to the project context. The review distinguishes direct burner/steam comparators from studies that provide local feedstock, resource-recovery, or adjacent engineering context. A catalogue record is not treated as evidence of technical findings where the underlying thesis is unavailable.

== Philippine Literature and Studies

The Philippine studies below are grouped by their contribution to the proposed work. The summary emphasizes what each study actually examined and what it cannot establish for this project. Local feedstock, conversion, and policy context are useful, but they are not treated as equivalent to controlled raw-WCO burner experiments.

=== WCO Supply, Feedstock, and Conversion Context

#{
  set text(size: 12pt)
  set table.cell(breakable: false)
  table(
    columns: (1.35fr, 2.25fr, 2.6fr),
  table.header(repeat: true, [*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Abrajano et al. (2023), Subic Bay, Olongapo, and Zambales], [Surveyed WCO disposal practices among 78 restaurants; reported collection routes and disposal behaviour.], [Supports Philippine commercial-WCO supply context; does not characterize fuel or test combustion.],
  [Balaria et al. (2021), Cabanatuan City], [Used interviews and observations to examine restaurant and eatery cooking-oil/grease disposal.], [Shows local disposal-practice variation; does not establish a specific supplier's volume or fuel quality.],
  
  [Magnaye et al. (2023), Batangas State University], [Designed a portable aeration-assisted alkali-transesterification reactor with preheating, synthesis, washing, and polishing stages; reported 97.7% biodiesel yield.], [Local equipment/process integration; produces biodiesel, not raw-WCO burner fuel.],
  
  
  [Magnaye et al. (2024), Batangas State University], [Studied selected WCOs and a kuhol-shell-derived CuO/CaO catalyst; raw oil was filtered/preheated at 55–60 °C before biodiesel conversion.], [Full publisher PDF inspected; 55–60 °C is a biodiesel-preparation condition, not a burner setpoint.],
  [Beron et al. (2024), Mindoro State University MIMAROPA], [Used vacuum-fryer WCO from the Food Innovation Center; applied activated-charcoal filtration and biodiesel processing/characterization.], [Defined local food-processing feedstock; biodiesel pathway, not direct WCO combustion.],
  [Pepito et al. (2026), University of Science and Technology of Southern Philippines], [Evaluated ethanol-derived WCO biodiesel in a forced-draft commercial burner against LPG; reported 19.46% fuel-only thermal efficiency.], [Local burner/WBT comparator; fuel is biodiesel, not raw WCO. Blower electricity is excluded from the reported efficiency; no pressurized steam or shaft output was measured.],
  )
}
#set text(size: 12pt)

=== Philippine Stove, Burner, and Industrial R&D

#{
  set text(size: 12pt)
  set table.cell(breakable: false)
  table(
    columns: (1.35fr, 2.25fr, 2.6fr),
  table.header(repeat: true, [*Study / setting*], [*Method or reported evidence*], [*Relevance and limitation*]),
  [Namoco et al. (2017), Cagayan de Oro], [Modified a commercial pressurized kerosene stove for restaurant-derived WCO; tested kerosene/WCO blends at a stated 30 psi fuel-tank pressure.], [Direct local WCO-stove precedent; 30 psi is fuel pressure, not boiler pressure; no useful-steam measurement.],
  
  
  
  
  [Simpao et al. (2026), University of Southeastern Philippines], [Compared WCO, waste engine oil, and a 50:50 blend in a commercial TOYA stove; assessed WBT performance, combustion, and emissions.], [Recent local raw-WCO burner/WBT study; no WCO temperature factor or steam output. Reported CO values are below the sensor's stated ±100 ppm accuracy, and 15-minute PM samples are not comparable to 24-hour WHO limits.],
  )
}
#set text(size: 12pt)

== International Literature and Studies

International studies provide additional detail on atomization, burner design, steam production, and system energy boundaries.

=== Fuel Conditioning, Atomization, and Burner Design

#{
  set text(size: 12pt)
  set table.cell(breakable: false)
  table(
    columns: (1.35fr, 2.25fr, 2.6fr),
  table.header(repeat: true, [*Study*], [*Method or reported evidence*], [*Relevance and limitation*]),
  
  
  [Gad et al. (2021)], [Examined spray and combustion of light diesel/WCO blends with additives in an industrial boiler combustor.], [Boiler-combustor precedent; blended/additized fuel differs from single-source raw WCO.],
  [Wirawan et al. (2017), Udayana University], [Varied WCO preheater setpoints from 350 to 390 °C at fuel pressures of 3, 4, and 5 bar, then used image analysis to measure spray-droplet size.], [Direct WCO preheating/pressure/atomization precedent; the reported preheater setpoint is not shown to be a measured burner-inlet fuel temperature, and the study reports no water-boiling test, steam output, or system energy balance. Its high setpoints must not be treated as safe operating temperatures.],
  [Hikmah (2022)], [Tested WCO in a pressurized stove; a compressor receiver charged to 5 atm supplied pressurizing/atomizing air, kerosene heated a coil and stabilization chamber, and rotameter/flowmeter settings varied primary air–fuel ratio. Thermocouples recorded burner/flame temperatures and a gas analyzer measured exhaust species.], [Direct pressurized-WCO burner and preheating precedent; measured nozzle/burner temperatures (Tspuyer up to 224 °C) are not controlled WCO-inlet-temperature levels—the factor is AFR. Fuel-tank pressure is not separately reported, and no steam output, full energy balance, uncertainty, or repeatability is reported.],
  [Ho et al. (2024)], [Compared air-assisted WCO atomization with and without a heating funnel; atomization percentage increased from 71.2% to 82.9%.], [Supports heating/atomization relevance; does not establish an optimum or safe burner setpoint.],
  [Asmoro et al. (2025)], [Tested a WCO gasification stove using a water-boiling test; reported 54.4% mean thermal efficiency and 430.1 W electrical consumption separately from fuel-only thermal efficiency.], [Useful energy-boundary comparator: auxiliary electricity is reported but excluded from the WBT efficiency denominator. Its reported fuel-consumption rate conflicts with timed fuel-volume data; it is not a steam/shaft system and its performance values are not design benchmarks.],
  )
}
#set text(size: 12pt)

=== WCO Steam Production and Boiler Performance

#{
  set text(size: 12pt)
  set table.cell(breakable: false)
  table(
    columns: (1.35fr, 2.25fr, 2.6fr),
  table.header(repeat: true, [*Study*], [*Method or reported evidence*], [*Relevance and limitation*]),
  
  [Sudarno et al. (2025)], [Tested a preheated WCO stove; reported 1.697 g/s steam production, 0.213 g/s fuel use, and 54.51% thermal efficiency using an open-vessel water-boiling test.], [Closest WCO/steam-output comparator; compares fuel types, not inlet temperature, and does not establish pressurized delivery or auxiliary-power-inclusive efficiency.],
  [Siricharoenpanich et al. (2026)], [Developed and experimentally tested a burner/furnace and 100 L boiler for mushroom-substrate steaming using 100% used vegetable oil and glycerol/oil blends. Reports a 3 kg water-boiling test, steam-outlet temperature 112–115 °C, 6.0–6.1 m³/min steam flow, and 72.2–73.1% boiler thermal efficiency.], [Direct used-vegetable-oil boiler/steam-output precedent. No boiler pressure is reported; WBT mass totals 6 kg against the stated 3 kg method, enthalpies correspond to 100°C despite 112–115°C reported steam, and the 6.0–6.1 m³/min flow method is unexplained. Blower electricity is excluded from thermal efficiency.],
  
  
  )
}
#set text(size: 12pt)

== Comparative Synthesis

The literature and prior-art records can be compared across five distinct functions:

- *Feedstock and local context:* Philippine surveys and conversion studies establish WCO availability, collection issues, and local valorization pathways. They do not establish the supply quality or properties of the specific commercial source selected for this experiment.
- *Fuel conditioning and combustion:* Full-text studies establish prior art for WCO preheating, atomization, pressurized combustion, and burner performance. Wirawan et al. (2017) varied WCO preheater setpoints and fuel pressure and measured spray-droplet size; Hikmah (2022) measured nozzle/burner/flame temperatures while varying primary air–fuel ratio; Ho et al. (2024) measured the effect of a heating funnel on air-assisted WCO atomization; and Gad et al. (2021) characterized WCO/diesel spray and combustion in an industrial boiler combustor. Saputro et al. (2026) is a close additional comparator: its publisher-indexed abstract and introduction describe D100/B25/B50 tests at 50–80 °C, engine-speed variation, and response-surface optimization of torque, power, and brake-specific fuel consumption. Indexed result snippets show torque evaluated at seven speeds (1600–4000 rpm) and report error bars from three repeated measurements (standard error 0.01–1.3 N·m). The publisher highlights state that B25 at 50 °C matched diesel torque and power. The accessible indexed summary's reported optimum does not align with its stated preheating range, and its other output figures cannot be reconciled from the available method/unit context. The full methods, tables, and figures remain inaccessible; therefore, no numeric optimum, torque, power, or efficiency from this source is adopted or used as a project benchmark. It is an internal-combustion diesel/WCO-blend study, not a raw-WCO external-combustion boiler/steam-expander system. It nevertheless defeats generic claims that preheating WCO-containing fuels has not been linked to torque or power, and that repeated torque measurements or response-surface treatment of blend/preheat/speed are unexplored.
- *WCO boiler and steam production:* Sudarno et al. (2025) reports WCO-stove steam production using an open-vessel water-boiling test. Siricharoenpanich et al. (2026) tests a used-vegetable-oil boiler/steaming system and reports steam outlet conditions, but does not establish the proposed direct shaft measurement. Ino (2022; granted 2025 as JP7619847B2) discloses a boiler using waste edible oil and other waste oils to generate process steam, with steam-based fuel heating, circulation/filtration, a temperature-sensor-controlled electric line heater/heater band, gas-pilot ignition, and conventional startup/shutdown fuel; it reports no numerical fuel-temperature setpoint or controlled measured atomizer-inlet-temperature series and does not disclose an expander or shaft-power measurement. Other WCO/used-oil steam-assisted burners are recorded in the internal gap audit with their measurement and calculation limitations. These sources establish that WCO-related steam production, boiler fuel conditioning, and steam-assisted combustion are prior art; steam generation alone is not the proposed contribution.
- *Steam-to-mechanical power architecture and shaft measurement:* Bassett (2013) discloses a waste-oil electrical-generation system using an external-combustion/steam-power pathway and includes vegetable oils within its waste-oil scope. Thillen (2012) describes an external-combustion steam engine electrical generator and expressly identifies WCO among possible fuels. Morimoto et al. (2004) separately discloses WCO/heavy-oil mixed fuel for a diesel engine or boiler and notes steam-turbine generation from boiler steam as an alternative, but its detailed embodiment is a diesel-generator system and does not establish raw-WCO steam-expander performance. These patent disclosures defeat novelty claims for the general waste-oil/WCO-to-steam-to-mechanical-power architecture; they are not experimental validation of the proposed temperature-response test. Louis (2017) documents an LPG-fired micro reciprocating steam engine tested with a rope-brake dynamometer, force-difference/effective-radius torque calculation, and torque-times-speed brake-power calculation. Weerasinghe and Hounsham (2017) tested small reciprocating and Wankel steam expanders on a table-top dynamometer using an inline torque transducer, optical pulse encoder, synchronized steam pressure/temperature acquisition, and condensate mass measurement; their reheater-based analyzer also demonstrates that wet-steam condition cannot be inferred from pressure and temperature alone. Both are methods precedents only, not WCO-fuel studies or performance targets. Asmoro et al. (2025) separately measures auxiliary electrical consumption in a WCO-related burner system, demonstrating why auxiliary input must be reported rather than ignored.
- *System energy boundary:* The core WCO studies do not demonstrate the exact combination of raw-WCO burner fuel, steam-expander shaft measurement, controlled measured atomizer-inlet temperature, and an energy boundary that includes all steady-state fuels, external auxiliary electricity, and any external thermal input. The proposed study will calculate steady-state system-input-to-shaft efficiency from measured brake power, every fuel-energy input, and active auxiliary electrical input over the same synchronized window; it will not use steam enthalpy or generator output as a substitute for shaft measurement. When external thermal input is absent, use WCO-to-shaft terminology only if WCO is the sole steady-state fuel; if another fuel continues, use mixed-fuel fuel-to-shaft terminology and include its energy rate. When external thermal input is present, use total-input-to-shaft terminology regardless of the fuel mix.

*Research gap and comparative synthesis.* Prior art already includes WCO preheating and atomization, pressurized WCO combustion, WCO-related steam production, a patent disclosure of waste-edible-oil-fired process-steam boiler operation with integrated fuel heating/circulation and sensor-controlled line heating (without a reported numerical fuel setpoint or measured atomizer-inlet-temperature series), preheated diesel/WCO blends linked to engine torque and power, and patent disclosures of waste-oil/WCO-capable external-combustion steam-power architectures. The architecture itself and the generic preheating-to-engine-performance relationship are not novel. The researchers establish the bounded contribution as the controlled empirical relationship between measured raw-WCO temperature immediately upstream of the atomizer and maximum sustained brake/shaft power from the proposed external-combustion boiler/steam-expander system, together with steady-state system-input-to-shaft efficiency under a synchronized and explicitly bounded all-input energy-accounting method covering fuel chemical energy, external auxiliary electricity, and any external thermal input. When external thermal input is absent, use WCO-to-shaft or mixed-fuel fuel-to-shaft terminology according to the steady-state fuel mix; when external thermal input is present, use total-input-to-shaft terminology. The gap is grounded in the documented accessible-source audit; inaccessible and unauthenticated leads are disclosed as evidence limitations. Reopen it only if authenticated exact prior art or a material scope change defeats the distinction. Expander/facility feasibility, safety, calibration, pilot limits, and budget are separate execution gates, not prerequisites for declaring the literature gap. No "first" or national-absence claim is made.

*Additional prior-art and methods records disclosed for transparency, not counted as core RRL.* Ali (2024), Kaushik and Muthukumar (2020), Feri et al. (2025), Gaitan et al. (2024), and the DOST-PCIEERD (2024) project listing provide adjacent WCO-stove, boiler, or burner context with the access limitations recorded in the internal audits. The official UNTAG Cirebon abstracts by Marwanto (2025) and Wibowo (2025) describe WCO-preheated stove theses, but do not establish the proposed shaft-power measurement chain. The separate University of Southern Mindanao–Kidapawan City Campus Churchill C. Lacumbo outline remains unauthenticated and is not cited. The core RRL remains 8 Philippine/local and 7 international pursued studies; the Saputro article is an abstract/introduction-level prior-art comparator, Ino (2022) and the other patent records are patent disclosures, and Louis (2017) is a method source, so none is counted as an additional core RRL study.

*Literature balance.* The core RRL contains 8 Philippine/local and 7 international pursued studies. Only sources with sufficiently inspected technical content and a material role in the core argument are counted; incomplete records, patents, and method-only sources remain separately identified.

#pagebreak()
#align(center)[#heading(level: 1, numbering: none)[CHAPTER III: METHODOLOGY]]

This chapter sets out the planned experimental design, feedstock preparation, system boundary, instruments, procedures, calculations, quality controls, and safety requirements. All fabrication and testing remain planned activities; no experimental results are claimed.

== Research Design

The study will use a quantitative, single-factor experimental design. The independent variable is the measured bulk WCO temperature immediately upstream of the burner atomizer, evaluated at three empirically selected levels designated $T_1$, $T_2$, and $T_3$. At each temperature, the same prescribed sequence of brake-load conditions will be applied to the steam expander within the approved safe continuous operating envelope. The load sweep is an operating procedure used to map the power response; WCO temperature remains the sole research factor.

The primary response for each temperature will be the maximum sustained brake/shaft power observed across valid load points. Steady-state system-input-to-shaft efficiency at the corresponding maximum-power operating point will be the secondary performance response. Supporting responses will include WCO mass-consumption rate, specific WCO consumption, steam mass flow and state, auxiliary electrical power, combustion-stability indicators, and exhaust-gas temperature. All primary calculations will be performed for each independent run from synchronized measurements of torque and rotational speed, fuel mass, auxiliary real power, and any external thermal input crossing the boundary.

A definitive trial will be a separate startup–steady-state–shutdown cycle after the apparatus has returned to documented starting conditions. Repeated readings within one run are not independent experimental replicates. The number of independent runs will be set after pilot operation establishes measurement repeatability, practical constraints, and the uncertainty of the primary measurement chain. No fixed minimum of three or preferred target of five definitive runs is assumed. The present proposal does not include inferential sample-size planning or a population-level hypothesis test. If a future adviser-approved scope explicitly requires population inference, it must be treated as a separate design change with its own independent-run and pilot-data justification; it is not presumed here.

The order of temperature treatments will be randomized where practical to reduce systematic effects associated with warm-up, operator learning, ambient conditions, or progressive equipment fouling. The same characterized WCO batch, preparation procedure, fuel mass-flow target, burner/atomizer configuration, combustion-air setting, steam-expander inlet-state target, and brake-load sequence will be used across treatments as far as practicable. The actual steam mass flow will be measured rather than forced to a common value; actual inlet-state deviations will be recorded against the predeclared target tolerance. Thermal history will also be standardized: use sealed aliquots for independent runs where practical; otherwise record and balance heat/cool cycles and cumulative residence time at each treatment temperature. Test day may be recorded as a block if testing spans multiple days.

== Research Locale and Facilities

The fabrication and test site remains to be selected with the adviser. Before fixing the layout, WCO batch quantity, utility requirements, boiler capacity, and operating procedure, confirm access to adequate ventilation, controlled entry, fire protection, safe fuel storage, electrical protection, and qualified supervision for pressurized steam equipment. Add the approved facility's name and address after confirmation.

== Feedstock Selection and Preparation

=== Feedstock Selection

The experimental feedstock will be waste cooking oil obtained from one selected commercial food establishment. The establishment will be selected based on the availability of a traceable and reasonably consistent WCO stream, permission to collect samples, ability to provide enough oil for all planned trials, and willingness to document relevant source information where known. The researchers will record the establishment, collection date, known original oil type or supplier, approximate usage history if available, and any storage or handling information provided by the establishment.

Oil from households, unrelated restaurants, engine-oil sources, mineral-oil sources, or other industrial waste streams will not be blended into the test fuel. If several collections are required from the same establishment, each collection will be assigned an identifier. Collections may be combined only after their provenance is documented and the composite batch is mixed and characterized using a consistent procedure. Collection, transport, storage, and residue disposal will follow institutional requirements for sample handling, laboratory access, and waste management.

=== Fuel Preparation

1. *Collection and labeling.* Collect the WCO in clean, sealed, compatible containers. Record source, date, batch identifier, and any source information supplied by the establishment.
2. *Settling and preliminary separation.* Allow the collected oil to stand under controlled storage conditions so heavier food residues and settled material can be separated. Decant the oil without transferring the settled solids.
3. *Filtration.* Pass the decanted oil through a documented filtration arrangement selected for the expected solids loading and the fuel-delivery system. Record filter material and nominal rating; the final rating will be selected after preliminary inspection and equipment review rather than guessed in advance.
4. *Dehydration.* Measure moisture and apply a controlled dehydration procedure appropriate to the laboratory facilities. Avoid uncontrolled heating or open heating of oil. Record the procedure and verify moisture after treatment where the test method permits.
5. *Homogenization, aliquoting, and storage.* Mix the prepared fuel batch consistently, label it, and store it in a sealed compatible container to reduce further contamination and moisture uptake. Allocate sealed, labelled aliquots to independent trials where practical; avoid repeatedly heating and cooling the same oil between temperature treatments. If aliquot reuse is unavoidable, record the number of heat/cool cycles and cumulative residence time at each temperature, and standardize that exposure across treatments.
6. *Characterization.* Determine the properties listed below before the experimental temperature levels are finalized.

=== Feedstock Properties to Be Characterized
#v(0.5em)

#table(
  columns: (0.9fr, 1.3fr, 1.8fr),
  table.header(repeat: true, [*Property*], [*Purpose in the experiment*], [*Proposed measurement approach*]),
  [Density at the actual pump-inlet temperature and each candidate treatment temperature (if distinct)], [Converts gravimetric fuel mass flow to volumetric flow for pump sizing and actual-temperature shear-rate, Reynolds-number, and hydraulic calculations.], [Use a calibrated pycnometer in a temperature-controlled bath or a validated temperature-controlled density meter at the actual pump-inlet temperature and each candidate treatment temperature. If the pump-inlet temperature coincides with a treatment temperature, do not duplicate the point. Record sample temperature, calibration, repeatability, and uncertainty; do not substitute ambient-temperature density.],
  [Apparent dynamic viscosity versus shear rate at T1–T3 and actual pump-inlet temperature if distinct], [Establishes the WCO flow curve and temperature dependence relevant to pump, line, filter, and atomizer operation; the pump-inlet point supports pump sizing while T1–T3 inform feasible treatment levels.], [Use temperature-controlled steady-shear rotational rheometry in controlled-rate mode with coaxial-cylinder/concentric-cylinder (cup-and-bob) geometry under ISO 3219-2:2021 and ISO 3219-3:2026 guidance. After a documented pre-shear/rest sequence, run log-spaced increasing/decreasing shear-rate sweeps. Record torque, stress, geometry/gap, rpm, shear rate, apparent viscosity, actual sample temperature, conditioning, repeatability, and calibration. The provider must establish the upper valid laminar shear-rate limit at each temperature; do not substitute a single-speed spindle or unvalidated geometry.],
  [Moisture content], [Checks dehydration effectiveness and identifies water contamination.], [Use Karl Fischer or another validated fats/oils moisture method; confirm sample compatibility with the laboratory.],
  [Insoluble-solids content], [Indicates residual particulate loading relevant to filter and nozzle blockage.], [Use a documented gravimetric method appropriate to fats/oils, with sample conditioning and filtration recorded.],
  [Acid value], [Describes feedstock degradation and helps characterize batch condition.], [Use a validated titrimetric method for fats/oils and report the result on a stated basis.],
  [Gross heating value (HHV)], [Provides the measured gross chemical-energy content of the selected WCO.], [Use oxygen-bomb calorimetry with a method validated by the laboratory for raw WCO; state the reporting basis.],
  [Net calorific value (NCV/LHV)], [Provides the as-fired fuel chemical-energy input used in the steady-state system-input-to-shaft calculation.], [Determine directly only if the laboratory has a validated method suitable for raw WCO. Otherwise calculate from measured GCV/HHV, hydrogen, and moisture on consistent bases; if any result is dry-ash-free, obtain measured ash and convert to dry basis. Record the exact basis, equation, uncertainty, sample preparation, and laboratory method suitability. UK CHPQA Guidance Note 29 v3 is a documented alternative-fuel basis-conversion reference, not a WCO-specific test standard (Department for Energy Security and Net Zero, 2026). Do not label HHV as LHV.],
  [Flash point], [Informs fuel storage/handling risk and the preheating hazard assessment.], [Use a closed-cup method accepted by a qualified laboratory for fats/oils; document its range and applicability. Flash point alone is not a safe maximum operating temperature.],
  [Elemental hydrogen content], [Required with GCV/HHV and moisture to determine NCV/LHV on a consistent basis.], [Use CHN/CHNS/O elemental analysis or another validated method appropriate to WCO; record exact reporting basis and uncertainty. Convert as-received hydrogen to dry basis using measured moisture; if hydrogen is dry-ash-free, obtain measured ash for conversion to dry basis.],
)

The actual laboratory methods, applicable standards, test temperatures, and instrument models will be entered in the final protocol after consultation with laboratory personnel. A literature value for a different WCO sample will not be substituted for a measurement of the study feedstock. During preliminary operation, verify whether preheating changes moisture content or causes measurable mass loss between the supply reservoir and the atomizer. Compare representative moisture measurements of the conditioned reservoir fuel and a safely collected, cooled atomizer-inlet sample at each proposed temperature treatment. The WCO mass-flow rate and NCV/LHV used together in the energy-input calculation must represent the same fuel stream and measurement plane. If moisture is unchanged within measurement uncertainty and downstream gravimetric verification confirms delivery equivalence, the conditioned-batch NCV/LHV may be paired with the reservoir mass-loss rate. If moisture changes materially, use the atomizer-inlet sample to determine the matching as-fired NCV/LHV and use the post-preheater mass-flow rate or a reconciled mass balance that accounts for removed water. Do not pair reservoir mass loss with a different downstream fuel basis without correction. This moisture check is a measurement-quality control, not an additional independent variable.

== System Description and Experimental Boundary

The proposed system will comprise the following functional stages: (1) WCO storage and conditioning for settling, filtration, and dehydration; (2) controlled preheating and fuel delivery; (3) a burner and atomizer with controlled combustion-air supply and ignition; (4) a boiler/steam generator that transfers combustion heat to water; (5) a steam expander, either a reciprocating engine or a turbine selected after facility and engineering review; and (6) a brake or dynamometer that applies load and measures shaft torque and speed. The final useful output is mechanical power at the expander shaft. No electrical generator is included.

For proposal-level apparatus planning, the leading candidate is a #expander_candidate coupled to a mechanical reaction-arm brake/dynamometer with a calibrated force sensor and an encoder or tachometer. This is a provisional architecture preference, not a selected or available unit: a reciprocating expander is favored because its comparatively lower speed and higher shaft torque are more amenable to direct mechanical loading and low-range torque measurement than a small high-speed #expander_alternative. The #expander_alternative remains an alternative only if a verified available unit offers a better documented steam, shaft-load, measurement, safety, and cost envelope. The final expander and brake will be selected from actual facility inventory and supplier data; no pressure, steam rate, speed, torque, shaft-power rating, or dimensional specification is assumed in this proposal. Once a candidate is verified, its continuous operating map will set the allowable load range, and the boiler/burner thermal design will be derived from that steam demand and the characterized WCO rather than from an arbitrary target output.

#table(
  columns: (0.85fr, 1.15fr, 1.9fr),
  table.header(repeat: true, [*Stage*], [*Function*], [*Key measurements or controls*]),
  [Fuel conditioning], [Prepare one traceable WCO batch using standardized settling, filtration, and dehydration.], [Batch ID, density, viscosity, moisture, solids, acid value, HHV/LHV, flash point.],
  [Preheating and delivery], [Bring WCO to the treatment temperature and deliver it to the atomizer at controlled mass flow.], [Measured atomizer-inlet temperature, WCO mass-flow rate, auxiliary electrical input.],
  [Combustion], [Atomize and burn WCO with controlled air supply.], [Air-flow setting, flameout and interruption events, exhaust-gas temperature.],
  [Boiler/steam generation], [Transfer combustion heat to feedwater and supply steam to the expander.], [Feedwater condition, boiler pressure/temperature, steam mass flow and state.],
  [Steam expansion], [Convert steam energy into mechanical work at the output shaft.], [Expander inlet condition, rotational speed, shaft torque, applied brake load.],
  [Brake and data system], [Apply repeatable load and record operating variables for performance calculation.], [Calibrated torque/force and speed measurements, time base, fuel mass, auxiliary real power.],
)

The fuel-energy boundary will include the measured WCO chemical-energy input and any other fuel that continues during the steady-state interval. Startup-only pilot fuel will be quantified separately; if pilot or co-fuel continues during the measurement interval, its energy rate will be included. The electrical boundary will include the measured real power consumed by the preheater, combustion-air blower, fuel pump, feedwater pump, ignition, controls, any cooling-water pump or condenser fan used by the selected arrangement, any separate induced-draft/exhaust fan or other powered draft-control device, and any atomizing-air compressor/booster used by an air-assisted atomizer. Do not double-count a fan already included as the combustion-air blower. If compressed air is supplied by a facility utility, quantify and allocate its energy input using a utility meter or documented compressor energy per delivered volume together with measured atomizing-air flow; if it cannot be metered or allocated, disclose that exclusion and do not describe the result as complete system-input-to-shaft efficiency. The useful output is measured brake/shaft power before a generator. Steam mass flow and thermodynamic state will be measured as supporting variables for system characterization and energy-balance checks. If recovered heat is used to preheat the fuel, the arrangement will be documented and the energy boundary defined to avoid double counting. No external thermal utility may be supplied to feedwater or another process stream without measurement. If feedwater is heated by an external thermal utility, auxiliary steam is injected, or another thermal source crosses the system boundary, quantify its net thermal-energy rate over the same steady-state interval and include it in the denominator; report total-input-to-shaft efficiency. An electrically powered heater located inside the declared boundary is not an external thermal input: include its measured real electrical consumption once in the auxiliary-power sum and do not add its delivered process-side heat duty to $dot(Q)_("ext")$. If no external thermal utility or injected thermal stream crosses the boundary, document that $dot(Q)_("ext")=0$ and apply WCO-only or mixed-fuel terminology according to the steady-state fuel mix.
For any external thermal source, quantify the net energy transferred across the boundary rather than relying on supply temperature or equipment rating alone. For feedwater heated by an external thermal utility, use a calibrated heat meter or calculate the heat delivered from the measured feedwater mass flow and enthalpy rise across the external heater, with synchronized pressure/temperature measurements and the feedwater state measured immediately before heating: $dot(Q)_("ext") = dot(m)_("fw") (h_("after") - h_("before"))$. For an indirect steam/thermal-utility heater, the utility-side balance may instead be used: $dot(Q)_("ext") = dot(m)_("u") (h_("supply") - h_("return"))$, with the return/condensate state measured. Use only one side of a given heat transfer; do not add both the receiving-stream enthalpy rise and the utility-side enthalpy drop. If the external heater is electrically powered and its measured real electrical consumption is already included in the external auxiliary-power sum, count that electrical input once and do not also add the same heater's process-side heat duty to $dot(Q)_("ext")$. For auxiliary steam injected directly into the process, measure its incoming mass flow and thermodynamic state and include its mass and enthalpy consistently in the same boundary balance relative to a declared reference state; do not count the same stream again as a separate heat rate. Synchronize this measurement with the brake-power, fuel, and auxiliary-power window. If the net thermal input cannot be quantified by a suitable heat meter or measured flow/state data, do not use that configuration when reporting total-input-to-shaft efficiency.

== Variables and Operational Measurements
#v(0.5em)

#table(
  columns: (0.7fr, 0.9fr, 2.4fr),
  table.header(repeat: true, [*Variable role*], [*Variable*], [*Operational definition / treatment*]),
  [Independent], [Atomizer-inlet WCO temperature], [Three measured levels ($T_1$, $T_2$, $T_3$) measured immediately upstream of the atomizer; selected from feedstock characterization and qualified preliminary operation.],
  [Primary dependent], [Maximum sustained brake/shaft power], [Highest valid torque-times-speed power maintained over the prescribed brake-load sweep within the approved safe continuous operating envelope.],
  [Secondary dependent], [System-input-to-shaft efficiency], [Measured brake/shaft power divided by every steady-state energy-input rate crossing the boundary: all fuel chemical-energy rates, included external auxiliary real power, and any external thermal input, evaluated at the corresponding maximum-power operating point. Apply WCO-to-shaft or mixed-fuel fuel-to-shaft terminology only when external thermal input is zero; otherwise use total-input-to-shaft terminology.],
  [Supporting dependent], [WCO mass-consumption rate], [Gravimetric mass rate of WCO delivered at the atomizer-inlet measurement plane. Reservoir mass loss may substitute only after preliminary testing confirms no material preheater loss and downstream gravimetric verification establishes delivery equivalence; account for return flow, leakage, and fuel retained outside the weighed system.],
  [Supporting dependent], [Specific WCO consumption], [WCO mass-consumption rate divided by brake/shaft power, reported in kg/kWh when units are consistent.],
  [Supporting dependent], [Steam mass flow and state], [Measured steam mass rate and the pressure, temperature, and quality/superheat condition needed to characterize the expander inlet.],
  [Supporting dependent], [Auxiliary electrical power], [Measured real electrical power of every included process auxiliary during the same steady-state interval as fuel consumption and shaft output, including separate induced-draft/exhaust or draft-control fans if used.],
  [Supporting dependent], [Combustion stability], [Uninterrupted operating duration, number of flameouts, number and duration of fuel-feed interruptions, and number of nozzle-clogging events per trial.],
  [Supporting dependent], [Exhaust-gas temperature], [Measured at a fixed, documented location in the exhaust path.],
  [Controlled], [Fuel source, preparation, and thermal history], [Same selected establishment, homogenized batch, and standardized preparation process; use sealed aliquots where practical and standardize/record heat-cool cycles and cumulative residence time at each temperature.],
  [Controlled], [Fuel mass-flow rate], [Same predeclared WCO mass-flow target delivered at the atomizer inlet for all temperatures, within an allowable deviation established from controller repeatability and measurement uncertainty; independently verified by a downstream gravimetric measurement at or near the atomizer inlet.],
  [Controlled], [Combustion-air supply], [Same prescribed combustion-air flow setting or verified air-to-fuel operating condition for all treatments.],
  [Controlled], [Furnace draft/combustion-chamber pressure (if draft-controlled)], [Maintain and record the manufacturer/PME-approved draft or pressure band across treatments; if the design requires negative draft, verify it remains within the approved range. If not draft-controlled, document the combustion-chamber and exhaust arrangement.],
  [Controlled], [Atomizing-air supply (if air-assisted)], [Hold atomizing-air pressure and flow at the same predeclared settings across temperature treatments; record actual values. If the selected atomizer is not air-assisted, mark this control not applicable and document the atomizer type and fuel/nozzle pressure.],
  [Controlled], [Burner and atomizer], [Same physical configuration, nozzle, orientation, fuel/nozzle pressure strategy, and control settings; if air-assisted, retain the same atomizing-air settings.],
  [Controlled], [Boiler water level], [Maintain and record the manufacturer-approved operating band; the independent low-water cutoff must remain functional throughout operation.],
  [Controlled], [Boiler operating pressure], [Maintain and record the manufacturer/PME-approved operating band; the independent high-pressure limit must remain functional throughout operation.],
  [Controlled], [Steam-expander inlet state], [Maintain the same approved target pressure and temperature, and quality where applicable, within predeclared tolerances; record actual values and deviations. Measure steam mass flow as a process response rather than assuming or forcing a common flow rate, unless the selected expander requires a separate fixed-flow operating constraint.],
  [Controlled], [Expander exhaust/backpressure condition], [If a condenser is used, hold and record exhaust/condensing pressure and cooling-water inlet temperature/flow; if atmospheric exhaust is used, document the fixed unobstructed discharge arrangement and ambient pressure.],
  [Controlled], [Brake-load sequence], [Same predeclared sequence of load points and stabilization criteria at each temperature.],
  [Controlled], [Measurement interval], [Same steady-state measurement duration and trial procedure for all treatments.],
)

== Research Instruments
#v(0.5em)

#table(
  columns: (1fr, 1.1fr, 1.9fr),
  table.header(repeat: true, [*Instrument / equipment*], [*Measurement or function*], [*Minimum requirement*]),
  [Calibrated temperature sensors (e.g., thermocouples or RTDs)], [WCO immediately upstream of the atomizer, heater outlet, exhaust gas, feedwater, boiler steam outlet, expander inlet, and condenser cooling-water inlet/outlet if a condenser is used.], [Range and accuracy suitable for the application; where boiler outlet and expander inlet are separate planes, provide separate calibrated measurements; one set may serve both only when the same physical plane is established. Document sensor location and response time.],
  [Calibrated pressure gauges/transducers and barometer (as required)], [Boiler steam-outlet and steam-expander inlet pressure (separately if distinct), expander exhaust/condenser backpressure, furnace draft/combustion-chamber pressure if draft-controlled, relevant fuel/air pressures, atomizing-air pressure if selected, and local atmospheric pressure for gauge-to-absolute conversion.], [Use absolute pressure for steam-property calculations; if gauge pressure is used, record simultaneous local atmospheric pressure and convert using $p_("abs") = p_g + p_("atm")$. If a condenser produces subatmospheric exhaust pressure, use an absolute-pressure or suitably ranged vacuum transducer. When boiler outlet and expander inlet are separate planes, measure both; one sensor set may serve both only if the same physical plane is established. Retain independent rated pressure indication and overpressure protection.],
  [Independent high-pressure limit switch/controller], [Automatic fuel/heat-input shutdown on excessive boiler pressure.], [Use a sensing/control path independent of the normal operating pressure controller; fail safe to fuel shutoff. The trip setting and reset procedure must be determined by the approved boiler design, applicable code, and licensed PME; function-test before firing.],
  [Low-range differential-pressure manometer/transducer (if draft-controlled)], [Furnace draft or combustion-chamber pressure relative to the room/ambient.], [Range and resolution suitable for the manufacturer's/PME-approved draft band; verify zero, location, and response; stop on loss/reversal of required draft.],
  [WCO reservoir on load cell with variable-speed positive-displacement metering pump (candidate)], [Continuous fuel delivery with gravimetric mass-loss feedback and independent verification.], [Pump compatible with WCO viscosity, temperature, and pressure; calibrate across treatment conditions and isolate the load cell from vibration.],
  [Brake/dynamometer with calibrated torque transducer or reaction-arm force sensor], [Apply controlled load and measure shaft torque.], [Suitable torque/load range; provisional instrument-performance target of 1% of measured value or better; calibration traceability; known perpendicular arm geometry if force-based; secure mounting; and adequate brake heat rejection. Final arrangement is subject to facility and design review.],
  [Tachometer or rotary encoder], [Measure expander shaft speed synchronously with torque.], [Calibrated/verified speed range; provisional instrument-performance target of 1% of measured value or better; adequate resolution; and a common time base with torque and other channels.],
  [Air-flow measurement device], [Combustion-air supply.], [Calibrated and suitable for the selected flow range.],
  [Atomizing-air pressure/flow measurement device (if air-assisted)], [Atomizing-air supply, distinct from combustion air.], [Calibrated pressure and flow ranges; log actual values and hold the predeclared settings constant across treatments. If facility air is used, obtain a metered or validated compressor-energy allocation for the delivered volume.],
  [Feedwater measurement device], [Feedwater mass supplied and inlet condition, including external preheating if used.], [Calibrated flow or gravimetric measurement; record thermal state at the boundary.],
  [Boiler water-level gauge/indicator and independent low-water cutoff], [Boiler water inventory and low-water safety trip.], [Use pressure/temperature-rated indication suitable for the boiler; independently verify the low-water cutoff and fail-safe fuel shutdown before each firing sequence. Do not rely solely on the feedwater pump or PLC control loop.],
  [Thermal-energy measurement (if an external thermal utility is supplied)], [External thermal utility or directly injected auxiliary steam crossing the system boundary; excludes an electrically powered heater already accounted for by measured real power.], [Measure utility mass/flow and thermodynamic states or use a suitable calibrated heat meter to quantify net thermal input over the same steady-state interval. Do not add an electrically powered heater's delivered heat duty to $dot(Q)_("ext")$ when its real electrical input is already included in the auxiliary-power sum.],
  [Cooling-water flow measurement device (if condenser used)], [Condenser cooling-water flow.], [Calibrated flow measurement; record inlet/outlet temperature and keep the cooling-water condition consistent across treatments.],
  [Steam mass-flow meter or validated condensate collection/mass-balance arrangement], [Steam mass flow entering the expander and, when calculating a boiler-only water-side balance, the main steam flow leaving the boiler.], [Measure expander-inlet flow downstream of any calorimeter sample takeoff at or immediately upstream of the expander inlet, or validate a mass balance to that plane. For a boiler-only water-side balance, obtain or reconcile the main-steam flow leaving the boiler and account for every stream and inventory change between the boiler outlet and expander inlet. If condensate is collected after the expander, demonstrate complete capture and account for losses/retained inventory.],
  [Steam-quality / condition measurement equipment], [Steam state at the boiler outlet for a boiler-only water-side balance, and at the expander inlet for expander characterization; determine wet-steam dryness fraction at each plane where it is required.], [For any plane where wet/two-phase steam is possible and enthalpy is required, take a representative sample at or immediately upstream of that plane, downstream of components that change the state; document sampling location and intervening pressure drop/heat loss. Use a validated calorimeter or alternative; accept throttling data only when its outlet is measurably superheated. If the boiler outlet and expander inlet are the same physical plane, one valid state measurement may serve both; otherwise do not substitute the quality/enthalpy measured at one plane for the other.],
  [True-power analyzer], [Real electrical power and energy consumed by the preheater, combustion-air and any separate induced-draft/exhaust blowers, pumps, ignition, controls, and any atomizing-air compressor/booster.], [Measure real power/energy over the same interval as shaft output for every included process auxiliary, including cooling equipment, powered draft-control equipment, and atomizing-air compression if used; do not double-count a blower already listed as the combustion-air blower. Account for power factor and non-sinusoidal loads rather than using nameplate ratings.],
  [Calibrated mass balance and synchronized data logger], [Fuel mass, auxiliary energy, timing, and sensor recording.], [Consistent time base and stored raw records for every independent run.],
  [Elemental-analysis report or external laboratory service (if required)], [Dry-basis hydrogen and, where needed, dry-basis ash for the selected LHV/NCV basis conversion.], [Use a method and reporting basis suitable for WCO; no assumed hydrogen value. Availability and cost must be confirmed before finalizing the method.],
  [Fuel-characterization laboratory instruments or external service (including temperature-controlled rotational rheometry and bomb calorimetry)], [Apparent dynamic-viscosity flow curves at T1–T3 and actual pump-inlet temperature if distinct; moisture, insoluble solids, acid value, GCV/HHV, and flash point.], [Use coaxial-cylinder/cup-and-bob as the selected rheometer geometry under ISO 3219-2:2021 and ISO 3219-3:2026 guidance; confirm geometry, torque range, particle-size/gap compatibility, shear-rate coverage, temperature control, calibration, and raw-WCO method suitability. Report the complete flow curve and uncertainty, not one arbitrary rpm value.],
  [Calibrated density measurement system (pycnometer with temperature-controlled bath or validated temperature-controlled density meter)], [WCO density at each candidate treatment temperature for conversion of gravimetric mass flow to volumetric flow.], [Measure at the actual sample temperature with traceable calibration; report temperature, repeatability, and uncertainty. Ambient-temperature hydrometer readings are not a substitute.],
  [Exhaust temperature sensor], [Supporting exhaust temperature.], [Fixed and documented measurement location.],
  [Calibrated ambient CO monitor or qualified work-environment measurement service], [Safety monitoring of combustion-related workplace exposure during indoor or near-occupied commissioning/testing where warranted by the risk assessment.], [Use a calibrated instrument and an OSH-approved sampling plan; compare results with applicable exposure limits. This is a safety control, not an emissions-performance outcome.],
  [Gas analyzer (only if emissions are added as an approved outcome)], [Concentrations of specified exhaust species.], [Calibrated analyzer and sampling protocol; not assumed available or included in the core study.],
)

Provisional measurement-performance targets are a scale/accuracy of 1% of measured value or better for both torque and rotational speed. PNS/BAFS PABES 302:2020 lists a 1% minimum scale of accuracy for torque and rotational speed in four-wheel-tractor testing and includes a Prony brake among its dynamometer options. PNS/BAFS 397:2024 provides an adjacent method precedent for calibrated dynamometer testing under stabilized conditions, but its scope is agricultural/biosystems reciprocating internal-combustion engines and it does not prescribe torque or speed accuracy values (Bureau of Agriculture and Fisheries Standards [BAFS], 2020, 2024). Neither standard is directly applicable to a steam expander; these are provisional project targets, not compliance claims. Instrument accuracy is not the same as combined measurement uncertainty. Prepare a separate uncertainty budget for the complete torque/speed chain, including calibration, resolution, repeatability, drift, alignment, effective-arm geometry, and synchronization, and propagate it through brake power and efficiency. If the selected instruments cannot meet the provisional target, report their actual performance and determine whether the smallest practically meaningful treatment effect remains resolvable before finalizing the trials.

Louis (2017) documents a small reciprocating steam engine tested with a rope-brake dynamometer, using measured force difference and effective radius to calculate torque and then torque and rotational speed to calculate brake power. This is a method precedent, not a specification for the present apparatus. The final measurement chain may use an inline torque transducer or a calibrated reaction-arm force sensor, depending on verified equipment access and the approved mechanical design. Instrument models, ranges, serial numbers, calibration dates, stated accuracies, and mounting geometry will be recorded in the final laboratory protocol. The presence of an instrument on this proposed list does not mean it has already been acquired or calibrated.

== Experimental Procedure

=== Phase 1. Design Review and Safety Approval

1. Prepare the system diagram, preliminary heat balance, fuel-delivery concept, steam-expander/brake measurement plan, instrumentation plan, and proposed operating envelope.
2. Establish the thermal sizing basis from verified facility and expander data. Obtain the actual expander steam-consumption/operating map and allowable inlet/exhaust states; establish the steam-flow range from that evidence rather than a predetermined shaft-power target. Calculate boiler water-side duty from the complete boiler control-volume balance at the boiler-outlet plane, including material outlets and inventory changes. Determine required fuel input from measured as-fired NCV/LHV and documented, applicable burner/boiler performance data; size the burner, combustion-air supply, and heat-transfer arrangement using validated supplier/design methods. Iterate these calculations with the WCO pump, preheater, filter, atomizer, auxiliary loads, and exhaust/cooling arrangement. Do not insert generic boiler efficiency, arbitrary pressure, steam rate, heat duty, burner rating, or dimensions. Keep all numerical values provisional until actual equipment, feedstock properties, and qualified review are available.
3. Obtain adviser review and engage a licensed Professional Mechanical Engineer (PME) to take the responsible charge required for mechanical designs and plans under Republic Act No. 8495, Sections 33(a) and 35. Confirm the prototype's classification, permit pathway, and inspection/testing requirements with the DOLE Regional Office under Rule 1160 before finalizing the design or beginning fabrication.
4. Confirm the fabrication and test location, available utilities, ventilation, fire protection, emergency shutdown arrangements, access controls, and safe discharge routes for steam-expander exhaust, boiler safety-valve relief, blowdown, and vents. The responsible PME/manufacturer must review discharge piping, supports, drainage, termination, and any backpressure imposed on relief devices.
5. Finalize the boiler, expander, brake, materials, pressure ratings, controls, and test procedure only after the safety review. No improvised welded tank will be treated as an acceptable pressure vessel. Do not assume that an existing trainer may be retrofitted without manufacturer, PME, and institutional approval.

=== Phase 2. Feedstock Collection and Characterization

1. Secure permission from one selected commercial food establishment and collect the WCO using clean, labeled, compatible containers.
2. Record source information and collection history. Assign a batch identifier to each collection.
3. Apply the same settling, filtration, dehydration, homogenization, and storage procedure to the experimental batch.
4. Measure WCO density at the actual pump-inlet temperature and each candidate treatment temperature using a calibrated pycnometer in a temperature-controlled bath or a validated temperature-controlled density meter; record the actual sample temperature, calibration, repeatability, and uncertainty. Also measure apparent dynamic-viscosity flow curves at T1–T3 and the actual pump-inlet temperature if distinct, moisture, insoluble solids, acid value, GCV/HHV, elemental hydrogen, and flash point using documented laboratory methods. For rheology, use a temperature-controlled rotational rheometer in steady-shear controlled-rate mode, with coaxial-cylinder (cup-and-bob) geometry as the selected measurement geometry under ISO 3219-2:2021 and ISO 3219-3:2026. At each characterization temperature (T1–T3 plus the actual pump-inlet temperature if distinct), equilibrate the sample, apply a consistent documented pre-shear/rest protocol, and run log-spaced increasing/decreasing shear-rate sweeps. Record torque, shear stress, rotational speed, shear rate, geometry/gap, actual sample temperature, sample conditioning, repeatability, and calibration. Confirm the gap against measured residual particle size and check for wall slip, end effects, evaporation, and thermal degradation. The selected protocol requires valid coaxial-cylinder measurement across the required range. If the laboratory cannot provide it, do not book that service or substitute a single-speed viscosity number. Consider another geometry only after a separate engineering review validates its shear field, torque/rate range, sample compatibility, and equivalence, and the protocol is revised before testing. Determine GCV/HHV calorimetrically and derive as-fired NCV/LHV from measured hydrogen and moisture on consistent bases, with measured ash if a dry-ash-free result must be converted; use direct NCV only if the laboratory confirms a validated raw-WCO method. Record exact reporting bases and method suitability.
5. Calculate the expected shear-rate ranges in the candidate pump passages and circular fuel lines from their dimensions and expected flow rates. For a straight circular tube under steady, fully developed laminar flow, calculate the nominal apparent wall shear rate as $dot(gamma)_("app") = 8V/D = 32Q/(pi D^3)$ and apply the Rabinowitsch–Mooney correction $dot(gamma)_w = ((3n' + 1)/(4n')) dot(gamma)_("app")$, where $n' = d ln(tau)/d ln(dot(gamma)_("app"))$ is the local slope of the measured flow curve. Use this only while the assumptions of steady, fully developed, laminar, axisymmetric tube flow hold. Determine pump-clearance, filter, and atomizer ranges from manufacturer geometry, suitable geometry-specific analysis, or direct pressure–flow characterization; do not assign the tube formula to those components. Compare these ranges with the measured rheometer flow curves. Fit a Cross or Carreau–Yasuda generalized-Newtonian model only when residuals and parameter identifiability support it; otherwise use interpolation only within the measured range. If the nozzle range exceeds the rheometer's validated range, do not extrapolate the laboratory curve; use a suitable high-shear method or use the actual-circuit test to establish the high-shear pressure–flow response. #strong[Regardless of rheometer coverage, validate the assembled pump/filter/line/nozzle circuit at each candidate treatment temperature before combustion trials.] In an approved, enclosed non-ignition test arrangement, measure WCO density at the actual pump-inlet temperature and each test temperature using a calibrated pycnometer or validated density meter, then measure nozzle-inlet WCO temperature, pump speed, pump-discharge and nozzle-inlet pressure, filter pressure drop, and gravimetric WCO mass flow over a timed interval. Use one predeclared pump-speed control rule to maintain the same target WCO mass flow within tolerance; record the pump speed and pressure required to achieve it. If air-assisted atomization is used, hold and record atomizing-air pressure/flow separately. Reconcile reservoir mass loss with any return/leak/catch flow so the measured mass rate represents fuel delivered to the nozzle. Do not conduct a heated-oil spray test without a qualified enclosure, ventilation, fire-protection, and professional safety review. Use the measured rheology and circuit results to select pump capacity, pressure margin, and three feasible atomizer-inlet WCO temperatures. Apply a predeclared separation rule to each adjacent pair of achieved treatment levels:
   #align(center)[$Delta T_("ij") > U_(Delta T,95) + (C_(95,i) + C_(95,j))/2$]
   where $Delta T_("ij")$ is the absolute difference between the measured mean atomizer-inlet temperatures for adjacent levels $i$ and $j$; $U_(Delta T,95)$ is the expanded 95% uncertainty of that difference from measurement components not already represented in the within-level bands, such as residual calibration, resolution, drift, and covariance terms; and $C_(95,i)$ is the full width of the 95% within-level band of achieved steady-state temperature for level $i$. Exclude repeatability and within-window control variation from $U_(Delta T,95)$ when those components are already represented in $C_(95,i)$; do not count any uncertainty component twice (use an empirical 2.5th–97.5th percentile band or a justified distribution model; for an approximately normal distribution, this is $3.92 s_i$). The rule requires the adjacent treatment bands to remain separated after measurement uncertainty is accounted for; it is an operational resolution check, not an inferential significance test. If the criterion is not met, widen the treatment spacing or improve the measurement/control system before definitive trials. Calculate the bands from the same stable operating windows used for the outcomes, excluding startup and transitions. Select a temperature sensor with suitable range, resolution, calibration, and response for the chosen levels. Flash point alone must not be treated as the maximum safe preheat temperature; the final operating envelope must be established through the qualified PME/process-safety review, considering vapor generation, hot surfaces, oxygen ingress, ignition sources, pressure, and material compatibility.

=== Phase 3. Instrument Calibration and Preliminary Operation

1. Check the calibration status and operating range of the temperature, pressure, mass, flow, timing, electrical, torque/force, and rotational-speed instruments.
2. Calibrate or verify the torque/force measurement chain over the intended load range. For a reaction arm, measure the perpendicular distance from the shaft axis to the force line of action; for a rope brake, document the effective radius and both force channels. Verify zero, tare, alignment, mounting stiffness, and repeatability. Calibrate or verify the tachometer/encoder and synchronize its time base with torque, fuel mass, and auxiliary power.
3. Select and calibrate a continuous fuel-mass-flow control arrangement. The candidate arrangement is a WCO-compatible variable-speed positive-displacement pump with a gravimetric weigh tank on an isolated frame, thermal standoff, and flexible low-force hose connections. Avoid an unaccounted return/bypass flow to the weighed reservoir. Estimate mass-flow rate from a filtered slope of the recorded mass-versus-time signal over a predeclared moving window; do not drive the controller from a noisy instantaneous derivative. Log raw mass, timestamps, filtered flow estimate, setpoint, and pump command. Independently verify delivered mass gravimetrically at or as close as safely practicable to the atomizer inlet over timed steady-state intervals at each treatment temperature and operating pressure. During pilot operation, compare moisture in the conditioned reservoir fuel with a representative atomizer-inlet sample at each temperature treatment; use the matched post-preheater flow/LHV basis if the difference exceeds measurement uncertainty. Set the allowable deviation before definitive trials from demonstrated repeatability, measurement uncertainty, and the smallest practically meaningful treatment effect; record the basis and every out-of-tolerance interval.

For initial pump selection, compare variable-speed external-gear and progressing-cavity positive-displacement pumps against the measured WCO flow curve, temperature, solids loading, suction conditions, required mass-flow range, and the suppliers' documented operating envelopes. Use the current PIP REEP006:2020 pump-selection guidance as a framework; the available edition record confirms that it is current and supersedes the 2013 edition, but the full 2020 text has not been reviewed, so no clause-level requirement is attributed to it (Intertek, n.d.). Select the pump only from current manufacturer curves and written confirmation of viscosity/temperature compatibility, stable minimum speed, cold-start torque, materials/seals, NPSH, and volumetric performance at the actual fluid conditions. Provide an independently sized, manufacturer-approved pressure-relief path that protects the pump and downstream circuit against blocked discharge; do not use the relief path as normal flow control. Any relief opening or unmetered return during an accepted steady-state interval invalidates that run. Do not assume a standard domestic burner pump is suitable: the Danfoss BFP 11 L3L is specified for kerosene/light oil, with a 1.3–12.0 cSt viscosity range, 7–15 bar pressure range, and 0–70 °C media temperature, not as a WCO-rated pump (Danfoss, n.d.). Gravimetric mass-flow measurement, not pump rpm or theoretical displacement, is the accepted fuel-flow measurement.
4. Confirm that the combustion-air supply, feedwater inlet condition, boiler water level, steam-expander inlet pressure/temperature/quality target, and brake/dynamometer load can be held at the prescribed settings. Steam mass flow must be measurable across the expected operating range and is recorded as a process response, not presumed constant. Confirm that the brake can safely reject the absorbed mechanical energy over the intended load sweep.
5. Conduct preliminary operation under qualified supervision to confirm stable operation, measurement synchronization, and a safe continuous operating envelope. Use these trials to refine the three temperature levels and the common load sequence, and to establish quantitative steady-state acceptance criteria before definitive trials. The protocol must identify the monitored channels, stabilization/dwell window, allowable within-window variation and trend for each channel, and treatment of out-of-tolerance points. Base the limits on demonstrated controller repeatability, instrument uncertainty, system response, and the approved operating envelope; apply the same criteria across treatments and load points. Do not invent numerical thresholds before the actual equipment and pilot data are available. Do not include commissioning runs as independent experimental replicates unless the approved protocol explicitly defines them as such.
6. Confirm the steam measurement arrangement and the method for determining steam state or quality at the expander inlet before using steam properties in any supporting energy-balance calculation. The sample point must be at or immediately upstream of the expander inlet, downstream of any pressure-reducing/control components that alter the state; document intervening heat loss and pressure drop. Ensure the steam mass-flow measurement is downstream of the sample takeoff, or quantify and subtract the sample flow from an upstream meter. For a boiler-only water-side energy balance, separately determine the main-steam state at the boiler outlet; if wet/two-phase steam is possible there, establish quality at that plane with a suitable validated method. If the boiler outlet is the same physical plane as the expander inlet, document the shared plane and one valid state measurement may serve both. Otherwise, do not substitute expander-inlet enthalpy or quality for boiler-outlet enthalpy or quality.

=== Phase 4. Controlled Experimental Trials

1. Prepare the system for a trial and verify that the boiler water-level indication and independent low-water cutoff, independent high-pressure limit/shutdown, safety interlocks, pressure-relief devices and their unobstructed safe discharge paths, overspeed protection where required, brake cooling, and emergency shutdown functions are operational. Confirm that a low-water trip fails safe and shuts off fuel.
2. Select the assigned, labelled WCO aliquot and treatment level. Use an aliquot with the prescribed prior heat/cool history; avoid repeated cycling between treatment temperatures. Record aliquot ID, number of prior cycles, and cumulative hot-hold time. Set the WCO preheater and measure actual temperature immediately upstream of the atomizer.
3. Use the validated fuel-delivery controller to maintain the prescribed WCO mass-flow target; independently verify and record actual gravimetric mass flow, combustion-air supply, fuel/nozzle pressure, furnace draft/combustion-chamber pressure if draft-controlled, and feedwater/steam-expander inlet conditions, any external thermal-utility or injected-steam input crossing the boundary, and expander exhaust/backpressure. Record electrically powered heater consumption through the true-power analyzer rather than as $dot(Q)_("ext")$. Use absolute pressure for steam-property calculations; if gauge pressure is used, record local atmospheric pressure simultaneously and convert to absolute pressure. If a condenser is used, also record cooling-water flow and inlet/outlet temperatures. Record deviations from every controlled setting.
4. If the selected atomizer is air-assisted, set and verify the predeclared atomizing-air pressure and flow before ignition; keep these settings fixed across temperature treatments and distinguish this stream from combustion air. If it is not air-assisted, document the atomizer type and fuel/nozzle pressure strategy. Ignite and operate the burner according to the approved standard operating procedure. Startup-only pilot fuel and startup-only electrical energy, if used, will be measured and reported separately. The preferred primary measurement window begins after pilot fuel is shut off and WCO-only steady state is reached. If any pilot/co-fuel continues during the steady-state interval, its mass flow and traceable as-fired heating value will be measured, its rate/composition held fixed across treatments, and its chemical-energy rate included in the denominator; the outcome will be labelled mixed-fuel fuel-to-shaft efficiency when no external thermal input is supplied, or total-input-to-shaft efficiency when external thermal input is supplied.
5. Allow the system to reach the predetermined steady-state condition and verify the predeclared acceptance criteria before starting the measurement interval. The monitored channels must include the actual WCO atomizer-inlet temperature and mass flow, combustion-air supply, boiler steam-outlet pressure and temperature, expander-inlet pressure and temperature (separately if the planes differ), furnace draft if controlled, expander exhaust/backpressure, condenser cooling-water conditions if used, and the torque/speed and auxiliary-power signals at the selected load point. Apply the predefined dwell window, variation bands, and trend limits; exclude startup, load-change transitions, and out-of-tolerance periods. Record the start and end of the accepted steady-state measurement interval.
6. Apply the same predeclared brake-load sequence at each WCO temperature. After each load change, allow the system to restabilize and reapply the same acceptance criteria before collecting data. At each valid load point, record shaft torque, rotational speed, WCO mass consumed, fuel/nozzle pressure, furnace draft/combustion-chamber pressure if draft-controlled, auxiliary real power, atomizing-air pressure/flow if applicable, steam mass flow entering the expander (or validated/reconciled to that plane) and expander-inlet state; also record boiler-outlet steam pressure, temperature, flow, and quality when wet/two-phase steam is possible and a boiler-only water-side balance is calculated, expander exhaust/backpressure, condenser cooling-water flow and temperatures if applicable, exhaust temperature, and stability events. Maintain each point long enough to satisfy the predeclared stabilization and measurement windows; do not treat a transient peak or an out-of-tolerance interval as sustained shaft power.
7. Record blowdown, venting, pressure-relief discharge, leakage, condensate not recovered, fuel-feed interruptions, flameouts, nozzle-clogging events, brake temperature, and any departure from the approved operating envelope.
8. Determine the maximum sustained brake/shaft power for the temperature treatment from the valid load points. Calculate system-input-to-shaft efficiency at the corresponding maximum-power point using synchronized fuel, external auxiliary electrical, and any external thermal-energy inputs crossing the boundary.
9. End the test using the approved shutdown and depressurization procedure. Allow the apparatus to return to the defined starting condition, including boiler water inventory and thermal condition, before the next independent trial. Randomize temperature order where practical and repeat the full independent cycle for the approved number of runs.

=== Phase 5. Data Screening and Analysis

1. Check recorded data for missing values, sensor faults, timing inconsistencies, leaks, interruptions, deviations from controlled conditions, brake overheating, and unmeasured fuel or auxiliary inputs.
2. Calculate torque, shaft power, maximum sustained shaft power, fuel-energy input rate, auxiliary power, any external thermal-energy input rate, system-input-to-shaft efficiency, specific WCO consumption, steam mass flow, and supporting steam-side energy rate for each independent run.
3. Summarize the individual run values and measurement uncertainty by temperature and load point. Plot shaft power against brake load and system-input-to-shaft efficiency against load; identify the maximum valid sustained power for each temperature.
4. Compare the three tested temperature conditions descriptively using individual independent-run results, complete shaft-power/load curves, repeatability, measurement uncertainty, and absolute/percentage differences. Do not apply inferential tests or make population-level significance claims under this proposal.

== Proposed Research Implementation Schedule

The following is an indicative, relative 12-week implementation sequence for planning after the required facility and host-access arrangements have been secured. Week 1 is the first authorized week of project execution; it is not tied to a calendar month or a fixed semester date. The sequence is conditional on written facility access, an approved technical-service or host arrangement, a feasible cost within the project ceiling, and the required professional, institutional, and regulatory approvals. The schedule does not authorize outreach, expenditure, fabrication, pressure testing, or operation.

#table(
  columns: (0.9fr, 2.5fr, 3.8fr),
  stroke: none,
  column-gutter: 0.8em,
  row-gutter: 0.65em,
  inset: (x: 3pt, y: 4pt),
  align: left,
  table.header([*Period*], [*Planned work package*], [*Output / completion gate*]),
  [Week 1], [Finalize the host-specific test scope under the written access/service agreement; confirm available apparatus, utilities, supervision, operating envelope, and itemized cost.], [Confirmed host-specific test plan and cost baseline within the approved ceiling.],
  [Weeks 2–3], [Collect the permitted WCO batch, document its provenance, prepare it consistently, and complete the required feedstock characterization.], [Traceable batch record and laboratory results using methods confirmed as suitable for raw WCO.],
  [Weeks 4–5], [Finalize the detailed apparatus and measurement design using verified facility data and measured feedstock properties; complete qualified PME, institutional, and applicable regulatory review.], [Approved design basis, operating envelope, safety documentation, and required permits/permissions before fabrication or modification.],
  [Weeks 6–8], [Procure or fabricate only the approved components; complete installation, inspection, pressure-equipment acceptance, and supervised commissioning as applicable to the selected host arrangement.], [Documented inspection/acceptance and commissioning records; unresolved safety or compliance items stop progression.],
  [Week 9], [Calibrate or verify the selected instruments; validate the fuel circuit in an approved non-ignition arrangement; conduct qualified preliminary operation and establish the final steady-state and trial acceptance criteria.], [Traceable calibration/verification records, validated measurement chain, and predeclared pilot-based trial protocol.],
  [Weeks 10–11], [Conduct the controlled WCO-temperature trials using the common brake-load sequence and the approved independent-run protocol; record deviations and synchronized measurements.], [Complete raw-data records for every accepted run, with exclusions and deviations documented.],
  [Week 12], [Screen and reduce the data; calculate shaft power and system-input-to-shaft efficiency; evaluate repeatability and measurement uncertainty; interpret and document the findings.], [Auditable calculations, performance maps, uncertainty summary, limitations, and research report.]
)

The week ranges are planning estimates, not measured task durations or guaranteed completion dates. The schedule begins only after facility access and the required host arrangement are secured; the external facility/MOA process may extend the pre-start period and is not included in the 12 weeks. The published ITDI MOA processing estimate recorded in the facility-feasibility issue is a schedule risk that must be reconfirmed with the provider. Each phase is a hold point: if access, cost, feedstock characterization, design review, permits, inspection, calibration, or safe operating conditions are not achieved, dependent work must pause and the schedule must be revised rather than compressed or bypassed. The number and duration of definitive experimental runs will be set from pilot repeatability, measurement uncertainty, and practical constraints; Week 11 is therefore provisional.

== Data Reduction and Calculations

=== Shaft Torque and Rotational Speed

For a calibrated torque transducer, use its corrected torque reading after applying the documented zero and calibration corrections. For a reaction-arm arrangement:

#align(center)[$tau = F r_("perp")$]

where $F$ is the calibrated force component perpendicular to the arm (N) and $r_("perp")$ is the measured perpendicular distance from the shaft axis to the force line of action (m). For a rope-brake arrangement with two measured rope-side forces:

#align(center)[$tau = (F_1 - F_2) r$]

where $F_1$ and $F_2$ are the calibrated force readings (N) and $r$ is the effective brake radius (m). Use only the equation that matches the final brake geometry. The force and radius measurement uncertainties will be included in the torque uncertainty.

=== Brake/Shaft Power

Brake/shaft power will be calculated for each synchronized torque and speed observation:

#align(center)[$P_b = tau omega = tau (2 pi N / 60)$]

where $P_b$ is brake/shaft power (W), $tau$ is torque (N m), and $N$ is rotational speed (rev/min). Power in kW is obtained by dividing watts by 1000. For each load point, calculate instantaneous power from matched torque and speed samples, then average those instantaneous values over the predeclared steady-state interval. Do not multiply separately averaged torque and speed when both fluctuate, because the mean of their product need not equal the product of their means. If synchronized samples are unavailable, document the approximation and its effect on uncertainty. The measurement refers to mechanical power at the expander shaft before any generator; generator electrical output is outside the study boundary.

=== Maximum Sustained Shaft Power

For each temperature treatment, maximum sustained shaft power is the highest valid steady-state brake-power value observed across the prescribed load sequence within the approved safe continuous operating envelope. Points affected by instability, protection-device activation, equipment-limit exceedance, sensor fault, or unmeasured interruption will be excluded with a documented reason. A transient peak will not be treated as sustained output. The steady-state duration, dwell window, monitored channels, allowable variation/trend limits, and out-of-tolerance rules will be fixed during qualified preliminary operation before definitive trials, using pilot repeatability, instrument uncertainty, system response, and the approved operating envelope.

=== WCO Mass-Consumption Rate and Specific Consumption

WCO mass-consumption rate will be determined gravimetrically:

#align(center)[$dot(m)_("WCO") = (m_("initial") - m_("final")) / t$]

where the masses are the measured fuel-supply masses before and after the interval and $t$ is the measurement time. The reservoir mass-loss rate may be used as the atomizer-inlet WCO mass flow only after preliminary checks show no material moisture/volatile loss across the preheater and a downstream gravimetric check confirms delivery equivalence. If material loss occurs, use the measured post-preheater/atomizer-inlet mass flow or a reconciled mass balance for the removed stream. The LHV basis must match the fuel condition at the selected mass-flow plane. Any return flow, leakage, or fuel remaining in a non-weighed part of the system must also be considered.

Specific WCO consumption will be calculated as:

#align(center)[$upright("SFC")_("WCO") = dot(m)_("WCO") / P_b$]

Express mass flow in kg/h and brake power in kW to obtain kg/kWh. If the measured mass rate is in kg/s, multiply it by 3600 to convert to kg/h before dividing by brake power. If other time or power units are used, convert them consistently to kg/kWh. Preserve the raw mass/time observation and the unit conversion in the calculation record. If additional fuel continues during steady-state operation, its consumption and energy rate will also be reported; WCO-specific consumption will not be misrepresented as total fuel consumption.

=== Lower Heating Value and Reporting Basis

The bomb-calorimeter result will be reported as gross calorific value (GCV/HHV) with its stated moisture and reporting basis. Lower calorific value (NCV/LHV) will be determined using a laboratory-validated method appropriate for the tested WCO. Where the laboratory confirms that the basis conversion in CHPQA Guidance Note 29, Version 3, is applicable and the required measured inputs are available, the candidate conversion is (Department for Energy Security and Net Zero, 2026):

#align(center)[$upright("GCV")_("dry") = upright("GCV")_("ar") times 100 / (100 - m_("ar"))$]
#align(center)[$upright("GCV")_("dry") = upright("GCV")_("daf") times (100 - A_("dry")) / 100$]
#align(center)[$H_("dry") = (H_("ar,total") - 0.1119 m_("ar")) times 100 / (100 - m_("ar"))$]
#align(center)[$H_("dry") = H_("ar,comb") times 100 / (100 - m_("ar"))$]
#align(center)[$H_("dry") = H_("daf") times (100 - A_("dry")) / 100$]
#align(center)[$upright("NCV")_("dry") = upright("GCV")_("dry") - (2.442 times 8.936 times H_("dry")) / 100$]
#align(center)[$upright("NCV")_("ar") = upright("NCV")_("dry") times (100 - m_("ar")) / 100 - 2.442 times m_("ar") / 100$]

where $A_("dry")$ is dry-basis ash in mass percent, $m_("ar")$ is as-received moisture in mass percent, $H_("dry")$ is dry-basis hydrogen in mass percent, $H_("daf")$ is dry-ash-free hydrogen in mass percent, $H_("ar,total")$ is as-received total hydrogen including hydrogen in moisture, and $H_("ar,comb")$ is as-received hydrogen already corrected to exclude moisture-bound hydrogen. Use the first GCV conversion when GCV is reported as received, the second when it is reported dry-ash-free, and the reported value directly when it is already on a dry basis. For as-received hydrogen, first confirm the laboratory's reporting convention: use the moisture-hydrogen subtraction equation when the result includes hydrogen in water, and the simpler conversion only when the laboratory has already excluded moisture-bound hydrogen. For an air-dried/as-analysed hydrogen result, use the moisture content of that analytical sample in the correction. If hydrogen is already dry-basis, use it directly; if dry-ash-free, use the ash conversion. The factor 0.1119 is the mass fraction of hydrogen in water (2.016/18.015), and the subtraction must not be applied twice. The 2.442 term is the latent heat of vaporization of water at 25 °C, expressed in MJ/kg water; GCV and NCV must be expressed in MJ/kg to match this constant. The laboratory must confirm the exact basis of each reported value before conversion. This guidance is a calculation reference, not a WCO-specific fuel-testing standard. If the method is not applicable or the hydrogen/moisture data are unavailable, use a laboratory-reported LHV or another justified WCO-appropriate method. Do not substitute HHV for LHV, mix dry and as-received bases, or use an assumed hydrogen content. Report the method, basis, inputs, and uncertainty with every LHV value.

=== Fuel-Energy Input Rate and Auxiliary Power

The steady-state fuel-energy input rate will be calculated as:

#align(center)[$dot(E)_("fuel") = sum_j dot(m)_(f,j) upright("LHV")_j$]

where $j$ indexes every fuel consumed during the steady-state interval, including WCO and any pilot/co-fuel. Use a laboratory-reported as-fired NCV/LHV determined by a validated method, or calculate it from measured GCV/HHV, hydrogen, moisture, and ash on consistent bases; any cited co-fuel value must be traceable and appropriate to the fuel's as-fired basis. For WCO, the mass-flow rate and NCV/LHV paired in this sum must represent the same fuel condition at the atomizer-inlet measurement plane, unless pilot verification demonstrates that conditioned-reservoir values are equivalent within measurement uncertainty. Startup-only pilot fuel will be reported separately and excluded from the steady-state denominator only when it has ended before the measurement window; any fuel that continues during the window must be included. When mass flow is in kg/h and NCV/LHV is in MJ/kg, the product is MJ/h and must be divided by 3.6 to obtain kW. When mass flow is in kg/s, the product is MJ/s (MW) and must be multiplied by 1000 to obtain kW. Convert every fuel-energy rate, auxiliary-power term, and shaft-power term to the same power unit before calculating efficiency.

External auxiliary electrical input will be the sum of measured real power for each included device:

#align(center)[$dot(E)_("aux") = sum_i P_("aux,i")$]

The devices included in the boundary will be identified before testing. Real power will be measured with a suitable true-power analyzer during the same interval as torque, speed, and fuel mass measurements. Nameplate ratings will not be substituted for measured electrical input.

=== System-Input-to-Shaft Efficiency

The general system-input-to-shaft efficiency expression includes all steady-state fuel-energy input, external auxiliary electrical input, and any external thermal-energy input crossing the boundary. When no external thermal input is used, the thermal-input term is zero, but all active auxiliary electrical inputs remain in the denominator. The fuel-qualified reporting label identifies the steady-state fuel mix; it does not exclude auxiliary electricity from the calculation:

#align(center)[$eta_("input-to-shaft") = (P_b / (dot(E)_("fuel") + dot(E)_("aux") + dot(Q)_("ext"))) times 100%$]

When external thermal energy is absent, name the result WCO-to-shaft efficiency if WCO is the sole steady-state fuel, or mixed-fuel fuel-to-shaft efficiency if another fuel continues and its energy rate is included. When external thermal energy is supplied, name the result total-input-to-shaft efficiency regardless of the fuel mix. Efficiency will be calculated at the maximum-power operating point for each temperature treatment; values across other load points may also be reported as supporting operating maps. All terms must be expressed in consistent power units. Here $dot(Q)_("ext")$ is the measured rate of external thermal energy crossing the system boundary and is zero when no external thermal input is used. When $dot(Q)_("ext")=0$, the result is the defined steady-state system-input-to-shaft efficiency; when external heat is supplied, include it in the denominator and label the result total-input-to-shaft efficiency. An unmeasured external thermal input invalidates the efficiency calculation.

=== Steam Mass Flow and Supporting Steam-Side Enthalpy Balance

Steam mass-flow rate entering the expander will be calculated from a calibrated meter at or immediately upstream of the expander inlet, or from a validated mass balance that reconciles the measurement plane to the expander inlet:

#align(center)[$dot(m)_s = m_s / t$]

If steam is fully condensed and weighed after the expander, collected condensate may represent expander steam flow only after complete capture is demonstrated and leakage, drains, venting, and changes in line/boiler inventory are reconciled; the mass balance must establish equivalence to expander-inlet flow. If a calorimeter sample branch is used, place the main-flow measurement downstream of the sample takeoff or measure and subtract the sample mass over the same interval. Apply the same measurement boundary to all trials. Feedwater, condensate, blowdown, venting, leakage, and changes in boiler water inventory will be recorded for the water mass balance.

For a preliminary steam-side enthalpy-rise indicator relative to the boiler-feedwater state, the following may be calculated:

#align(center)[$dot(E)_("s,rel") = dot(m)_s (h_s - h_("fw"))$]

where $h_s$ is steam specific enthalpy at the measured expander-inlet pressure, temperature, and quality or superheat condition, and $h_("fw")$ is feedwater specific enthalpy immediately before entering the boiler. This is a net feedwater-to-expander-inlet enthalpy-rise indicator; it reflects the measured state after any intervening steam-line pressure drop or heat loss and is not a boiler-only heat-transfer rate. Use steam mass flow in kg/s and enthalpy in kJ/kg to obtain kW; if mass flow is recorded in kg/h, divide kJ/h by 3600.

*This expression is not a general boiler heat-transfer rate.* It is valid as the simplified water/steam enthalpy-rise rate only when steady boiler inventory and the measured water balance establish that feedwater mass flow equals expander-inlet steam flow within measurement uncertainty, with blowdown, vents, drains, leaks, and other outlets negligible. When any additional outlet stream is material, use the complete boiler water/steam control-volume balance:

#align(center)[$dot(Q)_("water") = dot(m)_("bo") h_("bo,out") + sum_k dot(m)_k h_k - dot(m)_("fw") h_("fw") + dot(U)_("boiler")$]

Here $dot(m)_("bo")$ is the main-steam mass flow crossing the boiler-outlet boundary, and $h_("bo,out")$ is its specific enthalpy at that same boiler-outlet plane. The index $k$ includes every other measured stream leaving the boiler control volume, such as blowdown, vents, drains, or leakage; $U_("boiler")$ is the stored energy of the boiler water/metal inventory. Measure boiler-outlet pressure, temperature, and quality where applicable, and use one consistent enthalpy reference state with synchronized flow/state measurements. Reconcile the boiler-outlet steam flow to the expander-inlet flow by accounting for any intervening drains, vents, leakage, sample branches, and line-inventory changes. The expander-inlet state $h_s$ is not interchangeable with $h_("bo,out")$ when the measurement planes differ. If the boiler outlet and expander inlet are the same physical plane, the same measured state may serve both. If the boiler-outlet state or required outlet flows are not measured or validated, omit the derived boiler water-side heat-transfer rate. At verified steady state, the inventory term is zero. This supporting thermodynamic quantity is not shaft power and does not replace direct torque-times-speed measurement. If wet steam is possible at a state plane used for a steam-side energy calculation, determine quality at that same plane with a suitable calorimeter or other validated method. For a boiler-only water-side balance, take a representative sample at or as close as practicable to the boiler steam-outlet plane so the measured quality defines $h_("bo,out")$; the sample must be upstream of intervening steam-line heat loss, pressure reduction, drains, or other state-changing components. For expander characterization, take a separate representative sample at or immediately upstream of the expander inlet, downstream of any pressure-reducing/control component that changes the state. Where the boiler outlet and expander inlet are the same physical plane, one valid sample may serve both purposes. Where they differ, do not use the expander-inlet sample to infer boiler-outlet quality or vice versa. Each sample path must preserve a representative state and have its location, pressure/heat loss, sample flow, and relation to the corresponding main-flow measurement documented. A separator followed by a throttling calorimeter is a candidate method at either plane only when its sample arrangement is appropriate and approved for that location. If quality cannot be measured at a required plane, omit the corresponding enthalpy-based boiler water-side rate or expander subsystem calculation rather than substituting a state measured elsewhere. The throttled sample must be demonstrably superheated. Set the acceptance criterion from the selected calorimeter configuration, sensor uncertainty, and operating range; do not transfer a fixed superheat margin from an unrelated facility. If downstream superheat cannot be demonstrated, the throttling result is invalid; use another validated method or report steam quality as undetermined. Steam properties will be obtained from recognized steam tables (Çengel et al., 2019), using absolute pressure. If a pressure instrument reports gauge pressure, record local atmospheric pressure at the same time and convert using $p_("abs") = p_g + p_("atm")$. Where a condenser produces subatmospheric exhaust pressure, use an absolute-pressure or suitably ranged vacuum transducer; a positive-only gauge-pressure instrument is not sufficient. This steam-side quantity is a supporting energy-balance measure and is not substituted for directly measured shaft power in the useful-output calculation.

=== Combustion-Stability Indicators

For each trial, record total operating time, uninterrupted operating duration, number of flameouts, number and total duration of fuel-feed interruptions, and number of nozzle-clogging events. Define the observation method and event criteria before trials. Exhaust-gas temperature will be measured at the same location for all treatments. These measurements do not replace exhaust-gas composition analysis and will not be used to claim pollutant reduction.

== Performance-Map Analysis and Statistical Treatment

For each independent run, calculate torque, rotational speed, brake power, maximum sustained brake power, fuel-energy input rate, auxiliary power, system-input-to-shaft efficiency, specific WCO consumption, and supporting steam variables from the synchronized raw measurements. Preserve the individual run values and the complete shaft-power-versus-load response; do not report only a treatment average or a single selected operating point.

For each temperature and load point, report every independent-run observation, arithmetic mean, sample standard deviation where replicate count permits, and measurement uncertainty. Define an independent run as a separate startup–steady-state–shutdown cycle after the apparatus returns to documented starting conditions; repeated sensor readings within one cycle are not independent replicates. For the primary response, compare the maximum sustained shaft power identified from the same prescribed load sequence at each temperature. For the secondary response, compare system-input-to-shaft efficiency at the corresponding maximum-power point. Plot shaft power against brake load and system-input-to-shaft efficiency against load, and identify the maximum valid continuous operating point.

Engineering calculations and uncertainty propagation are primary. Calculate torque, shaft power, fuel-energy input, auxiliary input, and system-input-to-shaft efficiency directly from synchronized measured quantities; inferential statistics do not replace these physical calculations. For each temperature, construct the empirical shaft-power and system-input-to-shaft response maps over the common predeclared brake-load sequence. Present the full shaft-power-versus-load curve, the maximum valid sustained shaft power under the same load sweep, and the corresponding system-input-to-shaft efficiency. Compare treatment settings at matched measured load points and at each treatment's maximum-power point using absolute and percentage differences, run-to-run spread, repeatability, and propagated measurement uncertainty. Do not fit or extrapolate a response surface beyond the measured operating domain unless the independent-run count and residual diagnostics justify a validated model; physical calculations and measured maps remain primary. Plot measured responses against the achieved atomizer-inlet temperature rather than only nominal setpoints. Do not calculate population-level p-values, claim statistical significance, or interpret nonsignificance as equivalence. If only one independent run per treatment is feasible, report the observations as a three-condition engineering demonstration and do not calculate a sample standard deviation across within-run time samples. Conclusions will be restricted to the tested apparatus, WCO batch, operating envelope, and conditions.



=== Uncertainty Propagation Models

For each reported measurand $y=f(x_1, x_2, ..., x_n)$, determine the combined standard uncertainty from the measurement model and the covariance of its input quantities. In matrix form, $u_c^2(y)=J Sigma_x J^T$, where $J$ is the row vector of sensitivity coefficients and $Sigma_x$ is the covariance matrix of the input estimates. For independent inputs, this reduces to the sum of squared sensitivity coefficients multiplied by their respective variances. Include covariance when measurements share calibration standards, sensors, reference quantities, or data-processing inputs; do not assume independence merely because readings are recorded in separate channels.

For a reaction-arm arrangement, $tau=F r_("perp")$. Its combined variance is:

#align(center)[$u_c^2(tau)=r_("perp")^2 u^2(F)+F^2 u^2(r_("perp"))+2F r_("perp") upright("cov")(F,r_("perp"))$]

For a rope-brake arrangement, first calculate $tau=(F_1-F_2)r_("eff")$ from the two calibrated force measurements and the measured effective radius, then propagate the uncertainty of both force channels, radius, and their material covariances through that model. Include alignment, zero drift, hysteresis, resolution, repeatability, and calibration uncertainty in the applicable force-channel budgets.

Calculate instantaneous shaft power from synchronized measurements, $P_b(t)=tau(t) 2 pi N(t)/60$, and average the product over the accepted steady-state window:

#align(center)[$bar(P)_b=1/Delta t integral_(t_0)^(t_0+Delta t) tau(t) (2 pi N(t)/60) d t$]

Do not substitute the product of separately averaged torque and speed unless their covariance over the window is shown to be negligible for the required uncertainty. Propagate torque and speed uncertainty through the product model, including covariance where material. The same synchronized window must be used for every numerator and denominator input.

For each fuel stream, calculate its chemical-energy input rate as $dot(E)_(f,j)=dot(m)_(f,j) upright("LHV")_j$. Propagate the uncertainty of mass flow and as-fired LHV/NCV, including covariance from shared balances, sample preparation, moisture, hydrogen, ash, and basis-conversion inputs where applicable. Form the total input rate $dot(E)_("in")=sum_j dot(E)_(f,j)+sum_k P_("aux,k")+dot(Q)_("ext")$ only after every included stream has been placed on a consistent measurement boundary and synchronized interval. Propagate uncertainty through the complete sum using the covariance matrix; do not omit an active input because its uncertainty is inconvenient.

For the efficiency ratio $eta=bar(P)_b/dot(E)_("in")$, the first-order combined variance, when the ratio model is adequately linear over the input uncertainty range, is:

#align(center)[$u_c^2(eta)=u_c^2(bar(P)_b)/dot(E)_("in")^2+bar(P)_b^2 u_c^2(dot(E)_("in"))/dot(E)_("in")^4-2 bar(P)_b upright("cov")(bar(P)_b,dot(E)_("in"))/dot(E)_("in")^3$]

Multiply the standard uncertainty by 100 when reporting efficiency in percent. If the ratio or any LHV basis-conversion model is materially nonlinear over the input uncertainty range, use Monte Carlo propagation or the higher-order treatment required by the 2026 GUMsuite and its guidance on nonlinear measurement models. Report the model, input distributions, correlations, number of trials, convergence check, and resulting coverage interval for a Monte Carlo result. Report expanded uncertainty $U=k u_c$ only with the selected coverage probability and a justified coverage factor; do not assume that $k=2$ automatically gives approximately 95% coverage when the effective degrees of freedom or distribution do not support it.

For two treatment results, calculate the uncertainty of their difference using $u_c^2(Delta P)=u_c^2(P_1)+u_c^2(P_2)-2 upright("cov")(P_1,P_2)$, and apply the same covariance-aware approach to efficiency differences. Shared calibration components may correlate the treatment results. For the maximum-power response, identify the highest mean shaft power among the valid tested load points and report the uncertainty of each candidate point. If uncertainty intervals for neighboring candidate points overlap materially, describe the observed maximum as unresolved between those points rather than claiming a uniquely identified optimum. This uncertainty comparison does not replace the predeclared safe operating envelope or justify extrapolation beyond tested loads.

== Reliability, Validity, and Quality Control

- Use the same characterized WCO batch, preparation procedure, burner/atomizer configuration, fuel mass-flow target, combustion-air setting, steam-expander inlet condition, brake-load sequence, and measurement definitions across all temperature treatments.
- Locate the WCO temperature sensor immediately upstream of the atomizer and record actual temperature throughout each steady-state load point.
- Calibrate or verify torque/force, lever-arm geometry, rotational speed, mass, flow, temperature, pressure, timing, and electrical instruments before testing; retain calibration records.
- Verify the complete torque-speed chain over the intended load and speed ranges. Synchronize torque, speed, WCO mass, auxiliary real power, and steam-condition measurements to a common time base.
- Maintain WCO mass flow using the validated continuous control arrangement, verify it independently by gravimetric measurement, and document deviations from the target.
- Predeclare quantitative steady-state criteria for the monitored process and measurement channels, including dwell window, allowable variation, trend limits, and out-of-tolerance handling. Base limits on pilot repeatability, instrument uncertainty, system response, and the approved operating envelope; apply the same criteria at every treatment and load point. Record brake temperature and ensure the brake can reject the absorbed energy without thermal drift or unsafe operation.
- Use a consistent startup, stabilization, measurement, load-change, shutdown, and reset procedure for every independent run.
- Record raw observations, not only calculated averages. Preserve trial-level data and note any excluded operating point or trial with a documented reason.
- Use independent experimental runs as replicates and do not treat repeated sensor readings from one run as separate experiments.
- Evaluate measurement uncertainty following the 2026 GUMsuite and its guidance on nonlinearity in measurement models (Joint Committee for Guides in Metrology [JCGM], 2026). The uncertainty budget will include torque or force calibration, effective arm radius, speed measurement, repeatability, drift, every fuel mass flow and heating value, auxiliary power, and relevant temperature/pressure measurements. Include hydrogen, moisture, and ash uncertainty where required by the selected LHV reporting-basis conversion. Propagate uncertainty through brake power and steady-state system-input-to-shaft efficiency, including covariance where material. Assess whether first-order linearization is adequate for each measurement model, particularly the system-input-to-shaft efficiency ratio and any heating-value basis conversions. When nonlinearity is significant, use a Monte Carlo propagation method or include the higher-order Taylor terms specified in the 2026 GUMsuite guidance rather than relying on first-order propagation alone.
- Validate the steam mass-flow and state-measurement arrangement before using steam properties in supporting energy-balance calculations.
- Close a water/steam mass balance for each trial, accounting for feedwater, recovered condensate/steam, blowdown, venting, leakage, and change in boiler inventory; flag trials with unquantified losses.
- Define an independent run as a separate startup–steady-state–shutdown cycle after the apparatus returns to specified starting conditions. Randomize treatment order and block by day or WCO batch where material variation is present.

== Safety Considerations

Pressurized steam-generation equipment presents risks of rupture, scalding, fire, and stored-energy release. DOLE Rule 1160 defines a steam boiler as a closed vessel in which steam or other vapor is intended to be generated above atmospheric pressure by fire, combustion products, electricity, or another heat source (Department of Labor and Employment [DOLE], 2001). Rule 1161 classifies a power boiler as a steam boiler with a working pressure exceeding 1.055 kg/cm² gauge (15 psig). This threshold distinguishes boiler classes; it must not be treated as an exemption from Rule 1162's installation/operation permit requirements. Because the proposed system is intended to generate steam in a closed vessel, it appears likely to fall within the steam-boiler definition; the researchers must obtain confirmation of its classification and the applicable permit pathway from the DOLE Regional Office before design finalization or fabrication. Rule 1162 requires a permit before a boiler is installed or operated and requires applications for locally fabricated boilers to include design drawings, computations, and specifications. Rule 1162.01 adopts the latest revisions of the ASME Boiler and Pressure Vessel Code, ASME Code for Pressure Piping, API Code for Petroleum Gases and Liquids, ISO Code, and PSME Code for relevant fabrication, inspection, and testing. The inspection and test provisions in Rule 1162.02 were amended by DOLE Department Order No. 74-05; the applicable current inspection, testing, and permit requirements must be confirmed with the DOLE Regional Office before proceeding (DOLE, 2005). Rule 1162(7) refers minimum boiler-operating personnel to the Philippine Mechanical Engineering Act. The 2001 Supreme Court E-Library text cites Section 34, which RA 8495 identifies as *Personnel Required in Mechanical Plant*. The OSHC-hosted consolidated Occupational Safety and Health Standards PDF instead prints Section 36; RA 8495 identifies Section 36 as *Practice Not Allowed for Firms and Corporations*. This apparent cross-reference discrepancy is not resolved by the sources reviewed. Because the prototype's rated capacity and legal classification are not yet established, the applicability of any operator/personnel requirement must be confirmed with the DOLE Regional Office before operation (DOLE, 2001, n.d.; Republic Act No. 8495, 1998).

Republic Act No. 8495 (1998), particularly Sections 33(a) and 35, treats engineering design and preparation of plans/specifications for mechanical equipment as regulated mechanical-engineering work. Section 35 requires designs, plans, layouts, and specifications for mechanical equipment to be prepared by or under the responsible charge of, and duly signed and sealed by, a Professional Mechanical Engineer (PME). The student researchers may contribute to the design and analysis under appropriate supervision, but a licensed PME must take the legally required responsible charge and provide the required professional review, signature, and seal. The adviser’s role alone does not establish this requirement unless the adviser is a licensed PME acting in that capacity. The project must not proceed to fabrication on unsigned student drawings or assume that academic approval replaces statutory professional responsibility (Republic Act No. 8495, 1998).

The final system must include pressure relief devices with independently verified sizing and independent pressure indication and an independent high-pressure limit/shutdown device separate from the normal operating pressure controller, adequate feedwater, visible boiler water-level indication, and an independent low-water cutoff with fail-safe fuel shutdown, safe ignition and flame supervision, emergency fuel shutoff, electrical protection, effective general ventilation, local exhaust that captures combustion products at source, and maintenance of the manufacturer/PME-approved furnace draft or combustion-chamber pressure condition. Route boiler safety-valve discharge, steam-expander atmospheric exhaust, blowdown, and vents to safe locations away from personnel and occupied areas. The responsible PME/manufacturer must review discharge-line sizing, support, drainage, termination, and any backpressure imposed on relief devices; prevent discharge restrictions and manage hot steam/condensate to avoid scalding. Where the selected design requires negative draft, monitor it with a suitable low-range differential-pressure instrument and stop operation on loss or reversal of draft according to the approved safety procedure. Also provide shielding from hot surfaces, safe fuel storage, and an accessible emergency shutdown procedure. Rotating machinery introduces separate hazards: guard the expander shaft, coupling, brake, and all exposed rotating parts; provide independent overspeed protection and secure mounting; and provide appropriate containment if a flywheel or other high-energy rotating mass is used. Verify the brake's thermal capacity and safe heat-rejection arrangement. Provide a fail-safe fuel shutoff and an independent preheater overtemperature cutout separate from the normal temperature controller; do not rely on the controller setpoint alone. Define and review stop/trip criteria for overspeed, abnormal vibration, guard failure, loss of required cooling, loss of fuel flow during heating, sensor failure, and uncontrolled load or shaft behavior before operation. A licensed PME must review these provisions as part of the final mechanical design. Combustion gases, vapors, and mists must be captured at source and discharged to a safe location so they do not permeate occupied work areas. DOLE's Occupational Safety and Health Standards require suitable air supply, removal of work-generated gases/vapors/mists at their point of origin, and workplace measurement that includes ventilation and substance concentrations; such measurements are to be performed by safety/medical personnel with adequate training and experience (DOLE, n.d., Rules 1076.02–1076.03 and 1077.03). Before indoor or near-occupied testing, an OSH professional must approve the local-exhaust/general-ventilation and workplace-monitoring plan; use calibrated ambient CO or other relevant contaminant measurements where warranted, and establish stop/evacuation criteria against applicable exposure limits. Do not operate if exhaust capture or ventilation fails or the approved exposure criteria are exceeded. This is worker-safety monitoring, not an emissions-performance assessment. The test area must have appropriate fire protection and restricted access. Testing must not proceed if safety devices are unavailable, bypassed, or unverified. Commissioning and pressure testing must be performed by qualified personnel using an approved procedure; this proposal does not certify that any prototype is code-compliant or safe.

#pagebreak()
#align(center)[#heading(level: 1, numbering: none)[REFERENCES]]
#v(8pt)
#set text(size: 12pt)

Abrajano, R. M. C., Gaspar, L. A. G., Fabro, G. S. R., Ramos, J. N., & Rabago, R. M. A. (2023). Waste cooking oil disposal practices of selected restaurants in Subic Bay, Olongapo and Zambales. *International Journal of Multidisciplinary: Applied Business and Education Research, 4*(4), 1173–1181. https://doi.org/10.11594/ijmaber.04.04.15

Ali, I. F. (2024). *Pengaruh penggunaan filter zeolit pada minyak jelantah terhadap hasil pembakaran* [Undergraduate thesis, Universitas Lampung]. Digital Library Universitas Lampung. https://digilib.unila.ac.id/83292/3/digilib%20ali%20imrhan%20tanpa%20pembahasan%20-%20Ali%20Imrhan.pdf

Anton Paar. (n.d.). *Avoid measurement errors in rheometry*. Anton Paar Wiki. https://wiki.anton-paar.com/us-en/avoid-measurement-errors-in-rheometry/

Asmoro, P. T., Usman, D., Hadisantoso, F. S., Nurcahyo, D., & Sopanji, G. S. (2025). Efficiency and electrical power consumption of Prototype-2 gasification stove fueled by used cooking oil. *R.E.M. (Rekayasa Energi Manufaktur) Jurnal, 10*(2), 187–194. https://doi.org/10.21070/rem.v10i2.1779

Awogbemi, O., & Von Kallon, D. V. (2024). Conversion of hazardous waste cooking oil into non-fuel value added products. *International Journal of Ambient Energy, 45*(1), Article 2345253. https://doi.org/10.1080/01430750.2024.2345253

Balaria, F. E., Pascual, M. P., Crisostomo, V. S., Reyes, C. J., & Cawagas, G. D. (2021). Disposal of waste cooking oil of restaurants and eateries: A potential hazard to the environment. *International Journal of Advanced Engineering, Management and Science, 7*(1), 16–18. https://doi.org/10.22161/ijaems.71.3

Bassett, T. E. (2013). *Waste oil electrical generation systems* (U.S. Patent No. 8,344,528 B2). United States Patent and Trademark Office. https://patents.google.com/patent/US8344528B2/en

Beron, G. C., Faina, A. J. M., Onal, M. K. S., Joco, R. A., & Paralejas, F. A., Jr. (2024). Potentials of waste cooking oil from vacuum fryer as biodiesel. *Agricultural Engineering International: CIGR Journal, 26*(4), 105–116. https://cigrjournal.org/index.php/Ejounral/article/view/9299

Bureau of Agriculture and Fisheries Standards. (2020). *Production machinery—Four-wheel tractors—Methods of test* (PNS/BAFS PABES 302:2020). Department of Agriculture. https://amtec.uplb.edu.ph/wp-content/uploads/2021/01/BPS-End_FWT_MoT.pdf

Bureau of Agriculture and Fisheries Standards. (2024). *Internal combustion engine—Methods of test* (PNS/BAFS 397:2024). Department of Agriculture. https://amtec.uplb.edu.ph/wp-content/uploads/2025/01/PNS-BAFS-397-2024-Internal-Combustion-Engine-%E2%80%94-Methods-of-Test.pdf

Çengel, Y. A., Boles, M. A., & Kanoğlu, M. (2019). *Thermodynamics: An engineering approach* (9th ed.). McGraw-Hill Education.

Chhabra, R. P., & Patel, S. A. (2025). *Non-Newtonian flow and applied rheology: Engineering applications* (3rd ed.). Elsevier. https://shop.elsevier.com/books/non-newtonian-flow-and-applied-rheology/chhabra/978-0-443-19243-2

Danfoss. (n.d.). *Oil pump BFP 11 L3L* (Product No. 071N7141). Danfoss Climate Solutions Design Center. https://designcenter.danfoss.com/products/climate-solutions-for-heating/burner-components/pumps/bfp-10-11/p/071N7141

Department for Energy Security and Net Zero. (2026). *CHPQA Guidance Note 29: Alternative Fuels—Energy Inputs* (Version 3). UK Government. https://assets.publishing.service.gov.uk/media/699f53dd6457311dafbbcd17/chpqa-guidance-note-29-alternative-fuels-energy-inputs.pdf

Department of Labor and Employment. (2001, December 18). *DOLE Rule 1160: Boiler* (Occupational Safety and Health Standards). Supreme Court E-Library. https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/39869

Department of Labor and Employment. (2005, November 18). *Department Order No. 74-05: Amended Rule 1162.02 of Rule 1160 on Boiler of the Occupational Safety and Health Standards*. Supreme Court E-Library. https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/11/52457

Department of Labor and Employment. (n.d.). *Occupational Safety and Health Standards (as amended)*. Occupational Safety and Health Center. https://oshc.dole.gov.ph/wp-content/uploads/2020/12/OSH-Standard-2020.pdf

Department of Science and Technology–Philippine Council for Industry, Energy and Emerging Technology Research and Development. (2024). *List of PCIEERD-funded projects for 2024* [Project listing]. https://pcieerd.dost.gov.ph/images/pdf/Transparency_Seal/2024/IV/2024_List_of_Projects.pdf

Feri, F., Yahaya, H. B. I., Aleihydro, A. A., & Prakoso, B. (2025). Design and build boilers for modernization in the tofu industry using Autodesk Inventor. *JIM: Jurnal Inovasi Mesin, 7*(1), 33–39. https://doi.org/10.15294/jim.v7i1.12472

Gad, M. S., Mahfouz, A., & Emara, A. (2021). Spray and combustion characteristics for light diesel/waste cooking oils blended with fuel additives inside an industrial boiler. *Fuel, 286*, 119247. https://doi.org/10.1016/j.fuel.2020.119247

Gaitan, A. D. J. F., Pardilla, K. S., & Porras, A. M. B. (2024). *Pressurized used cooking oil stove* [Undergraduate thesis, Iloilo Science and Technology University]. ISAT U Library Catalogue. https://library.isatu.edu.ph/undergraduate-theses/


Gerhart, A. L., Hochstein, J. I., & Gerhart, P. M. (2020). *Munson, Young and Okiishi's fundamentals of fluid mechanics* (9th ed.). Wiley. https://www.wiley.com/en-us/Munson%2C%2BYoung%2Band%2BOkiishi%27s%2BFundamentals%2Bof%2BFluid%2BMechanics%2C%2B9th%2BEdition-p-9781119597308

Hikmah, N. (2022). Pengolahan minyak jelantah sebagai pengganti bahan bakar minyak pada kompor minyak bertekanan [Processing used cooking oil as a substitute fuel in a pressurized oil stove]. *EduMatSains: Jurnal Pendidikan, Matematika, dan Sains, 7*(1), 65–76. https://doi.org/10.33541/edumatsains.v7i1.3869

Ho, C. K., Ghurri, A., & Parwata, I. M. (2024). Pengaruh penggunaan cerobong pemanas fuel spray terhadap atomisasi minyak jelantah sebagai bahan bakar dengan atomizer berbasis air-assist [Effect of using a fuel-spray heating funnel on waste cooking oil atomization as fuel with an air-assist atomizer]. *Teknik Desain Mekanika, 13*(3). https://ojs.unud.ac.id/index.php/mekanika/article/view/118504

Ino, T. (2022). *Boiler system and boiler operation method* (Japanese Patent Application Publication No. JP2022141525A; granted as JP7619847B2 in 2025). Japan Patent Office. https://patents.google.com/patent/JP7619847B2/en

International Organization for Standardization. (2021). *Rheology—Part 2: General principles of rotational and oscillatory rheometry* (ISO 3219-2:2021). https://www.iso.org/standard/76033.html

International Organization for Standardization. (2026). *Rheology—Part 3: Test procedure and examples for the evaluation of results when using rotational and oscillatory rheometry* (ISO 3219-3:2026). https://www.iso.org/standard/88798.html

Intertek. (n.d.). *PIP REEP006:2020—Pump selection guidelines*. Intertek Inform. https://www.intertekinform.com/en-us/standards/pip-reep006-2020-920116_saig_pip_pip_2840516/

Joint Committee for Guides in Metrology. (2026). *GUMsuite:2026—Guide to the expression of uncertainty in measurement*. Bureau International des Poids et Mesures. https://www.bipm.org/en/committees/jc/jcgm/publications/

Kaushik, L. K., & Muthukumar, P. (2020). Thermal and economic performance assessments of waste cooking oil/kerosene blend operated pressure cook-stove with porous radiant burner. *Energy, 206*, 118102. https://doi.org/10.1016/j.energy.2020.118102

Khalighi, S., Ferreira, A. G. M., Santos, J. B., Cruz, P. F., & Brito, R. M. M. (2025). Correlation and prediction of waste cooking oil and biodiesel viscosities. *ACS Omega, 10*(26), 27699–27721. https://doi.org/10.1021/acsomega.4c09412

Lefebvre, A. H., & McDonell, V. G. (2017). *Atomization and sprays* (2nd ed.). CRC Press.

Louis, M. S. A. R. (2017). *Performance of micro steam engine* [Bachelor of Engineering project report, Universiti Sains Malaysia]. USM Institutional Repository. https://eprints.usm.my/53848/

Magnaye, R. C., Briones, C. F. B., Fillartos, W. R. L., Otsuki, M. E., & Rada, F. A. (2024). Optimization of aerated biodiesel production from selected waste cooking oils using a CuO/CaO catalyst derived from kuhol (Sulcospira) shells. *International Research Journal on Innovations in Engineering, Science and Technology, 10*(2), 45–55. https://ojs.batstate-u.edu.ph/index.php/IRJIEST/article/view/115

Magnaye, R. C., Repollo, N. A. M., Manarin, S. M. P., Mendoza, D. M. Z., & Regondola, E. D. (2023). Design and development of a portable biodiesel reactor using aeration-assisted alkali catalyzed transesterification of waste cooking oil. *International Research Journal on Innovations in Engineering, Science and Technology, 9*, 6–12. https://ojs.batstate-u.edu.ph/index.php/IRJIEST/article/view/91

Marwanto, M. (2025). *Pengujian tungku pembakaran berbahan bakar minyak jelantah dengan sistem pemanas awal* [Other thesis, Universitas 17 Agustus 1945 Cirebon]. Repository UNTAG Cirebon. https://eprints.untagcirebon.ac.id/id/eprint/243/

Morimoto, N., Shimizu, N., Nozawa, S., Ishizaka, H., & Kobayashi, K. (2004). *Combustion apparatus and power plant using the same* (Japanese Patent Application Publication No. JP2004190935A). Japan Patent Office. https://patents.google.com/patent/JP2004190935A/en

Namoco, C. S., Jr., Comaling, V. C., & Buna, C. C., Jr. (2017). Utilization of used cooking oil as an alternative cooking fuel resource. *ARPN Journal of Engineering and Applied Sciences, 12*(2), 435–442. https://www.arpnjournals.org/jeas/research_papers/rp_2017/jeas_0117_5637.pdf

Pepito, M. L. M. B., Acierto, J. V., Raiz, K. M. S., Sambaan, L. E. J., & Tabasa, A. M. S. (2026). Performance evaluation of ethanol-derived waste cooking oil biodiesel in a forced-draft commercial burner system. *Innovation in Engineering, 3*(1), 55–68. https://doi.org/10.58712/ie.v3i1.44

Republic Act No. 8495, Philippine Mechanical Engineering Act of 1998, 10th Cong. (1998). Professional Regulation Commission. https://www.prc.gov.ph/sites/default/files/RA%208495%20Phil%20Mechanical%20Eng%20Act%20of%201998.PDF

Saputro, B. A., Khoirina, N., Aji Nugroho, R. A., Richard, R., Wang, W.-C., & Surjosatyo, A. (2026). Optimization of preheated diesel–waste cooking oil blend on performance and fuel consumption in 4-stroke diesel engines using response surface methodology. *Fuel, 416*, Article 138536. https://doi.org/10.1016/j.fuel.2026.138536

Simpao, F., Estrera, A., Despares, P., & Deluao, J. V. (2026). Experimental study on the use of blended waste oils as TOYA stove fuel: Emission and efficiency analysis. *E3S Web of Conferences, 691*, 02005. https://doi.org/10.1051/e3sconf/202669102005

Siricharoenpanich, A., Juntarakod, P., & Naphon, P. (2026). The model and burner development for crude glycerol and used vegetable mixing: Cube mushroom steaming oven. *Eng, 7*(2), 56. https://doi.org/10.3390/eng7020056

Sudarno, S., Wahyuni, N. S., & Rahmatulloh, A. E. (2025). Optimizing used oil stove performance with various fuel types and preheating systems. *TURBO: Jurnal Program Studi Teknik Mesin, 14*(1), 180–189. https://doi.org/10.24127/trb.v14i1.4106

Thillen, T. V. (2012). *External combustion steam engine electrical generator* (International patent publication No. WO2012178081A1). World Intellectual Property Organization. https://patents.google.com/patent/WO2012178081A1/en

Turns, S. R., & Haworth, D. C. (2021). *An introduction to combustion: Concepts and applications* (4th ed.). McGraw Hill. https://www.mheducation.com/highered/product/An-Introduction-to-Combustion-Concepts-and-Applications-Turns.html

Weerasinghe, R., & Hounsham, S. (2017). Small engines as bottoming cycle steam expanders for internal combustion engines. *Journal of Combustion, 2017*, Article 1742138. https://doi.org/10.1155/2017/1742138

Wibowo, C. T. (2025). *Desain rancang bangun tungku pembakaran berbahan bakar minyak jelantah dengan sistem pemanasan awal* [Other thesis, Universitas 17 Agustus 1945 Cirebon]. Repository UNTAG Cirebon. https://eprints.untagcirebon.ac.id/id/eprint/280/

Wirawan, I. K. G., Ghurri, A., & Septiadi, W. N. (2017). Effect of pressure and preheating temperature on droplet measure of waste cooking oil. *International Journal of Engineering and Technology, 9*(4), 3253–3258. https://doi.org/10.21817/ijet/2017/v9i4/170904250
