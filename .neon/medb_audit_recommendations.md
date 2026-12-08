# NASA Medical Requirements (MEDB & MR) Audit & Recommendations

*Audited against the primary NASA JSC 28913 MRID PDFs in `research/`, all 29 generated `Questionnaire` resources (`input/fsh/questionnaires/*.fsh`), `MRIDQuestionnaireProfile.fsh`, `NASAMRIDCodeSystems.fsh`, and `input/pagecontent/nasa-medical-requirements.md`.*
*Staged in `.neon/` while IG Publisher is running — no files under `input/` or `sushi-config.yaml` were modified.*

---

## Executive Summary

Cross-checking the 29 MEDB/MR `Questionnaire` resources against the primary-source NASA MRID PDFs in `research/` and the official LOINC database revealed **four systemic classes of defects**:

| Priority | Category | Scope | Impact |
|---|---|---|---|
| **P0** | **Wrong, swapped, or fabricated MRID numbers/content** | **15 of 29** questionnaires (>50%) | IG cites real NASA MRID identifiers (`MEDB 1.14`, `MEDB 2.2`/`2.4`, `MEDB 5.3`, `MEDB 7.4`/`7.5`, `MR008L`, `MR022S`, `MR032L`, `MR036L`, `MR050L`, `MR051L`, `MR054L`, `MR092L`, `MR093L`) for completely different clinical or environmental protocols than NASA's actual JSC 28913 documents. |
| **P0** | **Hallucinated, wrong-concept, or left/right-swapped LOINC codes** | **24+ codes** across **12** questionnaires | Radiation dose coded as *alprazolam platelet IgM Ab*; VO₂max coded as *HSV-1/2 assay*; RER coded as *blood SpO₂*; audiometry coded with *EMS assistant name* and left/right swapped; ophthalmology IOP left/right swapped. |
| **P1** | **`MRIDQuestionnaire` profile disconnect & missing metadata** | **29 of 29** instances (`0%` conformant); **10** missing sponsor/discipline | All 29 instances declare `InstanceOf: Questionnaire` instead of `MRIDQuestionnaire`, omit required `MRIDSponsor`/`MRIDDiscipline`/`MRIDDocumentNumber` extensions, and use SDC `sdc-questionnaire-launchContext` while the profile defines a redundant custom `MRIDLaunchContext`. |
| **P1** | **CodeSystem display mismatches** | **32 occurrences** across **12** questionnaires | `initial.valueCoding.display` and `answerOption.valueCoding.display` strings disagree with `NASAMRIDSponsorCS`, `NASAMRIDDisciplineCS`, and `NASAMedicalHardwareCS` (triggers HL7 FHIR Validator warnings). |
| **P2** | **Schedule/applicability inaccuracies in `nasa-medical-requirements.md`** | **9+ rows** even among matching MRIDs | Copy-pasted `"Annual; preflight"` across all MEDB 1 rows, wrong L-/R+ windows on MEDB 2.1–2.4 and MR026L, and legacy Shuttle `<30 day` `MR087S` presented without ISS `MR090L` (ISLE). |

---

## P0-1. Complete 29-Questionnaire Reconciliation Against Primary NASA PDFs (`research/`)

### A. Clean Matches (11 Questionnaires — keep IDs, refine schedules/titles/codes)

