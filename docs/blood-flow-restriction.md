# Blood Flow Restriction Training - Aerospace Medicine Implementation Guide v0.7.2

* [**Table of Contents**](toc.md)
* **Blood Flow Restriction Training**

## Blood Flow Restriction Training

### Overview

Blood Flow Restriction Training (BFRT) applies controlled occlusion to limbs during low-load resistance exercise, inducing metabolic stress and muscle hypertrophy with significantly reduced mechanical load and equipment mass. In microgravity, where traditional high-load resistance exercise is constrained by vehicle mass and power limits, BFRT offers a promising countermeasure against muscle atrophy and bone loss.

A 2025 review in **npj Microgravity** (Hu et al.) and related Human Research Program (HRP) studies summarize evidence that BFRT can help preserve muscle cross-sectional area (CSA), bone turnover biomarkers (P1NP, CTX), and muscle thickness with minimal hardware. This page defines FHIR profiles to standardize BFRT device configurations, session procedures, prescribed protocols, outcome measurements, and integrated care plans.

### Key Physiologic Rationale

* Low-load exercise (20–30% of one-repetition maximum, 1RM) combined with occlusion (40–80% of limb occlusion pressure) triggers anabolic signaling comparable to high-load training (Hu et al., 2025; Hackney et al., 2019)
* Sex-specific adaptations (e.g., cuff pressure, session volume) are important in microgravity because of fluid shifts and cardiovascular deconditioning
* Dual benefit: muscle preservation with preliminary evidence of favorable bone-turnover biomarker shifts and reduced mechanical joint load
* **Vascular safety & thrombosis screening:** Because microgravity alters venous hemodynamics and increases venous stasis risk (see [Cardiovascular Countermeasures](cardiovascular-countermeasures.md)), BFRT protocols in spaceflight require individualized limb occlusion pressure (LOP) calibration, pre-session DVT/venous-thrombosis risk screening, and avoidance of prolonged suprasystolic occlusion

### FHIR Profiles and Extensions

#### Recommended Resources

* `Device` – occlusion cuffs and monitoring hardware
* `Procedure` – individual BFRT sessions
* `ActivityDefinition` – standardized protocols
* `Observation` – outcome metrics (CSA, biomarkers, thickness)
* `CarePlan` – integrated countermeasure regimen

#### Core Profiles

* **[BFRT Device](StructureDefinition-bfrt-device.md)** – Extends `Device` with: 
* Cuff type (pneumatic, intelligent, elastic wrap)
* Limb (upper/lower), target occlusion pressure, safety limits
* Integrated sensors (pressure, heart rate, EMG)
 
* **[BFRT Procedure](StructureDefinition-bfrt-procedure.md)** – Documents a single BFRT session with: 
* Occlusion pressure (via the [Occlusion Pressure](StructureDefinition-occlusion-pressure.md) extension), inflation/deflation timing, exercise modality
* Gravity context (microgravity, lunar, Martian)
* Real-time monitoring and adverse event flags
 
* **[BFRT Activity Definition](StructureDefinition-bfrt-activity-definition.md)** – Prescribed protocol template with: 
* Sex-specific adaptations (via the [Sex-Specific Protocol](StructureDefinition-sex-specific-protocol.md) extension: cuff pressure, load, volume)
* Session frequency, duration, progression rules
* Integration with traditional resistance or aerobic exercise
 
* **[BFRT Outcome Observation](StructureDefinition-bfrt-outcome-observation.md)** – Standardized results including: 
* Muscle cross-sectional area (CSA)
* Bone biomarkers (P1NP, CTX)
* Muscle thickness (ultrasound)
* Strength/endurance metrics
 
* **[BFRT Care Plan](StructureDefinition-bfrt-care-plan.md)** – Links BFRT activities into a comprehensive countermeasure plan addressing muscle atrophy and bone loss, with goals, monitoring schedule, and contingency rules

#### Proposed Profiles (not yet defined)

* `BFRTSessionBundle` – Composite of procedure, outcomes, and device data for a single session

### Examples

The four example instances describe a pneumatic cuff, the low-load protocol it is used with, one lower-body session, and the quadriceps CSA measurement used to track the outcome.

* [BFRT Pneumatic Cuff Device](Device-BFRT-Pneumatic-Cuff-001.md)
* [Low-Load BFRT Protocol](ActivityDefinition-BFRT-Protocol-LowLoad-001.md)
* [Lower Body BFRT Session](Procedure-BFRT-LowerBody-Session-001.md)
* [Quadriceps CSA Outcome](Observation-BFRT-Quadriceps-CSA-001.md)

### Standardized Terminologies

* [BFRT Protocol Code System](CodeSystem-bfrt-protocol-cs.md) and [Value Set](ValueSet-bfrt-protocol-vs.md) – intermittent-bfrt, continuous-bfrt, auto-regulated-bfrt, low-load-bfrt (20–30% 1RM), moderate-load-bfrt (40–50% 1RM)
* [BFRT Outcome Code System](CodeSystem-bfrt-outcome-cs.md) and [Value Set](ValueSet-bfrt-outcome-vs.md) – muscle-csa, p1np, ctx, limb-occlusion-pressure, rep-max-1rm, muscle-thickness, vascular-compliance
* [BFRT Device Type Code System](CodeSystem-bfrt-device-type-cs.md) and [Value Set](ValueSet-bfrt-device-type-vs.md) – pneumatic-cuff, intelligent-pressure-cuff, elastic-wrap

#### Proposed Terminology (not yet defined)

* `BFRTExerciseModalityVS` – low-load-resistance, aerobic, hybrid; the protocol codes above distinguish load but not modality
* `BoneBiomarkerVS` – p1np, ctx, sclerostin, etc.; the BFRT Outcome codes cover P1NP and CTX today and LOINC codes should be preferred where available
* `BFRTOcclusionPressureCategoryVS` – banded occlusion pressure (40–60%, 60–80% of limb occlusion pressure); the numeric value is already carried by the Occlusion Pressure extension

### Architectural Alignment

This content directly extends existing IG sections:

* [Cardiovascular Countermeasures](cardiovascular-countermeasures.md) (venous hemodynamics during occlusion, lower body negative pressure)
* [Fitness](fitness.md) (strength/endurance assessments)
* [Metabolic Suppression](metabolic-hibernation.md) (resource-efficient countermeasures)
* Crew Health Monitoring (longitudinal biomarker tracking)

It contributes to a unified physiologic countermeasure framework optimized for mass- and power-constrained exploration vehicles.

### References

* Hu M, Li Y, et al. Blood flow restriction training in microgravity: a review of multisystem physiological benefits and implementation challenges for long-duration space missions. **npj Microgravity** 11, 2025. [https://doi.org/10.1038/s41526-025-00515-7](https://doi.org/10.1038/s41526-025-00515-7)
* Scott JM, et al. High-Intensity Exercise With Blood Flow Restriction or in Hypoxia as Valuable Spaceflight Countermeasures? **Frontiers in Physiology** 10:1266, 2019. [https://doi.org/10.3389/fphys.2019.01266](https://doi.org/10.3389/fphys.2019.01266)
* Hackney KJ, et al. Application of Blood Flow Restriction to Optimize Exercise Countermeasures for Human Space Flight. **Frontiers in Physiology** 10:33, 2019. [https://doi.org/10.3389/fphys.2019.00033](https://doi.org/10.3389/fphys.2019.00033)

