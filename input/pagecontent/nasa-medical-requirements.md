### Overview

NASA's Medical Requirements Integration Documents (MRIDs) define the standardized data collection requirements for crew health assessment across all phases of spaceflight. Maintained under the **JSC 28913** baseline by NASA's Medical Operations division at Johnson Space Center, the MRID system ensures consistent, traceable health monitoring from preflight certification through postflight reconditioning.

Each MRID specifies what data must be collected, who it applies to, when it is required, and how the data is archived. The documents are organized into two major series:
- **MEDB (Medical Evaluation Documents, Volume B)** — clinical assessments performed directly on crew members (`SSP 50667`).
- **MR (Medical Requirements)** — environmental toxicology/microbiology, radiation detectors, EVA prebreathe, private family conferences, and postflight reconditioning (`SSP 50260`).

To keep regulatory requirement definitions separate from clinical measurements, this guide models MRIDs in four distinct layers:

| Layer | Example | Carried by |
|---|---|---|
| **Requirement specification** | `MEDB 1.6 Resting ECG`, `MR051L Water Microbiology` | [MRID Questionnaire](StructureDefinition-mrid-questionnaire.html) (`Questionnaire` with `MRIDSponsor`, `MRIDDiscipline`, `MRIDDocumentNumber`) |
| **Mission schedule offset** | `L-90/30 d`, `L-9/6 m`, `R+0/3 d`, `R+0 – R+45` | `NASAScheduleOffsetCS`, `NASAMissionPhaseCS`, and [MissionPhaseToNASAMissionPhase](ConceptMap-MissionPhaseToNASAMissionPhase.html) |
| **Completed assessment capture** | Signed preflight/postflight MRID form | `QuestionnaireResponse` linked to [Astronaut](StructureDefinition-astronaut.html) |
| **Longitudinal clinical / telemetry record** | Resting ECG intervals, BMD (`g/cm²`), audiometry thresholds | Extracted FHIR `Observation` resources (via verified LOINC / local codes) |

#### Implementation Rules

1. Every MRID questionnaire in this guide **SHALL** conform to [MRID Questionnaire](StructureDefinition-mrid-questionnaire.html) and populate `MRIDSponsor`, `MRIDDiscipline`, and `MRIDDocumentNumber`.
2. MRID document numbers and titles **SHALL** match the authoritative NASA JSC 28913 baseline (`-L` denotes long-duration ISS `≥ 30 days`; `-S` denotes legacy Space Shuttle `< 30 days`).
3. Questionnaire items carrying external terminology (`item.code`) **SHALL** bind only to verified LOINC/SNOMED CT codes matching the exact clinical quantity and laterality; unmapped aerospace parameters **SHALL** use local IG CodeSystems or remain uncoded rather than approximating a clinical code.
4. Schedule offsets (**L-** countdown to launch, **R+** count from return) **SHALL** preserve NASA's window notation (e.g., `L-90/30 d` means between 90 and 30 days before launch).

The original MRID documentation is maintained in the [MRID document library](https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12) of NASA's Life Sciences Data Archive (LSDA), hosted on the NASA Life Sciences Portal (NLSP). Each questionnaire records its provenance in `meta.source`.