| IG Questionnaire ID | IG Title | Primary PDF in `research/` | Notes |
|---|---|---|---|
| `MEDB16RestingECGQuestionnaire` | MEDB 1.6 Resting ECG | `MEDB_1.6_Resting_ECG_MR011L...pdf` | Exact match. Add missing `overview.discipline` (`#cardiovascular`). |
| `MEDB18AudiometryQuestionnaire` | MEDB 1.8 Audiometry | `MEDB_1_8_Hearing Assessment...pdf` | Exact match (PDF title: *MEDB 1.8_1.8.1 Hearing Assessment*). Fix all 14 LOINC codes (P0-2). |
| `MEDB19DentalExamQuestionnaire` | MEDB 1.9 Dental Examination | `Final_MEDB_1.9_Dental_Exam...pdf` | Exact match. |
| `MEDB110OphthalmologicExamQuestionnaire` | MEDB 1.10 Ophthalmologic Examination | `MEDB_1.10_1.10.1_Eye Examinations...pdf` | Exact match (covers 1.10 & 1.10.1). Fix left/right swapped LOINC codes (P0-2). |
| `MEDB111BodyCompositionQuestionnaire` | MEDB 1.11 Body Composition/DEXA | `MEDB_1.11_BoneFinal-2012...pdf` | Match on DEXA scope; official NASA title is **MEDB 1.11 Bone Densitometry**. Fix 5 wrong LOINC codes (P0-2). |
| `MEDB21RoutineLabPanelQuestionnaire` | MEDB 2.1 Routine Laboratory Panel | `MEDB_2.1_Laboratory Testing...pdf` | Exact match (official title: *MEDB 2.1 Laboratory Testing*). Update L-/R+ schedule. |
| `MEDB23TBTestingQuestionnaire` | MEDB 2.3 Tuberculosis Testing | `MEDB2.3-Tuberculosis...pdf` | Exact match. Add missing `overview.discipline` (`#laboratory`). |
| `MEDB31RadiationMonitoringQuestionnaire` | MEDB 3.1 Radiation Monitoring/Crew Personal Dosimetry | `MEDB_3.1_Radiation Monitoring_CPD...pdf` | Exact match. Remove hallucinated LOINC `73536-5` (P0-2). |
| `MEDB61EVAMedicalRequirementsQuestionnaire` | MEDB 6.1 EVA Medical Requirements | `MEDB_6.1 and 6.2_EVA Medical Monitoring...pdf` | Match (PDF covers **MEDB 6.1 and 6.2 EVA Medical Monitoring**). |
| `MEDB71PsychStatusQuestionnaire` | MEDB 7.1 Preflight Psychiatric/Psychological Status Check | `MEDB_7.1_PrePsycstatus...pdf` | Exact match. Remove wrong LOINC `44249-1` (P0-2). |
| `MR026LReconditioningQuestionnaire` | MR026L Reconditioning Assessment | `MR026L Post-Flight Reconditioning...pdf` | Exact match (*MR026L Postflight Reconditioning*). Update schedule (`R+0 – R+45`, 2 h/duty day). |

### B. Legacy Shuttle Match (1 Questionnaire — clarify scope or pair with ISS equivalent)

| IG Questionnaire ID | IG Title | Primary PDF in `research/` | Recommendation |
|---|---|---|---|
| `MR087SEVAPrebreathQuestionnaire` | MR087S EVA Prebreathe Protocol | `MR087S EVA Exercise Prebreathe Protocol for Shuttle Crewmembers-2002...pdf` | Clarify this is **Space Shuttle (<30 d)** legacy (`-S` suffix), add missing sponsor/discipline, and consider adding **`MR090L`** (*In-Suit Light Exercise [ISLE] Prebreathe Protocol for ISS Crewmembers*, PDF in `research/`). |

### C. Swapped or Mislabeled MEDB Numbers (6 Questionnaires — **MUST FIX**)

| IG Questionnaire ID | Current IG Content | Actual NASA PDF in `research/` | Recommended Fix |
|---|---|---|---|
| `MEDB114BodyMassQuestionnaire` | Body Mass Measurement | `MEDB_1.13BodyMass_MR024L...pdf` is **MEDB 1.13 Body Mass Measurement**; `MEDB_1.14_MR076L...pdf` is **MEDB 1.14 Photodocumentation of Skin** | **Rename to `MEDB113BodyMassQuestionnaire`** (MEDB 1.13), and optionally add a new `MEDB 1.14` for skin photodocumentation. |
| `MEDB22MRSAScreeningQuestionnaire` | MRSA Screening | `MEDB2.2-H-pylori...pdf` is **MEDB 2.2 H. Pylori Testing** | **Swap numbers with MEDB 2.4:** MRSA is **MEDB 2.4** (`MEDB24MRSAScreeningQuestionnaire`), H. pylori is **MEDB 2.2** (`MEDB22HpyloriScreeningQuestionnaire`). |
| `MEDB24HpyloriScreeningQuestionnaire` | H. pylori Screening | `MEDB_2.4_MRSA...pdf` is **MEDB 2.4 MRSA Nasal Screen and Suppression** | **Swap numbers with MEDB 2.2** (see above) and update schedules (`MEDB 2.2`: `L-21/18 m`, `AME L-9/6 m`; `MEDB 2.4`: `L-9/6 m`, `R+0/R+1/R+3 d`). |
| `MEDB51AerobicFitnessQuestionnaire` | Aerobic Fitness Assessment (VO₂max) | `MEDB_5.1_FunctionalFitnessMR078L...pdf` is **MEDB 5.1 Functional Fitness Assessments**; aerobic VO₂max is **`MEDB N3.07` Cycle Ergometer Test/Aerobic Functional Capacity** | Either re-scope `MEDB 5.1` to *Functional Fitness Assessments* (and move VO₂max cycle test to `MEDB N3.07`), or clearly document that `MEDB 5.1` is Functional Fitness while `N3.07` is Aerobic Functional Capacity. |
| `MEDB52StrengthAssessmentQuestionnaire` | Ground Strength Assessment (grip/leg/bench) | `MEDB_5_2_MR082L...pdf` is **MEDB 5.2 On-Orbit Strength & Conditioning Monitoring** (ARED/T2/CEVIS monitoring) | Re-align `MEDB 5.2` to **On-Orbit Strength & Conditioning Monitoring** (and move pre/postflight isokinetic strength testing to `MEDB 5.3`). |
| `MEDB53ExercisePrescriptionQuestionnaire` | Exercise Prescription | `MEDB5.3-Isokinetic_MR079L...pdf` is **MEDB 5.3 Isokinetic Testing** | **Re-scope `MEDB 5.3` to Isokinetic Testing** (pre-/postflight torque/strength assessment). Exercise prescription is covered under `MEDB 5.2` / `MR026L`, not `MEDB 5.3`. |

