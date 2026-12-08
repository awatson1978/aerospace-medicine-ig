// ============================================================================
// MEDB 5 - Fitness and Exercise Questionnaires (NASA JSC 28913 Baseline)
// ============================================================================
// Aligned to primary NASA MRID PDFs:
//   - MEDB 5.1 Functional Fitness Assessments (MR078L)
//   - MEDB 5.2 On-Orbit Strength & Conditioning Monitoring (MR082L)
//   - MEDB 5.3 Isokinetic Testing (MR079L)
// ============================================================================

Alias: $nasa-sponsor = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs
Alias: $nasa-discipline = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs
Alias: $nasa-hardware = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs
Alias: $loinc = http://loinc.org

// ============================================================================
// MEDB 5.1 Functional Fitness Assessments Questionnaire
// ============================================================================

Instance: MEDB51FunctionalFitnessQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MEDB 5.1 Functional Fitness Assessments"
Description: "NASA Medical Requirements Integration Document for pre- and postflight Functional Fitness Assessments (JSC 28913 / MR078L). Assesses skeletal muscle strength, endurance, flexibility, agility, balance, and hand grip to guide physical training and evaluate countermeasure response."
Usage: #definition
* insert MRIDMetadata("MEDB 5.1", medical-operations, bone-muscle-exercise)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-1-functional-fitness"
* version = "1.0.0"
* name = "MEDB51FunctionalFitness"
* status = #active
* date = "2013-12-19"
* publisher = "NASA Medical Operations"
* contact.name = "Astronaut Strength, Conditioning and Rehabilitation (ASCR)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Assess physical fitness pre- and postflight (Sit & Reach, Bench Press, Cone Agility, Push-ups, Crunches, Single Leg Stand, Pull-ups, Leg Press, Hand Grip) to guide individual training and evaluate countermeasure response."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The astronaut/crewmember undergoing functional fitness assessment"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MEDB 5.1 Functional Fitness Assessments"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = $nasa-sponsor#medical-operations "Medical Operations"
* item[0].item[1].answerOption[0].valueCoding = $nasa-sponsor#medical-operations "Medical Operations"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = $nasa-discipline#bone-muscle-exercise "Bone, Muscle & Exercise"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#bone-muscle-exercise "Bone, Muscle & Exercise"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Schedule"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days; 60 min twice preflight (L-9/6 m, L-90/30 d) and twice postflight"

* item[1].linkId = "assessment-context"
* item[1].text = "Assessment Context"
* item[1].type = #group

* item[1].item[0].linkId = "assessment-context.phase"
* item[1].item[0].text = "Assessment Phase"
* item[1].item[0].type = #choice
* item[1].item[0].required = true
* item[1].item[0].answerOption[0].valueString = "Preflight L-9/6 m"
* item[1].item[0].answerOption[1].valueString = "Preflight L-90/30 d"
* item[1].item[0].answerOption[2].valueString = "Postflight Session 1"
* item[1].item[0].answerOption[3].valueString = "Postflight Session 2"

* item[1].item[1].linkId = "assessment-context.date"
* item[1].item[1].text = "Assessment Date"
* item[1].item[1].type = #date
* item[1].item[1].required = true

* item[2].linkId = "functional-fitness-results"
* item[2].text = "Functional Fitness Battery Results"
* item[2].type = #group

* item[2].item[0].linkId = "functional-fitness-results.sit-and-reach"
* item[2].item[0].text = "Sit and Reach (cm)"
* item[2].item[0].type = #decimal

* item[2].item[1].linkId = "functional-fitness-results.bench-press"
* item[2].item[1].text = "Bench Press (kg)"
* item[2].item[1].type = #decimal

* item[2].item[2].linkId = "functional-fitness-results.leg-press"
* item[2].item[2].text = "Leg Press (kg)"
* item[2].item[2].type = #decimal

* item[2].item[3].linkId = "functional-fitness-results.cone-agility"
* item[2].item[3].text = "Cone Agility Test Time (s)"
* item[2].item[3].type = #decimal

* item[2].item[4].linkId = "functional-fitness-results.push-ups"
* item[2].item[4].text = "Push-ups (repetitions)"
* item[2].item[4].type = #integer

* item[2].item[5].linkId = "functional-fitness-results.crunches"
* item[2].item[5].text = "Crunches (repetitions)"
* item[2].item[5].type = #integer

* item[2].item[6].linkId = "functional-fitness-results.pull-ups"
* item[2].item[6].text = "Pull-ups (repetitions)"
* item[2].item[6].type = #integer

