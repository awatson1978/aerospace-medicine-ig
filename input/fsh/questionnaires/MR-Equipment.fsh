// ============================================================================
// MR - Environmental Toxicology, Microbiology, PFC & Reconditioning (JSC 28913)
// ============================================================================
// Aligned to primary NASA MRID PDFs:
//   - MR008L Toxicological Assessment Using CSA-CP
//   - MR026L Postflight Reconditioning
//   - MR032L ISS Private Family Conferences (PFCs)
//   - MR036L Toxicological Assessment Using Grab Sample Container (GSC)
//   - MR050L Microbial Analysis of ISS Surfaces Using Surface Sampler Kit (SSK)
// ============================================================================

Alias: -sponsor = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs
Alias: -discipline = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs
Alias: -hardware = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs
Alias: -archive = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-data-archive-cs
Alias: -offset = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-schedule-offset-cs

// ============================================================================
// MR026L Reconditioning Assessment Questionnaire
// ============================================================================
// Source: MR026L Postflight Reconditioning
// Purpose: Track crew reconditioning progress after spaceflight
// ============================================================================

Instance: MR026LReconditioningQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR026L Postflight Reconditioning"
Description: "NASA Medical Requirements Integration Document for postflight reconditioning. Tracks crew recovery and rehabilitation progress after long-duration spaceflight."
Usage: #definition
* insert MRIDMetadata("MR026L", medical-operations, reconditioning)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr026l-reconditioning"
* version = "1.0.0"
* name = "MR026LReconditioning"
* status = #active
* date = "2018-10-01"
* publisher = "NASA Exercise Physiology"
* contact.name = "Astronaut Strength, Conditioning, and Rehabilitation"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "To document and track crew reconditioning progress after long-duration spaceflight, including physical rehabilitation and return to baseline function."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

// SDC Extensions
* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The astronaut/crewmember subject of this medical requirement"

// GROUP 1: OVERVIEW
* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR026L Postflight Reconditioning"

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
* item[0].item[2].initial.valueCoding = $nasa-discipline#reconditioning "Reconditioning"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#reconditioning "Reconditioning"

* item[0].item[3].linkId = "overview.purpose"
* item[0].item[3].text = "Purpose/Objectives"
* item[0].item[3].type = #text
* item[0].item[3].initial.valueString = "To guide and monitor crew physical reconditioning after long-duration spaceflight, with goal of returning to preflight functional capacity."

// GROUP 2: MISSION DETAILS
* item[1].linkId = "mission-details"
* item[1].text = "Mission Details"
* item[1].type = #group

* item[1].item[0].linkId = "mission-details.mission-duration"
* item[1].item[0].text = "Mission Duration (days)"
* item[1].item[0].type = #integer

* item[1].item[1].linkId = "mission-details.landing-date"
* item[1].item[1].text = "Landing Date"
* item[1].item[1].type = #date

* item[1].item[2].linkId = "mission-details.reconditioning-start"
* item[1].item[2].text = "Reconditioning Start Date"
* item[1].item[2].type = #date

// GROUP 3: INITIAL ASSESSMENT (R+0 to R+3)
* item[2].linkId = "initial-assessment"
* item[2].text = "Initial Assessment (R+0 to R+3)"
* item[2].type = #group

* item[2].item[0].linkId = "initial-assessment.date"
* item[2].item[0].text = "Assessment Date"
* item[2].item[0].type = #date

* item[2].item[1].linkId = "initial-assessment.orthostatic-status"
* item[2].item[1].text = "Orthostatic Status"
* item[2].item[1].type = #choice
* item[2].item[1].answerOption[0].valueString = "No orthostatic intolerance"
* item[2].item[1].answerOption[1].valueString = "Mild orthostatic symptoms"
* item[2].item[1].answerOption[2].valueString = "Moderate orthostatic symptoms"
* item[2].item[1].answerOption[3].valueString = "Significant orthostatic intolerance"

