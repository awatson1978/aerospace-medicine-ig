// ============================================================================
// MEDB 3.1 Radiation Monitoring/Crew Personal Dosimetry Questionnaire
// ============================================================================
// Source: MEDB 3.1 Radiation Monitoring/Crew Personal Dosimetry
// Approved: 06/05/17 | JSC28913
// Purpose: Monitor and document crew radiation exposure, perform risk assessment
// ============================================================================

Alias: $nasa-sponsor = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs
Alias: $nasa-discipline = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs
Alias: $nasa-phase = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mission-phase-cs
Alias: $nasa-offset = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-schedule-offset-cs
Alias: $nasa-hardware = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs
Alias: $nasa-facility = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-facility-cs
Alias: $nasa-archive = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-data-archive-cs
Alias: $nasa-roles = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-roles-cs
Alias: $loinc = http://loinc.org
Alias: $sct = http://snomed.info/sct
Alias: $ucum = http://unitsofmeasure.org


Instance: MEDB31RadiationMonitoringQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MEDB 3.1 Radiation Monitoring/Crew Personal Dosimetry"
Description: "NASA Medical Requirements Integration Document for radiation monitoring and crew personal dosimetry. Captures crew radiation exposure data for occupational exposure documentation and health risk assessment."
Usage: #definition
* insert MRIDMetadata("MEDB 3.1", medical-operations, radiation)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/medb-3-1-radiation-monitoring"
* version = "1.0.0"
* name = "MEDB31RadiationMonitoring"
* status = #active
* date = "2017-06-05"
* publisher = "NASA Medical Operations"
* contact.name = "Space Radiation Analysis Group"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "To monitor and document crew exposure to radiation and to maintain crew exposures 'as low as reasonably achievable'. To perform risk assessment."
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
* item[0].item[0].initial.valueString = "MEDB 3.1 Radiation Monitoring/Crew Personal Dosimetry"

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
* item[0].item[2].initial.valueCoding = $nasa-discipline#radiation "Radiation"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#radiation "Radiation"

* item[0].item[3].linkId = "overview.category"
* item[0].item[3].text = "Category"
* item[0].item[3].type = #string
* item[0].item[3].required = true
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = "Medical Requirements"

* item[0].item[4].linkId = "overview.references"
* item[0].item[4].text = "References"
* item[0].item[4].type = #text
* item[0].item[4].required = false
* item[0].item[4].initial.valueString = "SSP 50260 ISS Medical Operations Requirement Document; SSP 50667 Med Volume B, Section 3.1"

* item[0].item[5].linkId = "overview.purpose"
* item[0].item[5].text = "Purpose/Objectives"
* item[0].item[5].type = #text
* item[0].item[5].required = true
* item[0].item[5].initial.valueString = "To monitor and document crew exposure to radiation and to maintain crew exposures 'as low as reasonably achievable'. To perform risk assessment."

* item[0].item[6].linkId = "overview.measurement-parameters"
* item[0].item[6].text = "Measurement Parameters"
* item[0].item[6].type = #string
* item[0].item[6].required = true
* item[0].item[6].initial.valueString = "Radiation exposure"

* item[0].item[7].linkId = "overview.deliverables"
* item[0].item[7].text = "Deliverables"
* item[0].item[7].type = #text
* item[0].item[7].required = true
* item[0].item[7].initial.valueString = "Record of radiation doses used to document occupational exposure. Doses from each mission and accumulated doses, which shall be used for health risk assessment, are to be recorded in crewmembers' medical records. All U.S. crewmembers' medical records will be updated based on CPD data."

* item[0].item[8].linkId = "overview.flight-duration"
* item[0].item[8].text = "Flight Duration"
* item[0].item[8].type = #string
* item[0].item[8].required = true
* item[0].item[8].initial.valueString = "All flights"

