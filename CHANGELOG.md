# Changelog

## 0.8.2 (2026-12-07) — NASA JSC 28913 MEDB/MR Reconciliation & Profile Conformance

Reconciles all 29 MEDB and MR `Questionnaire` resources and `nasa-medical-requirements.md` against the primary NASA JSC 28913 MRID PDFs in `research/`, fixes hallucinated/swapped LOINC codes, and brings 29/29 instances into full `MRIDQuestionnaire` profile conformance.

### Changed

- **Profile & Terminology** (`MRIDQuestionnaireProfile.fsh`, `NASAMRIDCodeSystems.fsh`):
  - Replaced redundant custom `MRIDLaunchContext` extension/CS/VS with standard SDC `sdc-questionnaire-launchContext` slicing on `MRIDQuestionnaire`; added `MRIDMetadata` RuleSet.
  - Switched all 29 MEDB/MR questionnaires from base `Questionnaire` to `InstanceOf: MRIDQuestionnaire` with `MRIDSponsor`, `MRIDDiscipline`, and `MRIDDocumentNumber` populated; eliminated all 32 CodeSystem display mismatches.
  - Added 6 NASA hardware codes (`#csa-cp`, `#gsc`, `#rad-detector`, `#isokinetic-dynamometer`, `#winscat`, `#ehs-water-kit`) to `NASAMedicalHardwareCS`.
- **MEDB / MR Primary-Source Reconciliation** (`input/fsh/questionnaires/*.fsh`, `sushi-config.yaml`):
  - `MEDB 1.14` → `MEDB 1.13 Body Mass Measurement` (`MEDB113BodyMassQuestionnaire`); fixed 14 pure-tone audiometry LOINCs (`MEDB 1.8`), 6 ophthalmology VA/IOP LOINCs (`MEDB 1.10`), and 5 DXA BMD/body-composition LOINCs (`MEDB 1.11`).
  - Swapped `MEDB 2.2` (*H. Pylori Testing*) and `MEDB 2.4` (*MRSA Nasal Screen and Suppression*).
  - Rewrote `MEDB 5.1` (*Functional Fitness Assessments*), `MEDB 5.2` (*On-Orbit Strength & Conditioning Monitoring*), and `MEDB 5.3` (*Isokinetic Testing*) with verified grip-strength LOINCs (`83174-3`, `83176-8`).
  - Removed wrong LOINC codes (`73536-5` on `MEDB 3.1`, `44249-1` on `MEDB 7.1`); rewrote `MEDB 7.4` (*Cognitive Assessment / WinSCAT*), `MEDB 7.5` (*Behavioral Observation of Training*), `MR008L` (*CSA-CP*), `MR022S` (*Shuttle Environmental Microbiology*), `MR032L` (*ISS Private Family Conferences*), `MR036L` (*Grab Sample Container*), `MR050L` (*Surface Sampler Kit*), `MR051L` (*ISS Water Microbiology*), `MR054L` (*ISS Potable Water Quality Monitoring*), `MR092L` (*Rad Detector*), and `MR093L` (*IV-TEPC*).
- **Narrative & NDJSONs** (`nasa-medical-requirements.md`, `occupational-physical-requirements.md`, `NASA.*.ndjson`):
  - Refactored `nasa-medical-requirements.md` with a 4-layer data-model-first overview, RFC-2119 rules, accurate JSC 28913 titles/schedules, and updated links; regenerated `NASA.Questionnaires.ndjson`, `NASA.CodeSystems.ndjson`, and `NASA.ValueSets.ndjson`.

## 0.8.1 (2026-12-07) — Occupational Physical Requirements & Timekeeping Polish

Adds the first data-model-first Flight Readiness page derived from St-Martin et al. (2025), stashes the source PDF in `input/references/`, and polishes `timekeeping.md` and IG artifact grouping.

### Added

