// ============================================================================
// MEDB 7.x Behavioral Health Questionnaires
// ============================================================================
// This file contains questionnaires for MEDB 7.x series behavioral assessments
// ============================================================================

Alias: $nasa-sponsor = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs
Alias: $nasa-discipline = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs
Alias: $nasa-phase = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mission-phase-cs
Alias: $nasa-offset = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-schedule-offset-cs
Alias: $nasa-hardware = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs
Alias: $nasa-facility = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-facility-cs
Alias: $nasa-archive = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-data-archive-cs
Alias: $nasa-roles = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-roles-cs
Alias: $behavioral-state = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/aerospace-behavioral-state-cs
Alias: $loinc = http://loinc.org
Alias: $sct = http://snomed.info/sct


// ============================================================================
// MEDB 7.1 Preflight Psychiatric/Psychological Status Check Questionnaire
// ============================================================================
// Source: MEDB 7.1 Preflight Psychiatric/Psychological Status Check
// Revised: 05/31/12 | JSC28913
// Purpose: Assess behavioral readiness for flight, review psychological services
// ============================================================================

Instance: MEDB71PsychStatusQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MEDB 7.1 Preflight Psychiatric/Psychological Status Check"
Description: "NASA Medical Requirements Integration Document for preflight behavioral health assessment. Captures psychiatric/psychological assessment of behavioral readiness for flight and review of psychological services."
Usage: #definition
* insert MRIDMetadata("MEDB 7.1", bhp, behavioral)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-7-1-psych-status"
* version = "1.0.0"
* name = "MEDB71PsychStatus"
* status = #active
* date = "2012-05-31"
* publisher = "NASA Behavioral Health and Performance"
* contact.name = "Behavioral Health and Performance"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Psychiatric/Psychological assessment of behavioral readiness for flight. Review of individual and crew psychological services."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

// SDC Extensions for extraction support
* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The astronaut/crewmember subject of this medical requirement"

// ============================================================================
// GROUP 1: MEDICAL REQUIREMENTS OVERVIEW
// ============================================================================
* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MEDB 7.1 Preflight Psychiatric/Psychological Status Check"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = $nasa-sponsor#bhp "Behavioral Health and Performance"
* item[0].item[1].answerOption[0].valueCoding = $nasa-sponsor#bhp "Behavioral Health and Performance"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = $nasa-discipline#behavioral "Behavior and Performance"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#behavioral "Behavior and Performance"

* item[0].item[3].linkId = "overview.category"
* item[0].item[3].text = "Category"
* item[0].item[3].type = #string
* item[0].item[3].required = true
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = "Medical Requirements (MR)"

* item[0].item[4].linkId = "overview.references"
* item[0].item[4].text = "References"
* item[0].item[4].type = #text
* item[0].item[4].required = false
* item[0].item[4].initial.valueString = "Medical Evaluation Documents (MED) Volume B, Section 7.1; ISS MORD"

* item[0].item[5].linkId = "overview.purpose"
* item[0].item[5].text = "Purpose/Objectives"
* item[0].item[5].type = #text
* item[0].item[5].required = true
* item[0].item[5].initial.valueString = "Psychiatric/Psychological assessment of behavioral readiness for flight. Review of individual and crew psychological services."

* item[0].item[6].linkId = "overview.measurement-parameters"
* item[0].item[6].text = "Measurement Parameters"
* item[0].item[6].type = #string
* item[0].item[6].required = false
* item[0].item[6].initial.valueString = "N/A"

* item[0].item[7].linkId = "overview.deliverables"
* item[0].item[7].text = "Deliverables"
* item[0].item[7].type = #string
* item[0].item[7].required = false
* item[0].item[7].initial.valueString = "N/A"

* item[0].item[8].linkId = "overview.flight-duration"
* item[0].item[8].text = "Flight Duration"
* item[0].item[8].type = #string
* item[0].item[8].required = true
* item[0].item[8].initial.valueString = ">= 30 days"

* item[0].item[9].linkId = "overview.number-of-flights"
* item[0].item[9].text = "Number of Flights"
* item[0].item[9].type = #string
* item[0].item[9].required = true
* item[0].item[9].initial.valueString = "Each ISS long duration expedition"