* item[0].item[9].linkId = "overview.number-of-flights"
* item[0].item[9].text = "Number of Flights"
* item[0].item[9].type = #string
* item[0].item[9].required = true
* item[0].item[9].initial.valueString = "Every ISS Increment"

* item[0].item[10].linkId = "overview.crew-members-required"
* item[0].item[10].text = "Number and Type of Crew Members Required"
* item[0].item[10].type = #string
* item[0].item[10].required = true
* item[0].item[10].initial.valueString = "ISS crewmembers (Primary and backup will be trained)"

// ============================================================================
// GROUP 2: PREFLIGHT TRAINING
// ============================================================================
* item[1].linkId = "preflight-training"
* item[1].text = "Preflight Training"
* item[1].type = #group

* item[1].item[0].linkId = "preflight-training.description"
* item[1].item[0].text = "Training Activity Description"
* item[1].item[0].type = #text
* item[1].item[0].required = false
* item[1].item[0].initial.valueString = "Training will be covered in the following Radiation lesson (ISS): EHS Radiation Operations."

* item[1].item[1].linkId = "preflight-training.activity-name"
* item[1].item[1].text = "Activity Name"
* item[1].item[1].type = #string
* item[1].item[1].required = true
* item[1].item[1].initial.valueString = "EHS Radiation Operations"

* item[1].item[2].linkId = "preflight-training.duration"
* item[1].item[2].text = "Duration (minutes)"
* item[1].item[2].type = #integer
* item[1].item[2].required = true
* item[1].item[2].initial.valueInteger = 45

* item[1].item[3].linkId = "preflight-training.schedule"
* item[1].item[3].text = "Schedule"
* item[1].item[3].type = #choice
* item[1].item[3].required = true
* item[1].item[3].answerOption[0].valueCoding = $nasa-offset#L-19m "L-19 months"
* item[1].item[3].initial.valueCoding = $nasa-offset#L-19m "L-19 months"

* item[1].item[4].linkId = "preflight-training.flexibility"
* item[1].item[4].text = "Flexibility"
* item[1].item[4].type = #string
* item[1].item[4].required = false
* item[1].item[4].initial.valueString = "N/A"

* item[1].item[5].linkId = "preflight-training.personnel"
* item[1].item[5].text = "Personnel Required"
* item[1].item[5].type = #choice
* item[1].item[5].required = true
* item[1].item[5].repeats = true
* item[1].item[5].answerOption[0].valueCoding = $nasa-roles#crewmember "Crewmember"
* item[1].item[5].answerOption[1].valueCoding = $nasa-roles#instructor "Instructor"

* item[1].item[6].linkId = "preflight-training.hardware"
* item[1].item[6].text = "Preflight Hardware"
* item[1].item[6].type = #choice
* item[1].item[6].required = true
* item[1].item[6].answerOption[0].valueCoding = $nasa-hardware#cpd "Crew Passive Dosimeter"

* item[1].item[7].linkId = "preflight-training.software"
* item[1].item[7].text = "Preflight Software"
* item[1].item[7].type = #string
* item[1].item[7].required = false
* item[1].item[7].initial.valueString = "N/A"

* item[1].item[8].linkId = "preflight-training.location"
* item[1].item[8].text = "Test Location"
* item[1].item[8].type = #choice
* item[1].item[8].required = true
* item[1].item[8].answerOption[0].valueCoding = $nasa-facility#jsc "Johnson Space Center"
* item[1].item[8].initial.valueCoding = $nasa-facility#jsc "Johnson Space Center"

* item[1].item[9].linkId = "preflight-training.facilities"
* item[1].item[9].text = "Training Facilities"
* item[1].item[9].type = #string
* item[1].item[9].required = false
* item[1].item[9].initial.valueString = "Conference Room"

* item[1].item[10].linkId = "preflight-training.training-date"
* item[1].item[10].text = "Training Completion Date"
* item[1].item[10].type = #date
* item[1].item[10].required = false