- **Page** `occupational-physical-requirements.md` (`Flight Readiness > Occupational Physical Requirements`): separates laboratory physiological capacity, occupational task performance, Physical Employment Standard (PES) thresholds, and readiness disposition; defines 6 RFC-2119 rules, all 14 physiologically assessed astronaut tasks, preliminary NASA-STD-3001 / HRP-47052 criteria, literature ROC predictor thresholds, reused vs. proposed FHIR artifacts, and an illustrative JSON example.
- **Reference PDF**: `input/references/Occupational Physical Requirements for Astronauts.pdf` (St-Martin et al., *Aerosp Med Hum Perform* 2025; 96(3):234–250).
- **Artifact Group**: Added `Timekeeping` group (`Off-Earth Timekeeping`, 11 conformance/terminology/search-parameter resources) to `sushi-config.yaml`.

### Changed

- **`timekeeping.md`**: Standardized American English spelling (`modeled`, `analog`, `recognized`, `synchronization`, `synchronized`), aligned the `2026-08-12` MSD test-vector attribution, and percent-encoded parentheses in the Allison & McEwen (2000) DOI link.
- **Terminology NDJSONs**: Regenerated `SpaceHealth.CodeSystems.ndjson` and `SpaceHealth.ValueSets.ndjson` to include the new Timekeeping terminology.

## 0.8.0 (2026-12-07) — Timekeeping and Mars time

Adds a Timekeeping page (Missions > Timekeeping) and the first off-Earth time artifacts. The native FHIR timestamp stays the clinical timeline; Mars time is carried as typed alternate representations on the timestamp.

### Added

- **Page** `timekeeping.md`: the layered time model, six conformance rules, Mars time scales, the Martian Common Era calendar, mission sols, clinical semantics, search, and conformance test vectors. Lunar time and clock synchronisation are placeholder sections.
- **Extensions**: `mars-time-coordinate` (Mars Sol Date with optional MTC/MXT/LMST/LTST readout), `mce-calendar-date` (Martian Common Era date), `mission-sol` (mission-relative sol with explicit epoch). Invariants `mtc-1`, `mce-1` to `mce-3`, `msol-1`.
- **Terminology**: `time-scale-cs` (UTC, TAI, TT, MTC, MXT, LMST, LTST; shared across planetary bodies), `mars-time-scale-vs`, `mars-calendar-system-cs`/`-vs`, `mce-weekday-cs`/`-vs`.
- **SearchParameters**: `mars-msd`, `mission-sol` (the first in this guide).
- **Example** `Timekeeping-Fixture-2010-01-01` (Observation).
- **Script** `scripts/mars_time.py`: NASA Mars24 and MCE conversions with a self-test against the published Mars24, MarsDate and Wikipedia vectors. Generates every Mars value in the examples.

### Changed

- `areographic-coordinates`: description and element text now state planetocentric latitude and east-positive longitude, 0 <= longitude < 360. No structural change; existing coordinates in this guide were already east-positive.
- `autonomous-medical-encounter`: adds the optional `missionSol` extension.
- `Emergency-Appendicitis-Sol189`: `period` moved from 2041-05-18/19 to 2041-09-11T05:54Z – 2041-09-12T10:54Z. Counted from the 2041-03-01 landing at Jezero, the old dates fell on Sol 76, not Sol 189. The example now carries `missionSol` and Mars time annotations on both ends of the period.

## 0.7.10 (2026-12-07) — *The Case for Mars* fact-check & Mars Direct updates

Cross-checked `missions-marsdirect.md` against *The Case for Mars* (Zubrin & Wagner) key facts and figures.

### Changed

- **Mars Direct page (`missions-marsdirect.md`)**:
  - Specified `0.38 g` tethered artificial-gravity target (`F = 0.0011 W² R`, 1 rpm at 345 m / 2 rpm at 86 m, 6 rpm human tolerance) and noted the reusable SSTO propellant requirement (~332 t from 20 t H₂) alongside the standard two-stage ERV (~100 t).
  - Added ~101 m² (1,083 ft²) Hab volume, tighter ERV return-cabin confinement (~half Hab living space), and the 24 h 39.6 min Martian sol (`1.0275×` terrestrial time) circadian factor.
  - Contrasted NASA-STD-3001 exploration atmospheres with *The Case for Mars*'s nitrogen-minimized 5 psi habitat (`3.5 psi O₂ / 1.5 psi N₂`), 5 psi pure-O₂ rover (no airlock/pre-breathe), and 3.8 psi pure-O₂ suits (~12 kg O₂/day, ~7 t total), noting 95% CO₂ (>1% toxicity) vs. ~4.3% N₂/Ar scarcity.
  - Unified communication latency to `3–22 minute one-way delays` and added *The Case for Mars* (Zubrin & Wagner, 1996 / revised ed. 2011) to References.