> We welcome feedback on how these questionnaires are modeled in FHIR. Please share suggestions or report problems by filing an [issue on GitHub](https://github.com/awatson1978/aerospace-medicine-ig/issues).
{:.stu-note}

### MEDB 1 - Physical Examinations

Physical examination requirements establish baseline health data and monitor for conditions that could compromise crew safety during spaceflight.

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MEDB 1.6 | [Resting ECG](Questionnaire-MEDB16RestingECGQuestionnaire.html) | Long-duration crew (≥30 days) | Preflight/postflight cardiac baseline | AME L-9/6 m to L-10 d; R+0/3 d |
| MEDB 1.8 | [Hearing Assessment (Audiometry)](Questionnaire-MEDB18AudiometryQuestionnaire.html) | Long-duration crew (≥30 days) | Auditory baseline & acoustic monitoring | NLT L-30 m / L-20/5 m; in-flight OOHA; postflight |
| MEDB 1.9 | [Dental Examination](Questionnaire-MEDB19DentalExamQuestionnaire.html) | Long-duration crew (≥30 days) | Oral health clearance | L-90/30 d (may substitute for annual exam) |
| MEDB 1.10 | [Eye Examinations (1.10 & 1.10.1)](Questionnaire-MEDB110OphthalmologicExamQuestionnaire.html) | Long-duration crew (≥30 days) | Visual acuity, IOP, and SANS monitoring | L-21/18 m, L-9/6 m, L-90/30 d; in-flight; postflight |
| MEDB 1.11 | [Bone Densitometry (DEXA)](Questionnaire-MEDB111BodyCompositionQuestionnaire.html) | Long-duration crew (≥30 days) | Skeletal health & BMD tracking | AME L-21/18 m, L-180/30 d; R+5/30 d |
| MEDB 1.13 | [Body Mass Measurement](Questionnaire-MEDB113BodyMassQuestionnaire.html) | Long-duration crew (≥30 days) | In-flight mass monitoring (Russian MMD) | First-week baseline, then monthly in-flight |

### MEDB 2 - Laboratory

Laboratory requirements screen crew members for infectious diseases and establish baseline clinical chemistry and hematology values for long-duration missions (`≥ 30 days`).

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MEDB 2.1 | [Laboratory Testing](Questionnaire-MEDB21RoutineLabPanelQuestionnaire.html) | Long-duration crew (≥30 days) | Preflight/postflight clinical lab baseline | L-90/30 d, L-20/10 d; R+0/1 d, R+3/7 d, R+14/30 d |
| MEDB 2.2 | [H. Pylori Testing](Questionnaire-MEDB22HpyloriScreeningQuestionnaire.html) | Long-duration crew (≥30 days) | GI infection detection & eradication (IgG/IgA + UBT) | L-21/18 m; AME L-9/6 m (if needed) |
| MEDB 2.3 | [Tuberculosis](Questionnaire-MEDB23TBTestingQuestionnaire.html) | Long-duration crew (≥30 days) | Infectious disease screening | AME L-21/18 m; AME L-9/6 m |
| MEDB 2.4 | [MRSA Nasal Screen and Suppression](Questionnaire-MEDB24MRSAScreeningQuestionnaire.html) | Primary & backup ISS crew (≥30 days) | Infection prevention & cabin microbiology complement | L-9/6 m; R+0 d (or R+3 d / R+1 d direct return) |

### MEDB 3 - Radiation

Radiation monitoring is a continuous occupational health requirement for ISS crew members. The Space Radiation Analysis Group (SRAG) manages radiation monitoring data and archives mission exposure records in AREAS (Astronaut Radiation Exposure Assessment System).

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MEDB 3.1 | [Radiation Monitoring / Crew Personal Dosimetry](Questionnaire-MEDB31RadiationMonitoringQuestionnaire.html) | ISS crew (primary and backup) | Every ISS increment - personal dosimetry (CPD) | Training L-19 m; in-flight continuous; R+0 return; RHO report R+60 d |

### MEDB 5 - Fitness and Exercise

Exercise physiology requirements track pre- and postflight functional fitness, isokinetic torque/endurance, and in-flight exercise countermeasure adherence across `T2`, `CEVIS`, and `ARED`.

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MEDB 5.1 | [Functional Fitness Assessments](Questionnaire-MEDB51FunctionalFitnessQuestionnaire.html) | Long-duration crew (≥30 days) | Strength, endurance, flexibility, agility, balance & grip | Twice preflight (L-9/6 m, L-90/30 d); twice postflight |
| MEDB 5.2 | [On-Orbit Strength & Conditioning Monitoring](Questionnaire-MEDB52OnOrbitStrengthConditioningQuestionnaire.html) | Long-duration crew (≥30 days) | In-flight T2/CEVIS/ARED prescription & adherence | In-flight continuous; biweekly crew surgeon reports |
| MEDB 5.3 | [Isokinetic Testing](Questionnaire-MEDB53IsokineticTestingQuestionnaire.html) | Long-duration crew (≥30 days) | Knee, ankle & trunk peak torque and total work | L-9/6 m familiarization; L-90/30 d MAT; R+5/7 & R+30 d |

### MEDB 6 - Extravehicular Activity (EVA)

EVA medical requirements ensure crew members are medically cleared and physiologically monitored for spacewalks.

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MEDB 6.1 / 6.2 | [EVA Medical Monitoring](Questionnaire-MEDB61EVAMedicalRequirementsQuestionnaire.html) | EVA crew members (≥30 days) | EVA certification and pre-/in-EVA medical monitoring | L-15/12 m, L-11 m, L-6 m; pre-/in-EVA |

### MEDB 7 - Behavioral Health and Performance

Behavioral health requirements assess psychological readiness, cognitive baseline/contingency function (`WinSCAT`), and behavioral dynamics during preflight training.

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MEDB 7.1 | [Preflight Psychiatric/Psychological Status Check](Questionnaire-MEDB71PsychStatusQuestionnaire.html) | Long-duration crew (≥30 days) | Flight readiness - behavioral & neurocognitive baseline | L-12 m, L-240/180 d, L-90/30 d |
| MEDB 7.4 | [Cognitive Assessment (WinSCAT)](Questionnaire-MEDB74CognitiveAssessmentQuestionnaire.html) | ISS crew (≥30 days) | In-flight baseline & contingency cognitive assessment | Training L-390, L-330, L-270 d; regular in-flight & contingency |
| MEDB 7.5 | [Behavioral Observation of Training](Questionnaire-MEDB75BehavioralObservationQuestionnaire.html) | Long-duration crew (≥30 days) | Preflight team consultation & in-flight support baseline | At least 2 training events between assignment & launch |

### MR - Radiation & EVA Support

Active intravehicular radiation detectors (`MR092L`, `MR093L`) provide real-time flux, lineal energy spectra, and contingency alarms aboard ISS; `MR087S` documents the legacy Space Shuttle EVA exercise prebreathe protocol.

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MR087S | [EVA Exercise Prebreathe Protocol (Shuttle)](Questionnaire-MR087SEVAPrebreathQuestionnaire.html) | Shuttle EVA crew (<30 days, legacy) | DCS prevention - submax cycle testing & prebreathe | L-240 d to L-28 d preflight; pre-EVA |
| MR092L | [In-flight Radiation Monitoring with Rad Detector](Questionnaire-MR092LRadDetectorQuestionnaire.html) | ISS designated operators (≥30 days) | Charged-particle/neutron flux & contingency alarm | Training NLT L-19 m; continuous in-flight; monthly relocate |
| MR093L | [In-flight Radiation Monitoring with IV-TEPC](Questionnaire-MR093LIVTEPCQuestionnaire.html) | ISS designated operators (≥30 days) | Tissue-cell lineal energy (y) spectra & absorbed dose | Training NLT L-19 m; continuous in-flight |

### MR - Environmental Health (Microbiology & Toxicology)

Environmental Health System (EHS) requirements monitor ISS potable water microbiology and chemistry, interior surface microbiology, combustion products, and cabin volatile organic compounds (VOCs), alongside legacy Shuttle environmental microbiology (`MR022S`).

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MR008L | [Toxicological Assessment Using CSA-CP](Questionnaire-MR008LCSACPQuestionnaire.html) | ISS EHS crew (≥30 days) | Post-pyrolysis CO, HCl, HCN quantification & PPE guidance | Training 90 min; event-driven (pyrolysis / decontamination) |
| MR022S | [Shuttle Environmental Microbiology](Questionnaire-MR022SShuttleMicrobiologyQuestionnaire.html) | Space Shuttle Orbiter (<30 days, legacy) | Air, surface, water & food bacteria/fungi (no crew time) | Preflight L-15 to L-10 d; postflight |
| MR036L | [Toxicological Assessment Using Grab Sample Container (GSC)](Questionnaire-MR036LGrabSampleContainerQuestionnaire.html) | ISS EHS crew (≥30 days) | Preflight off-gas & in-flight archive VOC air sampling | Training 90 min; preflight closeout & in-flight archive |
| MR050L | [Microbial Analysis of ISS Surfaces (Surface Sampler Kit)](Questionnaire-MR050LSurfaceSamplerKitQuestionnaire.html) | USOS EHS crew (≥30 days) | Interior USOS surface bacterial/fungal monitoring | Training 60/90 min; preflight, in-flight & postflight archive |
| MR051L | [Microbial Analysis of ISS Water (EHS Water Kit)](Questionnaire-MR051LWaterMicrobiologyQuestionnaire.html) | USOS EHS crew (≥30 days) | Potable water coliform detection & microbial enumeration | Training L-18/15, L-12/9, L-9/6 m; pre-, in-, postflight |
| MR054L | [ISS Potable Water Quality Monitoring](Questionnaire-MR054LPotableWaterQualityQuestionnaire.html) | USOS EHS crew (≥30 days) | Potable water chemical contaminants & water chemistry | Training L-18/15, L-12/9, L-9/6 m; pre-, in-, postflight |

### MR - Crew Support & Postflight Reconditioning

| MRID | Questionnaire | Applies To | Required For | Schedule |
|------|--------------|------------|-------------|----------|
| MR026L | [Postflight Reconditioning](Questionnaire-MR026LReconditioningQuestionnaire.html) | Returning long-duration crew (≥30 days) | Structured postflight physical rehabilitation | R+0 to R+45 days (2 hours per duty day) |
| MR032L | [ISS Private Family Conferences (PFCs)](Questionnaire-MR032LPrivateFamilyConferenceQuestionnaire.html) | All ISS crew (≥30 days) | Behavioral health - unmonitored 2-way voice/video with family | Weekly during flight (≥15 min) plus holidays/special events |

### Terminology and Related Clinical Pages

- **Phase Mapping:** [MissionPhaseToNASAMissionPhase](ConceptMap-MissionPhaseToNASAMissionPhase.html) maps the granular clinical phases in `MissionPhaseCS` to the coarser NASA MRID timing phases (`NASAMissionPhaseCS`).
- **Terminology Downloads:** [NASA.CodeSystems.ndjson](NASA.CodeSystems.ndjson) and [NASA.ValueSets.ndjson](NASA.ValueSets.ndjson) package the NASA MRID sponsors, disciplines, hardware, and timing code systems/value sets.
- **Related Clinical Pages:** [Radiation Tracking](radiation-tracking.html) (MEDB 3.1, MR092L, MR093L), [Exercise & Fitness](fitness.html) (MEDB 5.1–5.3), [Occupational Physical Requirements](occupational-physical-requirements.html) (MEDB 5.1–5.3), [EVA Systems](eva-systems.html) (MEDB 6.1, MR087S), [Mental Health](mentalhealth.html) (MEDB 7.1, 7.4, 7.5, MR032L), [Neurocognitive Monitoring](neurocognitive-monitoring.html) (MEDB 7.4 WinSCAT), and [Life Support Systems (ECLSS)](eclss.html) (MR008L, MR036L, MR050L, MR051L, MR054L).

### References

- NASA Life Sciences Data Archive. MRID document library (Medical Requirements Integration Documents), NASA Life Sciences Portal. <https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12>
- NASA Johnson Space Center. JSC 28913, Medical Requirements Integration Document (MRID) baseline. (Document number and title as cited in the MRID library; no public URL.)
- NASA/International Space Station Program. SSP 50260, ISS Medical Operations Requirements Document (MORD). (No public URL.)
- NASA/International Space Station Program. SSP 50667, Medical Evaluation Documents, Volume B. (No public URL.)
- [NASA.Questionnaires.ndjson](NASA.Questionnaires.ndjson): downloadable MEDB and MR questionnaires in NDJSON format