* item[1].item[11].linkId = "preflight-training.training-complete"
* item[1].item[11].text = "Training Completed"
* item[1].item[11].type = #boolean
* item[1].item[11].required = true

// ============================================================================
// GROUP 3: PREFLIGHT ACTIVITIES
// ============================================================================
* item[2].linkId = "preflight-activities"
* item[2].text = "Preflight Activities"
* item[2].type = #group

* item[2].item[0].linkId = "preflight-activities.description"
* item[2].item[0].text = "Activity Description"
* item[2].item[0].type = #string
* item[2].item[0].readOnly = true
* item[2].item[0].initial.valueString = "No crew activities"

* item[2].item[1].linkId = "preflight-activities.constraints"
* item[2].item[1].text = "Constraints/Special Requirements"
* item[2].item[1].type = #text
* item[2].item[1].required = false
* item[2].item[1].initial.valueString = "When transporting hardware to launch location, hardware should not be x-rayed or stowed/shipped with radioactive material. Dosimeters should be transported inside lead-lined bags. If X-ray is necessary for security, the dosimeters must be kept inside the lead-lined bags and the number of X-rays should be recorded."

* item[2].item[2].linkId = "preflight-activities.launch-delay"
* item[2].item[2].text = "Launch Delay Requirements"
* item[2].item[2].type = #text
* item[2].item[2].required = false
* item[2].item[2].initial.valueString = "If a launch delay of more than 90 days occurs, Space Radiation Analysis Group (SRAG) will decide whether to refurbish, replace or take no action."

// ============================================================================
// GROUP 4: IN-FLIGHT ACTIVITIES
// ============================================================================
* item[3].linkId = "inflight-activities"
* item[3].text = "In-Flight Activities"
* item[3].type = #group

* item[3].item[0].linkId = "inflight-activities.description"
* item[3].item[0].text = "Activity Description"
* item[3].item[0].type = #text
* item[3].item[0].required = false
* item[3].item[0].initial.valueString = "The Crew Passive Dosimeters (CPDs) are preintegrated into the crewed launch vehicle and then distributed to the appropriate crewmembers post launch. Each crewmember is required to carry his/her CPD continuously, including during EVAs. Prior to descent, crewmembers are to wear or stow the CPDs to be recovered at landing."

* item[3].item[1].linkId = "inflight-activities.activity-name"
* item[3].item[1].text = "Activity"
* item[3].item[1].type = #string
* item[3].item[1].required = true
* item[3].item[1].initial.valueString = "Crew Passive Dosimeter"

* item[3].item[2].linkId = "inflight-activities.duration"
* item[3].item[2].text = "Duration"
* item[3].item[2].type = #string
* item[3].item[2].required = true
* item[3].item[2].initial.valueString = "Continuous monitoring"

* item[3].item[3].linkId = "inflight-activities.schedule"
* item[3].item[3].text = "Schedule"
* item[3].item[3].type = #string
* item[3].item[3].required = true
* item[3].item[3].initial.valueString = "Worn continuously during the mission, including ascent and EVAs"

* item[3].item[4].linkId = "inflight-activities.personnel"
* item[3].item[4].text = "Personnel Required"
* item[3].item[4].type = #text
* item[3].item[4].required = true
* item[3].item[4].initial.valueString = "All U.S. crewmembers, CSA and JAXA crewmembers by agreement"

* item[3].item[5].linkId = "inflight-activities.hardware"
* item[3].item[5].text = "In-Flight Hardware"
* item[3].item[5].type = #choice
* item[3].item[5].required = true
* item[3].item[5].answerOption[0].valueCoding = $nasa-hardware#cpd "Crew Passive Dosimeter"
* item[3].item[5].initial.valueCoding = $nasa-hardware#cpd "Crew Passive Dosimeter"

* item[3].item[6].linkId = "inflight-activities.cpd-serial"
* item[3].item[6].text = "CPD Serial Number"
* item[3].item[6].type = #string
* item[3].item[6].required = false

