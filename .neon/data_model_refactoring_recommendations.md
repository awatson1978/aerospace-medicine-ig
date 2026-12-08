# Data-Model-First Refactoring Recommendations for the Aerospace Medicine IG

**Date:** 2026-12-07  
**Reference Benchmark:** [timekeeping.md](../input/pagecontent/timekeeping.md) + [Timekeeping.fsh](../input/fsh/Timekeeping.fsh)  
**Purpose:** Practical playbook for tightening the IG's 30 other narrative pages so they communicate clear FHIR data models—even when the underlying aerospace domain is policy-driven, sparse-data, or still emerging.

---

## 1. Why One Template Doesn't Fit Every Domain (4 Domain Archetypes)

`timekeeping.md` works so cleanly because orbital timekeeping is computational: there is a continuous physical coordinate (UTC/MSD), deterministic conversions, and hard boundary conditions. Most aerospace medicine domains aren't like that—some are driven by agency politics and moratoriums, some rest on `n=3` pilot datasets, and some are multi-year clinical workflows.

Instead of forcing every page into a physics-style spec, match the **data-model-first framing** to one of **four domain archetypes**:

| Archetype | Nature of the Domain | Core Data-Model Pattern | IG Pages |
|---|---|---|---|
| **A. Physical / Quantitative** | Equations, units, physical limits, sensor streams | **Layered Coordinate / Raw-vs-Derived Contract** + strict UCUM & calculation guardrails | `timekeeping`, `radiation-tracking`, `eclss`, `biomes`, `cardiovascular-countermeasures`, `hyperbaric-medicine`, `scuba-training` |
| **B. Regulatory / Institutional** | Agency mandates, forms, certification boards, shifting rules | **Governance-to-FHIR Boundary Table** (stable FHIR slots vs. volatile policy thresholds) | `flight-readiness-pilots`, `nasa-medical-requirements`, `screening-astronaut`, `screening-analog`, `screening-gimbal`, `planetary-protection`, `eva-systems` |
| **C. Emerging / Sparse-Data** | Single studies (`n=3`, VEG-05, SOMA), conference posters, investigational protocols | **Minimum Viable Observation Contract** (separate raw measurable facts from unvalidated scores; explicit maturity banner) | `metabolic-hibernation`, `neurocognitive-monitoring`, `space-omics`, `blood-flow-restriction`, `space-agriculture`, `biomanufacturing`, `asma-2026-abstracts` |
| **D. Longitudinal Clinical / Mission** | Multi-resource workflows across months/years and mission phases | **Resource-Chain Graph + End-to-End Episode** (how `Encounter`, `Observation`, `Procedure`, `Condition`, `CarePlan`, `Device` link via `MissionContext`/`FlightDay`) | `missions-artemis`, `missions-marsdirect`, `fitness`, `nutrition`, `mentalhealth`, `motion-sickness`, `space-telemedicine`, `crew-rescue` |

---

## 2. The Reusable "Data-Model-First" Page Skeleton

Every domain page can be tightened into **6 concise sections** (cutting 20–35% redundancy while making it far easier for an implementer to build from):