## 0.7.9 (2026-12-07) — Artemis II NutritionProducts sync & Nutrition Facts enrichment

Reconciles the 41 Artemis II crew menu `NutritionProduct` resources across `NutritionProducts.fsh`, `Artemis.NutritionProducts.ndjson`, and `nutrition.md`, adding per-serving Nutrition Facts and product characteristics.

### Changed

- **Artemis II `NutritionProduct` logical model & instances** (`NutritionProducts.fsh`, `Artemis.NutritionProducts.ndjson`, `nutrition.md`):
  - Populated `code`, `category`, `instance`, and `note` fields in `Artemis.NutritionProducts.ndjson` (replacing previously empty `{}` objects) and added `meta.source` + `HTEST` provenance tags.
  - Added `nutrient` (`item.concept` + `amount` Ratio per 1 serving) and `characteristic` (`Serving Size`, `Preparation Method`) to the `NutritionProduct` logical model and all 41 instances.
  - Encoded per-serving Nutrition Facts using SNOMED CT substance/nutrient concepts (`Energy` `226887002`, `Protein` `88878007`, `Carbohydrate` `2331003`, `Fat` `256674009`, `Dietary fiber` `116272000`, `Sodium` `39972003`) with Atwater-consistent USDA/NASA spaceflight simulation estimates.
  - Reconciled preparation methods (`rehydratable` for vegetable quiche, breakfast sausage, and spicy green beans), consistent light salting for almonds and cashews, and `Cauliflower au gratin` (`artemis-024`, 165 kcal), and synced the `nutrition.md` menu table 1:1.

## 0.7.8 (2026-12-07) — Wave 4 reference curation & IG packaging

Fourth and final remediation wave following the diagnostic audit (see `.neon/diagnostic_audit_report.md` and `.neon/wave4_changelog.md`). Curates the reference library, cleans up FSH typos/stubs/dead files, and organizes the IG Artifacts page into clinical and mission domains.

### Changed

- **Reference library curation (`references.md`)**:
  - Consolidated 33 fragmented sections into 12 domain categories, pruned 15 off-topic/tabloid/hotlinked-PNG entries, deduplicated URLs, stripped tracking query parameters, and normalized 529 entries.
- **FSH hygiene & typo cleanup**:
  - Renamed 6 misspelled `RiskAssesment*` instances to `RiskAssessment*` and fixed `"explotion"` / `"Calorie Ristrction"` (`RiskAssessment.fsh`); fixed `UsDeptOfDefence` name (`"ment of Defense"` → `"Department of Defense"`, `Organization.fsh`).
  - Removed SUSHI starter boilerplate comments and `"STUB - "` prefixes from published descriptions (`Contract.fsh`, `InsurancePlan.fsh`, `Condition.fsh`, `Location.fsh`, `Device.fsh`, `Organization.fsh`) and fixed `"outer space"`, `"controlled"`, and `"Lagrange Point 2"`.
  - Updated `Observation.Kepler.ECI.1` to instantiate `AstrodynamicsObservation` and removed 2 dead 100%-commented-out Kepler JSON files (`Observation.Kepler.ECEF.fsh`, `Observation.Kepler.SEZ.fsh`).
- **IG packaging (`sushi-config.yaml`)**:
  - Aligned `index.md` page title with `Aerospace Medicine Implementation Guide`, added `contact:` metadata, and grouped 457 conformance, terminology, ConceptMap, and Questionnaire artifacts into 11 domain `groups:` for `artifacts.html`.

## 0.7.6 (2026-12-07) — Wave 3 editorial & natural English polish

Third remediation wave following the diagnostic audit (see `.neon/diagnostic_audit_report.md` and `.neon/wave3_changelog.md`). Standardizes IG voice, removes repetitive/theatrical prose, clarifies clinical and environmental scope, and aligns formatting across all 31 narrative pages.

### Changed

