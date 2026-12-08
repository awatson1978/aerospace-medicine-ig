# MRID Sponsor - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MRID Sponsor**

## Extension: MRID Sponsor 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-sponsor | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:MRIDSponsor |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

The NASA organizational sponsor responsible for the medical requirement

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [MRID Questionnaire Profile](StructureDefinition-mrid-questionnaire.md)
* Examples for this Extension: [MEDB110OphthalmologicExam](Questionnaire-MEDB110OphthalmologicExamQuestionnaire.md), [MEDB111BodyComposition](Questionnaire-MEDB111BodyCompositionQuestionnaire.md), [MEDB113BodyMass](Questionnaire-MEDB113BodyMassQuestionnaire.md), [MEDB16RestingECG](Questionnaire-MEDB16RestingECGQuestionnaire.md)...Show 25 more,[MEDB18Audiometry](Questionnaire-MEDB18AudiometryQuestionnaire.md),[MEDB19DentalExam](Questionnaire-MEDB19DentalExamQuestionnaire.md),[MEDB21RoutineLabPanel](Questionnaire-MEDB21RoutineLabPanelQuestionnaire.md),[MEDB22HpyloriScreening](Questionnaire-MEDB22HpyloriScreeningQuestionnaire.md),[MEDB23TBTesting](Questionnaire-MEDB23TBTestingQuestionnaire.md),[MEDB24MRSAScreening](Questionnaire-MEDB24MRSAScreeningQuestionnaire.md),[MEDB31RadiationMonitoring](Questionnaire-MEDB31RadiationMonitoringQuestionnaire.md),[MEDB51FunctionalFitness](Questionnaire-MEDB51FunctionalFitnessQuestionnaire.md),[MEDB52OnOrbitStrengthConditioning](Questionnaire-MEDB52OnOrbitStrengthConditioningQuestionnaire.md),[MEDB53IsokineticTesting](Questionnaire-MEDB53IsokineticTestingQuestionnaire.md),[MEDB61EVAMedical](Questionnaire-MEDB61EVAMedicalRequirementsQuestionnaire.md),[MEDB71PsychStatus](Questionnaire-MEDB71PsychStatusQuestionnaire.md),[MEDB74CognitiveAssessment](Questionnaire-MEDB74CognitiveAssessmentQuestionnaire.md),[MEDB75BehavioralObservation](Questionnaire-MEDB75BehavioralObservationQuestionnaire.md),[MR008LCSACP](Questionnaire-MR008LCSACPQuestionnaire.md),[MR022SShuttleMicrobiology](Questionnaire-MR022SShuttleMicrobiologyQuestionnaire.md),[MR026LReconditioning](Questionnaire-MR026LReconditioningQuestionnaire.md),[MR032LPrivateFamilyConferences](Questionnaire-MR032LPrivateFamilyConferenceQuestionnaire.md),[MR036LGrabSampleContainer](Questionnaire-MR036LGrabSampleContainerQuestionnaire.md),[MR050LSurfaceSamplerKit](Questionnaire-MR050LSurfaceSamplerKitQuestionnaire.md),[MR051LWaterMicrobiology](Questionnaire-MR051LWaterMicrobiologyQuestionnaire.md),[MR054LPotableWaterQuality](Questionnaire-MR054LPotableWaterQualityQuestionnaire.md),[MR087SEVAPrebreathe](Questionnaire-MR087SEVAPrebreathQuestionnaire.md),[MR092LRadDetector](Questionnaire-MR092LRadDetectorQuestionnaire.md)and[MR093LIVTEPC](Questionnaire-MR093LIVTEPCQuestionnaire.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/mrid-sponsor)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-mrid-sponsor.csv), [Excel](StructureDefinition-mrid-sponsor.xlsx), [Schematron](StructureDefinition-mrid-sponsor.sch) 

#### Terminology Bindings

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mrid-sponsor",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-sponsor",
  "version" : "0.8.2",
  "name" : "MRIDSponsor",
  "title" : "MRID Sponsor",
  "status" : "active",
  "date" : "2026-12-08T08:07:57-07:00",
  "publisher" : "MITRE",
  "contact" : [
    {
      "name" : "MITRE",
      "telecom" : [
        {
          "system" : "url",
          "value" : "https://www.mitre.org/"
        }
      ]
    },
    {
      "name" : "Aerospace Medicine IG Maintainers",
      "telecom" : [
        {
          "system" : "url",
          "value" : "https://github.com/awatson1978/aerospace-medicine-ig"
        }
      ]
    }
  ],
  "description" : "The NASA organizational sponsor responsible for the medical requirement",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "fhirVersion" : "4.0.1",
  "mapping" : [
    {
      "identity" : "rim",
      "uri" : "http://hl7.org/v3",
      "name" : "RIM Mapping"
    }
  ],
  "kind" : "complex-type",
  "abstract" : false,
  "context" : [
    {
      "type" : "element",
      "expression" : "Questionnaire"
    }
  ],
  "type" : "Extension",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Extension",
  "derivation" : "constraint",
  "differential" : {
    "element" : [
      {
        "id" : "Extension",
        "path" : "Extension",
        "short" : "MRID Sponsor",
        "definition" : "The NASA organizational sponsor responsible for the medical requirement"
      },
      {
        "id" : "Extension.extension",
        "path" : "Extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.url",
        "path" : "Extension.url",
        "fixedUri" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-sponsor"
      },
      {
        "id" : "Extension.value[x]",
        "path" : "Extension.value[x]",
        "type" : [
          {
            "code" : "Coding"
          }
        ],
        "binding" : {
          "strength" : "required",
          "valueSet" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/nasa-mrid-sponsor-vs"
        }
      }
    ]
  }
}

```