### D. Completely Fabricated / Wrong-Domain MRID Assignments (11 Questionnaires — **MUST RE-ALIGN OR RETIRE**)

| IG Questionnaire ID | Current IG Content | Actual NASA PDF in `research/` | Recommended Fix |
|---|---|---|---|
| `MEDB74CrewDynamicsQuestionnaire` | Crew Dynamics Assessment | `MEDB_7.4_CogAsses...pdf` = **MEDB 7.4 Cognitive Assessment** (WinSCAT) | **Rewrite as `MEDB74CognitiveAssessmentQuestionnaire`** (WinSCAT pre/in/postflight). |
| `MEDB75FamilySupportQuestionnaire` | Family Support Evaluation | `MEDB_7.5_BehavObservTraining...pdf` = **MEDB 7.5 Behavioral Observation of Training** | **Rewrite as `MEDB75BehavioralObservationQuestionnaire`** (note: ISS Private Family Conferences are **`MR032L`**, not MEDB 7.5!). |
| `MR092LSPEProtocolQuestionnaire` | Solar Particle Event Protocol | `MR092L_Rad Detector...pdf` = **MR092L In-flight Radiation Monitoring with Radiation Assessment Detector (Rad Detector)** | **Rewrite as `MR092LRadDetectorQuestionnaire`** (or drop the fake `MR092L` prefix if keeping a generic SPE protocol questionnaire). |
| `MR093LRadiationContingencyQuestionnaire` | Radiation Contingency | `MR093L_IV-TEPC...pdf` = **MR093L In-flight Radiation Monitoring with Intravehicular TEPC (IV-TEPC)** | **Rewrite as `MR093LIVTEPCQuestionnaire`**. |
| `MR051LWaterQualityQuestionnaire` | General Water Quality (pH, TOC, coliform) | `MR051L_WaterMicro...pdf` = **MR051L Microbial Analysis of ISS Water Using the EHS Water Kit** | **Re-scope `MR051L` to Water Microbiology** (move chemical/physical potable water quality — pH, TOC, conductivity — to **`MR054L`**). |
| `MR054LMicrobialMonitoringQuestionnaire` | Air & Surface Microbial Monitoring | `MR054L_PotableWaterQuality...pdf` = **MR054L ISS Potable Water Quality Monitoring** | **Re-scope `MR054L` to Potable Water Quality**. Surface microbiology is **`MR050L`** (SSK) and air microbiology is **`MR052L`** (MAS). |
| `MR022SAirQualityQuestionnaire` | ISS Air Quality (O₂, CO₂, trace gas) | `MR022S.pdf` = **MR022S Shuttle Environmental Microbiology** (`MR043S` = Shuttle Air Quality; **`MR091L`** = ISS Air Quality Monitor [AQM]) | **Replace with `MR091LAirQualityMonitorQuestionnaire`** (ISS AQM, PDF in `research/`) or `MR043S` for Shuttle. |
| `MR050LPharmaceuticalManagementQuestionnaire` | Pharmaceutical Management | `MR050L_SSK...pdf` = **MR050L Microbial Analysis of ISS Surfaces Using the Surface Sampler Packet Assembly (SSK)** | **Rewrite `MR050L` as Surface Microbial Analysis (SSK)**. (If retaining a Pharmaceutical Management questionnaire, remove the false `MR050L` NASA ID.) |
| `MR036LMedicalKitInventoryQuestionnaire` | Medical Kit Inventory | `MR036L_GSC...pdf` = **MR036L Toxicological Assessment Using Grab Sample Container (GSC)** | **Rewrite `MR036L` as Grab Sample Container (GSC) Air Toxicology**. (Remove false `MR036L` ID if keeping a generic Medical Kit Inventory form.) |
| `MR032LTelemedicineSetupQuestionnaire` | Telemedicine Setup | `MR032L_PFC...pdf` = **MR032L ISS Private Family Conferences (PFCs)** | **Rewrite `MR032L` as ISS Private Family Conferences**. (Private Medical Conferences are **`MEDB 1.3`**, PDF in `research/`!) |
| `MR008LMedicalHardwareMaintenanceQuestionnaire` | Medical Hardware Maintenance | `MR008L_CSA-CP...pdf` = **MR008L Toxicological Assessment Using Compound Specific Analyzer-Combustion Products (CSA-CP)** | **Rewrite `MR008L` as CSA-CP Combustion Products Toxicology**. |

