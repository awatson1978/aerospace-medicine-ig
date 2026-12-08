# Mars Direct - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* **Mars Direct**

## Mars Direct

### Overview

Proposed by Robert Zubrin and David Baker in 1990, **Mars Direct** offered a split-mission architecture for crewed Mars exploration using two heavy-lift launches per mission and **in-situ resource utilization (ISRU)** to manufacture return propellant on the Martian surface, sharply reducing launch mass relative to NASA's 1989 Space Exploration Initiative "90-Day Study" (Zubrin & Baker 1991).

In the Mars Direct baseline, an uncrewed Earth Return Vehicle (ERV) lands first with a small nuclear reactor and chemical plant. Over ~10 months, it reacts Martian atmospheric CO₂ with Earth-supplied hydrogen via the Sabatier reaction to produce ~100 tonnes of methane/oxygen propellant (a reusable single-stage-to-orbit variant requires ~332 tonnes from 20 tonnes of H₂ due to heavier reusable structure). Once propellant production is confirmed, a second launch sends a four-person crew in a two-deck Mars Habitat Unit (~101 m² / 1,083 ft² with private quarters) for an **18-month (~500–600-sol) conjunction-class surface stay** before returning in the fueled ERV. The baseline also proposed tethering the Hab to its spent upper stage to spin for **0.38 g Martian artificial gravity** (`F = 0.0011 W² R`, e.g., 1 rpm at a 345 m spin arm or 2 rpm at 86 m—staying well within 1960s NASA human tolerance up to 6 rpm while minimizing head-to-foot gravity gradients) and a water-shielded solar-storm shelter.

Later architectures retained this split-mission and ISRU core while varying launch and propulsion designs: NASA's Design Reference Mission 1.0 ("Mars Semi-Direct", 1993) and Design Reference Architecture 5.0 (DRA 5.0, 2009) introduced Mars orbit rendezvous and nuclear thermal propulsion; SpaceX's Starship Mars plan proposes fully reusable heavy lift, orbital refueling (~10 tanker flights), and surface ISRU at a scale of hundreds of tonnes of CH₄/O₂; and Project Athena / Olympus (a 2025 proposal originally targeting uncrewed infrastructure demos by 2026) emphasized nuclear-electric propulsion and commercial heavy-lift partnerships.

