### Overview

Traditional astronaut fitness evaluations measure general health and countermeasure effectiveness using standardized laboratory tests (VO₂max, isokinetic strength, body composition). While those tests track physiological deconditioning, they do not reliably predict whether a deconditioned crewmember can complete mission-critical operational tasks such as an unaided Orion top-hatch egress, a 10 km suited lunar walk-back, or an incapacitated crewmember rescue drag.

Drawing on the tactical-athlete paradigm (used by military, firefighting, and emergency-response organizations, such as the Canadian Armed Forces FORCE evaluation), **Physical Employment Standards (PES)** link measurable physiological predictors directly to the physical demands of specific occupational tasks, independent of age or sex. As documented in the systematic review by St-Martin et al. (2025; 10 primary studies, 1970–2023), **no space agency has yet ratified formal task-specific PES for astronauts**, though 14 occupational tasks and preliminary NASA aerobic and strength benchmarks have been characterized.

> **Maturity Status:** *Emerging / Pre-Standardization.* The task taxonomy and quantitative thresholds below reflect peer-reviewed literature and preliminary NASA criteria (NASA-STD-3001 / HRP-47052), not ratified agency certification pass/fail rules.

The word *fitness* in flight readiness hides four distinct clinical concepts:

| Concept | Example | Carried by |
|---|---|---|
| **Laboratory physiological capacity** | VO₂max `43.8 mL/(kg·min)`, IMTP `18.5 N/kg`, leg press `17.8 N/kg` | `Observation` (see [Fitness](fitness.html), `MEDB 5.1`–`5.2`) |
| **Occupational task performance** | Orion capsule egress `54.9 s`; hatch opening peak torque; postural settling time | `Observation` / `Procedure` (proposed `OccupationalTaskPerformance`) |
| **Physical Employment Standard (PES) threshold** | Preliminary NASA surface-EVA VO₂max floor `36.5 mL/(kg·min)`; deadlift `1.6× BW` | `Observation.referenceRange` / proposed `PESThresholdDefinition` |
| **Operational readiness disposition** | Cleared / limited / deferred for planetary EVA or flight duty | `DiagnosticReport` / `QuestionnaireResponse` (see [Astronaut Training](screening-astronaut.html)) |

Separating these four layers lets flight surgeons preserve raw physiological measurements and task times even as agencies revise suit mass, mission gravity, or certification thresholds.

---

### Data Model and Resource Graph

An occupational readiness evaluation links laboratory predictors, simulated task trials, suit/gravity context, and clearance decisions to the same [Astronaut](StructureDefinition-astronaut.html) subject:

```text
Astronaut (Patient)
 ├── Mission / Analog Context (Encounter via MissionContext + MissionPhase + FlightDay)
 ├── Laboratory Predictors (Observation: VO2max, Critical Speed/Power, LPMIF/BW, IMTP, BPW/BW)
 │     └── Linked via Observation.derivedFrom
 ├── Occupational Task Trial (Observation / Procedure: time-to-completion, torque, work, sway)
 │     ├── GravityContext (1 g, underwater 1/6 g / 1/3 g, post-HDBR, post-flight)
 │     └── Suit / Ballast Configuration (Device or extension: unsuited, weighted suit, pressurized suit)
 └── Operational Fitness-for-Duty Summary (DiagnosticReport / QuestionnaireResponse)
```

---

### Implementation Rules