* item[3].item[7].linkId = "inflight-activities.cpd-distributed"
* item[3].item[7].text = "CPD Distribution Date"
* item[3].item[7].type = #date
* item[3].item[7].required = false

* item[3].item[8].linkId = "inflight-activities.mid-mission-exchange"
* item[3].item[8].text = "Mid-Mission CPD Exchange Required (>180 days)"
* item[3].item[8].type = #boolean
* item[3].item[8].required = false

* item[3].item[9].linkId = "inflight-activities.mid-cpd-serial"
* item[3].item[9].text = "Mid-Mission CPD Serial Number"
* item[3].item[9].type = #string
* item[3].item[9].required = false
* item[3].item[9].enableWhen.question = "inflight-activities.mid-mission-exchange"
* item[3].item[9].enableWhen.operator = #=
* item[3].item[9].enableWhen.answerBoolean = true

* item[3].item[10].linkId = "inflight-activities.notes"
* item[3].item[10].text = "Notes"
* item[3].item[10].type = #text
* item[3].item[10].required = false
* item[3].item[10].initial.valueString = "Resupply Requirements: At launch each crewmember will be supplied with a crew passive dosimeter (CPD) for continuous wear. Longer duration crew (greater than 180 days) may receive mid-mission CPDs to exchange with their beginning of mission CPD to assess mid-mission exposures."

// ============================================================================
// GROUP 5: POSTFLIGHT ACTIVITIES
// ============================================================================
* item[4].linkId = "postflight-activities"
* item[4].text = "Postflight Activities"
* item[4].type = #group

* item[4].item[0].linkId = "postflight-activities.description"
* item[4].item[0].text = "Activity Description"
* item[4].item[0].type = #text
* item[4].item[0].required = false
* item[4].item[0].initial.valueString = "Returning Crewmembers will have their dosimeters returned via flight surgeons."

* item[4].item[1].linkId = "postflight-activities.schedule"
* item[4].item[1].text = "Schedule"
* item[4].item[1].type = #choice
* item[4].item[1].required = true
* item[4].item[1].answerOption[0].valueCoding = $nasa-offset#R-0 "R+0"
* item[4].item[1].initial.valueCoding = $nasa-offset#R-0 "R+0"

* item[4].item[2].linkId = "postflight-activities.personnel"
* item[4].item[2].text = "Personnel Required"
* item[4].item[2].type = #choice
* item[4].item[2].required = true
* item[4].item[2].repeats = true
* item[4].item[2].answerOption[0].valueCoding = $nasa-roles#flight-surgeon "Flight Surgeon"
* item[4].item[2].answerOption[1].valueCoding = $nasa-roles#landing-team "Landing Team"

* item[4].item[3].linkId = "postflight-activities.constraints"
* item[4].item[3].text = "Constraints/Special Requirements"
* item[4].item[3].type = #text
* item[4].item[3].required = false
* item[4].item[3].initial.valueString = "Upon the return of hardware, hardware should not be x-rayed or stowed/shipped with radioactive material. Dosimeters should be transported inside lead-lined bags. If X-ray is necessary for security, the dosimeters must be kept inside the lead-lined bags and the number of X-rays should be recorded."

* item[4].item[4].linkId = "postflight-activities.cpd-recovered"
* item[4].item[4].text = "CPD Recovered"
* item[4].item[4].type = #boolean
* item[4].item[4].required = true

* item[4].item[5].linkId = "postflight-activities.cpd-recovery-date"
* item[4].item[5].text = "CPD Recovery Date"
* item[4].item[5].type = #date
* item[4].item[5].required = false

// ============================================================================
// GROUP 6: DATA DELIVERY
// ============================================================================
* item[5].linkId = "data-delivery"
* item[5].text = "Data Delivery"
* item[5].type = #group

