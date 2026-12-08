# Mars Sol Date search parameter - Aerospace Medicine Implementation Guide v0.8.2

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Mars Sol Date search parameter**

## SearchParameter: Mars Sol Date search parameter (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/SearchParameter/mars-msd | *Version*:0.8.2 |
| Active as of 2026-12-08 | *Computable Name*:MarsMsd |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Search by the Mars Sol Date carried in the Mars Time Coordinate extension on the resource's clinical time (the start, for a period). Ordered comparisons select a range of sols, for example mars-msd=ge59612&mars-msd=lt59613. 



## Resource Content

```json
{
  "resourceType" : "SearchParameter",
  "id" : "mars-msd",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/SearchParameter/mars-msd",
  "version" : "0.8.2",
  "name" : "MarsMsd",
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
  "description" : "Search by the Mars Sol Date carried in the Mars Time Coordinate extension on the resource's clinical time (the start, for a period). Ordered comparisons select a range of sols, for example mars-msd=ge59612&mars-msd=lt59613.",
  "code" : "mars-msd",
  "base" : [
    "Observation",
    "Procedure",
    "Encounter",
    "MedicationAdministration"
  ],
  "type" : "number",
  "expression" : "(Observation.effective | Observation.effective.start | Procedure.performed | Procedure.performed.start | Encounter.period.start | MedicationAdministration.effective | MedicationAdministration.effective.start).extension('https://awatson1978.github.io/aerospace-medicine-ig/StructureDefinition/mars-time-coordinate').extension('marsSolDate').value",
  "comparator" : ["eq", "gt", "lt", "ge", "le"]
}

```