1. **Body-mass vs. suited-mass denominators SHALL be explicit.** Relative strength and power metrics (`N/kg`, `W/kg`, `J/kg`) change materially when spacesuit mass (e.g., 48 kg NDX-2 analog or 20–120% body weight) is added; records **SHALL** state whether normalization uses body mass alone or total suited mass.
2. **Laboratory capacity SHALL NOT be conflated with task pass/fail.** Predictive lab measures (`VO₂max`, `critical speed`, `IMTP`, `bench press work`) and simulated task outcomes (`time-to-completion`, `peak torque`) **SHALL** be stored as distinct `Observation` resources and linked via `Observation.derivedFrom` when a threshold model is evaluated.
3. **Test environment and suit loading SHALL be recorded on every task trial.** Each occupational assessment **SHALL** carry `GravityContext` (e.g., Earth 1 g, underwater lunar/Mars analog, post-HDBR, post-flight) and suit/ballast state, because pressurized spacesuits impose an independent metabolic penalty (~8.0 mL·kg⁻¹·min⁻¹, ~18% of VO₂peak) beyond suit mass alone.
4. **Preliminary benchmarks SHALL be marked non-normative.** Literature-derived ROC cutoffs and preliminary NASA fitness criteria **SHALL** be distinguished from ratified agency PES thresholds in `referenceRange.type` or metadata until formally adopted.
5. **Post-flight evaluations SHOULD pair sensorimotor metrics with strength and aerobic capacity.** Preserved VO₂max and muscular strength do not prevent post-flight impairment in ambulatory or egress tasks; balance and vestibular metrics (postural settling time, mean sway speed, dynamic posturography, tandem walk) **SHOULD** accompany post-mission functional trials.
6. **Familiarization trials SHOULD be documented.** Because weighted suits and capsule mock-ups exhibit learning effects (studies reported 0–4 practice trials), trial number or familiarization status **SHOULD** be captured in `Observation.note` or protocol metadata.

---

### 14 Physiologically Assessed Occupational Tasks

St-Martin et al. (2025) identified 14 astronaut occupational tasks evaluated across 10 peer-reviewed studies (Ade et al. 2014, 2015; Alexander et al. 2019; Cowings et al. 2018; Miller et al. 2018; Mulavara et al. 2018; Ryder et al. 2013, 2019; Taylor et al. 2018; Volkova et al. 2022):

| Task | Primary Physiological Domains | Representative Protocol / Load | Primary Field Outcome Measures |
|---|---|---|---|
| **Ambulation on various terrains** | Cardiovascular / Metabolic | 0.8–10 km walk-back (up to 48 kg or 80% BW suit; 0–8% grade) | Time-to-completion, VO₂, HR, pace (`min/km`) |
| **Physical abilities field** | Cardiovascular + Neuromuscular | 15-round circuit: 12-ft ladder, cones, 4.5 m stairs, wall climb, 4.5 & 9 kg box lifts, 40 cm hurdles | Time-to-completion |
| **Capsule egress / Seat egress & walk** | Neuromuscular + Sensorimotor | Top-hatch Orion egress (13.6 kg raft + 6.4 kg packs) or seated 5-point harness release + portal/slalom/ramp | Time-to-completion, split times, VO₂, HR |
| **Emergency crewmember drag** | Neuromuscular + Cardiovascular | Roll and drag 54–75 kg mannequin 13.5–50 m (up to 80% BW suit) | Time-to-completion |
| **Material transfer / Object translation** | Neuromuscular + Sensorimotor | 10–30 crew transfer bags (`2.7–10.9 kg`) over `0.38–54 m` (up to 120% BW suit) | Time-to-completion |
| **Device operations / Activity board** | Neuromuscular + Fine Motor | Valve/bolt/hose/electrical connectors + 18 m sled drag | Time-to-completion |
| **Hatch opening** | Upper-Body Neuromuscular | Counterclockwise wheel turn (~22.9 cm radius); isometric (3–4 s) & isotonic (10 N·m, 15 kJ) | Peak force/torque (`N`, `N·m`), total work (`kJ`), RER |
| **Construction wrenching** | Upper-Body Neuromuscular | Isometric (3 s) & isotonic endurance (`40 N·m` to `20 kJ`) in 48 kg suit | Peak torque, total work, HR, VO₂, RER |
| **Hand drilling** | Upper-Body Neuromuscular | Isometric (3 s) & isotonic (`2 N·m` × 100 reps) in 48 kg suit | Peak torque, total work, HR, VO₂, RER |
| **Ladder climb** | Lower-Body + Sensorimotor | 40 rungs on passive treadmill ladder (up to 120% BW suit, max 150 kg) | Time-to-completion |
| **Recovery from fall / stand** | Sensorimotor + Cardiovascular | Prone to standing for 3.5 min (up to 120% BW suit) | Postural settling time (`s`), mean sway speed, center of pressure |
| **Jump down** | Sensorimotor | Two-footed hop from 30 cm platform | Postural settling time (`s`) |
| **Re-entry and landing** | Sensorimotor / Vestibular | Rotating chair (`2.094 rad/s` Coriolis) + manual dexterity/arithmetic | Chair duration, motion-sickness symptom score, HR, BP, cardiac output |
| **Upper-limb weighted tasks** | Upper-Body Endurance (Partial Gravity) | Static/dynamic/repetitive arm tasks (`0.5–9 kg` ballast) in 1 g and underwater 1/6 g & 1/3 g | Endurance time (`s`), MVC, mental workload |