- **Tone & natural English tightening**:
  - Replaced dramatic/magazine-style openers and closing manifestos across `radiation-tracking.md`, `mentalhealth.md`, `fitness.md`, `nutrition.md` (Artemis II menu table untouched), `missions-artemis.md`, and `missions-marsdirect.md`.
  - Framed the E4D / treadmill-replacement study groups (`NTRS 20240000929`), corrected LeBlanc (1995) muscle-loss figures, fixed `Olink` spelling, defined `L-`/`FD`/`R+` timepoints, and removed duplicate/pop-press references in `fitness.md`.
  - Removed radiation-tracking template cloning and tempered Biosphere 2 caloric-deficit framing in `nutrition.md`.
  - Fixed ISS latency vignette and third-quarter phenomenon framing in `mentalhealth.md`, and replaced `rad` with `mSv` / unified `Project Athena / Olympus` naming in the mission pages.
- **Scope, clinical clarity & reference formatting**:
  - Distinguished Earth-dome differential pressure (`pressure_diff_pa`) from pressurized spacecraft in `biomes.md`; named dexmedetomidine and clarified oral loading doses in `metabolic-hibernation.md`; fixed `"bone stress"` → `"skeletal unloading"` and bare reference URLs in `hyperbaric-medicine.md`; fixed typos, duplicate links, and query params in `eclss.md`.
- **Site-wide editorial hygiene**:
  - Removed inconsistent Jekyll YAML frontmatter (`layout: default`) from 8 pages so all 31 pages rely uniformly on `sushi-config.yaml`.
  - Standardized American English (`meters`, `penalizing`, `color`, `modeled`, `maneuvers`) across `input/pagecontent/`.
  - Fixed punctuation and `"lunar habitation"` in `index.md`, italicized bacterial/fungal genera and labeled families in `space-agriculture.md`, and removed 2 stray SOMA references in `space-telemedicine.md`.

## 0.7.4 (2026-12-07) — Wave 2 prose-vs-FSH & cross-page reconciliation

Second remediation wave following the diagnostic audit (see `.neon/diagnostic_audit_report.md` and `.neon/wave2_changelog.md`). Reconciles prose-vs-FSH drift, mission timelines, shared extensions, and wires orphaned clinical profiles into their home domain pages.

### Fixed

- **Timelines & shared conventions**:
  - Reconciled Artemis III→IV dates/labels (`ArtemisExamples.fsh`, `ArtemisHealthExamples.fsh`, `MotionSicknessExamples.fsh`), Expedition 75 dates (`CrewRescue.fsh`), and `FlightDay` sign convention (`SharedExtensions.fsh`).
- **Orphaned profiles & cross-page reconciliation**:
  - Unified `MEDB` expansion (*Medical Evaluation Documents, Volume B*), accurately documented `MRIDQuestionnaire` conformance status, and linked `ConceptMap-MissionPhaseToNASAMissionPhase` and NASA MRID terminology on `nasa-medical-requirements.md`.
  - Fixed `asma-2026-abstracts.md` shared-extensions claim, added omitted profiles, and wired 16 orphaned clinical profiles (`SleepMonitoring`, `TemperatureMonitoring`, `RadioprotectiveCountermeasures`, `CardiacMonitoring`, `MusculoskeletalMonitoring`, `AustereProcedures`, `TransfusionMedicine`, `DCSRiskAssessment`) into their home clinical pages.
- **Prose-vs-FSH alignment**:
  - Tightened prose-vs-FSH alignment across `flight-readiness-pilots.md`, `screening-astronaut.md`, `screening-analog.md`, `fitness.md`, `cardiovascular-countermeasures.md`, `hyperbaric-medicine.md` (+ `NeutralBuoyancyTerminology.fsh`), `motion-sickness.md`, `nutrition.md` (excluding Artemis II menu table pending simulator check), `neurocognitive-monitoring.md`, `blood-flow-restriction.md`, `space-omics.md`, `space-telemedicine.md`, `crew-rescue.md`, `eva-systems.md`, `planetary-protection.md`, `biomanufacturing.md`, `index.md`, and `downloads.md`.
- **Build scripts**:
  - Updated `_build.sh` and `_genonce.sh` to move build output directly to `docs/` (preserving `docs/package-list.json` and ensuring `docs/.nojekyll`).

## 0.7.2 (2026-12-07) — Wave 1 quality-control & integrity fixes