* item[2].item[2].linkId = "initial-assessment.gait-stability"
* item[2].item[2].text = "Gait and Balance"
* item[2].item[2].type = #choice
* item[2].item[2].answerOption[0].valueString = "Normal"
* item[2].item[2].answerOption[1].valueString = "Mildly unsteady"
* item[2].item[2].answerOption[2].valueString = "Moderately unsteady"
* item[2].item[2].answerOption[3].valueString = "Significantly impaired"

* item[2].item[3].linkId = "initial-assessment.muscle-soreness"
* item[2].item[3].text = "Muscle Soreness/Pain"
* item[2].item[3].type = #choice
* item[2].item[3].answerOption[0].valueString = "None"
* item[2].item[3].answerOption[1].valueString = "Mild"
* item[2].item[3].answerOption[2].valueString = "Moderate"
* item[2].item[3].answerOption[3].valueString = "Severe"

* item[2].item[4].linkId = "initial-assessment.back-pain"
* item[2].item[4].text = "Back Pain Present"
* item[2].item[4].type = #boolean

* item[2].item[5].linkId = "initial-assessment.initial-plan"
* item[2].item[5].text = "Initial Reconditioning Plan"
* item[2].item[5].type = #text

// GROUP 4: WEEKLY PROGRESS
* item[3].linkId = "weekly-progress"
* item[3].text = "Weekly Progress Assessment"
* item[3].type = #group

* item[3].item[0].linkId = "weekly-progress.week-number"
* item[3].item[0].text = "Week Number (R+)"
* item[3].item[0].type = #integer

* item[3].item[1].linkId = "weekly-progress.date"
* item[3].item[1].text = "Assessment Date"
* item[3].item[1].type = #date

* item[3].item[2].linkId = "weekly-progress.sessions-completed"
* item[3].item[2].text = "Reconditioning Sessions Completed"
* item[3].item[2].type = #integer

* item[3].item[3].linkId = "weekly-progress.aerobic-capacity"
* item[3].item[3].text = "Aerobic Capacity Recovery (%)"
* item[3].item[3].type = #decimal

* item[3].item[4].linkId = "weekly-progress.strength-recovery"
* item[3].item[4].text = "Strength Recovery (%)"
* item[3].item[4].type = #decimal

* item[3].item[5].linkId = "weekly-progress.balance-status"
* item[3].item[5].text = "Balance/Vestibular Status"
* item[3].item[5].type = #choice
* item[3].item[5].answerOption[0].valueString = "Returned to normal"
* item[3].item[5].answerOption[1].valueString = "Improving"
* item[3].item[5].answerOption[2].valueString = "Stable"
* item[3].item[5].answerOption[3].valueString = "Requires intervention"

* item[3].item[6].linkId = "weekly-progress.concerns"
* item[3].item[6].text = "Concerns or Issues"
* item[3].item[6].type = #text

// GROUP 5: FINAL ASSESSMENT
* item[4].linkId = "final-assessment"
* item[4].text = "Final Reconditioning Assessment"
* item[4].type = #group

* item[4].item[0].linkId = "final-assessment.date"
* item[4].item[0].text = "Final Assessment Date"
* item[4].item[0].type = #date

* item[4].item[1].linkId = "final-assessment.total-duration"
* item[4].item[1].text = "Total Reconditioning Duration (days)"
* item[4].item[1].type = #integer

* item[4].item[2].linkId = "final-assessment.aerobic-baseline"
* item[4].item[2].text = "Return to Aerobic Baseline"
* item[4].item[2].type = #boolean

* item[4].item[3].linkId = "final-assessment.strength-baseline"
* item[4].item[3].text = "Return to Strength Baseline"
* item[4].item[3].type = #boolean

* item[4].item[4].linkId = "final-assessment.full-duty-cleared"
* item[4].item[4].text = "Cleared for Full Duty"
* item[4].item[4].type = #boolean

* item[4].item[5].linkId = "final-assessment.clearance-date"
* item[4].item[5].text = "Clearance Date"
* item[4].item[5].type = #date