---

## P0-2. Hallucinated, Wrong-Concept, & Left/Right-Swapped LOINC Codes

Every non-CBC/CMP LOINC code in `input/fsh/questionnaires/*.fsh` was checked against LOINC. **Standard lab codes in `MEDB 2.1` (CBC/CMP/Lipid) and ECG/vital codes in `MEDB 1.6`/`1.14` (`8867-4`, `8625-6`, `8633-0`, `8634-8`, `8636-3`, `29463-7`, `8302-2`, `39156-5`, `8480-6`, `8462-4`) are valid.** The following **24+ codes are wrong** and must be replaced or removed:

| Questionnaire | LinkId / Item Text | Current LOINC | Actual Official LOINC Meaning | Fix |
|---|---|---|---|---|
| `MEDB31`, `MR092L`, `MR093L` | `mission-dose` / Radiation dose | `73536-5` | **ALPRAZolam induced platelet IgM Ab [Presence] in Serum or Plasma by FC** | Remove `73536-5`; use local `RadiationDosimetryCS` or verified radiation LOINC. |
| `MEDB51` | `vo2max-absolute` (VO₂max L/min) | `62872-7` | **PhenX measure - assay herpes simplex virus types 1 - 2 (Deprecated)** | Replace with verified VO₂max LOINC or local code. |
| `MEDB51` | `respiratory-exchange-ratio` (Peak RER) | `20564-1` | **Oxygen saturation in Whole Blood (SaO₂)** | Remove `20564-1`; use verified RER LOINC or local code. |
| `MEDB71` | `behavioral-readiness` ("Mental status Narrative") | `44249-1` | **PHQ-9 quick depression assessment panel** | Remove `44249-1`; use `AerospaceBehavioralStateCS` or verified mental-status LOINC. |
| `MEDB74` | `cohesion-rating` ("Team performance assessment") | `93038-4` | **Invalid / non-existent** (`93038-8` is PRAPARE *How stressed are you?*) | Remove `93038-4` (and rewrite `MEDB 7.4` for Cognitive Assessment). |
| `MR050L` | `ambient-temp` ("Room temperature") | `60834-9` | **Blood temperature** | Remove `60834-9` (and rewrite `MR050L` for Surface Sampler Kit). |
| `MEDB111` | `total-bmd`, `spine-bmd`, `hip-bmd` (`g/cm²`) | `38263-0`, `38264-8`, `38265-5` | **T-scores** (not `g/cm²`), and wrong sites: `38263-0` = Femur T-score, `38264-8` = Hip T-score, `38265-5` = Radius & Ulna T-score | Replace with actual BMD (`g/cm²`) LOINC codes (e.g., Lumbar spine `38267-1` / Femur / Total body) or match T-score items. |
| `MEDB111` | `total-lean-mass` & `total-fat-mass` | `73708-0`, `73709-8` | `73708-0` = **Body fat [Mass] Calculated** (not lean mass!); `73709-8` = **Prescription Request Pharmacy Document From Pharmacist** | Move `73708-0` to fat mass (or use DXA-specific LOINCs); remove `73709-8`. |
| `MEDB18` | Left & Right ear thresholds (`500–8000 Hz`, 14 items) | `89011-1` … `89024-4` | **Off-by-several AND left/right swapped!** `89011-1` is **EMS assistant name**; `89017-8` is **Right ear 1000 Hz** (labeled Left 500 Hz); `89024-4` is **Left ear 500 Hz** (labeled Right 500 Hz). | Look up and replace all 14 pure-tone audiometry LOINCs individually from loinc.org. |
| `MEDB110` | `visual-acuity.right-uncorrected` & `iop.left`/`iop.right` | `79880-1`, `79892-6`, `79893-4` | `79880-1` is **best corrected** Right eye (labeled *uncorrected*); `79892-6` is **Right eye** IOP (labeled *Left eye* — swapped!). | Verify all 6 ophthalmology LOINCs (`79880-1`..`79883-5`, `79892-6`/`79893-4`) against loinc.org and un-swap left/right & corrected/uncorrected. |
| `MEDB24` | `hpylori-results.result` | `17780-8` | **H. pylori Ag [Presence] in Stool** (labeled *Ab in Serum*) | Align display & specimen (stool antigen vs. serum antibody / urea breath test per `MEDB 2.2` PDF). |
| `MR051L` | `ph` ("pH of Water"), `total-coliform`, `toc` | `2753-2`, `5801-8`, `5810-9` | `2753-2` is **pH of Serum or Plasma** (not water!); `5801-8` / `5810-9` are urinalysis-adjacent, not water coliform/TOC. | Replace with verified environmental water LOINCs or local `EnvironmentalHealthCS` codes. |
| `MR022S` | `co2-ppCO2`, `oxygen-ppO2` | `19883-8`, `19989-3` | `19883-8` = **Ventilator airway circuit CO₂**; `19989-3` = **Maximum oxygen setting Ventilator alarm**. | Replace with local cabin-atmosphere codes (and align with `MR091L` AQM). |