* item[2].item[7].linkId = "functional-fitness-results.single-leg-stand"
* item[2].item[7].text = "Single Leg Stand Test Duration (s)"
* item[2].item[7].type = #decimal

* item[2].item[8].linkId = "functional-fitness-results.grip-right"
* item[2].item[8].text = "Right Hand Grip Strength (kg)"
* item[2].item[8].type = #decimal
* item[2].item[8].code = $loinc#83174-3 "Grip strength Hand - right Dynamometer"

* item[2].item[9].linkId = "functional-fitness-results.grip-left"
* item[2].item[9].text = "Left Hand Grip Strength (kg)"
* item[2].item[9].type = #decimal
* item[2].item[9].code = $loinc#83173-5 "Grip strength Hand - left Dynamometer"


// ============================================================================
// MEDB 5.2 On-Orbit Strength & Conditioning Monitoring Questionnaire
// ============================================================================

Instance: MEDB52OnOrbitStrengthConditioningQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MEDB 5.2 On-Orbit Strength & Conditioning Monitoring"
Description: "NASA Medical Requirements Integration Document for On-Orbit Strength and Conditioning Monitoring (JSC 28913 / MR082L). Records exercise prescriptions and in-flight adherence across T2, CEVIS, and ARED hardware with biweekly reports to the crew surgeon."
Usage: #definition
* insert MRIDMetadata("MEDB 5.2", medical-operations, bone-muscle-exercise)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-2-on-orbit-strength-conditioning"
* version = "1.0.0"
* name = "MEDB52OnOrbitStrengthConditioning"
* status = #active
* date = "2013-12-19"
* publisher = "NASA Medical Operations"
* contact.name = "Astronaut Strength, Conditioning and Rehabilitation (ASCR)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Record prescribed in-flight exercise programs and evaluate adherence and countermeasure effectiveness across T2, CEVIS, and ARED hardware."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The ISS crewmember performing on-orbit exercise countermeasures"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MEDB 5.2 On-Orbit Strength & Conditioning Monitoring"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = $nasa-sponsor#medical-operations "Medical Operations"
* item[0].item[1].answerOption[0].valueCoding = $nasa-sponsor#medical-operations "Medical Operations"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = $nasa-discipline#bone-muscle-exercise "Bone, Muscle & Exercise"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#bone-muscle-exercise "Bone, Muscle & Exercise"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Reporting"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days (Every Expedition); biweekly crew surgeon reports and post-expedition summary"

* item[1].linkId = "preflight-training"
* item[1].text = "Preflight CMS Hardware Training"
* item[1].type = #group

* item[1].item[0].linkId = "preflight-training.ared-ops"
* item[1].item[0].text = "CMS ARED Operations & Physical Training Completed"
* item[1].item[0].type = #boolean

* item[1].item[1].linkId = "preflight-training.cevis-t2-ops"
* item[1].item[1].text = "CMS CEVIS, T2, and PFE Operations Completed"
* item[1].item[1].type = #boolean

* item[2].linkId = "inflight-monitoring"
* item[2].text = "In-Flight Exercise Monitoring"
* item[2].type = #group

* item[2].item[0].linkId = "inflight-monitoring.sessions-per-week"
* item[2].item[0].text = "Training Sessions per Week (All Modalities)"
* item[2].item[0].type = #integer
* item[2].item[0].required = true

* item[2].item[1].linkId = "inflight-monitoring.hardware"
* item[2].item[1].text = "Exercise Countermeasure Hardware Used"
* item[2].item[1].type = #choice
* item[2].item[1].repeats = true
* item[2].item[1].answerOption[0].valueCoding = $nasa-hardware#t2-treadmill "T2 Treadmill"
* item[2].item[1].answerOption[1].valueCoding = $nasa-hardware#cevis "Cycle Ergometer with Vibration Isolation"
* item[2].item[1].answerOption[2].valueCoding = $nasa-hardware#ared "Advanced Resistive Exercise Device"

* item[2].item[2].linkId = "inflight-monitoring.t2-summary"
* item[2].item[2].text = "T2 Summary (Speed, Subject Loading, HR, Duration, Ground Reaction Forces)"
* item[2].item[2].type = #text

* item[2].item[3].linkId = "inflight-monitoring.cevis-summary"
* item[2].item[3].text = "CEVIS Summary (Work Rate W, Pedaling Speed, HR, Duration, Arm Cycle)"
* item[2].item[3].type = #text

* item[2].item[4].linkId = "inflight-monitoring.ared-summary"
* item[2].item[4].text = "ARED Summary (Exercises, Prescribed vs. Dialed Load, Sets, Reps, GRF)"
* item[2].item[4].type = #text