* item[4].item[6].linkId = "final-assessment.ongoing-issues"
* item[4].item[6].text = "Any Ongoing Issues"
* item[4].item[6].type = #text

// GROUP 6: DATA DELIVERY
* item[5].linkId = "data-delivery"
* item[5].text = "Data Delivery"
* item[5].type = #group

* item[5].item[0].linkId = "data-delivery.archive"
* item[5].item[0].text = "Data Archive System"
* item[5].item[0].type = #choice
* item[5].item[0].answerOption[0].valueCoding = $nasa-archive#mmis "Medical Mission Information System"
* item[5].item[0].initial.valueCoding = $nasa-archive#mmis "Medical Mission Information System"


// ============================================================================


// ============================================================================
// MR008L Toxicological Assessment Using CSA-CP Questionnaire
// ============================================================================
// Source: MR008L_CSA-CP_08_15_16_Project_07_58_14.pdf (JSC28913)
// ============================================================================

Instance: MR008LCSACPQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR008L Toxicological Assessment Using CSA-CP"
Description: "NASA Medical Requirements Integration Document for Toxicological Assessment Using Compound Specific Analyzer-Combustion Products (CSA-CP) aboard ISS (JSC 28913). Detects and quantifies CO, HCl, and HCN following suspected/confirmed pyrolysis events and guides PPE donning/doffing."
Usage: #definition
* insert MRIDMetadata("MR008L", medical-operations, environmental)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr008l-csa-cp"
* version = "1.0.0"
* name = "MR008LCSACP"
* status = #active
* date = "2016-08-15"
* publisher = "NASA Medical Operations"
* contact.name = "Environmental Health System (EHS)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Detect and quantify combustion products (CO, HCl, HCN) in ISS air following suspected or confirmed pyrolysis events and guide crew PPE donning and doffing."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "EHS crewmember operating the CSA-CP"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR008L Toxicological Assessment Using Compound Specific Analyzer-Combustion Products (CSA-CP)"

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
* item[0].item[2].initial.valueCoding = -discipline#environmental "Environmental Health"
* item[0].item[2].answerOption[0].valueCoding = -discipline#environmental "Environmental Health"

* item[1].linkId = "csa-cp-measurements"
* item[1].text = "CSA-CP Combustion Product Measurements"
* item[1].type = #group

* item[1].item[0].linkId = "csa-cp-measurements.hardware"
* item[1].item[0].text = "Analyzer Hardware"
* item[1].item[0].type = #choice
* item[1].item[0].initial.valueCoding = -hardware#csa-cp "Compound Specific Analyzer - Combustion Products"
* item[1].item[0].answerOption[0].valueCoding = -hardware#csa-cp "Compound Specific Analyzer - Combustion Products"

* item[1].item[1].linkId = "csa-cp-measurements.module"
* item[1].item[1].text = "ISS Module Sampled"
* item[1].item[1].type = #string
* item[1].item[1].required = true

* item[1].item[2].linkId = "csa-cp-measurements.co-ppm"
* item[1].item[2].text = "Carbon Monoxide (CO) Concentration (ppm)"
* item[1].item[2].type = #decimal

* item[1].item[3].linkId = "csa-cp-measurements.hcl-ppm"
* item[1].item[3].text = "Hydrogen Chloride (HCl) Concentration (ppm)"
* item[1].item[3].type = #decimal

* item[1].item[4].linkId = "csa-cp-measurements.hcn-ppm"
* item[1].item[4].text = "Hydrogen Cyanide (HCN) Concentration (ppm)"
* item[1].item[4].type = #decimal

* item[1].item[5].linkId = "csa-cp-measurements.ppe-guidance"
* item[1].item[5].text = "PPE Donning/Doffing Guidance Issued"
* item[1].item[5].type = #boolean


