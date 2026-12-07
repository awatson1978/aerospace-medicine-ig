# Aerospace Medicine FHIR IG — Full Diagnostic Audit Report (v0.7.0)

**Scope:** Line-by-line review of all **31 narrative pages** in `input/pagecontent/` (~530 KB), cross-checked against **737 FSH declarations** in `input/fsh/`, `sushi-config.yaml`, and all **27 NDJSON downloads** in `input/images/`.  
**Mode:** Read-only diagnostic pass. No repository files have been modified.

> [!NOTE]
> **What's Already Solid:** The v0.7.0 technical QC pass built a clean floor—`scripts/qc_check.py` passes with **0 findings**, **0 internal artifact links** are broken, **100% of narrative pages** are registered in `sushi-config.yaml`, and **all 27 NDJSON files** match `downloads.md` 1:1. Several newer pages (`nasa-medical-requirements.md`, `motion-sickness.md`, `planetary-protection.md`, `space-agriculture.md`) already show crisp, restrained IG writing and good epistemic framing.

---

## Priority Overview

| Priority | Category | Headline Count |
|---|---|---|
| **P0 — Fix First** | FHIR R4 validity bugs, clinical/physics/math errors, LLM prompt leakage, broken markdown links | ~25 high-impact defects |
| **P1 — High** | Prose-vs-FSH drift, hollow/stub profiles, orphaned FSH modules & unbacked pages | ~20 systemic gaps |
| **P2 — Medium** | Cross-page contradictions, duplicated topics, stale 2026 timelines & Artemis III/IV leftovers | 12 cross-cutting conflicts |
| **P3 — Editorial** | Natural English / LLM prose cleanup, `references.md` curation, YAML/spelling/UX polish | Site-wide editorial pass |

---

## P0 — Critical Bugs (FHIR Validity, Clinical/Physics Errors & Prompt Leakage)

