# Mars Time Scale Value Set - Aerospace Medicine Implementation Guide v0.8.0

* [**Table of Contents**](toc.md)
* [**Artifacts Summary**](artifacts.md)
* **Mars Time Scale Value Set**

## ValueSet: Mars Time Scale Value Set (Experimental) 

| | |
| :--- | :--- |
| *Official URL*:https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/mars-time-scale-vs | *Version*:0.8.0 |
| Active as of 2026-12-07 | *Computable Name*:MarsTimeScaleVS |
| **Copyright/Legal**: Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124. | |

 
Time-of-sol readouts in which a Mars time coordinate can be displayed 

 **References** 

* [Mars Time Coordinate](StructureDefinition-mars-time-coordinate.md)

### Logical Definition (CLD)

 

### Expansion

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
  "id" : "mars-time-scale-vs",
  "url" : "https://awatson1978.github.io/aerospace-medicine-ig/ValueSet/mars-time-scale-vs",
  "version" : "0.8.0",
  "name" : "MarsTimeScaleVS",
  "title" : "Mars Time Scale Value Set",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-07T21:40:38-07:00",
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
  "description" : "Time-of-sol readouts in which a Mars time coordinate can be displayed",
  "copyright" : "Copyright 2022-2026 The MITRE Corporation and Abigail Watson. Licensed under Creative Commons Attribution-NoDerivatives 4.0 International (CC BY-ND 4.0). Approved for Public Release; Distribution Unlimited. Public Release Case Number 25-1124.",
  "compose" : {
    "include" : [
      {
        "system" : "https://awatson1978.github.io/aerospace-medicine-ig/CodeSystem/time-scale-cs",
        "concept" : [
          {
            "code" : "MTC",
            "display" : "Coordinated Mars Time"
          },
          {
            "code" : "MXT",
            "display" : "Mars Extended Time"
          },
          {
            "code" : "LMST",
            "display" : "Local Mean Solar Time"
          },
          {
            "code" : "LTST",
            "display" : "Local True Solar Time"
          }
        ]
      }
    ]
  }
}

```
