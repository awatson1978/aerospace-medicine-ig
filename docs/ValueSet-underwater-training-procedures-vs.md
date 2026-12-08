# Underwater Training Procedures - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Underwater Training Procedures**

## ValueSet: Underwater Training Procedures (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/underwater-training-procedures-vs | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:UnderwaterTrainingProcedures |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Procedures and activities conducted during underwater training 

 **References** 

* [Underwater Emergency Response](StructureDefinition-underwater-emergency-response.md)

### Logical Definition (CLD)

 

### Expansion

No Expansion for this valueset (not supported by Publication Tooling)

-------

 Explanation of the columns that may appear on this page: 

| | |
| :--- | :--- |
| Level | A few code lists that FHIR defines are hierarchical - each code is assigned a level. In this scheme, some codes are under other codes, and imply that the code they are under also applies |
| System | The source of the definition of the code (when the value set draws in codes defined elsewhere) |
| Code | The code (used as the code in the resource instance) |
| Display | The display (used in the*display*element of a[Coding](http://hl7.org/fhir/R4/datatypes.html#Coding)). If there is no display, implementers should not simply display the code, but map the concept into their application |
| Definition | An explanation of the meaning of the concept |
| Comments | Additional notes about how to use the code |



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "underwater-training-procedures-vs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/underwater-training-procedures-vs",
  "version" : "0.8.2",
  "name" : "UnderwaterTrainingProcedures",
  "title" : "Underwater Training Procedures",
  "status" : "active",
  "experimental" : true,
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
  "description" : "Procedures and activities conducted during underwater training",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "compose" : {
    "include" : [
      {
        "system" : "http://snomed.info/sct",
        "concept" : [
          {
            "code" : "182813001",
            "display" : "Training activity"
          }
        ]
      },
      {
        "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/neutral-buoyancy-training-cs",
        "concept" : [
          {
            "code" : "eva-simulation",
            "display" : "EVA Simulation Training"
          },
          {
            "code" : "tool-manipulation",
            "display" : "Tool Manipulation Training"
          },
          {
            "code" : "emergency-egress",
            "display" : "Emergency Egress Training"
          },
          {
            "code" : "communication-training",
            "display" : "Communication Training"
          },
          {
            "code" : "crew-coordination",
            "display" : "Crew Coordination Training"
          },
          {
            "code" : "equipment-familiarization",
            "display" : "Equipment Familiarization"
          }
        ]
      }
    ]
  }
}

```