First remediation wave following the full 31-page / 737-artifact diagnostic audit (see `.neon/diagnostic_audit_report.md`). Focuses on FHIR R4 validity defects, clinical/physics/math errors, NDJSON bulk-import hygiene, prompt-leakage removal, and broken links.

### Fixed

- **FHIR R4 structural, coding, and terminology bugs**:
  - `FAA8500Questionnaire` (`Questionnaire.fsh`): fixed `ecg` coded as SNOMED `54550000` (Electroencephalogram) → `29303009` (Electrocardiographic procedure); replaced mismatched LOINC-OID/SNOMED `application-type` answer options with `valueString`; removed `required = true` and duplicate `text` on `#display` item `ame-declaration`.
  - `AstronautFlightReadinessQuestionnaire` (`Questionnaire.fsh`): removed HERA copy-paste US citizenship and 28–55 age restrictions (preserved in `HERAAnalogMissionApplication`); added `answerOption` choices to `certStatus`.
  - `GimbalScreening` (`GimbalScreening.fsh`, `screening-gimbal.md`): changed Bundle `type` from `#document` → `#collection`, relaxed contraindication slices from `1..*` → `0..*`, removed `Body height (observable entity)` from `GimbalContraindicatedConditions`, added hypertension and cardiac arrhythmia SNOMED codes, and removed SUSHI boilerplate/commented draft profiles.
  - NASA MRID questionnaires (`input/fsh/questionnaires/*.fsh`): fixed 32 R4-invalid `#display` items carrying `initial.valueString` (converted to `type = #string` with `readOnly = true`).
  - `Nutrition.fsh` & `nutrition.md`: replaced serum protein LOINC `2692-2` with `MacronutrientMetricsCS#protein-grams` for dietary protein intake; replaced mass unit `[oz_av]` with fluid volume `[foz_us]` in `WaterVolumeUnitsVS`.
  - `CardiovascularCountermeasures.fsh`: reconciled `FDI-Components-001` (and paired `IJV-Flow-During-LBNP-001`) FDI ratio from `0.85` → `0.702` to match raw flow timings (`4.2, 0.3, 0.5, 5.0 s`).
  - `BloodFlowRestriction.fsh` & `blood-flow-restriction.md`: updated `BFRT-LowerBody-Session-001` thigh occlusion pressure (`80 mmHg` → `150 mmHg`, ~70% LOP) and added vascular/DVT screening guidance.
  - `TransfusionMedicine.fsh`: removed fixed `productCategory = #cells` on `SpaceBloodProduct` so `#freeze-dried-plasma` can use `#fluid`.
  - `SpaceTelemedicine.fsh`: corrected ISS-to-ground latency (`1.3 s` → `0.4 s`).
  - `mentalhealth.md`: fixed inline Example 2 (`CumulativeStressBurden`) `"stress units"` → `"score"` to match `Observation.fsh`.
  - `PlanetaryProtection.fsh` & `planetary-protection.md`: added `Condition` and `RiskAssessment` to `PlanetaryProtectionCategory` `^context`, clarified R4 `Group` subject guidance, corrected DHMR parameters (`112°C / 30 hr`, `>4-log`) and post-sterilization swab date (`2028-01-11`), and fixed NASA directive citation (`NPR 8020.12D` / `NPD 8020.7` / `NASA-STD-8719.27`).
  - `Biomanufacturing.fsh`: fixed `energyInput` UCUM code (`#kW` → `#kW.h`) and reconciled the 50 L algae photobioreactor O₂ output (`0.04 kg/d`, `1.8 kWh`) with its 14-day harvest mass balance.
  - `EVASystemsExpansion.fsh`: updated `ArtemisIV-SuitProvisioning-001` to reference `Device/xEVASSpacesuit` (valid R4 `SupplyDelivery` target) and `"Artemis IV HLS"`.
  - `EnvironmentalMonitoring.fsh` & `LifeSupportTelemetry.fsh`: replaced fabricated `http://loinc.org#environmental` with `AerospaceObservationCategoryCS#environmental`, relaxed `EnvironmentalMonitoringLogicalModel` BackboneElements from `1..1` → `0..1`, and corrected CO₂ limit averaging window (`1-hr` → `24-hr average`).
  - `MarsDirectProfiles.fsh` & `CrewedMarsMissions.fsh`: removed `ucum-bodyweight` binding from `ISRUProductionLog` (fixed to `#kg`) and updated Starship `surfaceStayDays` (`180` → `500`).
  - `scripts/normalize_ndjson.py` & `input/images/*.ndjson`: stripped non-FHIR MongoDB `_id` fields from all 7 `SpaceHealth.*.ndjson` downloads and re-stamped all NDJSON downloads to `0.7.2`.
