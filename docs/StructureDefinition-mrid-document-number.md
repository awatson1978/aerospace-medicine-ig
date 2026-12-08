# MRID Document Number - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **MRID Document Number**

## Extension: MRID Document Number 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:MRIDDocumentNumber |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

The official MRID document identifier (e.g., MEDB 3.1, MR004L, MR005S)

**Context of Use**

**Usage info**

**Usages:**

* Use this Extension: [MRID Questionnaire Profile](StructureDefinition-mrid-questionnaire.md)
* Examples for this Extension: [MEDB110OphthalmologicExam](Questionnaire-MEDB110OphthalmologicExamQuestionnaire.md), [MEDB111BodyComposition](Questionnaire-MEDB111BodyCompositionQuestionnaire.md), [MEDB113BodyMass](Questionnaire-MEDB113BodyMassQuestionnaire.md), [MEDB16RestingECG](Questionnaire-MEDB16RestingECGQuestionnaire.md)...Show 25 more,[MEDB18Audiometry](Questionnaire-MEDB18AudiometryQuestionnaire.md),[MEDB19DentalExam](Questionnaire-MEDB19DentalExamQuestionnaire.md),[MEDB21RoutineLabPanel](Questionnaire-MEDB21RoutineLabPanelQuestionnaire.md),[MEDB22HpyloriScreening](Questionnaire-MEDB22HpyloriScreeningQuestionnaire.md),[MEDB23TBTesting](Questionnaire-MEDB23TBTestingQuestionnaire.md),[MEDB24MRSAScreening](Questionnaire-MEDB24MRSAScreeningQuestionnaire.md),[MEDB31RadiationMonitoring](Questionnaire-MEDB31RadiationMonitoringQuestionnaire.md),[MEDB51FunctionalFitness](Questionnaire-MEDB51FunctionalFitnessQuestionnaire.md),[MEDB52OnOrbitStrengthConditioning](Questionnaire-MEDB52OnOrbitStrengthConditioningQuestionnaire.md),[MEDB53IsokineticTesting](Questionnaire-MEDB53IsokineticTestingQuestionnaire.md),[MEDB61EVAMedical](Questionnaire-MEDB61EVAMedicalRequirementsQuestionnaire.md),[MEDB71PsychStatus](Questionnaire-MEDB71PsychStatusQuestionnaire.md),[MEDB74CognitiveAssessment](Questionnaire-MEDB74CognitiveAssessmentQuestionnaire.md),[MEDB75BehavioralObservation](Questionnaire-MEDB75BehavioralObservationQuestionnaire.md),[MR008LCSACP](Questionnaire-MR008LCSACPQuestionnaire.md),[MR022SShuttleMicrobiology](Questionnaire-MR022SShuttleMicrobiologyQuestionnaire.md),[MR026LReconditioning](Questionnaire-MR026LReconditioningQuestionnaire.md),[MR032LPrivateFamilyConferences](Questionnaire-MR032LPrivateFamilyConferenceQuestionnaire.md),[MR036LGrabSampleContainer](Questionnaire-MR036LGrabSampleContainerQuestionnaire.md),[MR050LSurfaceSamplerKit](Questionnaire-MR050LSurfaceSamplerKitQuestionnaire.md),[MR051LWaterMicrobiology](Questionnaire-MR051LWaterMicrobiologyQuestionnaire.md),[MR054LPotableWaterQuality](Questionnaire-MR054LPotableWaterQualityQuestionnaire.md),[MR087SEVAPrebreathe](Questionnaire-MR087SEVAPrebreathQuestionnaire.md),[MR092LRadDetector](Questionnaire-MR092LRadDetectorQuestionnaire.md)and[MR093LIVTEPC](Questionnaire-MR093LIVTEPCQuestionnaire.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/mrid-document-number)

### Formal Views of Extension Content

 [Description of Profiles, Differentials, Snapshots, and how the XML and JSON presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-mrid-document-number.csv), [Excel](StructureDefinition-mrid-document-number.xlsx), [Schematron](StructureDefinition-mrid-document-number.sch) 

#### Constraints



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "mrid-document-number",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number",
  "version" : "0.8.2",
  "name" : "MRIDDocumentNumber",
  "title" : "MRID Document Number",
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
  "description" : "The official MRID document identifier (e.g., MEDB 3.1, MR004L, MR005S)",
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
        "short" : "MRID Document Number",
        "definition" : "The official MRID document identifier (e.g., MEDB 3.1, MR004L, MR005S)"
      },
      {
        "id" : "Extension.extension",
        "path" : "Extension.extension",
        "max" : "0"
      },
      {
        "id" : "Extension.url",
        "path" : "Extension.url",
        "fixedUri" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mrid-document-number"
      },
      {
        "id" : "Extension.value[x]",
        "path" : "Extension.value[x]",
        "min" : 1,
        "type" : [
          {
            "code" : "string"
          }
        ]
      }
    ]
  }
}

```