---

### Quantitative Benchmarks and Predictor Thresholds

#### 1. Preliminary NASA Fitness Criteria (NASA-STD-3001 / HRP-47052)

| Parameter | Microgravity EVA Missions | Planetary Surface EVA Missions | In-Mission Maintenance Floor |
|---|---|---|---|
| **Pre-mission VO₂max** | `≥ 38.7 mL/(kg·min)` | `≥ 43.8 mL/(kg·min)` | Retain `≥ 80%` of pre-mission baseline |
| **In-mission VO₂max floor** | `≥ 32.9 mL/(kg·min)` | `≥ 36.5 mL/(kg·min)` | Covers mean peak EVA VO₂ (`19.4`) and top-10 EVA peak (`32.3 mL/(kg·min)`) |
| **Deadlift strength** | `≥ 1.0× BW` | `≥ 1.6× BW` *(suggested)* | Retain `≥ 80%` of pre-mission baseline |
| **Bench press strength** | `≥ 0.7× BW` | `≥ 1.0× BW` *(suggested)* | Retain `≥ 80%` of pre-mission baseline |

*Note: NASA cautions that EVA suit design may require adjusting these preliminary criteria; historical spaceflight VO₂max declines are 15–25%.*

#### 2. Literature-Derived Task Predictor Thresholds (Research Benchmarks)

| Physiological Domain | Predictor Metric | Reported Threshold / Finding | Target Task(s) & Source |
|---|---|---|---|
| **Cardiovascular / Metabolic** | Running critical speed | Best predictor of 10 km walk-back (`r = -0.88` M, `-0.82` W) and field circuit (`r = -0.82` M, `-0.78` W) | 10 km walk-back, physical abilities field (Ade et al. 2014) |
| **Cardiovascular / Metabolic** | Arm-cranking critical power | `≤ 39.8 W` flags high risk for slowest quartile (`r = -0.66` to `-0.70`) | Material transport, device operations (Ade et al. 2015) |
| **Cardiovascular / Metabolic** | Aerobic capacity (VO₂peak) | `27.4–27.57 mL/(kg·min)` ROC threshold (`AUC = 0.88–0.92`); inclined 48 kg suited walk peaked at `32.28 mL/(kg·min)` | Planetary EVA battery (Ryder et al. 2019; Taylor et al. 2018) |
| **Lower-Body Neuromuscular** | Leg press max isometric force / BW (`LPMIF/BW`) | `17.8 N/kg` (short-duration `<50 s` upright seat egress; `R² = 0.60`); `17.3–17.65 N/kg` longer tasks | Seat egress & walk, object carry, ladder, fall recovery (Ryder et al. 2013, 2019) |
| **Lower-Body Neuromuscular** | Leg press power / BW & work / BW | `17.6 W/kg` (`20%`/`40%` below adds `+2.8 s`/`+6.7 s` to egress); `78.8 J/kg` | Upright seat egress & walk (Ryder et al. 2013) |
| **Lower-Body Neuromuscular** | Isometric mid-thigh pull (`IMTP/BW`) & isokinetic knee extension | `18.3–18.53 N/kg` (`IMTP`); `1.83–1.9 N·m/kg` & `22.84–23.34 J/kg` (knee extension) | Egress, supply transfer, rescue drag, hill climb (Ryder et al. 2013, 2019) |
| **Upper-Body Neuromuscular** | Bench press work / BW (`BPW/BW`) & force / BW (`BPMIF/BW`) | `46 J/kg` & `13 N/kg` (hatch opening; `R² = 0.74`); `25.08–26.50 J/kg` (rescue drag; `R² = 0.90`) | Hatch opening, crewmember rescue drag (Ryder et al. 2013, 2019) |
| **Sensorimotor / Post-Flight** | Post-flight deconditioning delta | Fall recovery `+66%` time, seat egress `+31%`, object translation `+58%`, jump down `+58%` after ~159 d ISS missions; hatch opening & activity board unaffected | Post-flight functional task battery (Miller et al. 2018; Mulavara et al. 2018) |