* item[2].item[5].linkId = "inflight-monitoring.biweekly-report-delivered"
* item[2].item[5].text = "Biweekly Exercise Report Delivered to Crew Surgeon"
* item[2].item[5].type = #boolean


// ============================================================================
// MEDB 5.3 Isokinetic Testing Questionnaire
// ============================================================================

Instance: MEDB53IsokineticTestingQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MEDB 5.3 Isokinetic Testing"
Description: "NASA Medical Requirements Integration Document for pre- and postflight Isokinetic Testing (JSC 28913 / MR079L). Measures concentric and eccentric peak torque (strength) and total work (endurance) of knee, ankle, and trunk muscle groups."
Usage: #definition
* insert MRIDMetadata("MEDB 5.3", medical-operations, bone-muscle-exercise)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-5-3-isokinetic-testing"
* version = "1.0.0"
* name = "MEDB53IsokineticTesting"
* status = #active
* date = "2014-06-13"
* publisher = "NASA Medical Operations"
* contact.name = "Astronaut Strength, Conditioning and Rehabilitation (ASCR)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Provide objective pre- and postflight isokinetic peak torque and total work measures for knee, ankle, and trunk muscle groups to evaluate in-flight countermeasures and postflight rehabilitation."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The astronaut/crewmember undergoing isokinetic dynamometry"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MEDB 5.3 Isokinetic Testing"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = $nasa-sponsor#medical-operations "Medical Operations"
* item[0].item[1].answerOption[0].valueCoding = $nasa-sponsor#medical-operations "Medical Operations"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = $nasa-discipline#bone-muscle-exercise "Bone, Muscle & Exercise"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#bone-muscle-exercise "Bone, Muscle & Exercise"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Schedule"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days; L-9/6 m familiarization (75 min), L-90/30 d MAT (60 min), postflight R+5/7 & R+30"

* item[1].linkId = "test-setup"
* item[1].text = "Isokinetic Test Setup"
* item[1].type = #group

* item[1].item[0].linkId = "test-setup.hardware"
* item[1].item[0].text = "Testing Hardware"
* item[1].item[0].type = #choice
* item[1].item[0].initial.valueCoding = $nasa-hardware#isokinetic-dynamometer "Isokinetic Dynamometer"
* item[1].item[0].answerOption[0].valueCoding = $nasa-hardware#isokinetic-dynamometer "Isokinetic Dynamometer"

* item[1].item[1].linkId = "test-setup.tested-limb"
* item[1].item[1].text = "Tested Limb (default right unless prior injury)"
* item[1].item[1].type = #choice
* item[1].item[1].required = true
* item[1].item[1].answerOption[0].valueString = "Right"
* item[1].item[1].answerOption[1].valueString = "Left"

* item[2].linkId = "isokinetic-results"
* item[2].text = "Isokinetic Peak Torque & Endurance Results"
* item[2].type = #group

* item[2].item[0].linkId = "isokinetic-results.knee-ext-60-torque"
* item[2].item[0].text = "Concentric Knee Extension 60 deg/s (5 reps) Peak Torque (N*m)"
* item[2].item[0].type = #decimal

* item[2].item[1].linkId = "isokinetic-results.knee-flex-60-torque"
* item[2].item[1].text = "Concentric Knee Flexion 60 deg/s (5 reps) Peak Torque (N*m)"
* item[2].item[1].type = #decimal

* item[2].item[2].linkId = "isokinetic-results.knee-180-work"
* item[2].item[2].text = "Concentric Knee Extension/Flexion 180 deg/s (21 reps) Total Work (J)"
* item[2].item[2].type = #decimal

* item[2].item[3].linkId = "isokinetic-results.ankle-conc-30-torque"
* item[2].item[3].text = "Concentric Ankle Plantarflexion/Dorsiflexion 30 deg/s (5 reps) Peak Torque (N*m)"
* item[2].item[3].type = #decimal

* item[2].item[4].linkId = "isokinetic-results.ankle-ecc-30-torque"
* item[2].item[4].text = "Eccentric Ankle Plantarflexion/Dorsiflexion 30 deg/s (5 reps) Peak Torque (N*m)"
* item[2].item[4].type = #decimal

* item[2].item[5].linkId = "isokinetic-results.trunk-conc-60-torque"
* item[2].item[5].text = "Concentric Trunk Extension/Flexion 60 deg/s (5 reps) Peak Torque (N*m)"
* item[2].item[5].type = #decimal
