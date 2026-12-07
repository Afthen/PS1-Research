<!-- authored-by:assistant -->

# Project Study 1 — Chapters I–III defense quick reference

**Defense:** 9 December 2026  
**Working handoff target:** Sunday, 6 December 2026, 20:00 PHT  
**Manuscript source:** `manuscript/revised_proposal.typ`, commit `b28645eda8768dcca04e081f17e131fcf47d1fda`  
**Full study guide:** [defense-study-guide.md](defense-study-guide.md)  
**Rehearsal task:** [Issue #59](https://github.com/Afthen/PS1-Research/issues/59)

> Use this as a memory map, not a script. Every researcher must be able to explain the logic in their own words and identify which parts they personally contributed.

## 1. The study in one sentence

The proposal tests how the **measured temperature of one characterized raw-WCO feedstock immediately upstream of the atomizer** affects the **directly measured shaft-power-versus-load performance** of a WCO-fired boiler/steam-expander system, while accounting for all concurrent energy inputs.

## 2. What changes, what stays controlled, and what is measured

| Role | Study variable |
|---|---|
| Sole independent variable | Actual bulk WCO temperature immediately upstream of the atomizer, at three empirically selected levels (T_1,T_2,T_3) |
| Main controlled conditions | One traceable WCO batch and preparation; target WCO mass flow; combustion-air condition; burner/atomizer configuration; common approved expander-inlet state target; same brake-load sequence; same accepted steady-state rules |
| Primary response | Maximum sustained brake/shaft power over the valid load sweep |
| Secondary response | System-input-to-shaft efficiency across the load map and at the maximum-power point |
| Supporting responses | Steam mass flow/state, fuel use, auxiliary power, specific WCO consumption, stability events, uninterrupted run duration, exhaust temperature |

The three temperature values, pressure, steam rate, load points, component ratings, and final run count are **not guessed**. They depend on measured WCO properties, verified equipment, calibration, pilot repeatability, available facility/budget, and qualified safety approval.

## 3. Research questions — the logic chain

1. **Characterize:** What are the measured physical properties and determined calorific values of the prepared WCO?
2. **Map power:** How do the three achieved atomizer-inlet temperatures change shaft power across the common brake-load sequence and maximum sustained power?
3. **Map efficiency:** How does all-input system-input-to-shaft efficiency vary across load and at each maximum-power point?
4. **Record supporting responses:** What happens to fuel use, steam flow/state, auxiliaries, stability indicators, and exhaust temperature?
5. **Identify the best tested condition:** Which temperature gives the greatest valid sustained shaft power, and what efficiency occurs at that point?

RQ5 uses the RQ2/RQ3 maps; it is not another experimental factor.

## 4. The bounded research contribution

Do **not** claim that WCO preheating, WCO burners, waste-oil boilers, or external-combustion steam systems are new. Saputro et al. (2026) is an adjacent diesel/WCO-blend internal-combustion comparator; full methods/tables are inaccessible and its indexed numerical outputs are not used as benchmarks. Saputra/Yudda (2015) are abstract-only design precedents; Gaitan et al. (2024) is catalogue-only. None is evidence of a verified raw-WCO steam-expander test.

The researchers' bounded contribution is the controlled empirical relationship between measured raw-WCO atomizer-inlet temperature and directly measured brake/shaft-power performance in the specified WCO-fired boiler/steam-expander configuration, with synchronized all-input energy accounting. It is limited to one characterized batch, the selected apparatus, and the tested safe operating envelope. No first-ever or national-absence claim is made.

Chapter II contains **8 Philippine/local and 7 international core studies**. The 56-entry bibliography also includes patents, standards, legal sources, textbooks, and methods references; those are not all core RRL studies.

## 5. Essential equations

**Torque — reaction arm**

[
\tau = F r_{\perp}
]

**Shaft power**

[
P_b=\tau\omega=\tau\left(\frac{2\pi N}{60}\right)
]

Use synchronized torque and speed samples; calculate instantaneous products before averaging the accepted interval.

**Gravimetric fuel mass flow**

[
\dot m_{WCO}=\frac{m_{initial}-m_{final}}{\Delta t}
]

Verify that the mass flow represents fuel delivered at the atomizer inlet. Reservoir mass loss alone is insufficient if preheating changes the fuel mass or moisture.

**System-input-to-shaft efficiency**

[
\eta_{sys}=\frac{P_b}{\sum_j \dot m_{f,j}LHV_j+\sum_k P_{aux,k}+\dot Q_{ext}}\times100\%
]

Include every fuel continuing during steady state, all included external auxiliary real electrical power, and any external thermal input crossing the boundary. Do not double-count an electrically powered heater as both electricity and delivered heat.

**LHV basis warning:** HHV/GCV is measured calorimetrically; LHV/NCV is derived only through a validated method with the exact reporting basis known. For as-received GCV and combustible hydrogen:

[
NCV_{ar}=GCV_{ar}-\frac{2.442(8.936H_{ar,comb}+m_{ar})}{100}
]

Use mass percentages for hydrogen and moisture, and MJ/kg for heating values. If total as-received hydrogen includes moisture-bound hydrogen, use $H_{ar,comb}=H_{ar,total}-0.1119m_{ar}$; never subtract twice. Convert dry/daf results using the applicable documented basis relationship and measured moisture/ash. The laboratory must confirm method suitability for raw WCO and the exact basis before any numerical LHV is reported.

## 6. Why some numbers are deliberately absent

- **No T1–T3 yet:** choose feasible, sufficiently separated temperatures from actual WCO viscosity/density, circuit tests, sensor uncertainty, and PME-approved safety limits.
- **No boiler pressure or rating yet:** select the expander and verify its steam demand/operating map first; size the boiler and burner from verified equipment and complete energy balances.
- **No final pump/nozzle yet:** select from measured WCO properties and supplier-confirmed performance; validate the assembled fuel circuit before combustion trials.
- **No numeric uncertainty yet:** instrument models, ranges, calibration, and pilot data are not yet available.
- **No final run count yet:** determine it from pilot repeatability, uncertainty, safe test duration, and resource feasibility before definitive trials.

These are conditional design inputs, not values to copy from unrelated studies.

## 7. Safety and truthfulness holdpoints

- No fabrication or operation before qualified PME design responsibility and the applicable DOLE/host regulatory route are confirmed.
- Pressure equipment needs code-based design, review, inspection/testing, correctly sized relief devices, independent protection, and approved commissioning.
- Do not claim that the apparatus is already built, safe, calibrated, available, or approved.
- Do not claim emissions reduction, environmental superiority, or population-wide performance from this proposal.
- The next semester is for verified facility/equipment selection, detailed design, calibration, pilot work, fabrication, and experiments. Chapters I–III may change as those results become available.

## 8. Two-day study sequence

**7 December:** Explain the problem, bounded gap, prior art, objectives, scope, and the purpose/limitations of the 8/7 core RRL. Each member should be able to name the evidence supporting the gap and explain why broader novelty claims are rejected.

**8 December:** Draw the fuel-to-shaft system from memory; derive torque and shaft power; explain mass-flow control, LHV basis, the complete efficiency boundary, steam-state measurement, independent runs, uncertainty, and safety holdpoints. Conduct a mock panel round where every answer must connect to a chapter, source, equation, or measurement.

**Before the defense:** Each researcher verifies their own contribution, checks names/title-page/course-template requirements with the adviser, and corrects any statement they cannot personally explain. Never memorize an answer that you do not understand.