// ============================================================================
// MR032L ISS Private Family Conferences (PFCs) Questionnaire
// ============================================================================
// Source: MR032L_PFC_06_25_18_Project_12_58_56.pdf (JSC28913)
// ============================================================================

Instance: MR032LPrivateFamilyConferenceQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR032L ISS Private Family Conferences (PFCs)"
Description: "NASA Medical Requirements Integration Document for ISS Private Family Conferences (JSC 28913). Tracks weekly (>= 15 min) private, unmonitored two-way voice and video conferences between crewmembers and families, friends, or colleagues."
Usage: #definition
* insert MRIDMetadata("MR032L", medical-operations, behavioral)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr032l-private-family-conferences"
* version = "1.0.0"
* name = "MR032LPrivateFamilyConferences"
* status = #active
* date = "2018-06-25"
* publisher = "NASA Medical Operations"
* contact.name = "Behavioral Health and Performance"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Provide weekly (>= 15 min) private, unmonitored two-way voice and video conferences between ISS crewmembers and their families, friends, and colleagues, including holidays and special events."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "The ISS crewmember participating in the Private Family Conference"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR032L ISS Private Family Conferences (PFCs)"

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
* item[0].item[2].initial.valueCoding = -discipline#behavioral "Behavior and Performance"
* item[0].item[2].answerOption[0].valueCoding = -discipline#behavioral "Behavior and Performance"

* item[1].linkId = "pfc-session"
* item[1].text = "Private Family Conference Verification"
* item[1].type = #group

* item[1].item[0].linkId = "pfc-session.date"
* item[1].item[0].text = "Conference Date"
* item[1].item[0].type = #date
* item[1].item[0].required = true

* item[1].item[1].linkId = "pfc-session.duration-min"
* item[1].item[1].text = "Scheduled Duration (minutes, minimum 15)"
* item[1].item[1].type = #integer
* item[1].item[1].required = true

* item[1].item[2].linkId = "pfc-session.two-way-av"
* item[1].item[2].text = "Two-Way Voice and Two-Way Video Link Established"
* item[1].item[2].type = #boolean
* item[1].item[2].required = true

* item[1].item[3].linkId = "pfc-session.privacy-verified"
* item[1].item[3].text = "Communication Loops Unmonitored / Privacy Confirmed"
* item[1].item[3].type = #boolean
* item[1].item[3].required = true


// ============================================================================
// MR036L Toxicological Assessment Using Grab Sample Container (GSC)
// ============================================================================
// Source: MR036L_GSC_08_15_16_Project_07_47_45.pdf (JSC28913)
// ============================================================================

Instance: MR036LGrabSampleContainerQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR036L Toxicological Assessment Using Grab Sample Container (GSC)"
Description: "NASA Medical Requirements Integration Document for Toxicological Assessment Using Grab Sample Containers (JSC 28913). Assesses volatile organic compound (VOC) accumulation in preflight modules/visiting vehicles and in-flight ISS atmosphere via archive GSC samples."
Usage: #definition
* insert MRIDMetadata("MR036L", medical-operations, environmental)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr036l-grab-sample-container"
* version = "1.0.0"
* name = "MR036LGrabSampleContainer"
* status = #active
* date = "2016-08-15"
* publisher = "NASA Medical Operations"
* contact.name = "Environmental Health System (EHS)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Determine and assess crew exposure to airborne volatile organic contaminants (VOCs) in visiting vehicles and the ISS atmosphere via evacuated Grab Sample Containers (GSCs)."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "EHS crewmember collecting the Grab Sample Container sample"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR036L Toxicological Assessment Using Grab Sample Container (GSC)"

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
* item[0].item[2].initial.valueCoding = -discipline#environmental "Environmental Health"
* item[0].item[2].answerOption[0].valueCoding = -discipline#environmental "Environmental Health"

* item[1].linkId = "gsc-sampling"
* item[1].text = "Grab Sample Container Air Collection"
* item[1].type = #group