* item[5].item[0].linkId = "data-delivery.cpd-report"
* item[5].item[0].text = "CPD Analytical Report"
* item[5].item[0].type = #group

* item[5].item[0].item[0].linkId = "data-delivery.cpd-report.due"
* item[5].item[0].item[0].text = "Report Due (R+ days)"
* item[5].item[0].item[0].type = #integer
* item[5].item[0].item[0].required = true
* item[5].item[0].item[0].initial.valueInteger = 30

* item[5].item[0].item[1].linkId = "data-delivery.cpd-report.recipient"
* item[5].item[0].item[1].text = "Report Recipient"
* item[5].item[0].item[1].type = #choice
* item[5].item[0].item[1].required = true
* item[5].item[0].item[1].answerOption[0].valueCoding = $nasa-roles#rho "Radiation Health Officer"
* item[5].item[0].item[1].initial.valueCoding = $nasa-roles#rho "Radiation Health Officer"

* item[5].item[0].item[2].linkId = "data-delivery.cpd-report.delivered"
* item[5].item[0].item[2].text = "Report Delivered"
* item[5].item[0].item[2].type = #boolean
* item[5].item[0].item[2].required = false

* item[5].item[0].item[3].linkId = "data-delivery.cpd-report.delivery-date"
* item[5].item[0].item[3].text = "Delivery Date"
* item[5].item[0].item[3].type = #date
* item[5].item[0].item[3].required = false

* item[5].item[1].linkId = "data-delivery.dosimetry-report"
* item[5].item[1].text = "Mission Dosimetry and Risk Report"
* item[5].item[1].type = #group

* item[5].item[1].item[0].linkId = "data-delivery.dosimetry-report.due"
* item[5].item[1].item[0].text = "Report Due (R+ days)"
* item[5].item[1].item[0].type = #integer
* item[5].item[1].item[0].required = true
* item[5].item[1].item[0].initial.valueInteger = 60

* item[5].item[1].item[1].linkId = "data-delivery.dosimetry-report.recipients"
* item[5].item[1].item[1].text = "Report Recipients"
* item[5].item[1].item[1].type = #choice
* item[5].item[1].item[1].required = true
* item[5].item[1].item[1].repeats = true
* item[5].item[1].item[1].answerOption[0].valueCoding = $nasa-roles#flight-surgeon "Flight Surgeon"
* item[5].item[1].item[1].answerOption[1].valueCoding = $nasa-roles#crew-surgeon "Crew Surgeon"

* item[5].item[1].item[2].linkId = "data-delivery.dosimetry-report.preliminary"
* item[5].item[1].item[2].text = "Preliminary Report Issued"
* item[5].item[1].item[2].type = #boolean
* item[5].item[1].item[2].required = false

* item[5].item[1].item[3].linkId = "data-delivery.dosimetry-report.final"
* item[5].item[1].item[3].text = "Final Report Issued"
* item[5].item[1].item[3].type = #boolean
* item[5].item[1].item[3].required = false

* item[5].item[2].linkId = "data-delivery.archive"
* item[5].item[2].text = "Data Archive System"
* item[5].item[2].type = #choice
* item[5].item[2].required = true
* item[5].item[2].answerOption[0].valueCoding = $nasa-archive#areas "Astronaut Radiation Exposure Assessment System"
* item[5].item[2].initial.valueCoding = $nasa-archive#areas "Astronaut Radiation Exposure Assessment System"

// ============================================================================
// GROUP 7: RADIATION DOSE RESULTS (for extraction to Observation)
// ============================================================================
* item[6].linkId = "dose-results"
* item[6].text = "Radiation Dose Results"
* item[6].type = #group

* item[6].item[0].linkId = "dose-results.mission-dose"
* item[6].item[0].text = "Mission Dose (mSv)"
* item[6].item[0].type = #decimal
* item[6].item[0].required = false