---

### Artifacts and Terminology

#### Existing IG Artifacts Reused

| Artifact | Role in Occupational Readiness |
|---|---|
| [Astronaut](StructureDefinition-astronaut.html) | Subject (`Patient`) for longitudinal pre-, in-, and post-flight readiness |
| [MissionContext](StructureDefinition-mission-context.html), [MissionPhase](StructureDefinition-mission-phase.html), [GravityContext](StructureDefinition-gravity-context.html), [FlightDay](StructureDefinition-flight-day.html) | Links task trials and lab baselines to mission phase, flight day, and gravity environment (`1g`, `lunar-gravity`, `martian-gravity`, `microgravity`) |
| [SpaceExerciseActivityMeasure](StructureDefinition-space-exercise-activity-measure.html) | Routine in-flight aerobic and resistive performance telemetry (power, HR, simulated BW) |
| [MEDB 5.1 Functional Fitness](Questionnaire-MEDB51FunctionalFitnessQuestionnaire.html), [MEDB 5.2 On-Orbit Strength & Conditioning](Questionnaire-MEDB52OnOrbitStrengthConditioningQuestionnaire.html), & [MEDB 5.3 Isokinetic Testing](Questionnaire-MEDB53IsokineticTestingQuestionnaire.html) | NASA operational fitness-assessment questionnaires |
| [VestibularAssessment](StructureDefinition-vestibular-assessment.html) & [SpaceMotionSicknessCondition](StructureDefinition-space-motion-sickness-condition.html) | Re-entry/landing spatial disorientation and vestibular performance context |

#### Proposed Artifacts (not yet defined in FSH)

- **`OccupationalTaskPerformance`** (`Observation` profile) — Structured record of a single simulated occupational task trial carrying task code, completion time (`s`), peak force/torque (`N`, `N·m`), total work (`kJ`), metabolic cost (`mL/(kg·min)`, `RER`), suit/ballast mass, and `derivedFrom` links to laboratory predictor observations.
- **`AstronautOccupationalTaskCS` / `VS`** — CodeSystem/ValueSet encoding the 14 occupational tasks above (`ambulation-walkback`, `physical-abilities-field`, `capsule-egress`, `seat-egress-walk`, `emergency-crewmember-drag`, `material-transfer`, `device-operations`, `hatch-opening`, `construction-wrenching`, `hand-drilling`, `ladder-climb`, `recovery-from-fall`, `jump-down`, `reentry-landing`, `upper-limb-weighted`).
- **`SuitLoadConfiguration`** (extension) — Records simulated or operational suit loading (`unsuited`, `weighted-suit`, `pressurized-suit`) and added mass (`kg` or `% BW`).
- **`PESThresholdDefinition`** (`ObservationDefinition` / `PlanDefinition`) — Machine-readable representation of agency-specific minimum task standards once ratified.

---

### Illustrative Example and Search Patterns

The illustrative FHIR R4 `Observation` below shows how an upright seat-egress occupational task trial links to a pre-flight laboratory predictor (`LPMIF/BW`) while preserving gravity and suit-load context:

```json
{
  "resourceType": "Observation",
  "status": "final",
  "category": [
    {
      "coding": [
        {
          "system": "http://terminology.hl7.org/CodeSystem/observation-category",
          "code": "exam",
          "display": "Exam"
        }
      ]
    }
  ],
  "code": {
    "text": "Simulated Astronaut Occupational Task - Upright Seat Egress and Walk"
  },
  "subject": {
    "reference": "Patient/ExampleAstronaut"
  },
  "effectiveDateTime": "2028-08-10T14:00:00Z",
  "extension": [
    {
      "url": "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/gravity-context",
      "valueCodeableConcept": {
        "coding": [
          {
            "system": "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/gravity-context-cs",
            "code": "earth-1g",
            "display": "Earth Gravity (1g)"
          }
        ]
      }
    },
    {
      "url": "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-phase",
      "valueCodeableConcept": {
        "coding": [
          {
            "system": "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/mission-phase-cs",
            "code": "pre-flight",
            "display": "Pre-flight"
          }
        ]
      }
    }
  ],
  "valueQuantity": {
    "value": 48.2,
    "unit": "s",
    "system": "http://unitsofmeasure.org",
    "code": "s"
  },
  "derivedFrom": [
    {
      "display": "Leg press maximal isometric force per body weight (LPMIF/BW = 18.4 N/kg; preliminary threshold >= 17.8 N/kg)"
    }
  ],
  "note": [
    {
      "text": "Weighted suit load: 48 kg (NDX-2 distribution); familiarization trial 2 completed prior to timed run."
    }
  ]
}
```