* item[0].item[10].linkId = "overview.crew-members-required"
* item[0].item[10].text = "Number and Type of Crew Members Required"
* item[0].item[10].type = #string
* item[0].item[10].required = true
* item[0].item[10].initial.valueString = "All ISS crewmembers"

// ============================================================================
// GROUP 2: PREFLIGHT TRAINING (N/A for this MRID)
// ============================================================================
* item[1].linkId = "preflight-training"
* item[1].text = "Preflight Training"
* item[1].type = #group

* item[1].item[0].linkId = "preflight-training.na"
* item[1].item[0].text = "No Preflight Training Required"
* item[1].item[0].type = #display

// ============================================================================
// GROUP 3: PREFLIGHT ACTIVITIES
// ============================================================================
* item[2].linkId = "preflight-activities"
* item[2].text = "Preflight Activities"
* item[2].type = #group

* item[2].item[0].linkId = "preflight-activities.description"
* item[2].item[0].text = "Activity Description"
* item[2].item[0].type = #text
* item[2].item[0].required = false
* item[2].item[0].initial.valueString = "An assessment of crew flight readiness is conducted by BHP personnel. Preflight briefings between the crewmembers & BHP specialist are required to confirm behavioral readiness for flight & review of individual & crew psychological services. This will include a check of life events that would have an impact on the astronaut's fitness for launch. Behavioral Medicine Assessments to include Neurocognitive baseline and Behavioral health baseline needed for in flight monitoring to be completed between L-12 and launch."

// Assessment 1: L-12m / L-240/180d
* item[2].item[1].linkId = "preflight-activities.assessment1"
* item[2].item[1].text = "Behavioral Medicine Assessment 1"
* item[2].item[1].type = #group

* item[2].item[1].item[0].linkId = "preflight-activities.assessment1.duration"
* item[2].item[1].item[0].text = "Duration (minutes)"
* item[2].item[1].item[0].type = #integer
* item[2].item[1].item[0].required = true
* item[2].item[1].item[0].initial.valueInteger = 60

* item[2].item[1].item[1].linkId = "preflight-activities.assessment1.schedule"
* item[2].item[1].item[1].text = "Schedule"
* item[2].item[1].item[1].type = #string
* item[2].item[1].item[1].required = true
* item[2].item[1].item[1].initial.valueString = "L-12 m, L-240/180 d"

* item[2].item[1].item[2].linkId = "preflight-activities.assessment1.date"
* item[2].item[1].item[2].text = "Assessment Date"
* item[2].item[1].item[2].type = #date
* item[2].item[1].item[2].required = false

* item[2].item[1].item[3].linkId = "preflight-activities.assessment1.completed"
* item[2].item[1].item[3].text = "Assessment Completed"
* item[2].item[1].item[3].type = #boolean
* item[2].item[1].item[3].required = true

// Assessment 2: L-90/30d
* item[2].item[2].linkId = "preflight-activities.assessment2"
* item[2].item[2].text = "Behavioral Medicine Assessment 2"
* item[2].item[2].type = #group

* item[2].item[2].item[0].linkId = "preflight-activities.assessment2.duration"
* item[2].item[2].item[0].text = "Duration (minutes)"
* item[2].item[2].item[0].type = #integer
* item[2].item[2].item[0].required = true
* item[2].item[2].item[0].initial.valueInteger = 60

* item[2].item[2].item[1].linkId = "preflight-activities.assessment2.schedule"
* item[2].item[2].item[1].text = "Schedule"
* item[2].item[2].item[1].type = #string
* item[2].item[2].item[1].required = true
* item[2].item[2].item[1].initial.valueString = "L-90/30 days"

* item[2].item[2].item[2].linkId = "preflight-activities.assessment2.date"
* item[2].item[2].item[2].text = "Assessment Date"
* item[2].item[2].item[2].type = #date
* item[2].item[2].item[2].required = false

* item[2].item[2].item[3].linkId = "preflight-activities.assessment2.completed"
* item[2].item[2].item[3].text = "Assessment Completed"
* item[2].item[2].item[3].type = #boolean
* item[2].item[2].item[3].required = true

* item[2].item[3].linkId = "preflight-activities.flexibility"
* item[2].item[3].text = "Flexibility"
* item[2].item[3].type = #string
* item[2].item[3].required = false
* item[2].item[3].initial.valueString = "May be conducted over 2 days between L-90/30"