From a medical informatics standpoint, a ~2.5-year Mars mission combines six-month microgravity transits each way, an 18-month surface stay in 0.38 g, 3–22 minute one-way communication delays, cumulative radiation doses of roughly 600–1,000 mSv (approaching or exceeding NASA's 600 mSv career limit), perchlorate-bearing Martian dust exposure, and autonomous medical care with no rapid evacuation option. This section defines FHIR profiles, extensions, and code systems for modeling Mars mission health, environmental, and ISRU data.

### Mission Architecture Comparison

The table below places Mars Direct alongside the three architectures that followed it. The "Commonalities" column shows how much of Zubrin's original logic (pre-deployed cargo, ISRU propellant, long surface stays) survived into later plans; the "Differences" column shows where each plan diverged.

| | | | |
| :--- | :--- | :--- | :--- |
| **Mars Direct (1990)** | 2 launches (ERV + Hab); ISRU CH₄/O₂; 18-month surface stay; artificial gravity tether; 4 crew | Baseline | — |
| **NASA DRA 5.0 (2009)** | 4-5 launches; Mars orbit rendezvous; crew of 6; nuclear thermal rockets; fission surface power; 2030s timeline | ISRU (O₂ via MOXIE tested on Perseverance); long surface stays; pre-deploy cargo | More infrastructure; slower timeline; LEO assembly and Mars orbit rendezvous vs. direct transit |
| **SpaceX Starship (2016-)** | Fully reusable heavy-lift vehicle (~100 t payload); orbital refueling (~10 tankers); land entire Starship; ISRU for return; 2029-2031 target | ISRU CH₄/O₂; direct flights; bold schedule | Orbital refueling required; ~200 t landed vehicle mass; no artificial gravity; commercial funding |
| **Project Athena / Olympus (2025)** | 2025 proposal (originally targeting uncrewed demo by 2026); nuclear-electric propulsion; NASA-commercial partnership; post-Artemis pivot to Mars | Leverages SpaceX heavy lift; ISRU & nuclear power priority | Far faster timeline; NEP technology push; NASA reorganization proposal |

### Aerospace Medicine Challenges

#### The 2.5-Year Gauntlet

**Outbound Transit (6 months, microgravity)**: Bone mineral density loss of about 1-1.5% per month in weight-bearing bones (LeBlanc et al. 2000), muscle atrophy, cardiovascular deconditioning, fluid shift leading to Spaceflight-Associated Neuro-ocular Syndrome (SANS; vision changes), immune dysregulation, circadian disruption.

**Mars Surface (18 months, 0.38 g)**: Partial gravity insufficient to prevent bone and muscle loss (long-term effects unknown); Martian dust (perchlorates, silica-like particles leading to respiratory irritation and equipment degradation); thermal extremes (about -125 °C near the winter poles to about +20 °C at the equator at midday; NASA Mars Facts); circadian entrainment to the **24 h 39.6 min Martian sol** (`1.0275×` terrestrial time units); EVA workloads; habitat confinement (~101 m² two-deck Hab supplemented by the ERV cabin and pressurized rover); psychological isolation.

**Return Transit (6 months, microgravity)**: Cumulative bone loss over 24–30 months of combined microgravity and partial-gravity unloading; tighter confinement in the ERV cabin (~half the Hab's living space); radiation approaching career limits; crew fatigue; aging equipment.

**Total radiation**: On the order of 600-1,000 mSv over 2.5 years, versus roughly 50-200 mSv per year on the ISS. The Mars Science Laboratory's RAD instrument measured about 1.8 mSv/day dose equivalent during interplanetary cruise (Zeitlin et al. 2013) and about 0.6-0.7 mSv/day on the Martian surface (Hassler et al. 2014); a 360-day round-trip transit alone accounts for roughly 660 mSv. Beyond Earth's magnetosphere, continuous **galactic cosmic rays (GCR)**—high-energy protons and heavy ions from distant supernovae—are joined by unpredictable **solar particle events (SPEs)** that can deliver lethal doses in hours without shielding. NASA frames its exposure standard around a 3% risk of exposure-induced death from cancer; projected lifetime cancer risk for a Mars mission is of that order, with wide uncertainty bounds (Cucinotta & Durante 2006).

#### Mars Surface Operations

**Martian dust**: Jagged, electrostatically charged, containing roughly 0.5% perchlorate (ClO₄⁻) by mass at the Phoenix landing site (Hecht et al. 2009)—toxic oxidizing compounds. Clings to suits, infiltrates habitats. Inhalation leads to lung irritation (analogous to silicosis) and potential bloodstream entry. Equipment degradation (seal wear, optics scratching). EVA decontamination protocols are mission-critical.

**EVAs**: Unlike zero-g spacewalks, Mars EVAs involve walking and climbing in 0.38 g in low-pressure oxygen suits (~3.8–4.3 psi O₂). Under a nitrogen-containing habitat atmosphere, EVA requires pre-breathe protocols to prevent decompression sickness; **The Case for Mars** alternatively proposes pairing **3.8 psi pure-O₂ suits** (Apollo precedent) with a **5 psi pure-O₂ pressurized rover** (no airlock and no pre-breathe), enabling hundreds to thousands of EVAs over a 500–600-sol stay (at ~12 kg O₂/day for two crew conducting two EVAs each, or ~7 tonnes O₂ total). High EVA tempo introduces repetitive orthopedic strain (shoulder injuries are common on ISS), chronic fatigue, and cumulative dust exposure. Biomedical telemetry: heart rate, suit pressure, O₂, thermal regulation.

**Habitat life support**: Modern NASA exploration baselines use either an Earth-normal atmosphere (14.7 psi / 101 kPa at 21% O₂) or an exploration atmosphere (~8.2 psi / 56.5 kPa at ~34% O₂ to maintain physiological ppO₂ while reducing EVA prebreathe). Because Martian air is 95% CO₂ (toxic to humans above 1% and unusable as a buffer gas) and only ~4.3% N₂/Ar, **The Case for Mars** recommends a low-pressure **5 psi habitat** (`3.5 psi O₂ / 1.5 psi N₂`, Skylab precedent). All designs require O₂ generation (water electrolysis or ISRU), CO₂ scrubbing (solid amine/Sabatier), trace contaminant removal, dust monitoring, reliable power (solar, batteries, or fission such as Kilopower), and closed-loop water recycling.

#### Autonomous Medical Operations

**3–22 minute one-way communication delays** (round-trip reply delays up to ~40+ minutes) mean the crew must diagnose and treat themselves. A Crew Medical Officer (CMO) leads, and all crew are trained in basic trauma response. Medical kit: portable ultrasound, handheld lab analyzers, vital signs monitors, medications (antibiotics, analgesics, sedatives), surgical instruments, defibrillator, airway management, limited blood products.

**Worst-case scenarios**: appendicitis requiring surgery in 0.38 g without a sterile operating room or anesthesiologist; kidney stones (elevated risk from bone calcium loss); traumatic injury; acute radiation sickness from a solar storm. NASA is developing AI-driven diagnostic aids and structured digital checklists.

**FHIR perspective**: Offline clinical data capture, asynchronous transmission. Every diagnosis, procedure, medication, and vital sign is logged locally and downlinked when bandwidth permits. Structured resources (Observation, Procedure, Condition, MedicationAdministration) let flight surgeons reconstruct events days later.

#### In-Situ Resource Utilization (ISRU)

**Mission-critical**: Propellant production failure strands the crew. Sabatier reaction: CO₂ + 4H₂ → CH₄ + 2H₂O; electrolysis: 2H₂O → 2H₂ + O₂. The Mars Direct ERV converts a few tonnes of Earth-supplied hydrogen into on the order of 100 tonnes of propellant (Zubrin & Baker 1991). A Starship-class return requires hundreds of tonnes of propellant and correspondingly hundreds of kilowatts of continuous power (see the Starship feasibility analyses in the References).

**Health implications**: Handling cryogenic CH₄/O₂ and high-pressure H₂ (explosion risk); ISRU failure is an existential mission risk and a severe crew psychological stressor; byproduct contamination (CO leaks) requires air quality monitoring.

**FHIR modeling**: [ISRUProductionLog](StructureDefinition-isru-production-log.md) Observations track output, reactor status, and alarms. Not directly medical, but ISRU status feeds risk assessments and crew stress monitoring.

### FHIR Implementation Architecture

#### Core Concepts

* **Mission Duration**: 2.5 years vs. 6-month ISS rotations — longitudinal health tracking, career dose limits, cumulative bone loss trends
* **Communication Latency**: 3–22 minute one-way delays — asynchronous data exchange, offline decision support, batch transmission
* **Autonomous Medicine**: Crew-led diagnosis and treatment — structured protocols, decision trees, comprehensive local FHIR repositories
* **Mars Environment**: 0.38 g, dust, thermal and radiation extremes — new Observation profiles
* **ISRU Dependency**: Production success tied to mission viability and crew psychology — ISRU status as an operational health indicator

#### Data Architecture

* **Mission Timeline**: Launch, outbound transit (6 months), orbit insertion, descent, surface operations (18 months, hundreds of EVAs), ascent, return transit (6 months), re-entry
* **Radiation Dosimetry**: Real-time dose rates, cumulative GCR, SPE tracking, tissue-specific doses, career limits
* **Environmental Monitoring**: Cabin pressure, O₂/CO₂, temperature, dust, ISRU status
* **Physiologic Data**: Daily vitals, weekly bone density, cardiovascular, cognitive tests (PVT), behavioral surveys (PHQ-9, GAD-7)
* **Operational Events**: EVA schedules, transfers, ISRU milestones, malfunctions, interventions
* **Location Context**: Mars landing sites (areographic coordinates), habitat modules, rover excursions

All resources link to the [MissionContext](StructureDefinition-mission-context.md) extension and to the [MarsMissionsCS](CodeSystem-mars-missions-cs.md) and [CrewedMarsMissionsCS](CodeSystem-crewed-mars-missions-cs.md) code systems.

### Use Cases

**All scenarios below are illustrative design cases for FHIR data modeling, not historical events.**

#### 1. Mars Direct Mission Health Surveillance

4 crew, 18-month surface stay. Continuous vitals (transit), daily logs, radiation dosimetry with SPE alerts, post-EVA assessments (roughly 200 surface EVAs), weekly bone trending, behavioral telecounseling every two weeks. These would be the first humans to accumulate more than 600 mSv, so long-term cancer risk tracking is essential.

#### 2. SpaceX Starship Surface Operations

6-12 crew, ~18-month (~500-sol) conjunction-class stay until the next Earth-Mars return window. ISRU monitoring (hundreds of tonnes of O₂/CH₄ production), habitat environmental control (a larger crew means higher CO₂ load), EVAs deploying solar arrays, autonomous medicine for a larger crew (higher probability of a medical event), psychological dynamics in the Starship interior.

#### 3. Solar Storm Radiation Management

Dosimetry detects a sudden spike (an SPE begins). An automated alert sends the crew to the water-walled storm shelter. Continuous monitoring through the 24-48 hour event, cumulative dose compared against acute thresholds, post-event assessment (nausea, fatigue, lymphocyte drop), cancer risk recalculation, and a mission-continuation evaluation.

#### 4. Autonomous Emergency Surgery: Appendicitis

A crew member develops right-lower-quadrant pain, fever, and an elevated white cell count. Ultrasound confirms appendicitis. With a ~15-minute one-way delay (~30-minute round trip), the CMO consults the digital protocol while the ground sends guidance. The crew administers anesthesia (ketamine), performs an appendectomy in 0.38 g, and starts post-operative antibiotics. In a full clinical workflow, the Encounter links pre-operative vitals and imaging, the Procedure, Medications, post-operative wound healing, and the resolved Condition; see the [Autonomous Medical Encounter - Appendicitis Sol 189](Encounter-Emergency-Appendicitis-Sol189.md) Encounter example.

#### 5. ISRU Failure and Crew Stress

On Sol 180 a Sabatier reactor fault cuts CH₄ production by 40%. Repairs take three weeks. Anxiety spikes (GAD-7 scores rise), sleep deteriorates (wearable sensors show reduced REM), and interpersonal tension grows. The RiskAssessment is updated: if production is not restored, the options are a one-way stay or a rescue (neither realistic—an immense psychological burden). The reactor is repaired on Sol 201 and post-crisis behavioral interventions follow. The data shows ISRU status as a critical psychological stressor.

#### 6. Long-Duration Bone Loss Fracture

After 18 months on the surface (roughly 24 months of combined microgravity and partial-gravity unloading), a crew member falls during an EVA with severe ankle pain. Ultrasound suggests a fracture, confirmed by imaging. Closed reduction, splinting, pain management, and 6-8 weeks non-weight-bearing (a challenge in 0.38 g). Healing is monitored. The Condition links the fracture to bone demineralization (prior DEXA showed 15% loss), informing future countermeasure protocols.

### FHIR Profiles and Extensions

#### Core FHIR Resources

* **Observation** — Radiation, environmental, vitals, cognitive, biomarkers, bone density, blood chemistry
* **Procedure** — Mars EVAs, transfers, interventions, ISRU maintenance
* **Condition** — Space adaptation syndrome, SANS, radiation effects, decompression sickness, dust pneumoconiosis, fractures
* **Device** — Orion, Starship, habitats, xEMU, rovers, dosimeters, medical equipment, ISRU plant
* **Location** — Landing sites (areographic coordinates), habitat compartments, storm shelter
* **Encounter** — Mission phases (launch, transit, orbit, descent, surface operations, ascent, return, re-entry)
* **PlanDefinition** — Mission timelines, EVA schedules, medical protocols, countermeasures
* **RiskAssessment** — Radiation (cancer, CNS), bone fracture, behavioral vulnerability, ISRU failure impact
* **MedicationAdministration** — All medications (antibiotics, analgesics, sedatives, radiation countermeasures, bone-protective agents)
* **CarePlan** — Individual health plans (exercise, nutrition, radiation limits, behavioral support)

#### Extensions

* [MissionContext](StructureDefinition-mission-context.md) — Links a resource to a specific Mars mission Encounter (paired with [MissionPhase](StructureDefinition-mission-phase.md) for phase tagging)
* [AreographicCoordinates](StructureDefinition-areographic-coordinates.md) — Mars latitude and longitude for Location resources
* [ISRUStatus](StructureDefinition-isru-status.md) — Links to ISRU production status
* [EVANumber](StructureDefinition-eva-number.md) — Sequential EVA identifier (shared with the Artemis module)
* [CommunicationDelay](StructureDefinition-communication-delay.md) — One-way light-time lag for transmissions
* [MissionSol](StructureDefinition-mission-sol.md), [MarsTimeCoordinate](StructureDefinition-mars-time-coordinate.md), [MCECalendarDate](StructureDefinition-mce-calendar-date.md) — Mission sols, Mars Sol Date and clock readouts, and Mars calendar dates; see [Timekeeping](timekeeping.md)

#### Profiles

* [MarsEVAProcedure](StructureDefinition-mars-eva-procedure.md): Surface EVAs—duration, location, participants, suit, metabolic data, dust exposure, post-EVA health check
* [HabitatEnvironmentalObservation](StructureDefinition-habitat-environmental-observation.md): Atmospheric monitoring—O₂ %, CO₂, pressure, temperature, humidity, dust; subject is the habitat Location
* [ISRUProductionLog](StructureDefinition-isru-production-log.md): ISRU output—propellant mass (kg CH₄, O₂), reactor status, power; links to the ISRU plant Device
* [MarsCrewMemberProfile](StructureDefinition-mars-crew-member.md): Base crew-member `Patient` profile (planned extensions include career radiation dose, flight certification, bone baseline, and resilience score)
* [MissionTimelinePlan](StructureDefinition-mission-timeline-plan.md): PlanDefinition—phases (launch, transit, operations, return), medical protocols, EVA schedules
* [MarsRadiationRiskAssessment](StructureDefinition-mars-radiation-risk-assessment.md): Long-duration exposure—basis is cumulative dose; prediction is cancer/CNS risk
* [AutonomousMedicalEncounter](StructureDefinition-autonomous-medical-encounter.md): Crew-led events with no real-time ground support; groups Observations, Procedures, Conditions, and Medications with communication-delay context

### Examples

The following synthetic instances illustrate a Mars Direct-style mission from crew roster to emergency surgery. All dates and values are invented for demonstration.

* [Mars Direct Mission 2040](Encounter-MarsDirectMission2040.md) — Encounter spanning the whole mission
* [Mars Direct Mission Plan 2040](PlanDefinition-MarsDirectMissionPlan2040.md) — MissionTimelinePlan with phases and EVA schedule
* [Mars Crew Member - Commander Chen](Patient-MarsCrewMember1.md) and [Mission Specialist Okafor](Patient-MarsCrewMember2.md) — crew Patient records
* [Mars Surface Habitat - Jezero Crater](Location-MarsHabitat-Jezero.md) — habitat Location positioned at Jezero Crater (18.38°N, 77.58°E)
* [ISRU Propellant Production Plant](Device-ISRU-Plant-Jezero-1.md) — ISRU plant Device
* [Habitat Environmental Conditions - Sol 125](Observation-HabitatEnvironment-Sol125.md) — HabitatEnvironmentalObservation
* [ISRU Production Log - Sol 210](Observation-ISRU-Production-Sol210.md) — ISRUProductionLog
* [Mars EVA - Sol 147](Procedure-MarsEVA-Sol147.md) — MarsEVAProcedure
* [Cumulative Radiation Dose - Outbound Transit](Observation-CumulativeDose-Transit.md) — CumulativeRadiationDose for the six-month transit
* [Radiation Risk Assessment - Post Outbound Transit](RiskAssessment-RadiationRisk-PostTransit.md) — MarsRadiationRiskAssessment
* [Autonomous Medical Encounter - Appendicitis Sol 189](Encounter-Emergency-Appendicitis-Sol189.md) — AutonomousMedicalEncounter for the illustrative surgery scenario

### Standardized Terminologies

The Mars module defines its own code systems for missions, landing sites, and hardware, plus two small code systems used by the profiles above. Each code system has a matching value set where one exists.

* [MarsMissionsCS](CodeSystem-mars-missions-cs.md) / [MarsMissionsVS](ValueSet-mars-missions-vs.md): Robotic missions (Mariner 4, Viking, Pathfinder, Spirit, Opportunity, Curiosity, Perseverance) plus future crewed missions
* [CrewedMarsMissionsCS](CodeSystem-crewed-mars-missions-cs.md) / [CrewedMarsMissionsVS](ValueSet-crewed-mars-missions-vs.md): Architectures (Mars Direct, DRM 3.0, DRA 5.0, Starship, Project Athena / Olympus)
* [MarsLandingSitesCS](CodeSystem-mars-landing-sites-cs.md) / [MarsLandingSitesVS](ValueSet-mars-landing-sites-vs.md): Candidate sites with coordinates (Jezero, Arcadia, Gale, Elysium, Hellas, Mawrth)
* [MarsCertifiedDevicesCS](CodeSystem-mars-certified-devices-cs.md) / [MarsCertifiedDevicesVS](ValueSet-mars-certified-devices-vs.md): Flight-qualified hardware (Orion, Crew Dragon, ISS ECLSS, EMU, Bio-Monitor)
* [MarsPrototypeDevicesCS](CodeSystem-mars-prototype-devices-cs.md) / [MarsPrototypeDevicesVS](ValueSet-mars-prototype-devices-vs.md): Developmental hardware (Starship, Mars Habitat, xEMU, ISRU Plant, Kilopower, rovers)
* [MarsAllDevicesVS](ValueSet-mars-all-devices-vs.md): Combined certified and prototype devices
* [AerospaceObservationCategoryCS](CodeSystem-aerospace-observation-category-cs.md): Observation categories used by the habitat and ISRU profiles (`operational`, `environmental`, `life-support`)
* [ISRUMetricsCS](CodeSystem-isru-metrics-cs.md): Component codes for ISRU production logs (propellant mass, reactor status, power)

Integration with existing terminologies:

* **SNOMED CT**: Conditions, procedures, findings—gaps include SANS, Martian dust exposure, and Mars EVA
* **LOINC**: Radiation, vitals, atmospheric composition—some Mars metrics need new codes
* **NASA HMTA** (Health and Medical Technical Authority): Exposure limits, medical event categories, crew health requirements

### Integration and Future Directions

**Integration**: Mars data feeds NASA's Lifetime Surveillance of Astronaut Health (LSAH) database for longitudinal tracking; terrestrial EHR handoff; delayed real-time dashboards for Mission Control; environmental alerts trigger operational responses; career dose tracking enforces exposure limits.

**Future**: Interplanetary standardization (asteroids, the moons of Jupiter and Saturn); AI-driven autonomous medicine (digital twins, predictive models); closed-loop life support plus medical ISRU (3D-printed pharmaceuticals, regenerative medicine); permanent-settlement medicine on Mars (obstetrics, pediatrics, community healthcare).

### References

#### Mars Direct Mission Architecture

* Zubrin R, Wagner R. **The Case for Mars: The Plan to Settle the Red Planet and Why We Must.** Free Press, 1996 (revised edition 2011). Source for the Mars Direct artificial gravity (`0.38 g`, `F = 0.0011 W² R`), Hab/ERV living volume, 5 psi / 3.8 psi atmosphere, EVA oxygen budget, and Martian sol timekeeping figures above.
* [Zubrin RM, Baker DA. Mars Direct: A Simple, Robust, and Cost Effective Architecture for the Space Exploration Initiative. AIAA 91-0328, 1991](https://marspapers.org/paper/Zubrin_1991.pdf)
* [Mars Direct - The Mars Society](https://www.marssociety.org/concepts/mars-direct/)
* [Mars Society Founder Makes Case for 'Mars Direct' Path to the Red Planet](https://www.space.com/crewed-mars-direct-missions-robert-zubrin-iac-2019.html)

#### NASA Design Reference Architectures

* [Human Exploration of Mars Design Reference Architecture 5.0 (NASA SP-2009-566)](https://www.nasa.gov/wp-content/uploads/2015/09/373665main_nasa-sp-2009-566.pdf)
* [Proceedings of the Symposium on Manned Planetary Mission 1963](https://ntrs.nasa.gov/api/citations/19640017065/downloads/19640017065.pdf)
* [Manned Mars Landing Presentation To The Space Task Group (von Braun)](https://newspaceeconomy.ca/wp-content/uploads/2023/08/19690804_manned_mars_landing_presentation_to_the_space_task_group_by_dr._wernher_von_braun.pdf)
* [The Post-Apollo Space Program: Directions for the Future](https://www.nasa.gov/history/the-post-apollo-space-program-directions-for-the-future/)

#### SpaceX and Commercial Mars Missions

* [Mission Architecture Using SpaceX Starship for Mars (New Space Journal)](https://www.liebertpub.com/doi/10.1089/space.2020.0058)
* [3 months transit time to Mars using SpaceX Starship (Scientific Reports)](https://www.nature.com/articles/s41598-025-00565-7)
* [About feasibility of SpaceX's human exploration Mars mission scenario with Starship (Scientific Reports)](https://www.nature.com/articles/s41598-024-54012-0)
* [SpaceX: To The Moon and Beyond](https://www.spacex.com/updates#moon-and-beyond)

#### ISRU and Propulsion Systems

* [Sabatier System Design Study for Mars ISRU Propellant Production (NASA)](https://ntrs.nasa.gov/api/citations/20180004697/downloads/20180004697.pdf)
* [A membrane Sabatier system for water recovery and rocket propellant production (Nature)](https://www.nature.com/articles/s41467-025-63667-w)
* [National Strategy for Space Nuclear Power and Propulsion](https://www.federalregister.gov/documents/2020/12/23/2020-28457/posting-of-the-presidential-policy-directive-6-space-policy-national-strategy-for-space-nuclear)
* [NASA tests compact nuclear reactor for Mars base](https://gizmodo.com/nasa-runs-successful-first-tests-of-compact-nuclear-rea-1822233354)
* [Kilopower passes big ground test](https://www.space.com/40479-space-nuclear-reactor-kilopower-passes-big-test.html)

#### Radiation, Dust, and Crew Health

* [NASA. NASA Space Flight Human-System Standard, Volume 1: Crew Health. NASA-STD-3001 Vol 1 Rev C, 2024](https://www.nasa.gov/wp-content/uploads/2024/03/nasa-std-3001-vol-1-rev-c.pdf)
* [Zeitlin C, et al. Measurements of Energetic Particle Radiation in Transit to Mars on the Mars Science Laboratory. Science 340:1080-1084, 2013](https://doi.org/10.1126/science.1235989)
* [Hassler DM, et al. Mars' Surface Radiation Environment Measured with the Mars Science Laboratory's Curiosity Rover. Science 343:1244797, 2014](https://doi.org/10.1126/science.1244797)
* [Cucinotta FA, Durante M. Cancer risk from exposure to galactic cosmic rays: implications for space exploration. Lancet Oncology 7:431-435, 2006](https://doi.org/10.1016/S1470-2045%2806%2970695-7)
* [Hecht MH, et al. Detection of Perchlorate and the Soluble Chemistry of Martian Soil at the Phoenix Lander Site. Science 325:64-67, 2009](https://doi.org/10.1126/science.1172466)
* LeBlanc A, et al. Bone mineral and lean tissue loss after long duration space flight. Journal of Musculoskeletal and Neuronal Interactions 1(2):157-160, 2000.
* NASA Science. Mars: Facts (planetary temperature range). NASA Science Mission Directorate.

#### Robotics and Surface Operations

* [Cooperative robotic exploration of a planetary skylight surface and lava cave](https://www.science.org/doi/10.1126/scirobotics.adj9699)

#### NASA Research and Data

* [NASA Open Science Data Repository](https://smce.nasa.gov/open-science-data-repository-osdr/)

