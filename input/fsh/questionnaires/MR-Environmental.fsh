// ============================================================================
// MR - Environmental Health Questionnaires (NASA JSC 28913 Baseline)
// ============================================================================
// Aligned to primary NASA MRID PDFs:
//   - MR051L Microbial Analysis of ISS Water Using the EHS Water Kit
//   - MR054L ISS Potable Water Quality Monitoring
//   - MR022S Shuttle Environmental Microbiology
// ============================================================================

Alias: $nasa-sponsor = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-sponsor-cs
Alias: $nasa-discipline = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-mrid-discipline-cs
Alias: $nasa-hardware = https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/nasa-medical-hardware-cs

// ============================================================================
// MR051L Microbial Analysis of ISS Water Using the EHS Water Kit
// ============================================================================

Instance: MR051LWaterMicrobiologyQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR051L Microbial Analysis of ISS Water (EHS Water Kit)"
Description: "NASA Medical Requirements Integration Document for microbial analysis of ISS USOS potable water using the EHS Water Kit (JSC 28913). Detects coliforms and enumerates viable microorganisms across preflight, in-flight, and postflight archive samples."
Usage: #definition
* insert MRIDMetadata("MR051L", medical-operations, environmental)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr051l-water-microbiology"
* version = "1.0.0"
* name = "MR051LWaterMicrobiology"
* status = #active
* date = "2017-05-23"
* publisher = "NASA Medical Operations"
* contact.name = "Environmental Health System (EHS)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Evaluate USOS potable water for microbial contaminants (coliform detection and microbial enumeration) via preflight, in-flight, and postflight archive analyses."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "EHS crewmember performing water microbial sampling"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR051L Microbial Analysis of ISS Water Using the EHS Water Kit"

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
* item[0].item[2].initial.valueCoding = $nasa-discipline#environmental "Environmental Health"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#environmental "Environmental Health"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Crew"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days (Every ISS Increment); 1-2 USOS EHS crewmembers trained, 1 performs in-flight"

* item[1].linkId = "water-micro-results"
* item[1].text = "ISS Water Microbial Analysis"
* item[1].type = #group

* item[1].item[0].linkId = "water-micro-results.hardware"
* item[1].item[0].text = "Sampling Hardware"
* item[1].item[0].type = #choice
* item[1].item[0].initial.valueCoding = $nasa-hardware#ehs-water-kit "EHS Water Kit"
* item[1].item[0].answerOption[0].valueCoding = $nasa-hardware#ehs-water-kit "EHS Water Kit"

* item[1].item[1].linkId = "water-micro-results.sample-date"
* item[1].item[1].text = "Sample Collection Date"
* item[1].item[1].type = #date
* item[1].item[1].required = true

* item[1].item[2].linkId = "water-micro-results.sample-port"
* item[1].item[2].text = "USOS Potable Water Dispenser / Sample Port"
* item[1].item[2].type = #string
* item[1].item[2].required = true

* item[1].item[3].linkId = "water-micro-results.coliform-detected"
* item[1].item[3].text = "Coliforms Detected"
* item[1].item[3].type = #boolean
* item[1].item[3].required = true

* item[1].item[4].linkId = "water-micro-results.bacteria-cfu"
* item[1].item[4].text = "Heterotrophic Bacteria Count (CFU/mL)"
* item[1].item[4].type = #decimal

* item[1].item[5].linkId = "water-micro-results.archive-returned"
* item[1].item[5].text = "Archive Sample Stowed for Postflight Analysis"
* item[1].item[5].type = #boolean


// ============================================================================
// MR054L ISS Potable Water Quality Monitoring
// ============================================================================

Instance: MR054LPotableWaterQualityQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR054L ISS Potable Water Quality Monitoring"
Description: "NASA Medical Requirements Integration Document for ISS Potable Water Quality Monitoring (JSC 28913). Assesses crew exposure to chemical contaminants and water chemistry parameters in USOS potable water via in-flight analyses and ground analysis of archive samples."
Usage: #definition
* insert MRIDMetadata("MR054L", medical-operations, environmental)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr054l-potable-water-quality"
* version = "1.0.0"
* name = "MR054LPotableWaterQuality"
* status = #active
* date = "2017-05-23"
* publisher = "NASA Medical Operations"
* contact.name = "Environmental Health System (EHS)"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Determine and assess crew exposure to chemical contaminants and water chemistry parameters in USOS ISS potable water across preflight, in-flight, and postflight archive samples."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "EHS crewmember performing potable water chemistry sampling"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR054L ISS Potable Water Quality Monitoring"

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
* item[0].item[2].initial.valueCoding = $nasa-discipline#environmental "Environmental Health"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#environmental "Environmental Health"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Crew"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = ">= 30 days (Every ISS Increment); 1-2 USOS EHS crewmembers trained, 1 performs in-flight"

* item[1].linkId = "water-chemistry"
* item[1].text = "Potable Water Chemistry Parameters"
* item[1].type = #group

* item[1].item[0].linkId = "water-chemistry.hardware"
* item[1].item[0].text = "Sampling Hardware"
* item[1].item[0].type = #choice
* item[1].item[0].initial.valueCoding = $nasa-hardware#ehs-water-kit "EHS Water Kit"
* item[1].item[0].answerOption[0].valueCoding = $nasa-hardware#ehs-water-kit "EHS Water Kit"