* item[2].item[4].linkId = "preflight-activities.personnel"
* item[2].item[4].text = "Personnel Required"
* item[2].item[4].type = #choice
* item[2].item[4].required = true
* item[2].item[4].repeats = true
* item[2].item[4].answerOption[0].valueCoding = $nasa-roles#crewmember "Crewmember"
* item[2].item[4].answerOption[1].valueCoding = $nasa-roles#bhp-specialist "BHP Specialist"

* item[2].item[5].linkId = "preflight-activities.location"
* item[2].item[5].text = "Test Location"
* item[2].item[5].type = #choice
* item[2].item[5].required = true
* item[2].item[5].answerOption[0].valueCoding = $nasa-facility#jsc "Johnson Space Center"
* item[2].item[5].answerOption[1].valueCoding = $nasa-facility#russia-gctc "Gagarin Cosmonaut Training Center"

* item[2].item[6].linkId = "preflight-activities.room-requirements"
* item[2].item[6].text = "Room Requirements"
* item[2].item[6].type = #string
* item[2].item[6].required = false
* item[2].item[6].initial.valueString = "8' x 10' private room free of distractions"

* item[2].item[7].linkId = "preflight-activities.constraints"
* item[2].item[7].text = "Constraints/Special Requirements"
* item[2].item[7].type = #text
* item[2].item[7].required = false
* item[2].item[7].initial.valueString = "Request that the L-90/30 event be scheduled as close as possible to the crewmember's final departure from the US prior to their Soyuz launch."

// ============================================================================
// GROUP 4: BEHAVIORAL ASSESSMENT RESULTS (for extraction)
// ============================================================================
* item[3].linkId = "assessment-results"
* item[3].text = "Behavioral Assessment Results"
* item[3].type = #group

* item[3].item[0].linkId = "assessment-results.behavioral-readiness"
* item[3].item[0].text = "Behavioral Readiness for Flight"
* item[3].item[0].type = #choice
* item[3].item[0].required = true
* item[3].item[0].answerOption[0].valueCoding = $sct#17621005 "Normal"
* item[3].item[0].answerOption[1].valueCoding = $sct#263654008 "Abnormal"
* item[3].item[0].answerOption[2].valueString = "Cleared with conditions"
* item[3].item[0].answerOption[3].valueString = "Not cleared"

* item[3].item[1].linkId = "assessment-results.neurocognitive-baseline"
* item[3].item[1].text = "Neurocognitive Baseline Completed"
* item[3].item[1].type = #boolean
* item[3].item[1].required = true

* item[3].item[2].linkId = "assessment-results.behavioral-baseline"
* item[3].item[2].text = "Behavioral Health Baseline Completed"
* item[3].item[2].type = #boolean
* item[3].item[2].required = true

* item[3].item[3].linkId = "assessment-results.life-events-review"
* item[3].item[3].text = "Life Events Review Completed"
* item[3].item[3].type = #boolean
* item[3].item[3].required = true

* item[3].item[4].linkId = "assessment-results.life-events-impact"
* item[3].item[4].text = "Life Events with Potential Impact Identified"
* item[3].item[4].type = #boolean
* item[3].item[4].required = false

* item[3].item[5].linkId = "assessment-results.psych-services-review"
* item[3].item[5].text = "Individual Psychological Services Reviewed"
* item[3].item[5].type = #boolean
* item[3].item[5].required = true

* item[3].item[6].linkId = "assessment-results.crew-services-review"
* item[3].item[6].text = "Crew Psychological Services Reviewed"
* item[3].item[6].type = #boolean
* item[3].item[6].required = true

* item[3].item[7].linkId = "assessment-results.aeromedical-concerns"
* item[3].item[7].text = "Aeromedical Concerns Identified"
* item[3].item[7].type = #boolean
* item[3].item[7].required = true

* item[3].item[8].linkId = "assessment-results.aeromedical-concerns-details"
* item[3].item[8].text = "Aeromedical Concerns Details"
* item[3].item[8].type = #text
* item[3].item[8].required = false
* item[3].item[8].enableWhen.question = "assessment-results.aeromedical-concerns"
* item[3].item[8].enableWhen.operator = #=
* item[3].item[8].enableWhen.answerBoolean = true