- **Clinical, aerospace, and factual corrections**:
  - `eclss.md`: removed LLM prompt leak (`"since the prompt asks for..."`), corrected `0.3–0.5% CO₂` (`3,000–5,000 ppm`), and fixed invalid `~4000 ppm/hr` unit.
  - `missions-artemis.md`: corrected deep-space GCR dose rate (`2–3 orders of magnitude` → `roughly 2–4 times higher than LEO`, noting SPE spikes).
  - `missions-marsdirect.md`: corrected NASA DRA 5.0 (`LEO assembly` instead of `Gateway staging`) and Starship conjunction-class surface stay (`~18-month / ~500-sol`).
  - `crew-rescue.md` & `space-telemedicine.md`: corrected lunar (`~1.3 s`) and Mars (`3–22 min`) communication latency and speed-of-light framing for Mars relays.
  - `radiation-tracking.md`: corrected organ-vs-effective-dose explanation and HERA acronym (*Hybrid Electronic Radiation Assessor*).
  - `screening-analog.md`, `screening-astronaut.md`, `scuba-training.md`: corrected Star Harbor → NASTAR Center attribution, updated astronaut height range + `mmHg` + Inspiration4 vs. Axiom/ISS distinction, and fixed AMADEE desert vs. underwater framing.
- **Broken markdown links & formatting**:
  - Fixed `{::download="true"}` and grammar typos in `downloads.md`; percent-encoded unescaped URL parentheses in `missions-marsdirect.md`, `nutrition.md`, and `references.md`; fixed nested link brackets, cookie-error redirect URLs, and `www-acc.esa.int` in `references.md` and `mentalhealth.md`.

## 0.7.0 (2026-09-02) — quality-control release

This release changes the canonical URL and a number of artifact ids. Implementers who
adopted 0.6.x must update their references.

### Breaking changes

- **Canonical URL** is now `https://awatson1978.github.io/aerospace-medicine-ig`.
  Previous versions published artifacts under two namespaces
  (`http://hl7.org/fhir/uv/aerospace/...` and `https://mitre.org/fhir/space-health/...`);
  both are replaced everywhere (FSH, pages, NDJSON downloads).
- **Renamed ids** (old → new):
  - `aerospace-code-system-enhanced` → `space-radiation-cs` (detector hardware codes moved
    to `radiation-detector-type-cs`; mission-context codes removed)
  - `organ-dose-codes-vs-complete` → `organ-dose-codes-vs`;
    `space-radiation-dose-codes-vs-complete` → `space-radiation-dose-codes-vs`;
    `space-radiation-type-vs-complete`, `radiation-countermeasures-vs-complete`,
    `radiation-detector-type-vs-complete` removed (use the non-"complete" value sets)
  - `mars-devices-certified-cs/-vs` → `mars-certified-devices-cs/-vs`;
    `mars-devices-prototype-cs/-vs` → `mars-prototype-devices-cs/-vs`
  - `artemis-devices-cs` merged into `artemis-certified-devices-cs` and
    `artemis-prototype-devices-cs`
  - Neutral-buoyancy value sets gained the `-vs` suffix
    (`neutral-buoyancy-training-activities-vs`, `underwater-training-procedures-vs`,
    `diving-contraindicated-conditions-vs`, `diving-medical-examinations-vs`,
    `underwater-communication-systems-vs`, `regulatory-standards-vs`,
    `decompression-procedures-vs`); `GimbalContraindicatedConditions` →
    `gimbal-contraindicated-conditions-vs`
  - PascalCase profile ids are now kebab-case: `Astronaut` → `astronaut`,
    `SpaceCondition` → `space-condition`, `SpaceEquipment` → `space-equipment`,
    `SpaceLocation` → `space-location`, `SpaceVehicle` → `space-vehicle`,
    `SpaceOrg` → `space-org`, `SpaceProcedure` → `space-procedure`,
    `SpaceRiskAssesment` → `space-risk-assessment`, `EnvironmentalMonitoring` →
    `environmental-monitoring`, `GimbalScreening` → `gimbal-screening`,
    `AstrodynamicsObservation` → `astrodynamics-observation`, and the diving/hyperbaric
    profiles (`neutral-buoyancy-session`, `dive-profile`, `dive-medical-clearance`,
    `underwater-eva-simulation`, `diving-equipment`, `decompression-sickness`,
    `hyperbaric-treatment`, `barotrauma-assessment`, `neutral-buoyancy-facility`)
  - `EnhancedNeutralBuoyancySession` merged into `neutral-buoyancy-session`
  - Behavioral biomarker codes `cortisol-ugdl`, `hrv-ms`, `sleep-duration-h` replaced by
    LOINC 2143-6, 80404-7, 93832-4
  - Artemis landing example ids `Artemis-III-*` → `Artemis-IV-*` (Artemis III is modelled
    as a crewed low-Earth-orbit test flight; Artemis IV as the first crewed landing)
