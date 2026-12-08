# Gimbal Contraindications - Aerospace Medicine Implementation Guide v0.7.9

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Gimbal Contraindications**

## ValueSet: Gimbal Contraindications (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/gimbal-contraindicated-conditions-vs | *Version*:0.7.9 |
| Active as of 2026-12-07 | *Computable Name*:GimbalContraindicatedConditions |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Contraindicated conditions for riding a multi-axis gimbal 

 **References** 

This value set is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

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
  "id" : "gimbal-contraindicated-conditions-vs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/gimbal-contraindicated-conditions-vs",
  "version" : "0.7.9",
  "name" : "GimbalContraindicatedConditions",
  "title" : "Gimbal Contraindications",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-07T20:40:42-07:00",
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
  "description" : "Contraindicated conditions for riding a multi-axis gimbal",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "compose" : {
    "include" : [
      {
        "system" : "http://snomed.info/sct",
        "concept" : [
          {
            "code" : "82271004",
            "display" : "Injury of head (disorder)"
          },
          {
            "code" : "90460009",
            "display" : "Injury of neck (disorder)"
          },
          {
            "code" : "712893003",
            "display" : "Traumatic or non-traumatic injury of back (disorder)"
          },
          {
            "code" : "404640003",
            "display" : "Dizziness (finding)"
          },
          {
            "code" : "19887002",
            "display" : "Claustrophobia (finding)"
          },
          {
            "code" : "77386006",
            "display" : "Pregnancy (finding)"
          },
          {
            "code" : "225931003",
            "display" : "At risk of epileptic fits (finding)"
          },
          {
            "code" : "88610006",
            "display" : "Heart murmur (finding)"
          },
          {
            "code" : "38341003",
            "display" : "Hypertensive disorder, systemic arterial (disorder)"
          },
          {
            "code" : "698247007",
            "display" : "Cardiac arrhythmia (disorder)"
          },
          {
            "code" : "34068001",
            "display" : "Heart valve replacement (procedure)"
          }
        ]
      }
    ]
  }
}

```