* item[6].item[1].linkId = "dose-results.dose-rate"
* item[6].item[1].text = "Average Dose Rate (mSv/day)"
* item[6].item[1].type = #decimal
* item[6].item[1].required = false

* item[6].item[2].linkId = "dose-results.cumulative-dose"
* item[6].item[2].text = "Career Cumulative Dose (mSv)"
* item[6].item[2].type = #decimal
* item[6].item[2].required = false

* item[6].item[3].linkId = "dose-results.alara-compliant"
* item[6].item[3].text = "ALARA Compliance Confirmed"
* item[6].item[3].type = #boolean
* item[6].item[3].required = false

* item[6].item[4].linkId = "dose-results.notes"
* item[6].item[4].text = "Dose Assessment Notes"
* item[6].item[4].type = #text
* item[6].item[4].required = false

// ============================================================================
// GROUP 8: POSTFLIGHT DEBRIEF
// ============================================================================
* item[7].linkId = "postflight-debrief"
* item[7].text = "Postflight Debrief"
* item[7].type = #group

* item[7].item[0].linkId = "postflight-debrief.schedule"
* item[7].item[0].text = "Schedule"
* item[7].item[0].type = #choice
* item[7].item[0].required = true
* item[7].item[0].answerOption[0].valueCoding = $nasa-offset#R-30d "R+30 days"
* item[7].item[0].initial.valueCoding = $nasa-offset#R-30d "R+30 days"

* item[7].item[1].linkId = "postflight-debrief.duration"
* item[7].item[1].text = "Duration"
* item[7].item[1].type = #string
* item[7].item[1].required = false
* item[7].item[1].initial.valueString = "No extra time (included as part of Med Ops overall debrief)"

* item[7].item[2].linkId = "postflight-debrief.personnel"
* item[7].item[2].text = "Personnel Required"
* item[7].item[2].type = #string
* item[7].item[2].required = false
* item[7].item[2].initial.valueString = "Crewmembers/Radiation Team"

* item[7].item[3].linkId = "postflight-debrief.completed"
* item[7].item[3].text = "Debrief Completed"
* item[7].item[3].type = #boolean
* item[7].item[3].required = false

* item[7].item[4].linkId = "postflight-debrief.date"
* item[7].item[4].text = "Debrief Date"
* item[7].item[4].type = #date
* item[7].item[4].required = false



// ============================================================================
// MR092L In-flight Radiation Monitoring with Rad Detector Questionnaire
// ============================================================================
// Source: MR092L_Rad Detector_06_05_17_Project_10_31_15.pdf (JSC28913)
// Purpose: Active charged-particle and neutron flux monitoring internal to ISS
// ============================================================================

Instance: MR092LRadDetectorQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR092L In-flight Radiation Monitoring with Rad Detector"
Description: "NASA Medical Requirements Integration Document for in-flight radiation monitoring using the Radiation Assessment Detector (Rad Detector) for long duration flights. Measures charged particle and neutron fluxes as a function of time, energy, and direction internal to ISS."
Usage: #definition
* insert MRIDMetadata("MR092L", medical-operations, radiation)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr092l-rad-detector"
* version = "1.0.0"
* name = "MR092LRadDetector"
* status = #active
* date = "2017-06-05"
* publisher = "NASA Medical Operations"
* contact.name = "Space Radiation Analysis Group"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Monitor crew radiation exposure and perform risk assessment by measuring charged particle and neutron fluxes as a function of time, energy, and direction internal to ISS."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "Designated crewmember operator"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR092L In-flight Radiation Monitoring with Radiation Assessment Detector (Rad Detector) for Long Duration Flights"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = -sponsor#medical-operations "Medical Operations"
* item[0].item[1].answerOption[0].valueCoding = -sponsor#medical-operations "Medical Operations"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = -discipline#radiation "Radiation"
* item[0].item[2].answerOption[0].valueCoding = -discipline#radiation "Radiation"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days (Every ISS Increment)"