- **Removed**: eight unused draft CodeSystems (`space-environmental-factors-cs`,
  `space-physiological-effects-cs`, `space-neurological-effects-cs`,
  `space-cardiovascular-effects-cs`, `space-psychological-effects-cs`,
  `space-monitoring-procedures-cs`, `space-treatment-procedures-cs`,
  `space-preventive-health-cs`), eighteen unbound SNOMED value sets, the vendored Logica
  vital-signs profiles (`vital-signs-panel` and `input/resources/`), the unpublished
  `registry`, `synthea`, `scenarios` and `calorie-restriction` pages.
- **License** is now CC BY-ND 4.0 (previously stated inconsistently as Apache 2.0,
  CC0 and "all rights reserved").

### Added

- `meta.source` (and `HTEST` tag where applicable) on every example instance through
  the `SyntheticExample`, `FictionalExample`, `ReferenceRecord` and `PublicRecord`
  rule sets; NASA MRID questionnaires cite the NLSP document library.
- CodeSystems that examples referenced but never declared: `shielding-condition-cs`,
  `location-type-cs`, `artemis-radiation-measure-cs`, `aerospace-observation-category-cs`,
  `isru-metrics-cs`, `biomanufacturing-metric-cs`, `eva-suit-inventory-metric-cs`,
  `venous-flow-metric-cs`, `space-procedure-cs`.
- `MissionPhaseToNASAMissionPhase` ConceptMap.
- `NutritionProduct` is now a logical model (with the `logical-target` extension) instead
  of a custom resource, so its 41 Artemis II menu instances load and validate in an R4
  build.
- Radiation example instances (`space-radiation-exposure-example`,
  `cumulative-radiation-dose-example`, `radiation-detector-example`,
  `space-radiation-summary-example`); `MarsCrewMember2`, `CumulativeDose-Transit`.
- `scripts/qc_check.py` (static quality gate), `scripts/check_links.py`,
  auto-discovering NDJSON generators, `NASA.CodeSystems.ndjson`, `NASA.ValueSets.ndjson`.
- `docs/package-list.json`, `docs/.nojekyll`, IG title/name/description/experimental.

### Fixed

- 41 dangling code references through a mis-aliased CodeSystem; 18 codes used but never
  defined; 6 undefined CodeSystem URLs; component slices with no coded discriminator;
  CodeSystem properties referencing non-existent codes; 33 extensions without a context;
  37 dangling `Reference(Patient/...)` values; wrong SNOMED/LOINC codes and displays.
- Corrupt `Artemis.CodeSystems.ndjson`; invalid `Procedure.status` in the Procedures
  download; NDJSON versions.
- 91 control characters rendered in place of dashes, extraction artifacts, a duplicated
  page body, duplicate References headings, broken artifact links, and factual
  inconsistencies across pages (career dose limit, CO2 limits, Artemis III/IV, Apollo-era
  SPE timing, citations).

### Notes

- `docs/` (the published site) is regenerated by `/publish`; until then it still reflects
  0.6.2 and the old URLs.
- `ig.ini` still tracks `fhir.base.template#current`; pin a released template version when
  reproducible builds are needed.