---

## P1-1. `MRIDQuestionnaire` Profile & Metadata Disconnect

1. **0 of 29 instances conform to `MRIDQuestionnaire`:**
   - Every instance in `input/fsh/questionnaires/*.fsh` uses `InstanceOf: Questionnaire` instead of `InstanceOf: MRIDQuestionnaire`.
   - None populate the 3 `1..1 MS` extensions required by `MRIDQuestionnaire` (`MRIDSponsor`, `MRIDDiscipline`, `MRIDDocumentNumber`).
2. **Duplicate `launchContext` extension:**
   - `MRIDQuestionnaireProfile.fsh` defines a custom `MRIDLaunchContext` extension (with `valueCode`), whereas all 29 instances actually use the standard SDC extension `http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext` (with `valueCoding` for `name` and `valueCode` for `type`).
   - **Recommendation:** Delete the redundant custom `MRIDLaunchContext` / `MRIDLaunchContextNameCS` / `MRIDLaunchContextTypeCS` from `MRIDQuestionnaireProfile.fsh`, inherit from `SDCQuestionnaire` (or slice `sdc-questionnaire-launchContext` directly), and switch all 29 instances to `InstanceOf: MRIDQuestionnaire` with `MRIDSponsor`, `MRIDDiscipline`, and `MRIDDocumentNumber` populated.
3. **10 instances are missing `overview.sponsor` and/or `overview.discipline`:**
   - Missing both: `MEDB114`, `MR087S`.
   - Missing discipline: `MEDB16`, `MEDB23`, `MEDB24`, `MEDB53`, `MR008L`, `MR032L`, `MR036L`, `MR050L`.
   - **Recommendation:** Use the `MRIDOverviewGroup` RuleSet from `MRIDQuestionnaireProfile.fsh` consistently across all instances so no metadata item is ever omitted.

---

## P1-2. 32 CodeSystem Display Mismatches

Across 12 questionnaires, hardcoded `display` strings disagree with the canonical `CodeSystem` definitions (which triggers HL7 IG Publisher QA warnings):

