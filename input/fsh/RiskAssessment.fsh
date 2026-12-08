Profile: SpaceRiskAssessment
Parent: RiskAssessment
Id: space-risk-assessment
Title: "Mission Risk Assessment"
Description: "Risk assessment for space missions, covering mission-level, oncologic, musculoskeletal and other spaceflight risks."

Instance: RiskAssessmentMission
InstanceOf: SpaceRiskAssessment
Title: "Risk - Mission"
Description: "Overall mission risk assessment for a space mission"
Usage: #example
* insert SyntheticExample
* status = #final
* subject.display = "Kathryn Janeway"
* subject.reference = "Patient/janeway"

Instance: RiskAssessmentCancer
InstanceOf: SpaceRiskAssessment
Title: "Risk - Cancer"
Description: "Post-flight risk of radiation-induced cancer."
Usage: #example
* insert SyntheticExample
* status = #final
* subject.display = "Kathryn Janeway"
* subject.reference = "Patient/janeway"

Instance: RiskAssessmentAtmosphere
InstanceOf: SpaceRiskAssessment
Title: "Risk - Atmosphere"
Description: "Risk of flight running out of breathable atmosphere (hypoxia or hypercapnia)."
Usage: #example
* insert SyntheticExample
* status = #final
* subject.display = "Kathryn Janeway"
* subject.reference = "Patient/janeway"

Instance: RiskAssessmentFlightRisk
InstanceOf: SpaceRiskAssessment
Title: "Risk - Catastrophic Failure"
Description: "Risk of flight having a catastrophic engineering failure (e.g., vehicle explosion or loss of containment)."
Usage: #example
* insert SyntheticExample
* status = #final
* subject.display = "Kathryn Janeway"
* subject.reference = "Patient/janeway"

Instance: RiskAssessmentCalorieRestriction
InstanceOf: SpaceRiskAssessment
Title: "Risk - Calorie Restriction"
Description: "Risk of sustained calorie restriction among crew or passengers."
Usage: #example
* insert SyntheticExample
* status = #final
* subject.display = "Kathryn Janeway"
* subject.reference = "Patient/janeway"

Instance: RiskAssessmentContamination
InstanceOf: SpaceRiskAssessment
Title: "Risk - Contamination"
Description: "Risk assessment of microbial contamination in spacecraft habitats."
Usage: #example
* insert SyntheticExample
* status = #final
* subject.display = "Kathryn Janeway"
* subject.reference = "Patient/janeway"