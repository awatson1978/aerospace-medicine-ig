# Space Health Condition - Aerospace Medicine Implementation Guide v0.7.8

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Space Health Condition**

## Resource Profile: Space Health Condition 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition | *Version*:0.7.8 |
| Draft as of 2026-12-07 | *Computable Name*:SpaceCondition |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Base profile for health conditions specific to the outer space environment. 

**Usages:**

* Derived from this Profile: [Decompression Sickness](StructureDefinition-decompression-sickness.md)
* Examples for this Profile: [Condition/ConditionAsphyxiation](Condition-ConditionAsphyxiation.md), [Condition/ConditionBluntTrauma](Condition-ConditionBluntTrauma.md), [Condition/ConditionBurn](Condition-ConditionBurn.md), [Condition/ConditionHeartAttack](Condition-ConditionHeartAttack.md)...Show 6 more,[Condition/ConditionHypoxia](Condition-ConditionHypoxia.md),[Condition/ConditionOccularDegeneration](Condition-ConditionOccularDegeneration.md),[Condition/ConditionOsteoporosis](Condition-ConditionOsteoporosis.md),[Condition/ConditionRadiationExposure](Condition-ConditionRadiationExposure.md),[Condition/ConditionSmokeInhalation](Condition-ConditionSmokeInhalation.md)and[Condition/ConditionStroke](Condition-ConditionStroke.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/mitre.fhir.spacehealth|current/StructureDefinition/space-condition)

### Formal Views of Profile Content

 [Description of Profiles, Differentials, Snapshots and how the different presentations work](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](StructureDefinition-space-condition.csv), [Excel](StructureDefinition-space-condition.xlsx), [Schematron](StructureDefinition-space-condition.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "space-condition",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/space-condition",
  "version" : "0.7.8",
  "name" : "SpaceCondition",
  "title" : "Space Health Condition",
  "status" : "draft",
  "date" : "2026-12-07T19:11:03-07:00",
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
  "description" : "Base profile for health conditions specific to the outer space environment.",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "fhirVersion" : "4.0.1",
  "mapping" : [
    {
      "identity" : "workflow",
      "uri" : "http://hl7.org/fhir/workflow",
      "name" : "Workflow Pattern"
    },
    {
      "identity" : "sct-concept",
      "uri" : "http://snomed.info/conceptdomain",
      "name" : "SNOMED CT Concept Domain Binding"
    },
    {
      "identity" : "v2",
      "uri" : "http://hl7.org/v2",
      "name" : "HL7 v2 Mapping"
    },
    {
      "identity" : "rim",
      "uri" : "http://hl7.org/v3",
      "name" : "RIM Mapping"
    },
    {
      "identity" : "w5",
      "uri" : "http://hl7.org/fhir/fivews",
      "name" : "FiveWs Pattern Mapping"
    },
    {
      "identity" : "sct-attr",
      "uri" : "http://snomed.org/attributebinding",
      "name" : "SNOMED CT Attribute Binding"
    }
  ],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Condition",
  "baseDefinition" : "http://hl7.org/fhir/StructureDefinition/Condition",
  "derivation" : "constraint",
  "differential" : {
    "element" : [
      {
        "id" : "Condition",
        "path" : "Condition"
      }
    ]
  }
}

```