### 1. FHIR R4 Structural, Coding & Validation Bugs
| File & Line | Defect | Impact |
|---|---|---|
| [Questionnaire.fsh](../input/fsh/Questionnaire.fsh#L811) (`FAA8500Questionnaire`) | `ecg` ("Electrocardiogram (ECG)") is coded as SNOMED `54550000` **"Electroencephalogram" (EEG)**. Also uses LOINC OID with SNOMED IDs (`L28–29`), sets `required = true` on a `#display` item (`L843–847`), and assigns `text` twice. | Clinical coding error + R4 invariant violation |
| [Questionnaire.fsh](../input/fsh/Questionnaire.fsh#L1464-L1623) (`AstronautFlightReadinessQuestionnaire`) | Copy-paste defect from HERA asks *"Are you a United States citizen?"* (`required = true`) and *"between the ages of 28 and 55?"* (contradicting commercial passengers in their 70s–80s). `certStatus` is `#choice` with **no** `answerOption` or `answerValueSet`. | Invalid FHIR R4 + broken commercial scope |
| [GimbalScreening.fsh](../input/fsh/GimbalScreening.fsh#L7-L29) | `GimbalScreening` Bundle has `type = #document` with **no `Composition`** at `entry[0]`, and all 4 contraindication slices are **`1..*`** (a healthy trainee cannot instantiate a valid bundle). `GimbalContraindicatedConditions` (`L99`) includes `Body height (observable entity)` and omits hypertension/arrhythmias. | Invalid FHIR R4 document Bundle |
| [Nutrition.fsh](../input/fsh/Nutrition.fsh#L264) & [nutrition.md](../input/pagecontent/nutrition.md#L277-L280) | Dietary protein (`28 g` in lasagna) uses **LOINC `2692-2` ("Protein [Mass/volume] in Serum or Plasma")** instead of `MacronutrientMetricsCS#protein-grams`. Also `WaterVolumeUnitsVS` (`L213`) includes `[oz_av]` (mass) instead of `[foz_us]` (fluid volume). | Wrong clinical LOINC + mass/volume unit error |
| [mentalhealth.md](../input/pagecontent/mentalhealth.md#L318-L344) | Inline Example 2 (`CumulativeStressBurden`) claims & uses `"unit": "stress units"`, whereas [Observation.fsh](../input/fsh/Observation.fsh#L96) fixes `valueQuantity.unit = "score"`. | Inline JSON fails validation against its own profile |
| [PlanetaryProtection.fsh](../input/fsh/PlanetaryProtection.fsh#L94-L184) & [Biomanufacturing.fsh](../input/fsh/Biomanufacturing.fsh#L123) | `MicrobialContaminationCondition`, `MicrobialContaminationRisk`, `SterilizationProcedure`, and `BiomanufacturingProcedure` target spacecraft/habitats/missions in `.subject`, which FHIR R4 restricts to `Patient \| Group`. `PlanetaryProtectionCategory` extension context omits `Condition` and `RiskAssessment`. | R4 type & extension-context violations |
| [EVASystemsExpansion.fsh](../input/fsh/EVASystemsExpansion.fsh#L245) | `ArtemisIV-SuitProvisioning-001` sets `SupplyDelivery.suppliedItem.itemReference` to `DeviceDefinition/...` (illegal in R4; only `Medication \| Substance \| Device` allowed). | Invalid FHIR R4 reference target |
| [EnvironmentalMonitoring.fsh](../input/fsh/EnvironmentalMonitoring.fsh#L5-L22) | `environmental-monitoring` is a 5-line empty stub whose example uses a fabricated LOINC code (`http://loinc.org#environmental`). `EnvironmentalMonitoringLogicalModel` makes all 6 blocks (including terrestrial weather APIs & concrete slabs) `1..1` required. | Broken profile target for `eclss.md` & `biomes.md` |
| [TransfusionMedicine.fsh](../input/fsh/TransfusionMedicine.fsh#L100) | `SpaceBloodProduct` fixes `productCategory = #cells`, invalid when `productCode` is `#freeze-dried-plasma` (`#fluid`). | Clinical/FHIR mismatch |
| [MarsDirectProfiles.fsh](../input/fsh/MarsDirectProfiles.fsh#L123) & [L215](../input/fsh/MarsDirectProfiles.fsh#L215) | `ISRUProductionLog` binds rocket propellant (`kg CH4 / O2`) to `ucum-bodyweight (required)`. `MarsEVAProcedure` hardcodes `SCT#103741001` while prose explicitly states SNOMED has no EVA code. | Misapplied ValueSet + suspect SNOMED code |
| [MRIDQuestionnaireProfile.fsh](../input/fsh/questionnaires/MRIDQuestionnaireProfile.fsh#L268-L269) | Sets `initial.valueString` on `#display` items (also in `MEDB-1-PhysicalExams.fsh:65–66`, `MEDB-6-EVA.fsh:62–63`), violating R4 Questionnaire invariants. | R4 invariant violation |
| 7 `SpaceHealth.*.ndjson` files in [input/images/](../input/images) | Contain non-FHIR MongoDB/Meteor top-level `"_id"` fields (`Conditions`, `Devices`, `Locations`, `Observations`, `Organizations`, `Patients.StarTrek`, `Procedures`). Also `Artemis.NutritionProducts.ndjson` has empty `{}` objects for `code`/`category`/`note`. | Strict FHIR servers will reject bulk import |

### 2. Clinical, Aerospace & Mathematical Sanity Errors
| File & Line | Error | Correction / Note |
|---|---|---|
| [missions-artemis.md](../input/pagecontent/missions-artemis.md#L35) | Claims deep-space GCR/SPE doses are **"2–3 orders of magnitude higher than LEO"** (100×–1,000×). | Deep-space GCR (~1.2–1.8 mSv/day) is **~2–4×** ISS LEO (~0.4–0.5 mSv/day), matching the page's own line 69 (`27–36 mSv / 25 days`). |
| [missions-marsdirect.md](../input/pagecontent/missions-marsdirect.md#L89) & [CrewedMarsMissions.fsh](../input/fsh/CrewedMarsMissions.fsh#L109) | Claims SpaceX Starship surface stay is **6 months** ("until the next return window"). Also line 20 claims NASA DRA 5.0 (2009) used **Gateway staging** (predated Gateway by ~8 years). | Conjunction-class Mars synodic window yields an **~18-month (~500 sol)** surface stay (opposition-class is 30–60 days). DRA 5.0 used LEO assembly. |
| [crew-rescue.md](../input/pagecontent/crew-rescue.md#L22) | Claims `"minutes/hours in lunar or Mars transit"` latency. | Moon is **~1.3 s** one-way; Mars is **3–22 min** one-way (never hours). |
| [space-telemedicine.md](../input/pagecontent/space-telemedicine.md#L39) & [SpaceTelemedicine.fsh](../input/fsh/SpaceTelemedicine.fsh#L216-L227) | Claims Starlink-like constellations give **"improved latency"** for Mars transit (violates speed of light). FSH ISS-to-ground consult sets latency to **`1.3 s`** (lunar distance). | Relays improve bandwidth/conjunction coverage, not propagation latency. ISS one-way latency is ~0.25–0.5 s. |
| [radiation-tracking.md](../input/pagecontent/radiation-tracking.md#L152) & [L348](../input/pagecontent/radiation-tracking.md#L348) | States *"the organ dose is lower than the total dose, as it must be"* (physically false; its own FSH example has skin dose `0.61 mSv` > total effective dose `0.52 mSv`). Expands HERA as *"High-Energy Radiation Analyzer"*. | Effective dose is a tissue-weighted average, so surface organs routinely exceed it. NASA's HERA is **Hybrid Electronic Radiation Assessor**. |
| [CardiovascularCountermeasures.fsh](../input/fsh/CardiovascularCountermeasures.fsh#L517-L545) | `FDI-Components-001` reports `FDI = 0.85`, but its own raw timings (`4.2, 0.3, 0.5, 5.0 s`) compute to **`0.702`**—despite [cardiovascular-countermeasures.md](../input/pagecontent/cardiovascular-countermeasures.md#L147) explicitly inviting readers to recompute it. | Reconcile raw timings or update reported FDI to `0.702`. |
| [BloodFlowRestriction.fsh](../input/fsh/BloodFlowRestriction.fsh#L319-L333) | `BFRT-LowerBody-Session-001` applies **`80 mmHg`** occlusion pressure to the **thigh**. | `80 mmHg` is an upper-arm pressure; 60–80% thigh LOP is typically **120–180 mmHg**. Also `blood-flow-restriction.md` omits DVT/venous-stasis safety screening altogether. |
| [eclss.md](../input/pagecontent/eclss.md#L15), [L187](../input/pagecontent/eclss.md#L187) & [LifeSupportTelemetry.fsh](../input/fsh/LifeSupportTelemetry.fsh#L18) | `~0.3–0.5% CO₂ (≈2300–3800 ppm)` (math error: 0.3–0.5% is **3,000–5,000 ppm**); `~4000 ppm/hr` (invalid unit); FSH calls 3 mmHg a **"1-hr"** limit instead of 24-hr average. | Fix unit/math and align with NASA-STD-3001 / JSC 20584 Rev C. |
| [Biomanufacturing.fsh](../input/fsh/Biomanufacturing.fsh#L178-L282) | 50 L algae bioreactor claims **`0.85 kg/day` O₂** (needs ~500–1,000 L), while the same reactor's harvest (`2.1 kg` wet over 14 days) yields only `~0.03 kg/day` O₂ (**28× contradiction**). `energyInput` is fixed to `#kW` (power, not energy). | Fix bioreactor scale/mass balance and use `kWh` or `MJ` (or rename to `powerInput`). |
| [PlanetaryProtection.fsh](../input/fsh/PlanetaryProtection.fsh#L264-L280) & [planetary-protection.md](../input/pagecontent/planetary-protection.md#L8) | "Post-sterilization" swab is dated **1 day before** DHMR sterilization (`2028-01-09` vs `2028-01-10`); 125°C for 50 hr yielding only 3.5-log reduction is physically unrealistic; cites `NPD 8020.12D` (should be **NPR 8020.12D** / **NPD 8020.7** / **NASA-STD-8719.27**). | Fix chronology, DHMR parameters, and NASA directive citation. |
| [screening-analog.md](../input/pagecontent/screening-analog.md#L34) | Attributes centrifuge participant age range `22 to 88` to **Star Harbor** (citing a 2022 announcement blog). | That statistic belongs to **NASTAR Center** (uncited Ref `[9]`). |
| [screening-astronaut.md](../input/pagecontent/screening-astronaut.md#L16-L17) & [L61](../input/pagecontent/screening-astronaut.md#L61) | Cites Shuttle-era `62–75 inches` height limit; claims **Inspiration4** followed NASA/ISS standards (it was a free-flyer with its own commercial screening—Hayley Arceneaux flew with a metallic femoral prosthesis). | Update height range (~58.5–76 in) and distinguish Axiom/ISS vs. free-flying Inspiration4. |

### 3. Explicit Prompt Leakage & Broken Markdown Links
- **LLM Prompt Leakage:** [eclss.md](../input/pagecontent/eclss.md#L135) literally reads: `"...included for completeness since the prompt asks for “shielding status if reported.”"`
- **Broken / Mangled Markdown Links (6 instances):**
  - Unescaped `(` `)` in URLs: [missions-marsdirect.md:220](../input/pagecontent/missions-marsdirect.md#L220), [nutrition.md:485](../input/pagecontent/nutrition.md#L485), [references.md:313](../input/pagecontent/references.md#L313)
  - Nested unescaped `[` `]` in link text: [references.md:321](../input/pagecontent/references.md#L321)
  - Cookie-error redirect URL: [references.md:257](../input/pagecontent/references.md#L257) (and [mentalhealth.md:438](../input/pagecontent/mentalhealth.md#L438))
  - Staging server URL (`www-acc.esa.int`): [references.md:363](../input/pagecontent/references.md#L363)
  - Broken Kramdown download attribute `{::download="true"}` (should be `{:download="true"}`): [downloads.md:11](../input/pagecontent/downloads.md#L11)

---

## P1 — Systemic Prose-vs-FSH Drift & Orphaned Artifacts

A recurring pattern across the IG is **narrative prose describing rich FHIR constraints, extensions, or examples that do not actually exist in `input/fsh/`**—likely because research-to-FHIR pages were drafted faster than profiles were fleshed out.

### Major Prose-vs-FSH Mismatches
1. **[nasa-medical-requirements.md:7](../input/pagecontent/nasa-medical-requirements.md#L7):** Claims all 25 MRID Questionnaires conform to `MRIDQuestionnaire`. In reality, **0 of 25** declare `InstanceOf: MRIDQuestionnaire` and all 25 would fail validation against it (missing 3 required `1..1` extensions).
2. **[flight-readiness-pilots.md:77](../input/pagecontent/flight-readiness-pilots.md#L77) & [screening-astronaut.md:183](../input/pagecontent/screening-astronaut.md#L183):** Both claim LOINC/SNOMED/RxNorm coding that is **absent** in `FAA8500Questionnaire` (0 LOINC, 0 RxNorm) and `AstronautFlightReadinessQuestionnaire` (0 LOINC, 0 SNOMED, missing 5+ sections).
3. **[asma-2026-abstracts.md:45-51](../input/pagecontent/asma-2026-abstracts.md#L45-L51):** Claims all 19 profiles use `MissionContext`, `GravityContext`, `MissionPhase`, `FlightDay`, and `EvidenceSource`. **`EvidenceSource` is used by 0 profiles in the entire IG**, and 2 of the 19 profiles use none of the 5. Also lists *Motion Sickness* (L30) despite 0 motion-sickness abstracts.
4. **[missions-marsdirect.md:97,135,147](../input/pagecontent/missions-marsdirect.md#L97):** `MarsCrewMemberProfile` has **zero** of its 4 claimed extensions (and crew examples use `Astronaut` instead); `Emergency-Appendicitis-Sol189` is a bare `Encounter` with none of the claimed linked resources and a 15.2-min delay (prose says 12 min); `MarsHabitat-Jezero` uses Earth WGS84 coordinates instead of `AreographicCoordinates`.
5. **[nutrition.md:40-48,167-178](../input/pagecontent/nutrition.md#L167-L178):** The 41-item Artemis II Crew Menu table **does not match** `NutritionProducts.fsh` (especially Beverages `artemis-003`–`009`); prose lists nonexistent `MacronutrientMetricsCS` codes (`kcal`, `carb-grams`); `NutritionProduct` logical model inherits from `Base` (no `extension` element) yet two extensions target it.
6. **[hyperbaric-medicine.md:44,85,92](../input/pagecontent/hyperbaric-medicine.md#L44):** Misclassifies `BarotraumaAssessment` (`Parent: Observation`) as both a **Procedure** and a **Condition**; `ExampleHyperbaricChamber` & `NASAHyperbaricFacility` omit all claimed chamber extensions.
7. **[motion-sickness.md:53](../input/pagecontent/motion-sickness.md#L53):** Claims "All four resource types" carry `MissionContext`, `GravityContext`, and `FlightDay` (there are 5 profiles; only 1 carries all three).
8. **[blood-flow-restriction.md:29-42](../input/pagecontent/blood-flow-restriction.md#L29-L42), [space-omics.md:52-54](../input/pagecontent/space-omics.md#L52-L54), [space-telemedicine.md:61-65](../input/pagecontent/space-telemedicine.md#L61-L65), [crew-rescue.md:70-73](../input/pagecontent/crew-rescue.md#L70-L73), [eva-systems.md:31-42](../input/pagecontent/eva-systems.md#L31-L42), [planetary-protection.md:14,53-69](../input/pagecontent/planetary-protection.md#L14), [biomanufacturing.md:37-58](../input/pagecontent/biomanufacturing.md#L37-L58):** All systematically overstate FSH profile constraints (e.g., `SpaceMolecularSequence` has 0 extensions; `PlanetaryProtectionCategoryCS` has no IVa–IVc subcategories; `SuitOperationalState` is on `Device`, not `DeviceDefinition`; `EmergencyRiskAssessment` uses decimal `0.0–1.0`, not qualitative categories; `eva-systems.md:21` and `nutrition.md:224` cite R5's `Inventory`/`InventoryItem` in an R4 IG).
9. **[neurocognitive-monitoring.md:118](../input/pagecontent/neurocognitive-monitoring.md#L118):** Cites nonexistent `MissionPhaseCS` codes (`transit`, `surface-ops`, `post-flight`).
10. **[fitness.md:82](../input/pagecontent/fitness.md#L82):** Writes `ARED-resistive` against a case-sensitive CodeSystem defining `#ared-resistive`.

### Orphaned FSH Artifacts, Unbacked Pages & Dead Stubs
- **12 zero-constraint `"STUB"` profiles** (`SpaceCondition`, `SpaceInsuranceContract`, `SpaceEquipment`, `EnvironmentalMonitoring`, `SpaceInsurance`, `SpaceLocation`, `SpaceVehicle`, `NeutralBuoyancyFacility`, `AstrodynamicsObservation`, `SpaceOrg`, `SpaceProcedure`, `SpaceRiskAssessment`), 6 files with SUSHI starter boilerplate comments, and **2 100%-commented-out JSON files** (`Observation.Kepler.ECEF.fsh`, `Observation.Kepler.SEZ.fsh`).
- **14 Profiles, 1 ConceptMap (`MissionPhaseToNASAMissionPhase`), 38 Extensions (49%), 37 CodeSystems (36%), and 47 ValueSets (42%)** are never mentioned in any narrative page.
- **16 of 19 AsMA clinical profiles** (CGM, ECG, Bone Density, Joint Health, Anemia, Radioprotective Meds, Sleep/Torpor, Temperature, Blood/Transfusion, POCUS, Surgery, DCS Risk) exist *only* in the `asma-2026-abstracts.md` lookup table—never linked from the relevant clinical pages (`fitness.md`, `radiation-tracking.md`, `mentalhealth.md`, `metabolic-hibernation.md`, `space-telemedicine.md`, `crew-rescue.md`, `eva-systems.md`).
- **3 pages have 0 dedicated FSH backing** (`space-agriculture.md`, `neurocognitive-monitoring.md`, `metabolic-hibernation.md`), though `metabolic-hibernation.md` overlooks the already-implemented `SleepMonitoring.fsh` (`// Sleep Architecture & Torpor Research`) and `TemperatureMonitoring.fsh`.

---

## P2 — Cross-Page Reconciliation & Consistency Conflicts

| # | Conflict / Overlap | Pages & Files Involved | What Needs Reconciling |
|---|---|---|---|
| 1 | **Artemis III vs. IV & Stale 2026 Dates** | `missions-artemis.md`, `ArtemisMissions.fsh`, `ArtemisExamples.fsh`, `ArtemisHealthExamples.fsh`, `EVASystemsExpansion.fsh`, `missions-marsdirect.md`, `screening-analog.md` | `Artemis-IV-Mission` still has 2027 dates & `"Starship HLS (Artemis III)"`; `ArtemisIV-SuitProvisioning-001` targets `"Artemis III HLS"`; Artemis II (`2026-09-01`) and Project Athena (`2026`) are now in the past (Dec 2026); Artemis V is `2029` in prose vs `2030` in FSH. |
| 2 | **Communication Latency Contradictions** | `crew-rescue.md:22`, `space-telemedicine.md:16,39`, `SpaceTelemedicine.fsh:216`, `mentalhealth.md:58,83` | Establish one canonical latency table across the IG: **LEO/ISS** (~0.25–0.5 s one-way), **Moon** (~1.3 s one-way), **Mars** (3–22 min one-way). Reconcile `CommunicationLatency` (`s`) vs `CommunicationDelay` (`min`). |
| 3 | **CO₂ & Cabin Atmosphere Limits** | `eclss.md:15,154,187`, `LifeSupportTelemetry.fsh:18`, `missions-artemis.md:135`, `missions-marsdirect.md:42`, `MarsDirectExamples.fsh:122`, `biomes.md:60` | Reconcile 4,000 ppm (3 mmHg 24-hr) vs `>0.5%` (5,000 ppm) vs `0.04%` (Earth ambient); fix `21% O₂ at 8 psi` (hypoxic—exploration 8.2 psi uses ~34% O₂); separate Earth-dome `pressure_diff_pa` from spacecraft pressure. |
| 4 | **Atmospheric Telemetry Modeled 3 Ways** | `eclss.md`, `biomes.md`, `space-agriculture.md`, `MarsDirectProfiles.fsh` (`HabitatEnvironmentalObservation`) | Unify or clearly scope `SpacecraftLifeSupportTelemetry` vs `EnvironmentalMonitoringLogicalModel` vs `HabitatEnvironmentalObservation` vs `EnvironmentalMonitoring` stub. |
| 5 | **Venous Stasis & Exercise Split** | `fitness.md:246-299`, `cardiovascular-countermeasures.md`, `blood-flow-restriction.md`, `missions-artemis.md:203` | Move 4D Flow MRI / coagulation biomarkers out of `fitness.md` into `cardiovascular-countermeasures.md`; reconcile `missions-artemis.md` claiming Gateway will use T2/ARED (contradicting `fitness.md` E4D/BFRT); add DVT safety to `blood-flow-restriction.md`. |
| 6 | **Mental Health vs. Neurocognitive vs. Sleep** | `mentalhealth.md`, `neurocognitive-monitoring.md`, `metabolic-hibernation.md`, `SleepMonitoring.fsh` | Clarify boundaries (behavioral/psychiatric vs. cognitive/SANS vs. sleep/circadian), deduplicate `sleep-efficiency` codes, and wire `SleepMonitoring.fsh` into narrative pages. |
| 7 | **`FlightDay` Sign Convention & `MissionContext`** | `SharedExtensions.fsh:94`, `ArtemisHealthExamples.fsh:113`, `missions-artemis.md:154`, `missions-marsdirect.md:124` | `SharedExtensions.fsh` defines negative `FlightDay` as post-flight (`R+N`), while `ArtemisHealthExamples.fsh` uses `-30` for pre-flight (`L-30`). Prose misdescribes `MissionContext` (Encounter-only) as carrying mission phase. |
| 8 | **AMADEE Contradiction** | `screening-analog.md:7` vs `scuba-training.md:161` | AMADEE is a **desert** Mars analog (`screening-analog.md`), not an underwater VR training program (`scuba-training.md`). |
| 9 | **Three Expansions of "MEDB"** | `nasa-medical-requirements.md:5,111`, `MRIDQuestionnaireProfile.fsh:23` | Standardize to **Medical Evaluation Documents, Volume B (MEDB)** (remove "Medical Evaluation Documents Board" and "Medical Evaluation Document Baseline"). |
| 10 | **Expedition 75 Timeline Drift** | `RadiationTrackingExamples.fsh`, `MentalHealthExamples.fsh`, `CrewRescue.fsh` | Synthetic Expedition 75 starts `2025-06-01` (Radiation), is at Day 90 on `2025-06-01` (Mental Health), and is in `2028-07-15` (Crew Rescue). |
| 11 | **Unexplained NASA Standards & Acronym Collisions** | `screening-astronaut.md`, `nasa-medical-requirements.md`, `radiation-tracking.md`, `screening-analog.md` | Explain how **OCHMO-STD-100.1A**, **NASA-STD-3001**, and **JSC 28913 / SSP 50667** relate. Disambiguate **HERA** (JSC Analog Habitat vs. Hybrid Electronic Radiation Assessor). |
| 12 | **Stale `index.md` Roadmap & Subject Claim** | `index.md:62-78`, `sushi-config.yaml:9,31`, `downloads.md:64` | Remove already-implemented items from `index.md` Roadmap (`eclss`, `eva-systems`, Kepler); update `ExampleAstronaut` claim (Mars uses 2 additional patients); fix `"Eight Star Trek characters"` in `downloads.md` (only 3 are Star Trek; `sarek` has family `"Kirk"` in NDJSON); unify IG title (`Space Health` vs `Aerospace Medicine`). |

---

## P3 — Editorial, Readability & IG Polish

1. **Tone & Natural English Pass (High-Impact Readability):**
   - **LLM/magazine theatricality** dominates `radiation-tracking.md` (10+ `"Behind every..."` / `"tells a story"` hooks), `missions-artemis.md`, `missions-marsdirect.md`, `fitness.md`, `nutrition.md` (template-cloned with meta-references to radiation tracking), and `mentalhealth.md`. Tightening these to crisp, authoritative HL7 IG prose will cut ~15–20% bloat and dramatically improve credibility.
   - **Raw article/workshop dumps** need light narrative framing: `fitness.md:7–42` (unintroduced E4D study groups) and `L246–299` (raw HRP workshop bullets), `radiation-tracking.md:344–426` (terse HERA slide bullets), `metabolic-hibernation.md:53–81` (unnamed drug in 5-day protocol).
   - **Internal duplication** within single pages: `fitness.md`, `nutrition.md`, `radiation-tracking.md`, `missions-artemis.md`, `scuba-training.md`, and `hyperbaric-medicine.md` all repeat their own profile lists 2–3 times.
2. **Curate [references.md](../input/pagecontent/references.md) (395 links, 30 sections):**
   - Remove off-topic/tabloid/clickbait entries (Tesla Cybertruck, Boring Company tunnel, lunar lander video games, Pope Francis call, `express.co.uk`, `fool.com`, `iflscience.com`, `flyfright.com`, raw Google Form, Wikipedia actuarial lists).
   - Deduplicate links (`weather.com` listed twice, redundant press reprints), strip UTM/tracking parameters across `references.md`, `missions-artemis.md`, and `mentalhealth.md`, consolidate 30 overlapping sections into ~10–12 clean categories, and standardize citation style.
3. **IG Packaging & Consistency Hygiene:**
   - **Add `groups:` and `contact:`** to [sushi-config.yaml](../sushi-config.yaml) so `artifacts.html` organizes 737 artifacts by clinical/mission domain instead of one flat list.
   - **Standardize YAML frontmatter:** Remove inconsistent Jekyll frontmatter (`layout: default`) from the 6 pages that have it (`downloads`, `blood-flow-restriction`, `space-omics`, `space-telemedicine`, `crew-rescue`, `planetary-protection`, `biomanufacturing`, `eva-systems`) or standardize across all 31 pages.
   - **Fix typos & US/UK spelling drift:** `RiskAssesment*` (6 instances in `RiskAssessment.fsh`), `Compremium` → `Compression` (`cardiovascular-countermeasures.md:62,66`), `O-Link` → `Olink`, `Airborn`, `Legrange`, `controled`, `outerspace`, `the this`, `Catherine` → `Kathryn` Janeway, and sporadic UK spellings (`colour`, `modelled`, `manoeuvres`, `metres`, `centre`, `penalising`).
   - **Prune placeholder/duplicate FSH debt:** 25 `ARTEMIS-VI`–`XXX` placeholders, duplicate NeutralBuoyancy/Radiation/MissionPhase extensions, and `BioreactorDevice` / `SpaceAgriculture` cross-links.

---

## Recommended Phased Remediation Plan

Rather than trying to edit 31 pages and 70+ FSH files in one giant sweep, I recommend executing in **4 focused waves** (running `sushi .` and `python3 scripts/qc_check.py` after each wave):

- **Wave 1 — P0 Quick Wins & Integrity Fixes:** Fix all FHIR R4 bugs (`FAA8500Questionnaire` EEG→ECG, `GimbalScreening`, `Nutrition` LOINC `2692-2`, `FDI` math, `BFRT` thigh pressure, `PlanetaryProtection`/`Biomanufacturing`/`EVASystems` R4 violations, `mentalhealth.md` JSON, strip MongoDB `_id` from NDJSONs), fix the 6 broken markdown links, remove the `eclss.md` prompt leak, and fix the high-visibility factual/physics errors (GCR order-of-magnitude, Mars 6-mo stay, latency, HERA acronym, AMADEE, Star Harbor).
- **Wave 2 — Prose-vs-FSH & Cross-Page Reconciliation:** Reconcile `nasa-medical-requirements.md` (`MRIDQuestionnaire`), `asma-2026-abstracts.md`, `nutrition.md` (Artemis II menu), `missions-artemis/marsdirect` (Artemis III/IV & 2026 dates), `FlightDay`/`MissionContext`, and wire the 16 orphaned AsMA clinical profiles into their home domain pages.
- **Wave 3 — Editorial & Natural English Polish:** De-LLM and tighten the 6 most repetitive/theatrical pages (`radiation-tracking`, `fitness`, `nutrition`, `mentalhealth`, `missions-artemis`, `missions-marsdirect`), trim `eclss.md`/`biomes.md` scope creep, and standardize headings/spelling/frontmatter.
- **Wave 4 — Reference Curation & IG Packaging:** Curate `references.md`, add domain `groups:` and `contact:` to `sushi-config.yaml`, clean up `"STUB"` profiles / `RiskAssesment*` typos, and regenerate NDJSON downloads + full IG Publisher build.