| CodeSystem | Code | Wrong Display Used in Questionnaires | Canonical Display in `NASAMRIDCodeSystems.fsh` |
|---|---|---|---|
| `NASAMRIDSponsorCS` | `#exercise-physiology` | `"Exercise Physiology"` (`MEDB111`, `51`, `52`, `53`) | `"Exercise Physiology and Countermeasures"` |
| `NASAMRIDDisciplineCS` | `#bone-muscle-exercise` | `"Bone/Muscle/Exercise"` (`MEDB111`, `51`, `52`) | `"Bone, Muscle & Exercise"` |
| `NASAMRIDDisciplineCS` | `#laboratory` | `"Laboratory"` (`MEDB21`, `22`) | `"Laboratory Medicine"` |
| `NASAMRIDDisciplineCS` | `#environmental` | `"Environmental"` (`MR022S`, `51L`, `54L`) | `"Environmental Health"` |
| `NASAMRIDDisciplineCS` | `#radiation` | `"Radiation Health"` (`MR092L`, `93L`) | `"Radiation"` |
| `NASAMedicalHardwareCS` | `#quinton-treadmill` | `"Quinton Treadmill"` (`MEDB51`) | `"Quinton 1860 Treadmill"` |
| `NASAMedicalHardwareCS` | `#cevis` | `"CEVIS Cycle Ergometer"` (`MEDB51`, `53`) | `"Cycle Ergometer with Vibration Isolation"` |
| `NASAMedicalHardwareCS` | `#ared` | `"ARED (Advanced Resistive Exercise Device)"` (`MEDB53`) | `"Advanced Resistive Exercise Device"` |

---

## P2. `nasa-medical-requirements.md` Schedule Fixes & Data-Model-First Refactoring

1. **Fix schedule & applicability inaccuracies against the primary PDFs:**
   - **MEDB 1 series:** All 6 PDFs (`1.6`, `1.8`, `1.9`, `1.10`, `1.11`, `1.13`) apply to **≥30 day** flights with distinct pre-/postflight windows (e.g., `MEDB 1.6`: `AME L-9/6 m to L-10 d; R+0/3 d`; `MEDB 1.11`: `AME L-21/18 m, L-180/30 d; R+5/30 d`), not generic `"Annual; preflight"`.
   - **MEDB 2.1:** `L-90/30 d`, `L-20/10 d`; `R+0/1 d`, `R+3/7 d`, `R+14/30 d`.
   - **MEDB 2.2 (H. pylori):** `L-21/18 m`; `AME L-9/6 m (if needed)`.
   - **MEDB 2.3 (TB):** `AME L-21/18 m`; `AME L-9/6 m`.
   - **MEDB 2.4 (MRSA):** `L-9/6 m`; `R+0 d` (or `R+3 d` / `R+1 d` direct return).
   - **MR026L (Postflight Reconditioning):** `R+0 – R+45 days` (2 h/duty day).
2. **Apply Archetype B (Regulatory/Institutional) data-model-first framing to `nasa-medical-requirements.md`:**
   - Add the **4-layer MRID model** (Requirement definition `Questionnaire` → Scheduled activity `CarePlan`/`Task` → Capture `QuestionnaireResponse` → Extracted clinical `Observation` via SDC), **RFC-2119 rules** (profile conformance, verified LOINC binding, `L-`/`R+` schedule representation via `FlightDay`/`NASAScheduleOffsetCS`), and a **worked `QuestionnaireResponse` extraction example**.

---

## Suggested Execution Plan (Once IG Publisher Finishes)

1. **Wave A (Quick Wins — ~15 min):** Fix the 32 CodeSystem display mismatches, remove/replace the 24+ hallucinated LOINC codes, fix `MRIDQuestionnaireProfile.fsh` (drop duplicate `MRIDLaunchContext`), and switch the 12 matching questionnaires to `InstanceOf: MRIDQuestionnaire` with complete overview metadata.
2. **Wave B (MRID Reconciliation — decision needed from you):**
   - **Option 1 (Recommended — Strict NASA JSC 28913 Fidelity):** Swap `MEDB 2.2`/`2.4`, rename `MEDB 1.14` → `MEDB 1.13`, and rewrite the remaining 11 mismatched MEDB/MR questionnaires directly from the actual NASA PDFs in `research/` (using our data-model-first extraction workflow).
   - **Option 2 (Keep Operational Forms + Fix NASA IDs):** Fix the swapped MEDB numbers (`1.13`, `2.2`/`2.4`, `5.1`–`5.3`) and strip the false NASA `MRxxxL` codes from the non-matching operational forms (e.g., rename `MR036LMedicalKitInventoryQuestionnaire` → `ISSMedicalKitInventoryQuestionnaire` with no fake MRID) while gradually adding true `MR008L` (CSA-CP), `MR032L` (PFC), `MR036L` (GSC), `MR050L` (SSK), `MR091L` (AQM), `MR092L` (Rad Detector), `MR093L` (IV-TEPC) from `research/`.