// ============================================================================
// GROUP 5: BEHAVIORAL STATE METRICS (for existing IG profiles)
// ============================================================================
* item[4].linkId = "behavioral-metrics"
* item[4].text = "Behavioral State Metrics"
* item[4].type = #group

* item[4].item[0].linkId = "behavioral-metrics.mood-level"
* item[4].item[0].text = "Mood Level (-3 to +3)"
* item[4].item[0].type = #integer
* item[4].item[0].required = false
* item[4].item[0].code = $behavioral-state#mood-level "Mood level"

* item[4].item[1].linkId = "behavioral-metrics.anxiety-level"
* item[4].item[1].text = "Anxiety Level (0-10)"
* item[4].item[1].type = #integer
* item[4].item[1].required = false
* item[4].item[1].code = $behavioral-state#anxiety-level "Anxiety level"

* item[4].item[2].linkId = "behavioral-metrics.coping-capacity"
* item[4].item[2].text = "Coping Capacity Assessment"
* item[4].item[2].type = #choice
* item[4].item[2].required = false
* item[4].item[2].code = $behavioral-state#coping-capacity "Coping capacity"
* item[4].item[2].answerOption[0].valueString = "Excellent"
* item[4].item[2].answerOption[1].valueString = "Good"
* item[4].item[2].answerOption[2].valueString = "Adequate"
* item[4].item[2].answerOption[3].valueString = "Marginal"
* item[4].item[2].answerOption[4].valueString = "Inadequate"

* item[4].item[3].linkId = "behavioral-metrics.sleep-quality"
* item[4].item[3].text = "Sleep Quality Assessment"
* item[4].item[3].type = #choice
* item[4].item[3].required = false
* item[4].item[3].code = $behavioral-state#sleep-quality "Sleep quality"
* item[4].item[3].answerOption[0].valueString = "Excellent"
* item[4].item[3].answerOption[1].valueString = "Good"
* item[4].item[3].answerOption[2].valueString = "Fair"
* item[4].item[3].answerOption[3].valueString = "Poor"

* item[4].item[4].linkId = "behavioral-metrics.cognitive-readiness"
* item[4].item[4].text = "Cognitive Readiness for Mission"
* item[4].item[4].type = #choice
* item[4].item[4].required = false
* item[4].item[4].code = $behavioral-state#cognitive-readiness "Cognitive readiness"
* item[4].item[4].answerOption[0].valueString = "Fully ready"
* item[4].item[4].answerOption[1].valueString = "Ready with minor concerns"
* item[4].item[4].answerOption[2].valueString = "Ready with monitoring"
* item[4].item[4].answerOption[3].valueString = "Not ready"

* item[4].item[5].linkId = "behavioral-metrics.social-connectedness"
* item[4].item[5].text = "Social Connectedness (with crew/family)"
* item[4].item[5].type = #choice
* item[4].item[5].required = false
* item[4].item[5].code = $behavioral-state#social-connectedness "Social connectedness"
* item[4].item[5].answerOption[0].valueString = "Strong"
* item[4].item[5].answerOption[1].valueString = "Adequate"
* item[4].item[5].answerOption[2].valueString = "Weak"
* item[4].item[5].answerOption[3].valueString = "Concerning"

// ============================================================================
// GROUP 6: IN-FLIGHT ACTIVITIES (N/A for this MRID)
// ============================================================================
* item[5].linkId = "inflight-activities"
* item[5].text = "In-Flight Activities"
* item[5].type = #group

* item[5].item[0].linkId = "inflight-activities.na"
* item[5].item[0].text = "No In-Flight Activities"
* item[5].item[0].type = #display

// ============================================================================
// GROUP 7: POSTFLIGHT ACTIVITIES (N/A for this MRID)
// ============================================================================
* item[6].linkId = "postflight-activities"
* item[6].text = "Postflight Activities"
* item[6].type = #group

* item[6].item[0].linkId = "postflight-activities.na"
* item[6].item[0].text = "No Postflight Activities"
* item[6].item[0].type = #display

// ============================================================================
// GROUP 8: DATA DELIVERY
// ============================================================================
* item[7].linkId = "data-delivery"
* item[7].text = "Data Delivery"
* item[7].type = #group

