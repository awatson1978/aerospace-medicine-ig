Alias: SCT = http://snomed.info/sct

// Multi-axis gimbal screening bundle and contraindication value set.

Profile: GimbalScreening
Parent: Bundle
Id: gimbal-screening
Title: "Gimbal Screening"
Description: "Screening bundle for Multi-Axis Gimbal training device."
* type = #collection

* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "resource.resolve()"
* entry ^slicing.rules = #open
* entry ^slicing.ordered = false
* entry ^slicing.description = "Slice based on the entry.resource type"

* entry contains 
    contraindicatedConditions 0..* MS and
    contraindicatedProcedures 0..* MS and
    contraindicatedMedications 0..* MS and
    contraindicatedObservations 0..* MS 

* entry[contraindicatedConditions].resource only Condition
* entry[contraindicatedProcedures].resource only Procedure
* entry[contraindicatedMedications].resource only Medication
* entry[contraindicatedObservations].resource only Observation

ValueSet: GimbalContraindicatedConditions
Id: gimbal-contraindicated-conditions-vs
Title: "Gimbal Contraindications"
Description: "Contraindicated conditions for riding a multi-axis gimbal"
* ^status = #active
* ^experimental = true
* SCT#82271004 "Injury of head (disorder)"
* SCT#90460009 "Injury of neck (disorder)"
* SCT#712893003 "Traumatic or non-traumatic injury of back (disorder)"
* SCT#404640003 "Dizziness (finding)"
* SCT#19887002 "Claustrophobia (finding)"
* SCT#77386006 "Pregnancy (finding)"
* SCT#225931003 "At risk of epileptic fits (finding)"
* SCT#88610006 "Heart murmur (finding)"
* SCT#38341003 "Hypertensive disorder, systemic arterial (disorder)"
* SCT#698247007 "Cardiac arrhythmia (disorder)"
* SCT#34068001 "Heart valve replacement (procedure)"