#### Searching

Retrieve pre-flight vs. post-flight occupational trials for one crewmember:

```text
GET [base]/Observation?subject=Patient/ExampleAstronaut&category=exam&date=ge2028-08-01
```

---

### Architectural Alignment

This page bridges Flight Readiness screening with operational performance monitoring across:
- [Astronaut Training](screening-astronaut.html) — medical selection vs. task-based physical employment standards
- [NASA Medical Requirements](nasa-medical-requirements.html) — `MEDB 5.1` (Functional Fitness), `MEDB 5.2` (On-Orbit Strength & Conditioning), and `MEDB 5.3` (Isokinetic Testing)
- [Exercise & Fitness](fitness.html) — in-flight countermeasures (`ARED`, `T2`, `CEVIS`, `E4D`) that preserve the 80% capacity floor
- [EVA Systems](eva-systems.html) — spacesuit mass and mobility penalties on occupational performance
- [Motion Sickness](motion-sickness.html) and [Neurocognitive Monitoring](neurocognitive-monitoring.html) — re-entry Coriolis disorientation (`AFTE`) and sensorimotor recovery

---

### References

- [St-Martin P, Lalonde F, Bouchard-Lévesque F, Dionne IJ. Occupational physical requirements for astronauts. *Aerospace Medicine and Human Performance* 96(3):234–250, 2025](https://doi.org/10.3357/AMHP.6560.2025)
- [NASA. *NASA Space Flight Human-System Standard, Volume 1: Crew Health* (NASA-STD-3001 Vol. 1)](https://www.nasa.gov/wp-content/uploads/2024/03/nasa-std-3001-vol-1-rev-c.pdf)
- [NASA. *Human Research Program Requirements Document, Revision G* (HRP-47052), 2015](https://www.nasa.gov/wp-content/uploads/2018/07/human_research_program_requirements_document_rev_g.pdf)
- [Norcross JR, et al. *Feasibility of Performing a Suited 10-km Ambulation on the Moon: Final Report of the EVA Walkback Test (EWT).* NASA/TP-2009-214796, 2009](https://www.lpi.usra.edu/lunar/artemis/NorcrossEtAl_NASA-TP-2009-214796_EVA%20Walkback%20Test.pdf)
- Ade CJ, et al. Relationship between simulated extravehicular activity tasks and measurements of physical performance. *Respir Physiol Neurobiol* 203:19–27, 2014; and Standardized exercise tests and simulated terrestrial mission task performance. *Aerosp Med Hum Perform* 86(11):982–989, 2015.
- Alexander AM, et al. Prediction of emergency capsule egress performance. *Aerosp Med Hum Perform* 90(9):782–787, 2019.
- Cowings PS, et al. Psychophysiological assessment and correction of spatial disorientation during simulated Orion spacecraft re-entry. *Int J Psychophysiol* 131:102–112, 2018.
- Miller CA, et al. Functional task and balance performance in bed rest subjects and astronauts. *Aerosp Med Hum Perform* 89(9):805–815, 2018.
- Mulavara AP, et al. Physiological and functional alterations after spaceflight and bed rest. *Med Sci Sports Exerc* 50(9):1961–1980, 2018.
- Ryder JW, et al. Influence of muscle strength to weight ratio on functional task performance. *Eur J Appl Physiol* 113(4):911–921, 2013; and A novel approach for establishing fitness standards for occupational task performance. *Eur J Appl Physiol* 119(7):1633–1648, 2019.
- Taylor A, et al. Occupational-specific strength predicts astronaut-related task performance in a weighted suit. *Aerosp Med Hum Perform* 89(1):58–62, 2018.
- Volkova T, Nicollier C, Gass V. An empirical and subjective model of upper extremity fatigue under hypogravity. *Front Physiol* 13:832214, 2022.