* item[1].item[1].linkId = "water-chemistry.sample-date"
* item[1].item[1].text = "Sample Collection Date"
* item[1].item[1].type = #date
* item[1].item[1].required = true

* item[1].item[2].linkId = "water-chemistry.ph"
* item[1].item[2].text = "Potable Water pH"
* item[1].item[2].type = #decimal

* item[1].item[3].linkId = "water-chemistry.toc"
* item[1].item[3].text = "Total Organic Carbon (mg/L)"
* item[1].item[3].type = #decimal

* item[1].item[4].linkId = "water-chemistry.biocide-level"
* item[1].item[4].text = "Iodine / Silver Biocide Residual (mg/L)"
* item[1].item[4].type = #decimal

* item[1].item[5].linkId = "water-chemistry.within-spec"
* item[1].item[5].text = "Within ISS Potable Water Chemical Specifications"
* item[1].item[5].type = #boolean
* item[1].item[5].required = true


// ============================================================================
// MR022S Shuttle Environmental Microbiology (Legacy Short-Duration <30 d)
// ============================================================================

Instance: MR022SShuttleMicrobiologyQuestionnaire
InstanceOf: MRIDQuestionnaire
Title: "MR022S Shuttle Environmental Microbiology"
Description: "NASA Medical Requirements Integration Document for Shuttle Environmental Microbiology (JSC 28913 / SM-FI-038, <30 days). Quantifies and identifies bacteria and fungi in Shuttle Orbiter air, surfaces, potable water, and food preflight (L-15 to L-10 d) and postflight."
Usage: #definition
* insert MRIDMetadata("MR022S", medical-operations, environmental)
* insert PublicRecord("https://nlsp.nasa.gov/explore/jtable/lsda_document/lsda_document?q=all&from=1&pagesize=100&filters=project_name.keyword%7Ceq%7CMRID&template=12")

* url = "https://awatson1978.github.io/aerospace-medicine-ig/Questionnaire/mr022s-shuttle-microbiology"
* version = "1.0.0"
* name = "MR022SShuttleMicrobiology"
* status = #active
* date = "2001-08-21"
* publisher = "NASA Medical Operations"
* contact.name = "Environmental Health"

* jurisdiction = urn:iso:std:iso:3166#US "United States of America"
* purpose = "Ensure a microbiologically safe environment aboard the Space Shuttle Orbiter via preflight (L-15 to L-10 d) and postflight sampling of air, surfaces, potable water, and food."
* copyright = "NASA Johnson Space Center - Medical Requirements Integration Documents (MRIDs) JSC28913"

* extension[+].url = "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-launchContext"
* extension[=].extension[+].url = "name"
* extension[=].extension[=].valueCoding = http://hl7.org/fhir/uv/sdc/CodeSystem/launchContext#patient
* extension[=].extension[+].url = "type"
* extension[=].extension[=].valueCode = #Patient
* extension[=].extension[+].url = "description"
* extension[=].extension[=].valueString = "Mission / vehicle context (no crew time required; performed by JSC/KSC microbiology personnel)"

* item[0].linkId = "overview"
* item[0].text = "Medical Requirements Overview"
* item[0].type = #group

* item[0].item[0].linkId = "overview.mrid-number"
* item[0].item[0].text = "MRID Number and Title"
* item[0].item[0].type = #string
* item[0].item[0].readOnly = true
* item[0].item[0].initial.valueString = "MR022S Shuttle Environmental Microbiology"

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
* item[0].item[2].initial.valueCoding = $nasa-discipline#environmental "Environmental Health"
* item[0].item[2].answerOption[0].valueCoding = $nasa-discipline#environmental "Environmental Health"

* item[0].item[3].linkId = "overview.flight-duration"
* item[0].item[3].text = "Flight Duration & Schedule"
* item[0].item[3].type = #string
* item[0].item[3].readOnly = true
* item[0].item[3].initial.valueString = "< 30 days (All Shuttle flights); preflight L-15 to L-10 d and postflight (no crew time required)"

* item[1].linkId = "orbiter-microbiology"
* item[1].text = "Orbiter Microbial Sampling Results"
* item[1].type = #group

* item[1].item[0].linkId = "orbiter-microbiology.phase"
* item[1].item[0].text = "Sampling Phase"
* item[1].item[0].type = #choice
* item[1].item[0].required = true
* item[1].item[0].answerOption[0].valueString = "Preflight (L-15 to L-10 days)"
* item[1].item[0].answerOption[1].valueString = "Postflight"

* item[1].item[1].linkId = "orbiter-microbiology.air-cfu"
* item[1].item[1].text = "Orbiter Air Viable Microorganisms (CFU/m3)"
* item[1].item[1].type = #decimal

* item[1].item[2].linkId = "orbiter-microbiology.surface-cfu"
* item[1].item[2].text = "Selected Surfaces Viable Microorganisms (CFU/100cm2)"
* item[1].item[2].type = #decimal

* item[1].item[3].linkId = "orbiter-microbiology.water-cfu"
* item[1].item[3].text = "Potable Water Viable Microorganisms (CFU/mL)"
* item[1].item[3].type = #decimal

* item[1].item[4].linkId = "orbiter-microbiology.within-limits"
* item[1].item[4].text = "Microbial Levels Within Shuttle MORD Limits"
* item[1].item[4].type = #boolean
* item[1].item[4].required = true