* item[7].item[0].linkId = "data-delivery.data-control"
* item[7].item[0].text = "Data Control"
* item[7].item[0].type = #text
* item[7].item[0].required = false
* item[7].item[0].initial.valueString = "Data are crew member controlled. The crewmember is the designated recipient of the data and sharing this information is at his/her discretion."

* item[7].item[1].linkId = "data-delivery.emr-entry"
* item[7].item[1].text = "EMR Entry Made"
* item[7].item[1].type = #boolean
* item[7].item[1].required = true

* item[7].item[2].linkId = "data-delivery.emr-entry-notes"
* item[7].item[2].text = "EMR Entry Notes"
* item[7].item[2].type = #text
* item[7].item[2].required = false
* item[7].item[2].initial.valueString = "Entries will be made in the EMR for each event showing completion of the MEDB requirement and stating if any aeromedical concerns were identified."

* item[7].item[3].linkId = "data-delivery.archive"
* item[7].item[3].text = "Data Archive System"
* item[7].item[3].type = #choice
* item[7].item[3].required = true
* item[7].item[3].answerOption[0].valueCoding = $nasa-archive#emr "Electronic Medical Record"

// ============================================================================
// GROUP 9: POSTFLIGHT DEBRIEF (N/A for this MRID)
// ============================================================================
* item[8].linkId = "postflight-debrief"
* item[8].text = "Postflight Debrief"
* item[8].type = #group

* item[8].item[0].linkId = "postflight-debrief.na"
* item[8].item[0].text = "No Postflight Debrief Required"
* item[8].item[0].type = #display



// ============================================================================
// MEDB 7.4 Cognitive Assessment Questionnaire (WinSCAT)
// ============================================================================
// Source: MEDB_7.4_CogAsses_5_31_12.pdf (JSC28913)
// ============================================================================

Instance: MEDB74CognitiveAssessmentQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MEDB 7.4 Cognitive Assessment"
Description: "NASA Medical Requirements Integration Document for Cognitive Assessment using WinSCAT (JSC 28913). Evaluates memory, attention, reasoning, and spatial processing for routine in-flight baseline and contingency events (head injury, CNS DCS, atmosphere contamination, high CO2)."
Usage: #definition
* insert MRIDMetadata("MEDB 7.4", space-medicine, behavioral)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-7-4-cognitive-assessment"
* version = "1.0.0"
* name = "MEDB74CognitiveAssessment"
* status = #active
* date = "2012-05-31"
* publisher = "NASA Space Medicine / Behavioral Health and Performance"
* contact.name = "Behavioral Health and Performance"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Assess memory, attention, reasoning, and spatial processing via WinSCAT to maintain proficiency, establish an in-flight baseline, and evaluate cognitive impacts of contingency events."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The ISS crewmember completing WinSCAT cognitive assessment"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MEDB 7.4 Cognitive Assessment"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = -sponsor#space-medicine "Space Medicine"
* item[0].item[1].answerOption[0].valueCoding = -sponsor#space-medicine "Space Medicine"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = -discipline#behavioral "Behavior and Performance"
* item[0].item[2].answerOption[0].valueCoding = -discipline#behavioral "Behavior and Performance"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Schedule"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days; WinSCAT training at L-390 d (60 min), L-330 d (45 min), L-270 d (30 min); regular in-flight baseline & contingency"

* item[1].linkId = "preflight-training"
* item[1].text = "Preflight WinSCAT Familiarization (3 Sessions)"
* item[1].type = #group

* item[1].item[0].linkId = "preflight-training.session-1-l390"
* item[1].item[0].text = "Session 1 Completed (L-390 d +/- 20 d, 60 min)"
* item[1].item[0].type = #boolean

* item[1].item[1].linkId = "preflight-training.session-2-l330"
* item[1].item[1].text = "Session 2 Completed (L-330 d +/- 20 d, 45 min)"
* item[1].item[1].type = #boolean

* item[1].item[2].linkId = "preflight-training.session-3-l270"
* item[1].item[2].text = "Session 3 Completed (L-270 d +/- 20 d, 30 min)"
* item[1].item[2].type = #boolean

* item[2].linkId = "cognitive-assessment"
* item[2].text = "WinSCAT Cognitive Assessment Results"
* item[2].type = #group