* item[1].linkId = "preflight-training"
* item[1].text = "Preflight Training (EHS Radiation Operations)"
* item[1].type = #group

* item[1].item[0].linkId = "preflight-training.schedule"
* item[1].item[0].text = "Training Schedule"
* item[1].item[0].type = #string
* item[1].item[0].readOnly = true
* item[1].item[0].initial.valueString = "EHS Radiation Operations (45 min), NLT L-19 months"

* item[1].item[1].linkId = "preflight-training.completed"
* item[1].item[1].text = "EHS Radiation Operations Training Completed"
* item[1].item[1].type = #boolean
* item[1].item[1].required = true

* item[2].linkId = "inflight-operations"
* item[2].text = "In-Flight Rad Detector Operations"
* item[2].type = #group

* item[2].item[0].linkId = "inflight-operations.hardware"
* item[2].item[0].text = "Detector Hardware"
* item[2].item[0].type = #choice
* item[2].item[0].required = true
* item[2].item[0].initial.valueCoding = -hardware#rad-detector "Radiation Assessment Detector (Rad Detector)"
* item[2].item[0].answerOption[0].valueCoding = -hardware#rad-detector "Radiation Assessment Detector (Rad Detector)"

* item[2].item[1].linkId = "inflight-operations.relocation-location"
* item[2].item[1].text = "ISS Module / Relocation Site"
* item[2].item[1].type = #string
* item[2].item[1].required = true

* item[2].item[2].linkId = "inflight-operations.relocation-date"
* item[2].item[2].text = "Monthly Relocation Date"
* item[2].item[2].type = #date

* item[2].item[3].linkId = "inflight-operations.dose-rate"
* item[2].item[3].text = "Measured Dose Equivalent Rate (mSv/day)"
* item[2].item[3].type = #decimal

* item[2].item[4].linkId = "inflight-operations.contingency-alarm"
* item[2].item[4].text = "Onboard Contingency Radiation Alarm Triggered"
* item[2].item[4].type = #boolean
* item[2].item[4].required = true

* item[3].linkId = "data-delivery"
* item[3].text = "Data Delivery & SRAG Archive"
* item[3].type = #group

* item[3].item[0].linkId = "data-delivery.archive"
* item[3].item[0].text = "Archive System"
* item[3].item[0].type = #choice
* item[3].item[0].initial.valueCoding = -archive#areas "Astronaut Radiation Exposure Assessment System"
* item[3].item[0].answerOption[0].valueCoding = -archive#areas "Astronaut Radiation Exposure Assessment System"

* item[3].item[1].linkId = "data-delivery.rho-report-delivered"
* item[3].item[1].text = "Post-Expedition Comprehensive Report Delivered to RHO"
* item[3].item[1].type = #boolean


// ============================================================================
// MR093L In-flight Radiation Monitoring with IV-TEPC Questionnaire
// ============================================================================
// Source: MR093L_IV-TEPC_06_05_17_Project_10_36_37.pdf (JSC28913)
// Purpose: Collect tissue-cell lineal energy (y) spectra for LET & absorbed dose
// ============================================================================

Instance: MR093LIVTEPCQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR093L In-flight Radiation Monitoring with IV-TEPC"
Description: "NASA Medical Requirements Integration Document for in-flight radiation monitoring using the Intravehicular Tissue Equivalent Proportional Counter (IV-TEPC) for long duration flights. Collects lineal energy (y) spectra converted by SRAG to LET spectra and absorbed dose."
Usage: #definition
* insert MRIDMetadata("MR093L", medical-operations, radiation)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr093l-iv-tepc"
* version = "1.0.0"
* name = "MR093LIVTEPC"
* status = #active
* date = "2017-06-05"
* publisher = "NASA Medical Operations"
* contact.name = "Space Radiation Analysis Group"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Collect tissue-cell level lineal energy (y) spectra and absorbed dose using IV-TEPC to document crew radiation exposure, perform risk assessment, and support radiation contingency operations."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "Designated crewmember operator"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR093L In-flight Radiation Monitoring with Intravehicular Tissue Equivalent Proportional Counter (IV-TEPC) for Long Duration Flights"