* item[1].item[0].linkId = "gsc-sampling.hardware"
* item[1].item[0].text = "Sampling Hardware"
* item[1].item[0].type = #choice
* item[1].item[0].initial.valueCoding = -hardware#gsc "Grab Sample Container"
* item[1].item[0].answerOption[0].valueCoding = -hardware#gsc "Grab Sample Container"

* item[1].item[1].linkId = "gsc-sampling.container-serial"
* item[1].item[1].text = "GSC Serial Number"
* item[1].item[1].type = #string
* item[1].item[1].required = true

* item[1].item[2].linkId = "gsc-sampling.location"
* item[1].item[2].text = "ISS Module / Visiting Vehicle Sampled"
* item[1].item[2].type = #string
* item[1].item[2].required = true

* item[1].item[3].linkId = "gsc-sampling.sample-date"
* item[1].item[3].text = "Collection Date"
* item[1].item[3].type = #date
* item[1].item[3].required = true

* item[1].item[4].linkId = "gsc-sampling.smac-compliant"
* item[1].item[4].text = "Postflight VOC Analysis Within Spacecraft Maximum Allowable Concentrations (SMACs)"
* item[1].item[4].type = #boolean


// ============================================================================
// MR050L Microbial Analysis of ISS Surfaces Using Surface Sampler Kit (SSK)
// ============================================================================
// Source: MR050L_SSK_5_23_17_Project_13_59_57.pdf (JSC28913)
// ============================================================================

Instance: MR050LSurfaceSamplerKitQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR050L Microbial Analysis of ISS Surfaces (Surface Sampler Kit)"
Description: "NASA Medical Requirements Integration Document for Microbial Analysis of ISS Surfaces Using the Surface Sampler Packet Assembly (JSC 28913). Evaluates interior USOS surfaces for microbial contaminants across preflight, in-flight, and postflight archive samples."
Usage: #definition
* insert MRIDMetadata("MR050L", medical-operations, environmental)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr050l-surface-sampler-kit"
* version = "1.0.0"
* name = "MR050LSurfaceSamplerKit"
* status = #active
* date = "2017-05-23"
* publisher = "NASA Medical Operations"
* contact.name = "Environmental Health System (EHS)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Evaluate interior surfaces within the US On-Orbit Segment (USOS) habitable environment of ISS for microbial contaminants via preflight, in-flight, and postflight archive analyses."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "USOS EHS crewmember performing surface microbial sampling"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR050L Microbial Analysis of ISS Surfaces Using the Surface Sampler Packet Assembly"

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
* item[0].item[2].initial.valueCoding = -discipline#environmental "Environmental Health"
* item[0].item[2].answerOption[0].valueCoding = -discipline#environmental "Environmental Health"

* item[1].linkId = "surface-sampling"
* item[1].text = "ISS Surface Microbial Analysis (SSK)"
* item[1].type = #group

* item[1].item[0].linkId = "surface-sampling.hardware"
* item[1].item[0].text = "Sampling Hardware"
* item[1].item[0].type = #choice
* item[1].item[0].initial.valueCoding = -hardware#surface-swab-kit "Surface Swab Collection Kit"
* item[1].item[0].answerOption[0].valueCoding = -hardware#surface-swab-kit "Surface Swab Collection Kit"

* item[1].item[1].linkId = "surface-sampling.site"
* item[1].item[1].text = "USOS Interior Surface Site Sampled"
* item[1].item[1].type = #string
* item[1].item[1].required = true

* item[1].item[2].linkId = "surface-sampling.bacteria-cfu"
* item[1].item[2].text = "Surface Bacteria Count (CFU/100cm2)"
* item[1].item[2].type = #decimal

* item[1].item[3].linkId = "surface-sampling.fungi-cfu"
* item[1].item[3].text = "Surface Fungi Count (CFU/100cm2)"
* item[1].item[3].type = #decimal

* item[1].item[4].linkId = "surface-sampling.archive-returned"
* item[1].item[4].text = "Archive Swab Returned for Postflight Identification"
* item[1].item[4].type = #boolean