* item[2].item[0].linkId = "cognitive-assessment.indication"
* item[2].item[0].text = "Assessment Indication"
* item[2].item[0].type = #choice
* item[2].item[0].required = true
* item[2].item[0].answerOption[0].valueString = "Routine Baseline"
* item[2].item[0].answerOption[1].valueString = "Head Injury"
* item[2].item[0].answerOption[2].valueString = "CNS Decompression Sickness"
* item[2].item[0].answerOption[3].valueString = "Atmosphere Contamination / High CO2"
* item[2].item[0].answerOption[4].valueString = "Perceived Change in Cognitive Function"

* item[2].item[1].linkId = "cognitive-assessment.memory-status"
* item[2].item[1].text = "Memory Domain (vs. Personal Baseline)"
* item[2].item[1].type = #choice
* item[2].item[1].answerOption[0].valueString = "Within Baseline"
* item[2].item[1].answerOption[1].valueString = "Below Baseline - Review with Flight Surgeon"

* item[2].item[2].linkId = "cognitive-assessment.attention-status"
* item[2].item[2].text = "Attention Domain (vs. Personal Baseline)"
* item[2].item[2].type = #choice
* item[2].item[2].answerOption[0].valueString = "Within Baseline"
* item[2].item[2].answerOption[1].valueString = "Below Baseline - Review with Flight Surgeon"

* item[2].item[3].linkId = "cognitive-assessment.reasoning-status"
* item[2].item[3].text = "Reasoning & Spatial Processing Domain (vs. Personal Baseline)"
* item[2].item[3].type = #choice
* item[2].item[3].answerOption[0].valueString = "Within Baseline"
* item[2].item[3].answerOption[1].valueString = "Below Baseline - Review with Flight Surgeon"


// ============================================================================
// MEDB 7.5 Behavioral Observation of Training Questionnaire
// ============================================================================
// Source: MEDB_7.5_BehavObservTraining_5_31_12.pdf (JSC28913)
// ============================================================================

Instance: MEDB75BehavioralObservationQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MEDB 7.5 Behavioral Observation of Training"
Description: "NASA Medical Requirements Integration Document for Behavioral Observation of Training (JSC 28913). Documents BHP specialist observations of preflight field training and simulations to optimize individual behavior and team performance and establish in-flight consultation baselines."
Usage: #definition
* insert MRIDMetadata("MEDB 7.5", space-medicine, behavioral)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-7-5-behavioral-observation-training"
* version = "1.0.0"
* name = "MEDB75BehavioralObservation"
* status = #active
* date = "2012-05-31"
* publisher = "NASA Space Medicine / Behavioral Health and Performance"
* contact.name = "Behavioral Health and Performance"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Collect behavioral observations of preflight training events (field training, simulations) to provide preflight consultation and establish baseline data for in-flight crew support."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The ISS crewmember observed during preflight training"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MEDB 7.5 Behavioral Observation of Training"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = -sponsor#space-medicine "Space Medicine"
* item[0].item[1].answerOption[0].valueCoding = -sponsor#space-medicine "Space Medicine"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = -discipline#behavioral "Behavior and Performance"
* item[0].item[2].answerOption[0].valueCoding = -discipline#behavioral "Behavior and Performance"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Schedule"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days; at least two training events observed between crew assignment and launch"

* item[1].linkId = "training-observation"
* item[1].text = "Preflight Training Event Observation"
* item[1].type = #group

* item[1].item[0].linkId = "training-observation.event-type"
* item[1].item[0].text = "Training Event Type"
* item[1].item[0].type = #choice
* item[1].item[0].required = true
* item[1].item[0].answerOption[0].valueString = "Field Training (e.g., NOLS / CAVES / Analog)"
* item[1].item[0].answerOption[1].valueString = "Integrated Mission Simulation"
* item[1].item[0].answerOption[2].valueString = "Other Crew Training Event"

* item[1].item[1].linkId = "training-observation.event-date"
* item[1].item[1].text = "Observation Date"
* item[1].item[1].type = #date
* item[1].item[1].required = true

* item[1].item[2].linkId = "training-observation.self-peer-feedback"
* item[1].item[2].text = "Self-Report and Peer Feedback Collected"
* item[1].item[2].type = #boolean

* item[1].item[3].linkId = "training-observation.consultation-notes"
* item[1].item[3].text = "BHP Specialist Consultation & Team Performance Recommendations"
* item[1].item[3].type = #text