1. **The Modeling Distinction (1 short paragraph + 3–5 row table):** Name the concepts people conflate in this domain and which FHIR resource/extension carries each one (just like `timekeeping.md`'s *"The word time hides four different things"* table).
2. **Resource Graph (1 small diagram or bullet chain):** Show how resources connect (`Patient` ← `Encounter` ← `Observation`/`Procedure`/`Condition`, plus `Device`/`Location`).
3. **Implementation Rules (`SHALL` / `SHOULD` / `SHALL NOT`):** 3–6 concrete guardrails—especially *what NOT to do* (e.g., never overload `Condition.subject` with hardware, never mix intake codes with product substance codes, never treat composite scores as validated clinical instruments).
4. **Artifacts & Terminology (listed ONCE):** One clean table of Profiles, Extensions, CodeSystems, ValueSets, and SearchParameters. Eliminate the current 2×–3× repetition of profile lists across `Architecture`, `Data Model`, and `Summary` subsections.
5. **One Worked Scenario + Search Pattern:** One coherent example (or JSON snippet that actually validates against the FSH profile) plus 2–3 `GET [base]/...` search examples showing how an implementer retrieves the data.
6. **Maturity & Scope Fence:** Explicitly state what is **Operational**, **Pilot / Investigational**, or **Planned (not yet defined)** so policy shifts or sparse evidence don't undermine the spec's credibility.

---

## 3. Page-by-Page Data-Model Tightening Recommendations

### Archetype A — Physical & Quantitative Domains

- **[radiation-tracking.md](../input/pagecontent/radiation-tracking.md)**
  - *Core distinction to put up front:* Separate **(1) Point/interval exposure** (`SpaceRadiationExposure`), **(2) Rolling/career accumulation** (`CumulativeRadiationDose`), **(3) Detector hardware** (`RadiationDetector`), **(4) Clinician interpretation/certification sign-off** (`SpaceRadiationSummary`), and **(5) Pharmacologic radioprotection** (`RadioprotectiveMedication`/`Administration`).
  - *Key rules to add:* Effective dose (`mSv`) vs. organ equivalent dose (`mGy-Eq` / `mSv`) **SHALL NOT** be assumed ordered (`skin` can exceed whole-body effective dose); passive vs. active dosimetry **SHOULD** cite `Device` so reconciliation is traceable.
  - *Structural trim:* Merge the 3 overlapping architecture sections (`FHIR Implementation Architecture`, `Data Model Architecture`, `Enhanced Data Collection`) into one.
- **[eclss.md](../input/pagecontent/eclss.md) & [biomes.md](../input/pagecontent/biomes.md)**
  - *Core distinction to put up front:* Separate **high-frequency vehicle telemetry** (belongs in logical models / MQTT / time-series stores, NOT individual FHIR Observations per second) from **clinical/threshold events** (FHIR `Observation` targeting `Location`/`Device` when an SMAC or alarm threshold is crossed).
  - *Consolidation:* Explicitly scope `eclss.md` = pressurized spacecraft/habitat life support, `biomes.md` = Earth-based closed-dome & bioregenerative analogs (moving the atmospheric overlap to reference `eclss.md`), and reconcile both with `HabitatEnvironmentalObservation` in `MarsDirectProfiles.fsh`.
  - *FSH follow-up:* Replace the empty 5-line `environmental-monitoring` stub with real constraints (or retire it in favor of `HabitatEnvironmentalObservation`).
- **[cardiovascular-countermeasures.md](../input/pagecontent/cardiovascular-countermeasures.md)**
  - *Core distinction to put up front:* Separate **raw Doppler timing components** (`forward`, `retrograde`, `zero`, `total`) from the **derived Flow Directionality Index (`FDI`)**, and separate **gravity/LBNP exposure** (`Procedure`) from **vascular response** (`Observation`).
  - *Key rule to add:* Implementers **SHOULD** preserve raw timing components so `FDI` is recomputable (`scripts/` self-test candidate, like `mars_time.py`!).
  - *Consolidation:* Pull the 4D Flow MRI and coagulation-biomarker protocol out of `fitness.md` into this page so venous stasis lives in one place.
- **[scuba-training.md](../input/pagecontent/scuba-training.md) & [hyperbaric-medicine.md](../input/pagecontent/hyperbaric-medicine.md)**
  - *Core distinction to put up front:* Separate **training/dive exposure** (`NeutralBuoyancySession`, `DiveProfile`), **fitness-to-dive clearance** (`DiveMedicalClearance`), **clinical injury** (`DecompressionSickness` = `Condition`, `BarotraumaAssessment` = `Observation`), **recompression therapy** (`HyperbaricTreatment` = `Procedure`), and **chamber capability** (`HyperbaricChamber` = `Location`).
  - *Structural trim:* Collapse the 4 repeated bullet-then-prose blocks in `scuba-training.md` and the triple profile listing in `hyperbaric-medicine.md`.

---

### Archetype B — Regulatory, Policy & Institutional Domains

*Key principle for politics-driven domains:* **Decouple the FHIR structure from the policy numbers.** Standards like FAA medical rules, commercial spaceflight moratoriums (currently extended to Jan 1, 2028), and NASA MRIDs change through rulemaking, not physics. Model the **workflow roles, provenance, and decision artifacts** cleanly, and keep policy thresholds in ValueSets/Questionnaires or external references rather than hardcoding them as permanent truths.

- **[flight-readiness-pilots.md](../input/pagecontent/flight-readiness-pilots.md)**
  - *Core distinction to put up front:* Separate **applicant self-report** (MedXPress Items 1–20 → `QuestionnaireResponse`), **EHR pre-population** (US Core `Condition`/`MedicationRequest`/`Observation` via SDC `$populate`), **AME examination** (AMCS Items 21–64 → `Observation`/`DiagnosticReport`), and **FAA certification disposition** (Class 1/2/3, Special Issuance, Deferred, Denied).
  - *Trim:* Move the policy-whitepaper sections (*"Incentivize Adoption"*, *"Develop Concept of Operations"*) into a brief 1-paragraph context note and expand the FHIR `$populate` / `QuestionnaireResponse` workflow.
- **[nasa-medical-requirements.md](../input/pagecontent/nasa-medical-requirements.md)**
  - *Core distinction to put up front:* Add a 4-row **NASA Standards Hierarchy table** explaining how **OCHMO-STD-100.1A** (astronaut selection/certification), **NASA-STD-3001** (human-system crew health limits), **SSP 50260 / 50667** (ISS MORD/MEDB), and **JSC 28913** (MRID operational data-collection specs) relate—solving one of the biggest cross-IG confusion points.
  - *Data-model rule:* Show how an MRID `Questionnaire` → `QuestionnaireResponse` → extracted clinical `Observation`/`DiagnosticReport` maps to `MissionPhaseToNASAMissionPhase` ConceptMap.
- **[screening-astronaut.md](../input/pagecontent/screening-astronaut.md), [screening-analog.md](../input/pagecontent/screening-analog.md), [screening-gimbal.md](../input/pagecontent/screening-gimbal.md)**
  - *Core distinction to put up front:* Frame all three around one shared **Screening Pattern**: `Questionnaire` (intake) → `QuestionnaireResponse` → `Condition`/`Observation` (contraindications) → `Bundle` (`collection`, optional entries) or clearance `Observation`/`Procedure`.
  - *Politics/scope boundary:* Explicitly separate **government career astronaut standards** (NASA/ESA/MSMB), **ISS-docking commercial standards** (Axiom), **free-flying commercial standards** (Inspiration4/Polaris), and **analog/training facility waivers** (HERA/CHAPEA/Star Harbor/Gimbal).
- **[planetary-protection.md](../input/pagecontent/planetary-protection.md) & [eva-systems.md](../input/pagecontent/eva-systems.md)**
  - *Core FHIR R4 boundary rule to make explicit:* FHIR R4 restricts `Condition.subject`, `Procedure.subject`, and `RiskAssessment.subject` to `Patient | Group`. Document the IG's explicit convention for **non-human subjects** (spacecraft, habitats, suits, cleanroom surfaces): use `Observation.focus`/`Device`/`Location` where possible, and `Group` (type `device` or `substance` / hardware cohort) when a `Condition`, `Procedure`, or `RiskAssessment` is required.
  - *EVA distinction:* Separate **suit model catalog** (`DeviceDefinition`: `XEVASSuitDefinition`), **physical suit instance & state** (`Device` + `SuitOperationalState`), **logistics/delivery** (`SupplyDelivery`: `EVASuitProvisioningRecord`), **readiness** (`Observation`: `SuitRedundancyAssessment`), and **clinical EVA execution/risk** (`EVAProcedure`, `DCSRiskAssessment`).

---

### Archetype C — Emerging & Sparse-Data Research Domains

*Key principle for sparse-data domains:* **Don't invent fake precision or pretend a pilot study is a clinical standard.** Put an explicit maturity badge at the top (*Investigational / Research Model*), model the **raw experimental inputs and outputs** cleanly so future studies can plug in, and keep unvalidated composite scores clearly labeled as non-normative.

- **[metabolic-hibernation.md](../input/pagecontent/metabolic-hibernation.md)**
  - *Core distinction:* Separate **existing sleep/temperature profiles** (`SpaceSleepStudy`, `CircadianRhythmAssessment`, `SpaceBodyTemperature` — usable today) from **investigational pharmacologic torpor protocols** (proposed `MetabolicSuppressionProtocol` / `ResourceConservationAssessment`).
  - *Rule:* Research dosing regimens **SHALL** carry `HTEST` / research provenance and **SHALL NOT** be represented as operational clinical `MedicationRequest` orders.
- **[neurocognitive-monitoring.md](../input/pagecontent/neurocognitive-monitoring.md)**
  - *Core distinction:* Separate **individual test administrations** (PVT, DSST, BART → discrete `Observation` per run, never mission averages), **structural/ocular imaging** (`SANSAssessment`, brain MRI), **blood injury biomarkers** (NfL, GFAP), and **behavioral/mood state** (cross-linked to `mentalhealth.md`).
- **[space-omics.md](../input/pagecontent/space-omics.md)**
  - *Core distinction:* Follow the physical chain: **Biological `Specimen`** (+ `BiobankLocation` for CAMbank traceability) → **Assay `Observation`** (`MultiOmicsObservation` with `MissionPhase`/`FlightDay`) → **Sequence `MolecularSequence`** (`SpaceMolecularSequence`) → **Derived `RiskAssessment`** (`OmicsRiskAssessment`) → **Actionable `CarePlan`** (`PersonalizedCountermeasurePlan`).
- **[blood-flow-restriction.md](../input/pagecontent/blood-flow-restriction.md)**
  - *Core distinction:* Separate **cuff hardware** (`BFRTDevice`), **protocol template** (`BFRTActivityDefinition`), **single session** (`BFRTProcedure` + `OcclusionPressure` + `bodySite`), **musculoskeletal outcomes** (`BFRTOutcomeObservation`), and **vascular safety screening** (linked to `cardiovascular-countermeasures.md`).
  - *FSH follow-up:* Split imaging (`muscle-csa`) and serum lab (`p1np`) into separate `Observation` instances rather than mixing them as components of one Observation.
- **[space-agriculture.md](../input/pagecontent/space-agriculture.md) & [biomanufacturing.md](../input/pagecontent/biomanufacturing.md)**
  - *Core distinction:* Clearly fence **crop/bioreactor hardware & feedstock** (`Device`, `Substance`) and **environmental/output measurements** (`Observation`: `BLiSSResourceOutput`, `MicrobialViabilityAssay`) away from human clinical `Condition` resources (fixing `space-agriculture.md`'s proposal to use `Condition` for growth-chamber state).
- **[asma-2026-abstracts.md](../input/pagecontent/asma-2026-abstracts.md)**
  - *Role clarification:* Keep this page strictly as a **provenance index** mapping conference posters to profiles, while moving all clinical/workflow guidance onto the home domain pages (or creating short home pages for CGM, Hematology/Anemia, and Transfusion Medicine if those modules grow).

---

### Archetype D — Longitudinal Clinical & Mission-Narrative Domains

- **[missions-artemis.md](../input/pagecontent/missions-artemis.md) & [missions-marsdirect.md](../input/pagecontent/missions-marsdirect.md)**
  - *Core distinction to put up front:* Frame each mission page as an **assembly hub** showing how the mission `Encounter` + `PlanDefinition` (`MissionPlan` / `MissionTimelinePlan`) + `Location` (`HabitatLocation`) + `Device` tie together all the clinical domain profiles (`Radiation`, `Fitness`, `Nutrition`, `Mental Health`, `EVA`, `Timekeeping`) via `MissionContext` + `MissionPhase`.
  - *Trim:* Collapse `Core Concepts` + `Data Architecture` into one concise Resource Graph + Domain Matrix table.
- **[fitness.md](../input/pagecontent/fitness.md)**
  - *Core distinction:* Separate **hardware** (`Device`: T2, ARED, CEVIS, E4D), **session event** (`Procedure`), **per-session telemetry** (`SpaceExerciseActivityMeasure` — heart rate, power, harness load), **weekly rollup** (`SpaceEVSMinutesPerWeek`), and **periodic musculoskeletal outcomes** (`BoneDensityObservation`, `SpaceJointHealthAssessment`).
- **[nutrition.md](../input/pagecontent/nutrition.md)**
  - *Core distinction (already half-built, make it the centerpiece):* Separate **food catalog / Nutrition Facts** (`NutritionProduct` logical model — SNOMED CT *substance* codes), **consumed intake** (`SpaceNutritionIntake` — *intake* codes), **onboard stores** (`SpaceNutritionInventoryItem` — `Basic` in R4), **fluid balance** (`HydrationStatusObservation`), and **cumulative deficit risk** (`CalorieDeficitAssessment` / `MetabolicRiskSummary`).
  - *Rule to add:* Product nutrient labels **SHALL** use substance concepts (`SNOMED CT`), whereas crew consumption logs use intake observation codes (`LOINC` / `MacronutrientMetricsCS`).
- **[mentalhealth.md](../input/pagecontent/mentalhealth.md)**
  - *Core distinction:* Separate **self-reported state** (`BehavioralHealthState`), **objective biomarkers** (cortisol `LOINC 2143-6`, HRV `80404-7`, sleep `SpaceSleepStudy`, PVT), **derived/non-validated composite burden** (`CumulativeStressBurden` — explicitly fenced as an IG-defined index, not a clinical instrument), and **interventions** (`PsychologicalCountermeasureActivity`).
- **[motion-sickness.md](../input/pagecontent/motion-sickness.md)** *(already very close to ideal!)*
  - *Small polish:* Move `### Adverse Events` above `### FHIR Profiles and Extensions` so clinical narrative stays together and FHIR specs stay together, and add one brief worked JSON/search snippet.
- **[space-telemedicine.md](../input/pagecontent/space-telemedicine.md) & [crew-rescue.md](../input/pagecontent/crew-rescue.md)**
  - *Core distinction:* On `space-telemedicine.md`, separate **clinical event time** (`effective[x]`) from **transmission/receipt time** (`Communication.sent`/`.received`) and **link latency** (`CommunicationLatency` / `CommunicationDelay`), linking directly to `timekeeping.md`. On `crew-rescue.md`, map the **Warn → Gather → Work** operational sequence 1:1 to `SpaceEmergencyCondition` → `EmergencyCarePlan` → `EmergencyEvacuationProcedure` (+ `SpacePOCUS`/`SpaceSurgicalProcedure`/`SpaceTransfusionProcedure`).

---

## 4. Suggested Next Steps (When Ready)

1. **Pick 1 pilot page per archetype** to test this refactoring before doing a broad sweep:
   - *Archetype A:* `radiation-tracking.md` (highest reader traffic, biggest win from merging 3 architecture sections)
   - *Archetype B:* `flight-readiness-pilots.md` or `nasa-medical-requirements.md` (cleanest governance-to-FHIR showcase)
   - *Archetype C:* `space-omics.md` or `blood-flow-restriction.md` (clean specimen/session chain)
   - *Archetype D:* `nutrition.md` (now that `NutritionProduct` substance codes vs. `SpaceNutritionIntake` intake codes give it a crystal-clear modeling distinction!)
2. **Add a tiny `scripts/check_examples.py` (optional):** Inspired by `scripts/mars_time.py --self-test`, a lightweight script to check quantitative invariants across examples (e.g., `FDI` formula, Atwater kcal math, chronological ordering of pre/post-sterilization timestamps, `FlightDay` vs. mission launch date) so math/timeline drift can never creep back in.
