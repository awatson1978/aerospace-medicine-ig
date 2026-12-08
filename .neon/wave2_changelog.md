# Wave 2 Remediation Change Log (v0.7.4)

**Date:** 2026-12-07  
**Reference Audit:** [diagnostic_audit_report.md](diagnostic_audit_report.md)  
**Deferred by User:** `NutritionProducts.fsh` / `Artemis.NutritionProducts.ndjson` / Artemis II Crew Menu table (pending simulator check).

## Verification Summary
- `sushi .`: **0 Errors, 0 Warnings** (733 FHIR resources exported)
- `python3 scripts/qc_check.py`: **0 findings** (`pages`, `links`, `fsh`, `ndjson`)

## Changes Made

### 1. Home, Downloads, Artemis & Mars Reconciliation
- `input/pagecontent/index.md` — Updated `ExampleAstronaut` claim (added `MarsCrewMember1`/`MarsCrewMember2`), fixed `Kathryn Janeway` spelling, pruned already-implemented topics from the Roadmap.
- `input/pagecontent/downloads.md` — Corrected Star Trek patients description (3 Star Trek characters + 5 generic crew/worker personas).
- `input/pagecontent/missions-artemis.md`, `input/fsh/ArtemisExamples.fsh`, `input/fsh/ArtemisHealthExamples.fsh` — Reconciled Artemis II/III/IV/V dates and labels (`2028-09-01`, `Starship HLS (Artemis IV)`), fixed `MissionContext` (Encounter-only vs. `MissionPhase`), updated Gateway exercise reference to E4D/BFRT, and clarified EBV/CMV slices.
- `input/pagecontent/missions-marsdirect.md` — Fixed Return Transit bone-unloading duration (`24–30 months`), exploration cabin atmosphere (`8.2 psi / ~34% O₂`), appendicitis latency (`15 min` / `30 min` round trip), `MissionContext`, `MarsCrewMemberProfile` scope, `MarsHabitat-Jezero` coordinates, and `AerospaceObservationCategoryCS` codes.

### 2. Flight Readiness, NASA MRID & Screening Reconciliation
- `input/pagecontent/nasa-medical-requirements.md` & `input/fsh/questionnaires/MRIDQuestionnaireProfile.fsh` — Unified `MEDB` expansion to *Medical Evaluation Documents, Volume B (MEDB)*, accurately described `MRIDQuestionnaire` conformance status, and added links to `ConceptMap-MissionPhaseToNASAMissionPhase`, `NASA.CodeSystems.ndjson`, `NASA.ValueSets.ndjson`, and related clinical pages.
- `input/pagecontent/flight-readiness-pilots.md` — Clarified FAA OAM, MedXPress vs. AMCS, FAA pathology codes, and actual `FAA8500Questionnaire` SNOMED coding vs. planned LOINC/RxNorm `$populate` alignment.
- `input/pagecontent/screening-astronaut.md` — Accurately distinguished the baseline `AstronautFlightReadinessQuestionnaire` intake form from the coded EHR blueprint.
- `input/pagecontent/screening-analog.md` — Updated Star Harbor 2026 phrasing, fixed `HERAAnalogMissionApplication` description, and cross-linked `mentalhealth.html`.

### 3. AsMA Abstracts & Orphaned Profile Wiring
- `input/pagecontent/asma-2026-abstracts.md` — Added missing links (`RadioprotectiveAdministration`, `SpaceCGMSummary`, `ActigraphyObservation`, `SpaceSpecimenCollection`), removed stray Motion Sickness bullet, and corrected the shared-extensions claim (`EvidenceSource` is optional/unattached).
- Wired orphaned clinical profiles into their home domain pages:
  - `radiation-tracking.md`: `RadioprotectiveMedication`, `RadioprotectiveAdministration`, `AntioxidantBiomarkerPanel`, `DiagnosticReportMissionContext`, and NASA MRID links.
  - `mentalhealth.md` & `metabolic-hibernation.md`: `SpaceSleepStudy`, `ActigraphyObservation`, `CircadianRhythmAssessment`, `SpaceBodyTemperature`, and `neurocognitive-monitoring.html`.
  - `space-telemedicine.md` & `crew-rescue.md`: `SpacePOCUS`, `SpaceSurgicalProcedure`, `SpaceBloodProduct`, `SpaceTransfusionProcedure`, `SpaceSpecimenCollection`.
  - `fitness.md` & `cardiovascular-countermeasures.md`: `BoneDensityObservation`, `SpaceJointHealthAssessment`, `SpaceECGObservation`, `blood-flow-restriction.html`, and `MEDB 5.1–5.3`.
  - `eva-systems.md`: `DCSRiskAssessment`, `EVAProcedure`, `MarsEVAProcedure`, `hyperbaric-medicine.html`, `missions-artemis.html`, and `MEDB 6.1`/`MR087S`.

### 4. Prose-vs-FSH Tightening & Terminology/Timeline Alignment
- `input/pagecontent/fitness.md` & `input/fsh/ExerciseExamples.fsh` — Fixed case-sensitive `#ared-resistive`, complete code lists, `T2 (COLBERT)` naming, and self-referential `Architectural Alignment`.
- `input/pagecontent/cardiovascular-countermeasures.md` — Fixed `Compremium` → `Compression`, `FDI = 0.702`, `LBNPPressureLevel` placement, `VenousFlowMetricCS` ValueSet claim, and cross-links.
- `input/pagecontent/hyperbaric-medicine.md` & `input/fsh/NeutralBuoyancyTerminology.fsh` — Fixed `BarotraumaAssessment` resource classification (`Observation`), `HyperbaricCapabilitiesVS`/`HyperbaricChamberTypeVS` names, example description, and removed `Caisson disease` from `DecompressionProcedures` ValueSet.
- `input/pagecontent/motion-sickness.md` & `input/fsh/MotionSicknessExamples.fsh` — Fixed shared-extension claims across all 5 profiles and aligned `SMS-Episode-FD2` with `Artemis-IV-Mission` (`2028-09-02`).
- `input/pagecontent/nutrition.md` — Fixed `MacronutrientMetricsCS` code names, `InventoryRiskFlag`, SANS one-carbon metabolism/sodium factor, R4 `Basic` vs. R5 `InventoryItem`, and cross-links (Artemis II menu table untouched per user request).
- `input/pagecontent/neurocognitive-monitoring.md` — Fixed `MissionPhaseCS` codes, zu Eulenburg (2021) biomarker attribution, and `Architectural Alignment` hyperlinks.
- `blood-flow-restriction.md`, `space-omics.md`, `space-telemedicine.md`, `crew-rescue.md`, `eva-systems.md`, `planetary-protection.md`, `biomanufacturing.md` — Tightened profile descriptions to match actual FSH definitions.
- `input/fsh/SharedExtensions.fsh` & `input/fsh/CrewRescue.fsh` — Reconciled `FlightDay` sign convention (negative = `L-N` pre-flight, `0` = launch, positive = `FD+N`) and aligned synthetic Expedition 75 dates (`2025-07-15`).
