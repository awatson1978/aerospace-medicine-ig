# Mission Sol search parameter - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Mission Sol search parameter**

## SearchParameter: Mission Sol search parameter (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/SearchParameter/mission-sol | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:MissionSol |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Search by the mission sol number carried in the Mission Sol extension. Sol numbers are only comparable within one mission, so combine this parameter with a mission or patient filter. 



## Resource Content

```json
{
  "resourceType" : "SearchParameter",
  "id" : "mission-sol",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/SearchParameter/mission-sol",
  "version" : "0.8.2",
  "name" : "MissionSol",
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
  "description" : "Search by the mission sol number carried in the Mission Sol extension. Sol numbers are only comparable within one mission, so combine this parameter with a mission or patient filter.",
  "code" : "mission-sol",
  "base" : [
    "Encounter",
    "Observation",
    "Procedure",
    "Condition",
    "AdverseEvent",
    "MedicationAdministration"
  ],
  "type" : "number",
  "expression" : "(Encounter | Observation | Procedure | Condition | AdverseEvent | MedicationAdministration).extension('https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mission-sol').extension('number').value",
  "comparator" : ["eq", "gt", "lt", "ge", "le"]
}

```