* item[0].item[1].linkId = "overview.sponsor"
* item[0].item[1].text = "Sponsor"
* item[0].item[1].type = #choice
* item[0].item[1].required = true
* item[0].item[1].readOnly = true
* item[0].item[1].initial.valueCoding = -sponsor#medical-operations "Medical Operations"
* item[0].item[1].answerOption[0].valueCoding = -sponsor#medical-operations "Medical Operations"

* item[0].item[2].linkId = "overview.discipline"
* item[0].item[2].text = "Discipline"
* item[0].item[2].type = #choice
* item[0].item[2].required = true
* item[0].item[2].readOnly = true
* item[0].item[2].initial.valueCoding = -discipline#radiation "Radiation"
* item[0].item[2].answerOption[0].valueCoding = -discipline#radiation "Radiation"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days (Every ISS Increment)"

* item[1].linkId = "preflight-training"
* item[1].text = "Preflight Training (EHS Radiation Operations)"
* item[1].type = #group

* item[1].item[0].linkId = "preflight-training.schedule"
* item[1].item[0].text = "Training Schedule"
* item[1].item[0].type = #string
* item[1].item[0].readOnly = true
* item[1].item[0].initial.valueString = "EHS Radiation Operations (45 min), NLT L-19 months"

* item[1].item[1].linkId = "preflight-training.completed"
* item[1].item[1].text = "EHS Radiation Operations Training Completed"
* item[1].item[1].type = #boolean
* item[1].item[1].required = true

* item[2].linkId = "inflight-operations"
* item[2].text = "In-Flight IV-TEPC Telemetry & Spectra"
* item[2].type = #group

* item[2].item[0].linkId = "inflight-operations.hardware"
* item[2].item[0].text = "Detector Hardware"
* item[2].item[0].type = #choice
* item[2].item[0].required = true
* item[2].item[0].initial.valueCoding = -hardware#iv-tepc "Intravehicular TEPC"
* item[2].item[0].answerOption[0].valueCoding = -hardware#iv-tepc "Intravehicular TEPC"

* item[2].item[1].linkId = "inflight-operations.module-location"
* item[2].item[1].text = "ISS Module Location"
* item[2].item[1].type = #string
* item[2].item[1].required = true

* item[2].item[2].linkId = "inflight-operations.absorbed-dose"
* item[2].item[2].text = "Absorbed Dose (mGy)"
* item[2].item[2].type = #decimal

* item[2].item[3].linkId = "inflight-operations.let-conversion-completed"
* item[2].item[3].text = "SRAG Lineal Energy (y) to LET Spectra Correction Completed"
* item[2].item[3].type = #boolean

* item[2].item[4].linkId = "inflight-operations.contingency-alarm"
* item[2].item[4].text = "Onboard Contingency Radiation Alarm Triggered"
* item[2].item[4].type = #boolean
* item[2].item[4].required = true

* item[3].linkId = "data-delivery"
* item[3].text = "Data Delivery & SRAG Archive"
* item[3].type = #group

* item[3].item[0].linkId = "data-delivery.archive"
* item[3].item[0].text = "Archive System"
* item[3].item[0].type = #choice
* item[3].item[0].initial.valueCoding = -archive#areas "Astronaut Radiation Exposure Assessment System"
* item[3].item[0].answerOption[0].valueCoding = -archive#areas "Astronaut Radiation Exposure Assessment System"

* item[3].item[1].linkId = "data-delivery.rho-report-delivered"
* item[3].item[1].text = "Post-Expedition Comprehensive Report Delivered to RHO"
* item[3].item[1].type = #boolean
